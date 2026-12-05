-- [ts]: gamepad_core.ts
local ____lualib = require("lualib_bundle")
local __TS__Class = ____lualib.__TS__Class
local ____exports = {}
local ____Dora = require("Dora")
local Controller = ____Dora.Controller
local Node = ____Dora.Node
local Size = ____Dora.Size
local Vec2 = ____Dora.Vec2
local ____aim_assist = require("Script.watch.input.aim_assist")
local snapConeAim = ____aim_assist.snapConeAim
local ____input_seq = require("Script.watch.input.input_seq")
local nextInputEventSeq = ____input_seq.nextInputEventSeq
local ____controls_config = require("Script.watch.controls_config")
local defaultControlSettings = ____controls_config.defaultControlSettings
local saveControlSettings = ____controls_config.saveControlSettings
local MAX_CONTROLLER_SLOTS = 4
local STICK_MENU_DEADZONE = 0.55
local MENU_REPEAT_INITIAL = 0.38
local MENU_REPEAT_INTERVAL = 0.13
local TRIGGER_PRESS_THRESHOLD = 0.35
local TRIGGER_RELEASE_THRESHOLD = 0.2
local STICK_SWITCH_MIN_THRESHOLD = 0.35
local STICK_SWITCH_DEADZONE_MARGIN = 0.15
local STICK_SWITCH_DELTA_THRESHOLD = 0.12
--- 手柄长按重试阈值：掌机 BACK/Select 常被当作返回键，0.55s 太短会误重开整轮护送，放长到 1.2s 并要求静止。
local RETRY_HOLD_SEC = 1.2
local BOTTLE_AIM_SPEED_UI = 460
local function emptyRaw()
	return {
		a = false,
		b = false,
		x = false,
		y = false,
		up = false,
		down = false,
		left = false,
		right = false,
		lb = false,
		rb = false,
		ls = false,
		rs = false,
		back = false,
		start = false,
		leftX = 0,
		leftY = 0,
		rightX = 0,
		rightY = 0,
		lt = 0,
		rt = 0
	}
end
local function clamp(v, lo, hi)
	return v < lo and lo or (v > hi and hi or v)
end
local function hypot(dx, dy)
	return math.sqrt(dx * dx + dy * dy)
end
local function safeButtonPressed(id, btn)
	if type(Controller) == "nil" then
		return false
	end
	return Controller:isButtonPressed(id, btn)
end
local function safeButtonDown(id, btn)
	if type(Controller) == "nil" then
		return false
	end
	return Controller:isButtonDown(id, btn)
end
local function safeAxis(id, axis)
	if type(Controller) == "nil" then
		return 0
	end
	local v = Controller:getAxis(id, axis)
	return type(v) == "number" and v or 0
end
____exports.GamepadRouter = __TS__Class()
local GamepadRouter = ____exports.GamepadRouter
GamepadRouter.name = "GamepadRouter"
function GamepadRouter.prototype.____constructor(self, sharedSettings)
	self.activeControllerId = 0
	self.latchedButtons = {}
	self.ctx = {
		stageW = 1280,
		stageH = 720,
		uiScale = 1,
		modal = true,
		gameplayActive = false,
		reloadActive = false,
		craftActive = false,
		talentOfferCount = 0,
		childMode = false,
		allowDepth = false,
		canShoot = false,
		canBottleAim = false,
		playerRolling = false,
		inLowArch = false,
		inTowerEnd = false,
		playerFacing = 1,
		playerScreenX = 640,
		playerScreenY = 240,
		enemyTargets = {}
	}
	self.prevA = false
	self.prevB = false
	self.prevX = false
	self.prevY = false
	self.prevUp = false
	self.prevDown = false
	self.prevLeft = false
	self.prevRight = false
	self.prevLb = false
	self.prevRb = false
	self.prevLs = false
	self.prevRs = false
	self.prevBack = false
	self.prevStart = false
	self.ltPressed = false
	self.rtPressed = false
	self.prevLtPressed = false
	self.prevRtPressed = false
	self.stickBaselineInited = false
	self.prevLeftStickActive = false
	self.prevRightStickActive = false
	self.prevLeftX = 0
	self.prevLeftY = 0
	self.prevRightX = 0
	self.prevRightY = 0
	self.lastAxisCallbackValues = {}
	self.pendingActionSeq = 0
	self.pendingMotionSeq = 0
	self.chordLocked = false
	self.backHoldSec = 0
	self.backRetryFired = false
	self.crouchToggled = false
	self.bottleCancelLock = false
	self.repeatDirX = 0
	self.repeatDirY = 0
	self.repeatTimer = 0
	self.reloadStickCol = 0
	self.reloadStickRow = 0
	self.reloadStickTimer = 0
	self.reloadStickArmed = false
	self.aimAngle = 0
	self.lastPlayerFacing = 1
	self.aimX = 640
	self.aimY = 260
	self.bottleOffsetX = 160
	self.bottleOffsetY = 0
	self.wasBottleAiming = false
	self.lastDt = 1 / 60
	self.settings = sharedSettings ~= nil and sharedSettings or defaultControlSettings()
end
function GamepadRouter.prototype.attach(self, parent)
	if self.listenerNode ~= nil then
		return
	end
	local n = Node()
	n.size = Size(0, 0)
	n.position = Vec2(0, 0)
	n.order = 115
	n.controllerEnabled = true
	n.touchEnabled = false
	n:onButtonDown(function(controllerId, buttonName)
		self.activeControllerId = controllerId
		self.latchedButtons[buttonName] = true
		self.pendingActionSeq = nextInputEventSeq()
	end)
	n:onAxis(function(controllerId, axisName, value)
		local key = (tostring(controllerId) .. ":") .. axisName
		local prev = self.lastAxisCallbackValues[key]
		self.lastAxisCallbackValues[key] = value
		if math.abs(value) > STICK_SWITCH_MIN_THRESHOLD then
			self.activeControllerId = controllerId
		end
		if prev == nil then
			return
		end
		local crossedUp = math.abs(value) >= STICK_SWITCH_MIN_THRESHOLD and math.abs(prev) < STICK_SWITCH_MIN_THRESHOLD
		local movedSignificantly = math.abs(value) >= STICK_SWITCH_MIN_THRESHOLD and math.abs(value - prev) >= STICK_SWITCH_DELTA_THRESHOLD
		if crossedUp or movedSignificantly then
			self.pendingMotionSeq = nextInputEventSeq()
		end
	end)
	n:addTo(parent)
	self.listenerNode = n
end
function GamepadRouter.prototype.setSimulatedState(self, state)
	self.simState = state
end
function GamepadRouter.prototype.toggleLayout(self)
	self.settings.gamepadLayout = self.settings.gamepadLayout == "xbox" and "nintendo" or "xbox"
	saveControlSettings(self.settings)
	return self.settings.gamepadLayout
end
function GamepadRouter.prototype.toggleAimAssist(self)
	self.settings.aimAssist = not self.settings.aimAssist
	saveControlSettings(self.settings)
	return self.settings.aimAssist
end
function GamepadRouter.prototype.toggleCrouchMode(self)
	self.settings.crouchToggle = not self.settings.crouchToggle
	if not self.settings.crouchToggle then
		self.crouchToggled = false
	end
	saveControlSettings(self.settings)
	return self.settings.crouchToggle
end
function GamepadRouter.prototype.setFrameContext(self, next, dt)
	self.lastDt = math.min(
		0.05,
		math.max(0.001, dt)
	)
	local wasChild = self.ctx.childMode
	local wasReload = self.ctx.reloadActive
	self.ctx = next
	if wasChild ~= next.childMode or next.modal then
		self.crouchToggled = false
	end
	if next.reloadActive and not wasReload then
		self.reloadStickCol = 0
		self.reloadStickRow = 0
		self.reloadStickTimer = 0
		self.reloadStickArmed = false
	end
	if not next.canBottleAim then
		self.wasBottleAiming = false
		self.bottleCancelLock = false
	end
end
function GamepadRouter.prototype.clearTransient(self)
	self.latchedButtons = {}
	self.pendingActionSeq = 0
	self.pendingMotionSeq = 0
	self.backHoldSec = 0
	self.backRetryFired = false
	self.chordLocked = false
	self.crouchToggled = false
	self.bottleCancelLock = false
	self.wasBottleAiming = false
	self.repeatDirX = 0
	self.repeatDirY = 0
	self.repeatTimer = 0
end
function GamepadRouter.prototype.sampleRaw(self)
	if self.simState ~= nil then
		local s = self.simState
		return {
			a = s.a == true,
			b = s.b == true,
			x = s.x == true,
			y = s.y == true,
			up = s.up == true,
			down = s.down == true,
			left = s.left == true,
			right = s.right == true,
			lb = s.lb == true,
			rb = s.rb == true,
			ls = s.ls == true,
			rs = s.rs == true,
			back = s.back == true,
			start = s.start == true,
			leftX = s.leftX or 0,
			leftY = s.leftY or 0,
			rightX = s.rightX or 0,
			rightY = s.rightY or 0,
			lt = s.lt or 0,
			rt = s.rt or 0
		}
	end
	local out = emptyRaw()
	if type(Controller) == "nil" then
		return out
	end
	local cid = 0
	do
		cid = 0
		while cid < MAX_CONTROLLER_SLOTS do
			local a = safeButtonPressed(cid, "a") or safeButtonDown(cid, "a")
			local b = safeButtonPressed(cid, "b") or safeButtonDown(cid, "b")
			local x = safeButtonPressed(cid, "x") or safeButtonDown(cid, "x")
			local y = safeButtonPressed(cid, "y") or safeButtonDown(cid, "y")
			local up = safeButtonPressed(cid, "dpup") or safeButtonDown(cid, "dpup")
			local down = safeButtonPressed(cid, "dpdown") or safeButtonDown(cid, "dpdown")
			local left = safeButtonPressed(cid, "dpleft") or safeButtonDown(cid, "dpleft")
			local right = safeButtonPressed(cid, "dpright") or safeButtonDown(cid, "dpright")
			local lb = safeButtonPressed(cid, "leftshoulder") or safeButtonDown(cid, "leftshoulder")
			local rb = safeButtonPressed(cid, "rightshoulder") or safeButtonDown(cid, "rightshoulder")
			local ls = safeButtonPressed(cid, "leftstick") or safeButtonDown(cid, "leftstick")
			local rs = safeButtonPressed(cid, "rightstick") or safeButtonDown(cid, "rightstick")
			local back = safeButtonPressed(cid, "back") or safeButtonDown(cid, "back")
			local start = safeButtonPressed(cid, "start") or safeButtonDown(cid, "start")
			local lx = safeAxis(cid, "leftx")
			local ly = safeAxis(cid, "lefty")
			local rx = safeAxis(cid, "rightx")
			local ry = safeAxis(cid, "righty")
			local lt = math.max(
				0,
				safeAxis(cid, "lefttrigger")
			)
			local rt = math.max(
				0,
				safeAxis(cid, "righttrigger")
			)
			local anyBtn = a or b or x or y or up or down or left or right or lb or rb or ls or rs or back or start
			local anyAxis = math.abs(lx) > 0.25 or math.abs(ly) > 0.25 or math.abs(rx) > 0.25 or math.abs(ry) > 0.25 or lt > 0.25 or rt > 0.25
			if anyBtn or anyAxis then
				self.activeControllerId = cid
			end
			if a then
				out.a = true
			end
			if b then
				out.b = true
			end
			if x then
				out.x = true
			end
			if y then
				out.y = true
			end
			if up then
				out.up = true
			end
			if down then
				out.down = true
			end
			if left then
				out.left = true
			end
			if right then
				out.right = true
			end
			if lb then
				out.lb = true
			end
			if rb then
				out.rb = true
			end
			if ls then
				out.ls = true
			end
			if rs then
				out.rs = true
			end
			if back then
				out.back = true
			end
			if start then
				out.start = true
			end
			if math.abs(lx) > math.abs(out.leftX) then
				out.leftX = lx
			end
			if math.abs(ly) > math.abs(out.leftY) then
				out.leftY = ly
			end
			if math.abs(rx) > math.abs(out.rightX) then
				out.rightX = rx
			end
			if math.abs(ry) > math.abs(out.rightY) then
				out.rightY = ry
			end
			if lt > out.lt then
				out.lt = lt
			end
			if rt > out.rt then
				out.rt = rt
			end
			cid = cid + 1
		end
	end
	if self.latchedButtons.a then
		out.a = true
	end
	if self.latchedButtons.b then
		out.b = true
	end
	if self.latchedButtons.x then
		out.x = true
	end
	if self.latchedButtons.y then
		out.y = true
	end
	if self.latchedButtons.dpup then
		out.up = true
	end
	if self.latchedButtons.dpdown then
		out.down = true
	end
	if self.latchedButtons.dpleft then
		out.left = true
	end
	if self.latchedButtons.dpright then
		out.right = true
	end
	if self.latchedButtons.leftshoulder then
		out.lb = true
	end
	if self.latchedButtons.rightshoulder then
		out.rb = true
	end
	if self.latchedButtons.leftstick then
		out.ls = true
	end
	if self.latchedButtons.rightstick then
		out.rs = true
	end
	if self.latchedButtons.back then
		out.back = true
	end
	if self.latchedButtons.start then
		out.start = true
	end
	self.latchedButtons = {}
	return out
end
function GamepadRouter.prototype.consumeSnapshot(self)
	local dt = self.lastDt
	local raw = self:sampleRaw()
	local ____table_ltPressed_0
	if self.ltPressed then
		____table_ltPressed_0 = raw.lt > TRIGGER_RELEASE_THRESHOLD
	else
		____table_ltPressed_0 = raw.lt > TRIGGER_PRESS_THRESHOLD
	end
	local ltNow = ____table_ltPressed_0
	local ____table_rtPressed_1
	if self.rtPressed then
		____table_rtPressed_1 = raw.rt > TRIGGER_RELEASE_THRESHOLD
	else
		____table_rtPressed_1 = raw.rt > TRIGGER_PRESS_THRESHOLD
	end
	local rtNow = ____table_rtPressed_1
	self.ltPressed = ltNow
	self.rtPressed = rtNow
	local aPressed = raw.a and not self.prevA
	local bPressed = raw.b and not self.prevB
	local xPressed = raw.x and not self.prevX
	local yPressed = raw.y and not self.prevY
	local upPressed = raw.up and not self.prevUp
	local downPressed = raw.down and not self.prevDown
	local leftPressed = raw.left and not self.prevLeft
	local rightPressed = raw.right and not self.prevRight
	local lbPressed = raw.lb and not self.prevLb
	local rbPressed = raw.rb and not self.prevRb
	local lsPressed = raw.ls and not self.prevLs
	local rsPressed = raw.rs and not self.prevRs
	local backPressed = raw.back and not self.prevBack
	local startPressed = raw.start and not self.prevStart
	local ltEdge = ltNow and not self.prevLtPressed
	local rtEdge = rtNow and not self.prevRtPressed
	local dzL = self.settings.deadzoneLeft
	local dzR = self.settings.deadzoneRight
	local lMag = hypot(raw.leftX, raw.leftY)
	local rMag = hypot(raw.rightX, raw.rightY)
	local hadGamepadHeld = raw.a or raw.b or raw.x or raw.y or raw.up or raw.down or raw.left or raw.right or raw.lb or raw.rb or raw.ls or raw.rs or raw.back or raw.start or ltNow or rtNow or lMag > dzL or rMag > dzR
	local anyButtonPressed = aPressed or bPressed or xPressed or yPressed or startPressed or lbPressed or rbPressed
	local anyActionEdge = anyButtonPressed or upPressed or downPressed or leftPressed or rightPressed or lsPressed or rsPressed or backPressed or ltEdge or rtEdge
	local stickSwitchL = math.max(dzL + STICK_SWITCH_DEADZONE_MARGIN, STICK_SWITCH_MIN_THRESHOLD)
	local stickSwitchR = math.max(dzR + STICK_SWITCH_DEADZONE_MARGIN, STICK_SWITCH_MIN_THRESHOLD)
	local leftStickActive = lMag >= stickSwitchL
	local rightStickActive = rMag >= stickSwitchR
	local stickIntent = false
	if not self.stickBaselineInited and self.simState == nil then
		self.stickBaselineInited = true
		self.prevLeftStickActive = leftStickActive
		self.prevRightStickActive = rightStickActive
		self.prevLeftX = raw.leftX
		self.prevLeftY = raw.leftY
		self.prevRightX = raw.rightX
		self.prevRightY = raw.rightY
	else
		self.stickBaselineInited = true
		local leftDelta = hypot(raw.leftX - self.prevLeftX, raw.leftY - self.prevLeftY)
		local rightDelta = hypot(raw.rightX - self.prevRightX, raw.rightY - self.prevRightY)
		local leftIntent = leftStickActive and (not self.prevLeftStickActive or leftDelta >= STICK_SWITCH_DELTA_THRESHOLD)
		local rightIntent = rightStickActive and (not self.prevRightStickActive or rightDelta >= STICK_SWITCH_DELTA_THRESHOLD)
		stickIntent = leftIntent or rightIntent
		self.prevLeftStickActive = leftStickActive
		self.prevRightStickActive = rightStickActive
		self.prevLeftX = raw.leftX
		self.prevLeftY = raw.leftY
		self.prevRightX = raw.rightX
		self.prevRightY = raw.rightY
	end
	local gamepadActionSeq = self.pendingActionSeq
	local gamepadMotionSeq = self.pendingMotionSeq
	self.pendingActionSeq = 0
	self.pendingMotionSeq = 0
	if anyActionEdge and gamepadActionSeq == 0 then
		gamepadActionSeq = nextInputEventSeq()
	end
	if stickIntent and gamepadMotionSeq == 0 then
		gamepadMotionSeq = nextInputEventSeq()
	end
	local hadGamepadInput = gamepadActionSeq > 0 or gamepadMotionSeq > 0
	local retryInterrupted = math.abs(raw.leftX) > 0.35 or math.abs(raw.leftY) > 0.35 or math.abs(raw.rightX) > 0.35 or math.abs(raw.rightY) > 0.35 or aPressed or bPressed or xPressed or yPressed or lbPressed or rbPressed or lsPressed or rsPressed or ltEdge or rtEdge
	local pausePressed = false
	local retryPressed = false
	if raw.back and raw.start then
		self.chordLocked = true
		self.backHoldSec = 0
		self.backRetryFired = false
	elseif self.chordLocked then
		if not raw.back and not raw.start then
			self.chordLocked = false
		end
		self.backHoldSec = 0
		self.backRetryFired = false
	else
		if startPressed and not raw.back then
			pausePressed = true
		end
		if raw.back and not raw.start and not retryInterrupted and self.ctx.gameplayActive and not self.ctx.modal and not self.ctx.inTowerEnd then
			self.backHoldSec = self.backHoldSec + dt
			if self.backHoldSec >= RETRY_HOLD_SEC and not self.backRetryFired then
				retryPressed = true
				self.backRetryFired = true
			end
		else
			self.backHoldSec = 0
			self.backRetryFired = false
		end
	end
	local retryHoldProgress = raw.back and not self.chordLocked and not raw.start and not retryInterrupted and self.ctx.gameplayActive and not self.ctx.modal and clamp(self.backHoldSec / RETRY_HOLD_SEC, 0, 1) or 0
	local dpadX = (raw.right and 1 or 0) - (raw.left and 1 or 0)
	local dpadY = (raw.down and 1 or 0) - (raw.up and 1 or 0)
	local stickMoveX = 0
	local stickMoveY = 0
	local stickSlowWalk = false
	if lMag > dzL then
		local normMag = clamp(
			(lMag - dzL) / math.max(0.05, 1 - dzL),
			0,
			1
		)
		local nx = raw.leftX / lMag
		local ny = raw.leftY / lMag
		if self.ctx.allowDepth then
			local maxAxis = math.max(
				math.abs(nx),
				math.abs(ny),
				0.001
			)
			stickMoveX = clamp(nx / maxAxis * normMag, -1, 1)
			stickMoveY = clamp(ny / maxAxis * normMag, -1, 1)
		else
			if math.abs(raw.leftX) > dzL * 0.85 then
				stickMoveX = raw.leftX > 0 and 1 or -1
				if lMag < 0.56 then
					stickSlowWalk = true
				end
			end
			if raw.leftY > 0.65 and math.abs(raw.leftY) > math.abs(raw.leftX) * 1.15 then
				stickMoveY = 1
			elseif raw.leftY < -0.65 and math.abs(raw.leftY) > math.abs(raw.leftX) * 1.15 then
				stickMoveY = -1
			end
		end
	end
	local bottleSteerLocksMove = self.ctx.gameplayActive and self.ctx.childMode and self.ctx.canBottleAim and (rtNow or raw.x) and not self.bottleCancelLock and rMag <= dzR
	local moveX = bottleSteerLocksMove and 0 or (dpadX ~= 0 and dpadX or stickMoveX)
	local moveY = bottleSteerLocksMove and 0 or (dpadY ~= 0 and dpadY or stickMoveY)
	local sMenuX = math.abs(raw.leftX) >= STICK_MENU_DEADZONE and (raw.leftX > 0 and 1 or -1) or 0
	local sMenuY = math.abs(raw.leftY) >= STICK_MENU_DEADZONE and (raw.leftY > 0 and 1 or -1) or 0
	local stickNavX = 0
	local stickNavY = 0
	if sMenuX == 0 and sMenuY == 0 then
		self.repeatDirX = 0
		self.repeatDirY = 0
		self.repeatTimer = 0
	elseif sMenuX ~= self.repeatDirX or sMenuY ~= self.repeatDirY then
		self.repeatDirX = sMenuX
		self.repeatDirY = sMenuY
		self.repeatTimer = MENU_REPEAT_INITIAL
		stickNavX = sMenuX
		stickNavY = sMenuY
	else
		self.repeatTimer = self.repeatTimer - dt
		if self.repeatTimer <= 0 then
			self.repeatTimer = MENU_REPEAT_INTERVAL
			stickNavX = sMenuX
			stickNavY = sMenuY
		end
	end
	local navUp = upPressed or stickNavY < 0
	local navDown = downPressed or stickNavY > 0
	local navLeft = leftPressed or stickNavX < 0
	local navRight = rightPressed or stickNavX > 0
	local ____temp_2
	if self.settings.gamepadLayout == "nintendo" then
		____temp_2 = bPressed
	else
		____temp_2 = aPressed
	end
	local navConfirm = ____temp_2
	local ____temp_3
	if self.settings.gamepadLayout == "nintendo" then
		____temp_3 = aPressed
	else
		____temp_3 = bPressed
	end
	local navBack = ____temp_3
	local navPrevTab = lbPressed
	local navNextTab = rbPressed
	local reloadDirCol = 0
	local reloadDirRow = 0
	local reloadStepEdge = false
	local reloadAutoStep = false
	if self.ctx.reloadActive then
		local dpCol = (rightPressed and 1 or 0) - (leftPressed and 1 or 0)
		local dpRow = (upPressed and 1 or 0) - (downPressed and 1 or 0)
		if dpCol ~= 0 or dpRow ~= 0 then
			reloadDirCol = dpCol
			reloadDirRow = dpRow
			reloadStepEdge = true
		else
			local rMagL = hypot(raw.leftX, raw.leftY)
			if rMagL >= 0.45 then
				local ux = raw.leftX / rMagL
				local uy = -raw.leftY / rMagL
				local qCol = ux > 0.38 and 1 or (ux < -0.38 and -1 or 0)
				local qRow = uy > 0.38 and 1 or (uy < -0.38 and -1 or 0)
				if qCol ~= self.reloadStickCol or qRow ~= self.reloadStickRow then
					self.reloadStickCol = qCol
					self.reloadStickRow = qRow
					self.reloadStickTimer = 0.24
					self.reloadStickArmed = true
					reloadDirCol = qCol
					reloadDirRow = qRow
					reloadStepEdge = true
					reloadAutoStep = true
				elseif self.reloadStickArmed then
					self.reloadStickTimer = self.reloadStickTimer - dt
					if self.reloadStickTimer <= 0 then
						self.reloadStickTimer = 0.16
						reloadDirCol = qCol
						reloadDirRow = qRow
						reloadStepEdge = true
						reloadAutoStep = true
					end
				end
			else
				self.reloadStickCol = 0
				self.reloadStickRow = 0
				self.reloadStickTimer = 0
				self.reloadStickArmed = false
			end
		end
	end
	local ____temp_4
	if self.settings.gamepadLayout == "nintendo" then
		____temp_4 = bPressed
	else
		____temp_4 = aPressed
	end
	local gpReloadConfirmBtn = ____temp_4
	local ____temp_5
	if self.settings.gamepadLayout == "nintendo" then
		____temp_5 = aPressed
	else
		____temp_5 = bPressed
	end
	local gpReloadResetBtn = ____temp_5
	local reloadConfirm = self.ctx.reloadActive and (gpReloadConfirmBtn or yPressed or rtEdge)
	local reloadReset = self.ctx.reloadActive and (gpReloadResetBtn or xPressed)
	local talentDelta = 0
	local talentConfirm = false
	local talentToggle = false
	if self.ctx.talentOfferCount > 0 and not self.ctx.reloadActive and not self.ctx.craftActive then
		if lbPressed then
			talentDelta = talentDelta - 1
		end
		if rbPressed then
			talentDelta = talentDelta + 1
		end
		if lsPressed or raw.lb and rbPressed or raw.rb and lbPressed then
			talentConfirm = true
		end
		if rsPressed then
			talentToggle = true
		end
	end
	local gpActive = self.ctx.gameplayActive and not self.ctx.modal and not self.ctx.reloadActive and not self.ctx.craftActive
	local jumpHeld = false
	local jumpPressed = false
	local crouchHeld = false
	local crouchPressed = false
	local coverHeld = false
	local interactHeld = false
	local interactPressed = false
	local aimHeld = false
	local aimPressed = false
	local bottleCanceled = false
	local fireHeld = false
	local firePressed = false
	local flareHeld = false
	local flarePressed = false
	local artifactPressed = false
	if gpActive then
		jumpHeld = raw.a
		jumpPressed = aPressed
		if self.settings.crouchToggle and self.ctx.childMode then
			if bPressed and not self.wasBottleAiming then
				self.crouchToggled = not self.crouchToggled
				crouchPressed = true
			end
			crouchHeld = self.crouchToggled
		else
			crouchHeld = raw.b and not self.wasBottleAiming
			crouchPressed = bPressed and not self.wasBottleAiming
		end
		coverHeld = ltNow or raw.lb or self.ctx.childMode and stickSlowWalk
		interactHeld = raw.y or raw.rb
		interactPressed = yPressed or rbPressed
		if self.ctx.childMode then
			local rawBottleBtn = rtNow or raw.x
			if self.ctx.canBottleAim then
				if self.bottleCancelLock then
					if not rawBottleBtn then
						self.bottleCancelLock = false
					end
					aimHeld = false
				elseif rawBottleBtn and bPressed and self.wasBottleAiming then
					bottleCanceled = true
					self.bottleCancelLock = true
					self.wasBottleAiming = false
					aimHeld = false
				else
					aimHeld = rawBottleBtn
					aimPressed = (rtEdge or xPressed) and not self.wasBottleAiming
					self.wasBottleAiming = rawBottleBtn
				end
			else
				self.wasBottleAiming = false
				self.bottleCancelLock = false
			end
		else
			fireHeld = rtNow or raw.x
			firePressed = rtEdge or xPressed
			flareHeld = raw.b or raw.rs and self.ctx.talentOfferCount == 0
			flarePressed = bPressed or rsPressed and self.ctx.talentOfferCount == 0
			if lsPressed and self.ctx.talentOfferCount == 0 then
				artifactPressed = true
			end
		end
	end
	local hasAim = false
	local scale = math.max(0.25, self.ctx.uiScale)
	if gpActive and not self.ctx.childMode and self.ctx.canShoot then
		if rMag > dzR then
			self.aimAngle = math.atan2(-raw.rightY, raw.rightX)
		elseif self.ctx.playerFacing ~= self.lastPlayerFacing then
			self.aimAngle = self.ctx.playerFacing >= 0 and 0 or math.pi
		end
		self.lastPlayerFacing = self.ctx.playerFacing
		local pt = snapConeAim(
			self.ctx.playerScreenX,
			self.ctx.playerScreenY,
			math.cos(self.aimAngle),
			math.sin(self.aimAngle),
			215 * scale,
			self.ctx.stageW,
			self.ctx.stageH,
			self.ctx.enemyTargets,
			self.settings.aimAssist
		)
		self.aimX = pt.x
		self.aimY = pt.y
		hasAim = true
	elseif gpActive and self.ctx.childMode and self.ctx.canBottleAim then
		if aimPressed then
			self.bottleOffsetX = self.ctx.playerFacing * 155 * scale
			self.bottleOffsetY = 0
		end
		if aimHeld then
			local steerX = rMag > dzR and raw.rightX or (lMag > dzL and raw.leftX or 0)
			local steerY = rMag > dzR and -raw.rightY or (lMag > dzL and -raw.leftY or 0)
			self.bottleOffsetX = clamp(self.bottleOffsetX + steerX * BOTTLE_AIM_SPEED_UI * scale * dt, -self.ctx.stageW * 0.48, self.ctx.stageW * 0.48)
			self.bottleOffsetY = clamp(self.bottleOffsetY + steerY * BOTTLE_AIM_SPEED_UI * 0.7 * scale * dt, -self.ctx.stageH * 0.35, self.ctx.stageH * 0.45)
			self.aimX = clamp(
				self.ctx.playerScreenX + self.bottleOffsetX,
				16,
				math.max(32, self.ctx.stageW - 16)
			)
			self.aimY = clamp(
				self.ctx.playerScreenY + self.bottleOffsetY,
				16,
				math.max(32, self.ctx.stageH - 16)
			)
			hasAim = true
		end
	end
	self.prevA = raw.a
	self.prevB = raw.b
	self.prevX = raw.x
	self.prevY = raw.y
	self.prevUp = raw.up
	self.prevDown = raw.down
	self.prevLeft = raw.left
	self.prevRight = raw.right
	self.prevLb = raw.lb
	self.prevRb = raw.rb
	self.prevLs = raw.ls
	self.prevRs = raw.rs
	self.prevBack = raw.back
	self.prevStart = raw.start
	self.prevLtPressed = ltNow
	self.prevRtPressed = rtNow
	return {
		hadGamepadInput = hadGamepadInput,
		hadGamepadHeld = hadGamepadHeld,
		gamepadActionSeq = gamepadActionSeq,
		gamepadMotionSeq = gamepadMotionSeq,
		anyButtonPressed = anyButtonPressed,
		anyActionEdge = anyActionEdge,
		moveX = moveX,
		moveY = moveY,
		jumpHeld = jumpHeld,
		jumpPressed = jumpPressed,
		crouchHeld = crouchHeld,
		crouchPressed = crouchPressed,
		coverHeld = coverHeld,
		interactHeld = interactHeld,
		interactPressed = interactPressed,
		aimHeld = aimHeld,
		aimPressed = aimPressed,
		bottleCanceled = bottleCanceled,
		fireHeld = fireHeld,
		firePressed = firePressed,
		flareHeld = flareHeld,
		flarePressed = flarePressed,
		pausePressed = pausePressed,
		retryPressed = retryPressed,
		retryHoldProgress = retryHoldProgress,
		artifactPressed = artifactPressed,
		hasAim = hasAim,
		aimX = self.aimX,
		aimY = self.aimY,
		navUp = navUp,
		navDown = navDown,
		navLeft = navLeft,
		navRight = navRight,
		dpadUp = upPressed,
		dpadDown = downPressed,
		dpadLeft = leftPressed,
		dpadRight = rightPressed,
		navConfirm = navConfirm,
		navBack = navBack,
		navPrevTab = navPrevTab,
		navNextTab = navNextTab,
		reloadDirCol = reloadDirCol,
		reloadDirRow = reloadDirRow,
		reloadStepEdge = reloadStepEdge,
		reloadAutoStep = reloadAutoStep,
		reloadConfirm = reloadConfirm,
		reloadReset = reloadReset,
		talentDelta = talentDelta,
		talentConfirm = talentConfirm,
		talentToggle = talentToggle
	}
end
return ____exports
