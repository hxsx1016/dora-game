-- 三模热切底层基础设施回归验收（Dora SSR 无头真跑）：
-- 覆盖：
-- 1. input_seq 单调递增事件序号；
-- 2. tri_mode_arbiter Last-Active-Wins（6 条有向切换、离散动作压制同帧连续运动、粘滞保持、手动锁模、长按 R 与蹲伏切换）；
-- 3. kbm_core 三模模式（onMouseMove 20px 防误碰阈值、视口缩屏零误切、真实点击/滚轮序号、系统键白名单屏蔽）；
-- 4. gamepad_core 防漂移抢占（静态漂移零误切、推离静止区与显著摆动触发、按键与扳机边沿序号）；
-- 5. target.ts Android/iOS 横竖屏统一默认映射。

local Dora = require("Dora")
local Content = Dora.Content
local Path = Dora.Path
do
	local src = debug.getinfo(1, "S").source or ""
	src = src:gsub("^@", "")
	local toolsDir = Path:getPath(src)
	local repoRoot = Path:getPath(toolsDir)
	if repoRoot ~= "" and Content:exist(Path(repoRoot, "init.lua")) then
		Content:insertSearchPath(1, repoRoot)
		Content:insertSearchPath(2, Path(repoRoot, "Script"))
		Content:insertSearchPath(3, Path(repoRoot, "Script", "Lib"))
	end
end

local new = require("lualib_bundle").__TS__New
local inputSeq = require("Script.watch.input.input_seq")
local arbiter = require("Script.watch.input.tri_mode_arbiter")
local KbmPoller = require("Script.watch.input.kbm_core").KbmPoller
local GamepadRouter = require("Script.watch.input.gamepad_core").GamepadRouter
local targetMod = require("Script.watch.target")
local platform = require("Script.watch.platform")

local pass, fail = 0, 0
local function check(tag, cond, detail)
	if cond then
		pass = pass + 1
		print(string.format("PASS tri-base: %-54s %s", tag, detail or ""))
	else
		fail = fail + 1
		print(string.format("FAIL tri-base: %-54s %s", tag, detail or ""))
	end
end

-- ============================================================================
-- 1. input_seq 单调序号
-- ============================================================================
do
	inputSeq.resetInputEventSeq()
	local s1 = inputSeq.nextInputEventSeq()
	local s2 = inputSeq.nextInputEventSeq()
	local s3 = inputSeq.nextInputEventSeq()
	check("input_seq strictly monotonic", s1 == 1 and s2 == 2 and s3 == 3 and inputSeq.currentInputEventSeq() == 3)
end

-- ============================================================================
-- 2. tri_mode_arbiter: Last-Active-Wins + 6 条有向边 + 离散压连续 + 粘滞 + 锁模
-- ============================================================================
do
	local tri = { "kbm", "touch", "gamepad" }
	local function step(pref, cur, ka, km, ta, ga, gm)
		return arbiter.arbitrateInputMode({
			modePref = pref,
			currentMode = cur,
			supportedModes = tri,
			kbmActionSeq = ka or 0,
			kbmMotionSeq = km or 0,
			touchActionSeq = ta or 0,
			gamepadActionSeq = ga or 0,
			gamepadMotionSeq = gm or 0,
		})
	end

	-- 6 条有向切换边
	local r1 = step("auto", "kbm", 0, 0, 10, 0, 0)
	check("arbiter: kbm -> touch", r1.nextMode == "touch" and r1.switched)
	local r2 = step("auto", "touch", 0, 0, 0, 11, 0)
	check("arbiter: touch -> gamepad", r2.nextMode == "gamepad" and r2.switched)
	local r3 = step("auto", "gamepad", 0, 0, 12, 0, 0)
	check("arbiter: gamepad -> touch (UI/screen tap)", r3.nextMode == "touch" and r3.switched)
	local r4 = step("auto", "touch", 13, 0, 0, 0, 0)
	check("arbiter: touch -> kbm", r4.nextMode == "kbm" and r4.switched)
	local r5 = step("auto", "kbm", 0, 0, 0, 0, 14)
	check("arbiter: kbm -> gamepad (stick intent)", r5.nextMode == "gamepad" and r5.switched)
	local r6 = step("auto", "gamepad", 0, 15, 0, 0, 0)
	check("arbiter: gamepad -> kbm (mouse intent move)", r6.nextMode == "kbm" and r6.switched)

	-- 同帧冲突：离散动作严格压制连续运动（即使连续运动 seq 更大）
	local rDiscreteOverMotion = step("auto", "kbm", 0, 99, 20, 0, 98)
	check("arbiter: discrete touch beats same-frame motion", rDiscreteOverMotion.nextMode == "touch")

	-- 同帧多离散动作：最后触发（seq 更大）胜出
	local rLastWins = step("auto", "touch", 30, 0, 25, 42, 0)
	check("arbiter: highest discrete seq wins (Last-Active-Wins)", rLastWins.nextMode == "gamepad")

	-- 同帧仅连续运动：最后触发胜出
	local rMotionWins = step("auto", "touch", 0, 51, 0, 0, 49)
	check("arbiter: highest motion seq wins when no discrete", rMotionWins.nextMode == "kbm")

	-- 无输入粘滞
	local rSticky = step("auto", "gamepad", 0, 0, 0, 0, 0)
	check("arbiter: sticky when idle", rSticky.nextMode == "gamepad" and not rSticky.switched and rSticky.winningSource == nil)

	-- 手动锁定偏好覆盖自动触发
	local rLocked = step("touch", "kbm", 100, 101, 0, 102, 103)
	check("arbiter: manual modePref lock overrides auto triggers", rLocked.nextMode == "touch" and rLocked.switched)

	-- KbmAssistState：蹲伏切换与 0.65s 长按 R 防误触
	local assist = new(arbiter.KbmAssistState)
	check("assist: crouchToggle toggles on press", assist:stepCrouch(true, true, false, true) == true)
	check("assist: crouchToggle holds after key release", assist:stepCrouch(false, false, false, true) == true)
	check("assist: crouchToggle auto-stands on jump", assist:stepCrouch(false, false, true, true) == false)

	local retrySum = false
	local midProgress = 0
	for i = 1, 20 do
		local res = assist:stepRetryHold(true, 0.02)
		if i == 15 then midProgress = res.progress end
		if res.triggered then retrySum = true end
	end
	check("assist: retry hold 0.40s shows progress without firing", (not retrySum) and midProgress > 0.2 and midProgress < 0.9)
	local fired = false
	for _ = 1, 20 do
		local res = assist:stepRetryHold(true, 0.02)
		if res.triggered then fired = true end
	end
	check("assist: retry hold >= 0.65s fires once", fired)
	local firedAgain = assist:stepRetryHold(true, 0.05)
	check("assist: retry hold does not refire while still held", not firedAgain.triggered and firedAgain.progress == 0)
end

-- ============================================================================
-- 3. KbmPoller 三模事件源（原生 onMouseMove 阈值、缩屏防误切、系统键过滤、真实点击/滚轮）
-- ============================================================================
do
	inputSeq.resetInputEventSeq()
	local root = Dora.Node()
	local kbm = new(KbmPoller)
	local gestureCount = 0
	kbm:attach(root, {
		onFirstUserGesture = function() gestureCount = gestureCount + 1 end,
		onToggleFullscreen = function() end,
		onKeyDownEvent = function() end,
	}, {
		latchTouchEvents = false,
		disableIme = false,
		mouseMoveSwitchPx = 20,
	})

	local vpLand = platform.computeStageViewport(1280, 720)
	local vpPort = platform.computeStageViewport(390, 844)

	-- 初始帧无任何键鼠触发
	local s0 = kbm:sample(vpLand, 1 / 60)
	check("kbm: idle frame has zero action/motion seq", s0.kbmActionSeq == 0 and s0.kbmMotionSeq == 0 and not s0.mouseMoved and not s0.mouseClicked)

	-- 首次 onMouseMove 建基线 + 5px 微抖不触发切模
	kbm:injectMouseEvent("move", 400, 300)
	kbm:injectMouseEvent("move", 405, 300)
	local sBump = kbm:sample(vpLand, 1 / 60)
	check("kbm: 5px desk bump does not trigger mouseIntentMoved", not sBump.mouseIntentMoved and not sBump.mouseMoved and sBump.kbmMotionSeq == 0)

	-- 累计超过 20px 触发 mouseIntentMoved + kbmMotionSeq
	kbm:injectMouseEvent("move", 425, 300)
	local sMove = kbm:sample(vpLand, 1 / 60)
	check("kbm: >=20px native mouse move triggers mouseIntentMoved & seq", sMove.mouseIntentMoved and sMove.mouseMoved and sMove.kbmMotionSeq > 0)
	check("kbm: mouseStageX/Y reflects native onMouseMove coordinates", math.abs(sMove.mouseStageX - 425) < 0.5 and math.abs(sMove.mouseStageY - 300) < 0.5)

	-- 窗口缩放到竖屏绝不误判为鼠标移动
	local sResize = kbm:sample(vpPort, 1 / 60)
	check("kbm: viewport resize/rotation never triggers false mouseMoved", not sResize.mouseMoved and not sResize.mouseIntentMoved and sResize.kbmMotionSeq == 0)

	-- 滚轮触发离散 kbmActionSeq
	kbm:injectMouseEvent("wheel", 0, 1)
	local sWheel = kbm:sample(vpLand, 1 / 60)
	check("kbm: mouse wheel triggers mouseWheelMoved & kbmActionSeq", sWheel.mouseWheelMoved and sWheel.mouseWheelY == 1 and sWheel.kbmActionSeq > 0)

	-- 真实鼠标左键/右键点击触发 kbmActionSeq（且同帧按下+抬起不丢击）
	kbm:injectMouseEvent("began", 500, 360, 1)
	kbm:injectMouseEvent("ended", 500, 360, 1)
	local sClick = kbm:sample(vpLand, 1 / 60)
	check("kbm: real fromMouse left click sets mouseLeftPressed & actionSeq", sClick.mouseLeftPressed and sClick.mouseClicked and sClick.kbmActionSeq > 0)
	local sClickNext = kbm:sample(vpLand, 1 / 60)
	check("kbm: deferred single-frame mouse release fires next frame", sClickNext.mouseLeftReleased and not sClickNext.mouseLeft)

	kbm:injectMouseEvent("began", 520, 360, 2)
	kbm:injectMouseEvent("ended", 520, 360, 2)
	local sRight = kbm:sample(vpLand, 1 / 60)
	check("kbm: real fromMouse right click sets mouseRightPressed & actionSeq", sRight.mouseRightPressed and sRight.mouseClicked and sRight.kbmActionSeq > 0)

	-- 系统键（AC Back / CapsLock / VolumeUp）被过滤，不触发切模也不触发首手势
	local prevGesture = gestureCount
	root:emit("KeyDown", "AC Back")
	root:emit("KeyDown", "CapsLock")
	root:emit("KeyDown", "VolumeUp")
	local sSys = kbm:sample(vpLand, 1 / 60)
	check("kbm: Android/OS system keys ignored for mode switch", not sSys.kbPressed and sSys.kbmActionSeq == 0 and gestureCount == prevGesture)

	-- 普通游戏键单帧快按触发 kbPressed + anyKb + kbmActionSeq
	root:emit("KeyDown", "W")
	root:emit("KeyUp", "W")
	local sKey = kbm:sample(vpLand, 1 / 60)
	check("kbm: single-frame game key tap sets kbPressed, anyKb & actionSeq", sKey.kbPressed and sKey.anyKb and sKey.kbmActionSeq > 0)

	root:cleanup()
end

-- ============================================================================
-- 4. GamepadRouter 防静态漂移抢占 + 主动推杆/按键序号
-- ============================================================================
do
	inputSeq.resetInputEventSeq()
	local root = Dora.Node()
	local gp = new(GamepadRouter)
	gp:attach(root)

	-- 轻微静态漂移（0.25，低于 0.35 切换阈值）不触发切换
	gp:setSimulatedState({ leftX = 0.25, leftY = 0 })
	local gDriftSmall = gp:consumeSnapshot()
	check("gamepad: minor stick drift (0.25) does not trigger switch", not gDriftSmall.hadGamepadInput and gDriftSmall.gamepadMotionSeq == 0 and gDriftSmall.gamepadActionSeq == 0)

	-- 主动推杆越过 0.35 触发切换
	gp:setSimulatedState({ leftX = 0.60, leftY = 0 })
	local gPush = gp:consumeSnapshot()
	check("gamepad: active stick push (0.60) triggers gamepadMotionSeq", gPush.hadGamepadInput and gPush.gamepadMotionSeq > 0 and gPush.moveX == 1)

	-- 下一帧维持在恒定 0.60（模拟重度卡死漂移）：不再重复抢切，但 moveX 正常维持
	local gSteady = gp:consumeSnapshot()
	check("gamepad: steady held/drifted stick does not re-hijack mode", not gSteady.hadGamepadInput and gSteady.gamepadMotionSeq == 0 and gSteady.hadGamepadHeld and gSteady.moveX == 1)

	-- 显著主动摆动（0.60 -> 0.85, |delta|=0.25 >= 0.12）重新触发切换
	gp:setSimulatedState({ leftX = 0.85, leftY = 0 })
	local gWiggle = gp:consumeSnapshot()
	check("gamepad: active stick delta (>=0.12) triggers gamepadMotionSeq", gWiggle.hadGamepadInput and gWiggle.gamepadMotionSeq > 0)

	-- 按键边沿触发离散 gamepadActionSeq；按住不松不再重复触发
	gp:setSimulatedState({ leftX = 0.85, a = true })
	local gBtnDown = gp:consumeSnapshot()
	check("gamepad: button press edge triggers gamepadActionSeq", gBtnDown.hadGamepadInput and gBtnDown.gamepadActionSeq > 0)
	local gBtnHold = gp:consumeSnapshot()
	check("gamepad: sustained held button does not spam actionSeq", not gBtnHold.hadGamepadInput and gBtnHold.gamepadActionSeq == 0 and gBtnHold.hadGamepadHeld)

	-- 扳机越过按压阈值触发离散 gamepadActionSeq
	gp:setSimulatedState({ rt = 0.6 })
	local gRt = gp:consumeSnapshot()
	check("gamepad: trigger press edge triggers gamepadActionSeq", gRt.hadGamepadInput and gRt.gamepadActionSeq > 0)

	gp:setSimulatedState(nil)
	root:cleanup()
end

-- ============================================================================
-- 5. target.ts Android/iOS 横竖屏统一默认映射
-- ============================================================================
do
	check("target: Android landscape 16:9 -> android", targetMod.resolveDefaultTargetForPlatform("Android", 1280, 720) == "android")
	check("target: Android 3:2 handheld -> android", targetMod.resolveDefaultTargetForPlatform("Android", 1620, 1080) == "android")
	check("target: Android portrait -> android", targetMod.resolveDefaultTargetForPlatform("Android", 390, 844) == "android")
	check("target: iOS landscape -> android", targetMod.resolveDefaultTargetForPlatform("iOS", 1194, 834) == "android")
	check("target: Web -> web", targetMod.resolveDefaultTargetForPlatform("Web", 1280, 720) == "web")
	check("target: Windows -> windows", targetMod.resolveDefaultTargetForPlatform("Windows", 1280, 720) == "windows")
end

-- ============================================================================
-- 6. Web & Android 双端完整三模热切端到端回归（6 向切换 + 1A 竖屏隐藏 + 2A 战斗首触防误射 + 同帧零闪烁）
-- ============================================================================
do
	local testStorage <close> = require("tools.test-storage")("tri-mode-e2e")
	local Input = require("Script.watch.input").Input
	local Frontend = require("Script.watch.fe.frontend").WatchFrontend
	local rooms = require("Script.watch.rooms")
	local playMod = require("Script.watch.play")

	for _, targetId in ipairs({ "web", "android" }) do
		package.loaded["watch.target"] = targetId
		targetMod.resetActiveTarget()
		inputSeq.resetInputEventSeq()

		local root = Dora.Node()
		local fe = new(Frontend, root)
		local inp = new(Input)
		inp:attach(root, {
			onFirstUserGesture = function() end,
			onToggleFullscreen = function() end,
			onKeyDownEvent = function() end,
		})
		inp:setModePref("auto")

		local router = inp:getTouchRouter()
		local ctrl = inp:getTouchControls()
		local vpLand = platform.computeStageViewport(1280, 720)
		local vpPort = platform.computeStageViewport(390, 844)
		local p = new(playMod.Play, rooms.STREET_ROOM)

		local function syncFrame(vp, screen, playObj)
			inp:setStageViewport(vp)
			fe:setStagePlacement(vp)
			inp:syncFrame({
				viewport = vp,
				mode = 1,
				screen = screen,
				play = playObj,
				run = nil,
				cam = screen == "play" and fe.cam or nil,
				input = inp,
				assistHintsEnabled = false,
				isMuted = false,
				isFullscreen = false,
				storyTalentBoxes = {},
				dt = 1 / 60,
			})
		end

		-- 6.1 菜单中 gamepad -> touch 单次触屏一步完成“切模 + 触发 UI 点击”
		fe.screen = "title"
		inp:setInputMode("gamepad")
		syncFrame(vpLand, "title", nil)
		inp:injectTouch("began", 1, 640, 360, false)
		inp:update(1 / 60)
		check(targetId .. ": menu tap switches gamepad -> touch & emits uiPressed",
			inp:isTouchMode() and inp.uiPressed and ctrl:getLayoutSummary(router).overlayActive)
		inp:injectTouch("ended", 1, 640, 360, false)
		inp:update(1 / 60)
		inp:consumeEdges()

		-- 6.2 touch -> kbm：滚轮触发 & 同帧立刻隐藏虚拟触控层（无 1 帧闪烁）
		inp:injectMouseEvent("wheel", 0, -1)
		inp:update(1 / 60)
		check(targetId .. ": mouse wheel switches touch -> kbm & hides overlay same frame",
			inp:isKbmMode() and (not inp:shouldShowTouchControls()) and (not ctrl:getLayoutSummary(router).overlayActive))

		-- 6.3 kbm -> gamepad：主动推杆触发；随后 0.25 微漂移与 5px 桌震均不抢切
		inp:setGamepadSim({ leftX = 0.65 })
		inp:update(1 / 60)
		check(targetId .. ": stick push switches kbm -> gamepad", inp:isGamepadMode())
		inp:setGamepadSim({ leftX = 0.25 })
		inp:injectMouseEvent("move", 300, 300)
		inp:injectMouseEvent("move", 305, 300)
		inp:update(1 / 60)
		check(targetId .. ": 5px mouse bump keeps gamepad mode", inp:isGamepadMode())

		-- 6.4 gamepad -> kbm：原生 onMouseMove 累计 >= 20px 触发（即使摇杆恒定 0.25 漂移）
		inp:injectMouseEvent("move", 328, 300)
		inp:update(1 / 60)
		check(targetId .. ": >=20px mouse move switches gamepad -> kbm over stick drift", inp:isKbmMode())
		inp:setGamepadSim(nil)

		-- 6.5 战斗态 2A：kbm 隐藏态下首次触屏仅唤醒 touch 并同帧弹出控件，绝不误射走火
		fe.screen = "play"
		fe:bindPlay(p, vpLand.stageW, vpLand.stageH)
		syncFrame(vpLand, "play", p)
		check(targetId .. ": combat starts in kbm with touch overlay hidden",
			inp:isKbmMode() and not ctrl:getLayoutSummary(router).overlayActive)

		inp:injectTouch("began", 2, 860, 260, false)
		inp:injectTouch("ended", 2, 860, 260, false)
		inp:update(1 / 60)
		check(targetId .. ": 1st combat touch wakes touch mode same-frame without misfire",
			inp:isTouchMode() and inp:shouldShowTouchControls() and ctrl:getLayoutSummary(router).overlayActive and (not inp.fire.pressed))
		inp:consumeEdges()

		-- 第二次触屏正常瞄射松手击发
		syncFrame(vpLand, "play", p)
		inp:injectTouch("began", 3, 860, 260, false)
		inp:injectTouch("ended", 3, 860, 260, false)
		inp:update(1 / 60)
		check(targetId .. ": 2nd combat touch fires cleanly once overlay active",
			inp:isTouchMode() and inp.fire.pressed)
		inp:consumeEdges()

		-- 6.6 鼠标点击虚拟触控区（摇杆/按钮位置）绝不被识别成触屏，立刻切回 kbm 并隐藏虚拟控件
		syncFrame(vpLand, "play", p)
		inp:injectMouseEvent("began", 130, 130, 1)
		inp:injectMouseEvent("ended", 130, 130, 1)
		inp:update(1 / 60)
		check(targetId .. ": mouse click over virtual stick switches touch -> kbm (never touch)",
			inp:isKbmMode() and (not inp:shouldShowTouchControls()) and (not ctrl:getLayoutSummary(router).overlayActive))
		inp:consumeEdges()

		-- 6.7 竖屏 1A：键鼠/手柄模式下隐藏虚拟摇杆与按钮并安全渲染净墨底；轻触屏幕同帧唤出竖屏掌机台
		syncFrame(vpPort, "play", p)
		inp:renderOverlay()
		local sumPortKbm = ctrl:getLayoutSummary(router)
		check(targetId .. ": portrait kbm hides virtual touch buttons",
			sumPortKbm.isPortrait and (not sumPortKbm.overlayActive) and #sumPortKbm.buttonIds == 0)

		inp:setGamepadSim({ a = true })
		inp:update(1 / 60)
		inp:renderOverlay()
		local sumPortGp = ctrl:getLayoutSummary(router)
		check(targetId .. ": portrait gamepad hides virtual touch buttons",
			inp:isGamepadMode() and (not sumPortGp.overlayActive) and #sumPortGp.buttonIds == 0)
		inp:setGamepadSim(nil)

		-- 竖屏下轻触屏幕：同帧唤出完整竖屏掌机台且防误射
		inp:injectTouch("began", 4, 200, 160, false)
		inp:injectTouch("ended", 4, 200, 160, false)
		inp:update(1 / 60)
		inp:renderOverlay()
		local sumPortTouch = ctrl:getLayoutSummary(router)
		check(targetId .. ": portrait tap wakes touch deck same-frame with buttons & no misfire",
			inp:isTouchMode() and sumPortTouch.overlayActive and #sumPortTouch.buttonIds > 0 and (not inp.fire.pressed))

		-- 竖屏触屏态点击下屏鼠标左键：立刻切回 kbm 并收起竖屏虚拟按键
		inp:injectMouseEvent("began", 180, 160, 1)
		inp:injectMouseEvent("ended", 180, 160, 1)
		inp:update(1 / 60)
		inp:renderOverlay()
		local sumPortBackKbm = ctrl:getLayoutSummary(router)
		check(targetId .. ": portrait mouse click switches back to kbm & hides deck same-frame",
			inp:isKbmMode() and (not sumPortBackKbm.overlayActive) and #sumPortBackKbm.buttonIds == 0)

		-- 6.8 横竖屏尺寸变化绝不把触屏模式误踢回键鼠
		inp:setInputMode("touch")
		syncFrame(vpLand, "play", p)
		inp:update(1 / 60)
		syncFrame(vpPort, "play", p)
		inp:update(1 / 60)
		check(targetId .. ": viewport resize/rotation never kicks touch mode back to kbm", inp:isTouchMode())

		root:cleanup()
	end

	-- ========================================================================
	-- 7. Web & Android 双端操作模式锁定、局内零泄漏、防死锁逃生与持久化回归
	-- ========================================================================
	local controlsCfg = require("Script.watch.controls_config")
	for _, targetId in ipairs({ "web", "android" }) do
		package.loaded["watch.target"] = targetId
		targetMod.resetActiveTarget()
		inputSeq.resetInputEventSeq()

		local lockFile = Path(Content.writablePath, "verify-lock-" .. targetId .. ".txt")
		Content:remove(lockFile)
		controlsCfg.setControlSettingsFile(lockFile)

		local root = Dora.Node()
		local fe = new(Frontend, root)
		local inp = new(Input)
		inp:attach(root, {
			onFirstUserGesture = function() end,
			onToggleFullscreen = function() end,
			onKeyDownEvent = function() end,
		})
		inp:setModePref("auto")

		local router = inp:getTouchRouter()
		local ctrl = inp:getTouchControls()
		local vpLand = platform.computeStageViewport(1280, 720)
		local vpPort = platform.computeStageViewport(390, 844)
		local p = new(playMod.Play, rooms.STREET_ROOM)
		fe:bindPlay(p, vpLand.stageW, vpLand.stageH)

		local function syncLockFrame(vp, screen, playObj, opts)
			opts = opts or {}
			inp:setStageViewport(vp)
			fe:setStagePlacement(vp)
			local isPlay = screen == "play" and playObj ~= nil
			local touchVis = inp:shouldShowTouchControls() and (not vp.isPortrait)
			local hudPause = (isPlay and not playObj.paused) and fe:getHudPauseRect(vp.stageW, vp.stageH, touchVis) or nil
			inp:syncFrame({
				viewport = vp,
				mode = 1,
				screen = screen,
				play = playObj,
				run = nil,
				cam = isPlay and fe.cam or nil,
				input = inp,
				assistHintsEnabled = false,
				isMuted = false,
				isFullscreen = false,
				storyTalentBoxes = opts.storyTalentBoxes or {},
				settingsOpen = opts.settingsOpen == true,
				hudPauseBox = hudPause,
				dt = 1 / 60,
			})
			return hudPause
		end

		-- 7.1 一键锁定当前模式不途经其他模式
		inp:setInputMode("touch")
		check(targetId .. ": toggleModeLock locks active touch directly",
			inp:toggleModeLock() == true and inp:isModeLocked() and inp.settings.modePref == "touch" and inp:isTouchMode())
		check(targetId .. ": toggleModeLock unlocks back to auto preserving touch",
			inp:toggleModeLock() == false and (not inp:isModeLocked()) and inp.settings.modePref == "auto" and inp:isTouchMode())

		-- 7.2 锁定触屏：键鼠按键/移动/点击/滚轮与手柄推杆/按键均绝不切模，且局内零泄漏
		inp:setModePref("touch")
		fe.screen = "play"
		p.paused = false
		syncLockFrame(vpLand, "play", p)
		root:emit("KeyDown", "W")
		root:emit("KeyDown", "E")
		inp:injectMouseEvent("move", 300, 300)
		inp:injectMouseEvent("move", 360, 300)
		inp:injectMouseEvent("began", 500, 300, 1)
		inp:injectMouseEvent("ended", 500, 300, 1)
		inp:injectMouseEvent("wheel", 0, 1)
		inp:setGamepadSim({ leftX = 0.85, a = true, x = true })
		inp:update(1 / 60)
		check(targetId .. ": locked touch ignores kbm/gamepad auto-switch & gameplay uiPressed",
			inp:isTouchMode() and inp:shouldShowTouchControls()
			and inp.moveX == 0 and (not inp.fire.pressed) and (not inp.jump.pressed)
			and (not inp.interact.pressed) and (not inp.uiPressed))
		root:emit("KeyUp", "W")
		root:emit("KeyUp", "E")
		inp:setGamepadSim(nil)
		inp:consumeEdges()
		inp:update(1 / 60)

		-- 7.3 锁定触屏局内：鼠标点击右上角触控「暂歇」钮可应急呼出暂歇（绝不切模）
		syncLockFrame(vpLand, "play", p)
		local tCtx = ctrl:syncContext({
			viewport = vpLand,
			mode = 1,
			screen = "play",
			play = p,
			run = nil,
			cam = fe.cam,
			router = router,
			overlayActive = true,
			activeInputMode = "touch",
			modeLocked = true,
			inMenuScreen = false,
			allowAutoGameplayTouch = true,
			allowMouseOnOverlay = false,
			showWebTopPills = targetId == "web",
			canToggleFullscreen = targetId == "web",
			assistHintsEnabled = false,
			isMuted = false,
			isFullscreen = false,
			storyTalentBoxes = {},
			dt = 1 / 60,
		})
		local pauseBtn = nil
		for _, b in ipairs(tCtx.buttons) do
			if b.id == "pause" then pauseBtn = b break end
		end
		assert(pauseBtn ~= nil, "expected landscape touch pause button")
		inp:injectMouseEvent("began", pauseBtn.x * vpLand.uiScale, pauseBtn.y * vpLand.uiScale, 1)
		inp:injectMouseEvent("ended", pauseBtn.x * vpLand.uiScale, pauseBtn.y * vpLand.uiScale, 1)
		inp:update(1 / 60)
		check(targetId .. ": locked touch allows mouse click on pause pill as emergency pause",
			inp:isTouchMode() and inp.pause.pressed)
		inp:consumeEdges()
		inp:update(1 / 60)

		-- 7.4 锁定键鼠：局内手指触屏（含本领卡 rectZones）绝不切模、绝不触发 uiPressed/touchZoneTap/震动
		inp:setModePref("kbm")
		local vibCount = 0
		local origVib = router.vibrate
		router.vibrate = function(self, sec)
			vibCount = vibCount + 1
			return origVib(self, sec)
		end
		local talentBox = Dora.Rect(400, 500, 200, 44)
		local pauseBoxKbm = syncLockFrame(vpLand, "play", p, { storyTalentBoxes = { talentBox } })
		inp:injectTouch("began", 21, 500, 520, false)
		inp:injectTouch("ended", 21, 500, 520, false)
		inp:setGamepadSim({ leftX = 0.85, a = true })
		inp:update(1 / 60)
		check(targetId .. ": locked kbm blocks gameplay touch zone, vibration & gamepad switch",
			inp:isKbmMode() and (not inp:shouldShowTouchControls())
			and inp.touchZoneTap == "" and (not inp.uiPressed) and (not inp.jump.pressed) and vibCount == 0)
		inp:setGamepadSim(nil)
		inp:consumeEdges()

		-- 7.5 锁定键鼠局内轻触右上角暂歇徽章可应急呼出暂停（不切模、不开火）
		assert(pauseBoxKbm ~= nil and pauseBoxKbm.width > 0)
		local px = vpLand.stageX + (pauseBoxKbm.x + pauseBoxKbm.width * 0.5) * vpLand.uiScale
		local py = vpLand.stageY + (pauseBoxKbm.y + pauseBoxKbm.height * 0.5) * vpLand.uiScale
		inp:injectTouch("began", 22, px, py, false)
		inp:injectTouch("ended", 22, px, py, false)
		inp:update(1 / 60)
		check(targetId .. ": locked kbm allows corner badge tap for emergency pause without switching",
			inp:isKbmMode() and inp.pause.pressed and (not inp.fire.pressed))
		inp:consumeEdges()
		router.vibrate = origVib

		-- 7.6 P0 防变砖：锁定键鼠时在设置/菜单页仍可用手指点击逃生解锁，且绝不自动切回 touch
		fe.screen = "settings"
		syncLockFrame(vpLand, "settings", nil, { settingsOpen = true })
		inp:injectTouch("began", 23, 640, 360, false)
		inp:update(1 / 60)
		check(targetId .. ": locked kbm allows touch UI pointer escape in settings without switching mode",
			inp:isKbmMode() and inp.uiPressed and inp.uiInside)
		inp:injectTouch("ended", 23, 640, 360, false)
		inp:update(1 / 60)
		inp:consumeEdges()

		-- 7.7 设置页防摇杆漂移逃生：锁定键鼠在设置页忽略模拟摇杆强漂移，但允许十字键离散导航
		inp:setGamepadSim({ leftY = 0.92 })
		inp:update(1 / 60)
		check(targetId .. ": locked kbm ignores drifting gamepad stick in settings",
			inp:isKbmMode() and (not inp.navDown))
		inp:setGamepadSim({ leftY = 0.92, down = true })
		inp:update(1 / 60)
		check(targetId .. ": locked kbm allows gamepad D-pad escape in settings without switching",
			inp:isKbmMode() and inp.navDown)
		inp:setGamepadSim(nil)
		inp:update(1 / 60)

		-- 7.8 锁定手柄：局内禁止鼠标与触屏泄漏 uiPressed，但鼠标点击右上角暂歇徽章可应急暂停
		inp:setModePref("gamepad")
		fe.screen = "play"
		p.paused = false
		local pauseBoxGp = syncLockFrame(vpLand, "play", p)
		inp:injectMouseEvent("began", 500, 300, 1)
		inp:injectMouseEvent("ended", 500, 300, 1)
		inp:injectTouch("began", 24, 500, 300, false)
		inp:injectTouch("ended", 24, 500, 300, false)
		inp:update(1 / 60)
		check(targetId .. ": locked gamepad blocks gameplay mouse/touch uiPressed & auto-switch",
			inp:isGamepadMode() and (not inp.uiPressed) and (not inp.fire.pressed))
		inp:consumeEdges()
		inp:update(1 / 60)

		assert(pauseBoxGp ~= nil and pauseBoxGp.width > 0)
		local gpx = vpLand.stageX + (pauseBoxGp.x + pauseBoxGp.width * 0.5) * vpLand.uiScale
		local gpy = vpLand.stageY + (pauseBoxGp.y + pauseBoxGp.height * 0.5) * vpLand.uiScale
		inp:injectMouseEvent("began", gpx, gpy, 1)
		inp:injectMouseEvent("ended", gpx, gpy, 1)
		inp:update(1 / 60)
		check(targetId .. ": locked gamepad allows mouse click on pause badge for emergency pause",
			inp:isGamepadMode() and inp.pause.pressed)
		inp:consumeEdges()

		-- 7.9 竖屏锁定渲染无异常 & 持久化重启恢复锁定态
		syncLockFrame(vpPort, "play", p)
		inp:renderOverlay()
		check(targetId .. ": portrait locked gamepad renders cleanly with hidden deck",
			not ctrl:getLayoutSummary(router).overlayActive)

		inp:setModePref("touch")
		local inpReload = new(Input)
		check(targetId .. ": locked modePref persists across Input reload",
			inpReload:isModeLocked() and inpReload.settings.modePref == "touch" and inpReload:isTouchMode())

		controlsCfg.setControlSettingsFile("")
		Content:remove(lockFile)
		root:cleanup()
	end

	package.loaded["watch.target"] = nil
	targetMod.resetActiveTarget()
end

print(string.format("SUMMARY verify-tri-mode-foundation: pass=%d fail=%d", pass, fail))
assert(fail == 0, string.format("verify-tri-mode-foundation failed (%d checks)", fail))
