-- 安卓掌机、手柄与 KTR 赛道全链路验收脚本（target = "handheld"，仅触屏 + 手柄，锁定横屏）：
-- 1. 手柄核心映射、死区、扳机滞回、Back+Start 避让 Dora Go 退出热键与 Back 长按重试；
-- 2. 菜单 / 执器要诀双页签（手柄/触屏）切换 / 暂停「操控设置」原地二级页（含 Xbox/Nintendo A/B 互换）；
-- 3. 周戍 2.5D 枪战（右摇杆瞄准 + 共享敌兵/盾顶磁吸 + RT/X 开火 + LT/LB 掩体 + L3 穿梭器）；
-- 4. 小满 2D 潜行（左摇杆轻推慢走且不误蹲 + B 蹲伏切换 + 投瓶右摇杆调落点 + B 取消投掷）；
-- 5. 3×3 慢时连线换弹盘（手柄左摇杆斜向直连 0->4->8 + 手柄模式下混用触屏一笔划连 0->4->8）；
-- 6. 安全工台手柄切卡/制作/离开 & 男主线三选一本领卡手柄/混用触屏选择；
-- 7. KTR1/R2（3:2 1620×1080）与 KTR2（4:3 1280×960）多比例视口、镜头横向补偿与渲染稳态。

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

local testStorage <close> = require("tools.test-storage")("handheld")
package.loaded["watch.target"] = "handheld"
local targetMod = require("Script.watch.target")
targetMod.resetActiveTarget()

local new = require("lualib_bundle").__TS__New
local rooms = require("Script.watch.rooms")
local playMod = require("Script.watch.play")
local platform = require("Script.watch.platform")
local Input = require("Script.watch.input").Input
local Frontend = require("Script.watch.fe.frontend").WatchFrontend
local runMod = require("Script.watch.run")
local saveMod = require("Script.watch.save")

local pass = 0
local function check(tag, cond)
	assert(cond, "FAIL handheld: " .. tag)
	pass = pass + 1
	print("PASS handheld: " .. tag)
end

local function makeCtx(overrides)
	local ctx = {
		stageW = 1280,
		stageH = 720,
		uiScale = 1,
		modal = false,
		gameplayActive = true,
		reloadActive = false,
		craftActive = false,
		talentOfferCount = 0,
		childMode = false,
		allowDepth = true,
		canShoot = true,
		canBottleAim = false,
		playerRolling = false,
		inLowArch = false,
		inTowerEnd = false,
		playerFacing = 1,
		playerScreenX = 420,
		playerScreenY = 260,
		enemyTargets = {},
	}
	if overrides ~= nil then
		for k, v in pairs(overrides) do
			ctx[k] = v
		end
	end
	return ctx
end

local root = Dora.Node()
local input = new(Input)
input:attach(root, {})
input:setModePref("auto")
input.settings.gamepadLayout = "xbox"
input.settings.aimAssist = true
input.settings.crouchToggle = false
local gp = input:getGamepadRouter()
local router = input:getTouchRouter()
local ctrl = input:getTouchControls()
check("handheld target attaches GamepadRouter + TouchRouter + 36-Label TouchControls",
	gp ~= nil and router ~= nil and ctrl ~= nil and ctrl:getAllocatedLabelCount() == 36)
check("handheld modePref cycles auto -> gamepad -> touch -> auto (no kbm)",
	input:cycleModePref(1) == "gamepad"
	and input:cycleModePref(1) == "touch"
	and input:cycleModePref(1) == "auto")

-- 1. Back + Start 组合键隔离 & Back 长按 1.2s 重试（移动取消）& Start 暂停
gp:setFrameContext(makeCtx({}), 1 / 60)
gp:setSimulatedState({ back = true, start = true })
input:update()
check("Back+Start chord suppresses pause and retry", not input.pause.pressed and not input.retry.pressed)
check("input switches to gamepad mode on controller input", input:isGamepadMode())
input:consumeEdges()

gp:setSimulatedState({})
input:update()
input:consumeEdges()

gp:setSimulatedState({ start = true })
input:update()
check("single Start triggers pause", input.pause.pressed)
input:consumeEdges()

gp:setSimulatedState({})
input:update()
input:consumeEdges()

local shortRetry = false
for _ = 1, 12 do
	gp:setFrameContext(makeCtx({}), 1 / 60)
	gp:setSimulatedState({ back = true })
	input:update()
	if input.retry.pressed then shortRetry = true end
	input:consumeEdges()
end
check("short Back press (<1.2s) does not trigger retry", not shortRetry and input.retryHoldProgress > 0.08)

-- 先松开 BACK 清零长按进度，再验证「按住 BACK 同时推摇杆」不会触发重试
gp:setSimulatedState({})
input:update()
input:consumeEdges()

local longRetryCount = 0
for i = 1, 80 do
	gp:setFrameContext(makeCtx({}), 1 / 60)
	-- 持续推左摇杆：长按期间移动必须取消重试，避免掌机误触重开整轮护送
	gp:setSimulatedState({ back = true, leftX = i >= 2 and 0.6 or 0 })
	input:update()
	if input.retry.pressed then longRetryCount = longRetryCount + 1 end
	input:consumeEdges()
end
check("holding Back 1.2s while moving does not trigger retry", longRetryCount == 0)

gp:setSimulatedState({})
input:update()
input:consumeEdges()

longRetryCount = 0
for _ = 1, 80 do
	gp:setFrameContext(makeCtx({}), 1 / 60)
	gp:setSimulatedState({ back = true })
	input:update()
	if input.retry.pressed then longRetryCount = longRetryCount + 1 end
	input:consumeEdges()
end
check("holding Back >= 1.2s stationary fires retry exactly once", longRetryCount == 1)

gp:setSimulatedState({})
input:update()
input:consumeEdges()

-- 2. 周戍 2.5D：斜向方映射 + 右摇杆磁吸瞄准 + 扳机滞回 + L3 穿梭器
gp:setFrameContext(makeCtx({
	enemyTargets = {
		{ sx = 760, sy = 310, shield = false },
	},
}), 1 / 60)
gp:setSimulatedState({
	leftX = 0.72,
	leftY = -0.72,
	rightX = 0.96,
	rightY = -0.10,
	rt = 0.65,
	lt = 0.50,
	a = true,
	y = true,
	ls = true,
})
input:update()
check("soldier diagonal stick produces strong moveX & moveY", input.moveX > 0.85 and input.moveY < -0.85)
check("soldier RT fires and LT covers", input.fire.pressed and input.cover.held)
check("soldier A rolls/jumps and Y interacts", input.jump.pressed and input.interact.pressed)
check("soldier L3 toggles artifact weapon", input.artifactTogglePressed)
check("soldier aim assist snaps to enemy target", math.abs(input.mx - 760) < 2 and math.abs(input.my - 310) < 2)
input:consumeEdges()

gp:setSimulatedState({ rt = 0.25 })
input:update()
check("RT hysteresis keeps fire held at 0.25", input.fire.held and not input.fire.pressed)
gp:setSimulatedState({ rt = 0.10 })
input:update()
check("RT releases cleanly below 0.20", not input.fire.held and input.fire.released)
input:consumeEdges()

-- 回中时保留刚选的准星，角色随后转身才切换默认射向。
for _, facing in ipairs({1, -1}) do
    gp:setFrameContext(makeCtx({playerFacing = facing}), 1 / 60)
    gp:setSimulatedState({rightX = -facing * 0.8, rightY = -0.6})
    input:update()
    local aimX, aimY = input.mx, input.my
    gp:setSimulatedState({})
    input:update()
    check("releasing reverse aim keeps the selected angle for facing " .. facing,
        math.abs(input.mx - aimX) < 0.01 and math.abs(input.my - aimY) < 0.01)
    gp:setFrameContext(makeCtx({playerFacing = -facing}), 1 / 60)
    input:update()
    check("turning with the right stick centered aims forward for facing " .. -facing,
        (input.mx - 420) * -facing > 0 and math.abs(input.my - 260) < 0.01)
end

-- 3. 小满 2D：内圈轻推慢走且微倾不误蹲 + 投瓶右摇杆瞄准 + B 取消投掷
gp:setFrameContext(makeCtx({
	childMode = true,
	allowDepth = false,
	canShoot = false,
	canBottleAim = true,
	playerScreenX = 400,
	playerScreenY = 220,
}), 1 / 60)
gp:setSimulatedState({ leftX = 0.40, leftY = 0.28 })
input:update()
check("child gentle stick activates slow walk without accidental down-crouch", input.moveX == 1 and input.cover.held and input.moveY == 0)
input:consumeEdges()

gp:setSimulatedState({ leftX = 0.05, leftY = 0.85 })
input:update()
check("child deliberate down stick triggers crouch moveY=1", input.moveY == 1)
input:consumeEdges()

gp:setSimulatedState({ rt = 0.80 })
input:update()
check("child RT starts bottle aim", input.aim.held and input.aim.pressed)
local startAimX = input.mx
input:consumeEdges()

for _ = 1, 10 do
	gp:setFrameContext(makeCtx({
		childMode = true,
		allowDepth = false,
		canShoot = false,
		canBottleAim = true,
		playerScreenX = 400,
		playerScreenY = 220,
	}), 1 / 60)
	gp:setSimulatedState({ rt = 0.80, rightX = 1.0 })
	input:update()
	input:consumeEdges()
end
check("right stick shifts bottle landing X forward", input.mx > startAimX + 40)

gp:setSimulatedState({ rt = 0.80, b = true })
input:update()
check("pressing B during bottle aim cancels safely without aim.released", input.bottleCanceled and not input.aim.held and not input.aim.released)
input:consumeEdges()

gp:setSimulatedState({})
input:update()
check("releasing RT after cancel does not fire stray bottle throw", not input.aim.released)
input:consumeEdges()

-- 4. 菜单导航 + Xbox/Nintendo A/B 互换 + 执器要诀双页切换（手柄/触屏）
local fe = new(Frontend, root)
local vp32 = platform.computeStageViewport(1620, 1080)
local vp43 = platform.computeStageViewport(1280, 960)
check("handheld default standard16x9 centers 16:9 stage on 3:2 and 4:3",
	math.abs(vp32.stageW / vp32.stageH - 16 / 9) < 0.01 and vp32.stageY > 0
	and math.abs(vp43.stageW / vp43.stageH - 16 / 9) < 0.01 and vp43.stageY > 0)
input:setStageViewport(vp32)
fe:setStagePlacement(vp32)
fe.screen = "title"
fe.menus.selected = 0

gp:setFrameContext(makeCtx({ stageW = vp32.stageW, stageH = vp32.stageH, uiScale = vp32.uiScale, modal = true, gameplayActive = false }), 1 / 60)
for _ = 1, 2 do
	gp:setSimulatedState({ down = true })
	input:update()
	fe:renderMenu(1 / 60, input, vp32.stageW, vp32.stageH)
	gp:setSimulatedState({})
	input:update()
	fe:renderMenu(1 / 60, input, vp32.stageW, vp32.stageH)
end
check("gamepad down navigates title menu to controls (index 2)", fe.menus.selected == 2)

gp:setSimulatedState({ a = true })
input:update()
local actOpenCtrl = fe:renderMenu(1 / 60, input, vp32.stageW, vp32.stageH)
check("Xbox A confirms title selection to openControls", actOpenCtrl.type == "openControls")
gp:setSimulatedState({})
input:update()

fe.screen = "controls"
fe.menus:resetInput()
fe:renderMenu(1 / 60, input, vp32.stageW, vp32.stageH)
check("controls screen auto-selects gamepad tab in gamepad mode", fe.menus.controlsTab == "gamepad")

gp:setSimulatedState({ rb = true })
input:update()
fe:renderMenu(1 / 60, input, vp32.stageW, vp32.stageH)
check("RB switches controls tab from gamepad to touch", fe.menus.controlsTab == "touch")

gp:setSimulatedState({})
input:update()
fe:renderMenu(1 / 60, input, vp32.stageW, vp32.stageH)

gp:setSimulatedState({ rb = true })
input:update()
fe:renderMenu(1 / 60, input, vp32.stageW, vp32.stageH)
check("RB wraps back to gamepad (no kbm tab on handheld)", fe.menus.controlsTab == "gamepad")

gp:setSimulatedState({ b = true })
input:update()
local actCtrlBack = fe:renderMenu(1 / 60, input, vp32.stageW, vp32.stageH)
check("Xbox B leaves controls screen back to title", actCtrlBack.type == "backTitle")

gp:toggleLayout()
check("gamepad layout toggles to nintendo", gp.settings.gamepadLayout == "nintendo")
input:setStageViewport(vp43)
fe:setStagePlacement(vp43)
fe.screen = "chapters"
fe.menus:openChapters()
gp:setSimulatedState({})
input:update()
fe:renderMenu(1 / 60, input, vp43.stageW, vp43.stageH)

gp:setSimulatedState({ b = true })
input:update()
local actNinConfirm = fe:renderMenu(1 / 60, input, vp43.stageW, vp43.stageH)
check("Nintendo B confirms chapter jump", actNinConfirm.type == "jump")

gp:setSimulatedState({ a = true })
input:update()
local actNinBack = fe:renderMenu(1 / 60, input, vp43.stageW, vp43.stageH)
check("Nintendo A backs out of chapters", actNinBack.type == "backTitle")
gp:toggleLayout()

-- 5. 3×3 慢时连线换弹盘：手柄左摇杆斜向直连 0 -> 4 -> 8 & 手柄模式下混用触屏一笔划连 0 -> 4 -> 8
local esc1Room = nil
for _, r in ipairs(rooms.ROOMS) do
	if r.key == "escort1" then esc1Room = r end
end
assert(esc1Room ~= nil, "missing escort1 room")

local storyRun = runMod.createRun(20261127, "official", saveMod.emptySave())
storyRun.story.route = "soldier"
local pReload = new(playMod.Play, esc1Room, nil, storyRun)
input:setStageViewport(vp32)
fe:setStagePlacement(vp32)
fe:bindPlay(pReload, vp32.stageW, vp32.stageH)
fe.screen = "play"
pReload:beginReload()
check("reload session opens on escort1", pReload.reloadOpen == true)

gp:setFrameContext(makeCtx({ modal = true, reloadActive = true, stageW = vp32.stageW, stageH = vp32.stageH, uiScale = vp32.uiScale }), 1 / 60)
gp:setSimulatedState({ leftX = 0.85, leftY = -0.85 })
input:update()
fe:renderPlay(1 / 60, pReload, input, vp32.stageW, vp32.stageH)
check("gamepad diagonal stick auto-commits 0 -> 4", #pReload.reloadPath == 2 and pReload.reloadPath[2] == 4)

gp:setSimulatedState({})
input:update()
fe:renderPlay(1 / 60, pReload, input, vp32.stageW, vp32.stageH)

gp:setSimulatedState({ leftX = 0.85, leftY = -0.85 })
input:update()
fe:renderPlay(1 / 60, pReload, input, vp32.stageW, vp32.stageH)
check("gamepad second diagonal push 4 -> 8 solves reload with echo", (not pReload.reloadOpen) and pReload.reloadPendingEffect == "echo")

-- 5b) 手柄模式下直接混用触屏一笔划连 0 -> 4 -> 8（不强弹虚拟摇杆！）
gp:setSimulatedState({})
pReload.reloadPendingEffect = ""
pReload:beginReload()
check("second reload opens for hybrid touch drag test", pReload.reloadOpen == true)
ctrl:syncContext({
	viewport = vp32, mode = 1, screen = "play", play = pReload, run = storyRun, cam = fe.cam,
	router = router, overlayActive = false, allowAutoGameplayTouch = true, allowMouseOnOverlay = false,
	showWebTopPills = false, canToggleFullscreen = false, assistHintsEnabled = false, isMuted = false,
	isFullscreen = false, storyTalentBoxes = {}, dt = 1 / 60,
})
input:update()
fe:renderPlay(1 / 60, pReload, input, vp32.stageW, vp32.stageH)

local rw = fe:getPlugin("fe-02-reload-wheel")
local n0 = rw:getNodeUiPos(0)
local n4 = rw:getNodeUiPos(4)
local n8 = rw:getNodeUiPos(8)
local sc32 = vp32.uiScale
router:injectTouch("began", 1, vp32.stageX + n0.x * sc32, vp32.stageY + n0.y * sc32, false)
input:update()
fe:renderPlay(1 / 60, pReload, input, vp32.stageW, vp32.stageH)
check("hybrid touch on reload wheel keeps gamepad mode without popping virtual HUD", input:isGamepadMode() and not input:shouldShowTouchControls())

router:injectTouch("moved", 1, vp32.stageX + n4.x * sc32, vp32.stageY + n4.y * sc32, false)
input:update()
fe:renderPlay(1 / 60, pReload, input, vp32.stageW, vp32.stageH)
check("hybrid touch drag connects center bell node 4", #pReload.reloadPath == 2 and pReload.reloadPath[2] == 4)

router:injectTouch("moved", 1, vp32.stageX + n8.x * sc32, vp32.stageY + n8.y * sc32, false)
input:update()
fe:renderPlay(1 / 60, pReload, input, vp32.stageW, vp32.stageH)
router:injectTouch("ended", 1, vp32.stageX + n8.x * sc32, vp32.stageY + n8.y * sc32, false)
input:update()
check("hybrid touch one-stroke drag solves 3x3 reload with echo", (not pReload.reloadOpen) and pReload.reloadPendingEffect == "echo")

-- 6. 第三段安全工台：手柄切卡 + 制作 + B 关闭
local esc3Room = nil
for _, r in ipairs(rooms.ROOMS) do
	if r.key == "escort3" then esc3Room = r end
end
assert(esc3Room ~= nil, "missing escort3 room")
local storyRunCraft = runMod.createRun(20261128, "official", saveMod.emptySave())
storyRunCraft.story.route = "soldier"
storyRunCraft.inventory.wood = 2
storyRunCraft.inventory.bell = 1
local pCraft = new(playMod.Play, esc3Room, nil, storyRunCraft)
input:setStageViewport(vp43)
fe:setStagePlacement(vp43)
fe:bindPlay(pCraft, vp43.stageW, vp43.stageH)
pCraft:openCraftBench()
check("craft bench opens on escort3", pCraft.craftBench.active == true)

gp:setFrameContext(makeCtx({ modal = true, craftActive = true, stageW = vp43.stageW, stageH = vp43.stageH, uiScale = vp43.uiScale }), 1 / 60)
gp:setSimulatedState({ right = true })
input:update()
fe:renderPlay(1 / 60, pCraft, input, vp43.stageW, vp43.stageH)
local cb = fe:getPlugin("fe-02-craft-bench")
check("gamepad right selects second recipe card on craft bench", cb:getState().selectedIndex == 1)

gp:setSimulatedState({})
input:update()
fe:renderPlay(1 / 60, pCraft, input, vp43.stageW, vp43.stageH)

gp:setSimulatedState({ a = true })
input:update()
fe:renderPlay(1 / 60, pCraft, input, vp43.stageW, vp43.stageH)
check("gamepad A crafts and equips selected weapon", pCraft.equippedWeapon == "echo_gun")

gp:setSimulatedState({})
input:update()
fe:renderPlay(1 / 60, pCraft, input, vp43.stageW, vp43.stageH)

gp:setSimulatedState({ b = true })
input:update()
fe:renderPlay(1 / 60, pCraft, input, vp43.stageW, vp43.stageH)
check("gamepad B closes craft bench cleanly", not pCraft.craftBench.active)

-- 6b. 男主线三选一本领卡：手柄 LB/RB + L3 与手柄下混用触屏点卡
local offersBefore = pReload:getStoryTalentOffers()
check("escort1 provides 3 story talent offers", #offersBefore == 3)
gp:setFrameContext(makeCtx({ modal = false, gameplayActive = true, talentOfferCount = #offersBefore, stageW = vp32.stageW, stageH = vp32.stageH, uiScale = vp32.uiScale }), 1 / 60)
gp:setSimulatedState({ rb = true })
input:update()
check("RB emits talentDelta=+1", input.talentDelta == 1)
fe.hud.talentSelected = (fe.hud.talentSelected + input.talentDelta) % #offersBefore
gp:setSimulatedState({})
input:update()
gp:setSimulatedState({ ls = true })
input:update()
check("L3 emits talentConfirm=true", input.talentConfirm == true)
local picked = pReload:chooseTalent(fe.hud.talentSelected)
check("gamepad L3 chooses highlighted story talent", picked == true and #pReload:getStoryTalentOffers() == 0)

-- 手柄模式下直接混用手指点选 escort3 的第二张本领卡
local offers3 = pCraft:getStoryTalentOffers()
assert(#offers3 == 3, "escort3 must deal its three cards after the workbench closes")
do
	gp:setSimulatedState({})
	input:update()
	fe:renderPlay(1 / 60, pCraft, input, vp43.stageW, vp43.stageH)
	local boxes3 = fe:getStoryTalentBoxes(pCraft, vp43.stageW, vp43.stageH, false)
	ctrl:syncContext({
		viewport = vp43, mode = 1, screen = "play", play = pCraft, run = storyRunCraft, cam = fe.cam,
		router = router, overlayActive = false, allowAutoGameplayTouch = true, allowMouseOnOverlay = false,
		showWebTopPills = false, canToggleFullscreen = false, assistHintsEnabled = false, isMuted = false,
		isFullscreen = false, storyTalentBoxes = boxes3, dt = 1 / 60,
	})
	assert(#boxes3 == 3, "all post-workbench cards must be visible")
	local b1 = boxes3[2]
	router:injectTouch("began", 9, vp43.stageX + (b1.x + b1.width * 0.5) * vp43.uiScale, vp43.stageY + (b1.y + b1.height * 0.5) * vp43.uiScale, false)
	router:injectTouch("ended", 9, vp43.stageX + (b1.x + b1.width * 0.5) * vp43.uiScale, vp43.stageY + (b1.y + b1.height * 0.5) * vp43.uiScale, false)
	input:update()
	check("hybrid touch tap on talent card emits zoneTap=talent:1 while keeping gamepad mode",
		input.touchZoneTap == "talent:1" and input:isGamepadMode())
	pCraft:chooseTalent(1)
	check("talent card picked cleanly", #pCraft:getStoryTalentOffers() == 0)
end

-- 6c. 暂停菜单末项「操控设置」原地二级页手柄切换布局（Xbox <-> Nintendo）
-- 掌机非独立包模式下过滤全屏与退出，共 7 项（0..6），末项索引 6 为「操控设置」
pCraft.paused = true
fe.menus:openPause()
input:setStageViewport(vp32)
fe:setStagePlacement(vp32)
gp:setFrameContext(makeCtx({ modal = true, gameplayActive = true, stageW = 1620, stageH = 1080, uiScale = vp32.uiScale }), 1 / 60)
gp:setSimulatedState({ down = true })
input:update()
fe:renderPlay(1 / 60, pCraft, input, 1620, 1080)
gp:setSimulatedState({})
input:update()
check("gamepad mode activates pause menu selection", input:isGamepadMode() and fe.menus.pauseSelected == 1)

fe.menus.pauseSelected = 6
gp:setSimulatedState({ a = true })
input:update()
fe:renderPlay(1 / 60, pCraft, input, 1620, 1080)
check("pause settings item opens 操控设置 sub-panel via gamepad A", fe.menus:isShowingPauseSettings())
gp:setSimulatedState({})
input:update()

-- 第 0 行「锁定操作模式」按 A 锁定当前手柄，再按 A 解锁回自动
gp:setSimulatedState({ a = true })
input:update()
fe:renderPlay(1 / 60, pCraft, input, 1620, 1080)
check("handheld settings row 0 locks current gamepad mode directly",
	input:isModeLocked() and input.settings.modePref == "gamepad" and input:isGamepadMode())
gp:setSimulatedState({})
input:update()
gp:setSimulatedState({ a = true })
input:update()
fe:renderPlay(1 / 60, pCraft, input, 1620, 1080)
check("handheld settings row 0 unlocks back to auto smoothly",
	(not input:isModeLocked()) and input.settings.modePref == "auto" and input:isGamepadMode())
gp:setSimulatedState({})
input:update()

-- 下移 3 次到第 3 行「手柄确认键」(0=modeLock, 1=modeSelect, 2=aimAssist, 3=gpLayout)
for _ = 1, 3 do
	gp:setSimulatedState({ down = true })
	input:update()
	fe:renderPlay(1 / 60, pCraft, input, 1620, 1080)
	gp:setSimulatedState({})
	input:update()
	fe:renderPlay(1 / 60, pCraft, input, 1620, 1080)
end
gp:setSimulatedState({ a = true })
input:update()
fe:renderPlay(1 / 60, pCraft, input, 1620, 1080)
check("settings row 2 toggles gamepad layout to nintendo", gp.settings.gamepadLayout == "nintendo")
gp:setSimulatedState({})
input:update()
gp:setSimulatedState({ b = true }) -- nintendo 布局下 B 为确认！
input:update()
fe:renderPlay(1 / 60, pCraft, input, 1620, 1080)
check("settings row 2 toggles layout back to xbox via Nintendo B", gp.settings.gamepadLayout == "xbox")
pCraft.paused = false

-- 7. 多比例镜头（16:9 / KTR 3:2 1620×1080 / KTR2 4:3 1280×960）横向视野补偿与互逆校验
local streetRoom = nil
for _, r in ipairs(rooms.ROOMS) do
	if r.key == "street" then streetRoom = r end
end
assert(streetRoom ~= nil, "missing street room")
local pCam = new(playMod.Play, streetRoom)

fe:bindPlay(pCam, 1280, 720)
local halfW169 = (1280 * 0.5) / fe.cam.ppu
local ppu169 = fe.cam.ppu

fe:bindPlay(pCam, 1620, 1080)
local halfW32 = (1620 * 0.5) / fe.cam.ppu
local pt32 = fe.cam:worldToScreen(pCam.player.x, pCam.player.y, pCam.player.depth)
local back32 = fe.cam:screenToWorld(pt32.x, pt32.y)
check("KTR 3:2 (1620x1080) preserves >=95% of 16:9 horizontal FOV", halfW32 >= halfW169 * 0.95)
check("KTR 3:2 worldToScreen/screenToWorld strictly invertible", math.abs(back32.x - pCam.player.x) < 0.01)

fe:bindPlay(pCam, 1280, 960)
local halfW43 = (1280 * 0.5) / fe.cam.ppu
local pt43 = fe.cam:worldToScreen(pCam.player.x, pCam.player.y, pCam.player.depth)
local back43 = fe.cam:screenToWorld(pt43.x, pt43.y)
check("KTR2 4:3 (1280x960) recovers horizontal FOV (>=88% of 16:9)", halfW43 >= halfW169 * 0.88 and ppu169 > 0)
check("KTR2 4:3 worldToScreen/screenToWorld strictly invertible", math.abs(back43.x - pCam.player.x) < 0.01)

-- 8. 在 3:2 与 4:3 视口完整渲染主菜单/选章/暂停/局内 HUD 验证无异常
gp:setSimulatedState({})
input:update()
fe:renderPlay(1 / 60, pCam, input, 1620, 1080)
fe:renderPlay(1 / 60, pCam, input, 1280, 960)
pCam.paused = true
fe.menus:openPause()
fe:renderPlay(1 / 60, pCam, input, 1620, 1080)
fe:renderPlay(1 / 60, pCam, input, 1280, 960)
check("3:2 and 4:3 play & pause frames render cleanly", true)

-- 9. 审计加固回归：非 1.0 uiScale 演练快捷钮热区 / 收束筹签还回 L3 给穿梭器 / 连续档位到顶钳制
do
	-- 9a) 非 1.0 uiScale (1620x1080) 传入舞台像素宽高于 getTutorialQuickBoxes，应返回 1280x720 级 UI 坐标
	input:setStageViewport(vp32)
	fe:setStagePlacement(vp32)
	local qBoxes = fe:getTutorialQuickBoxes(vp32.stageW, vp32.stageH, false)
	local expectUiW = vp32.stageW / vp32.uiScale
	check("getTutorialQuickBoxes divides stage pixels by uiScale on 1620x1080",
		qBoxes.skip.x + qBoxes.skip.width <= expectUiW + 1 and qBoxes.skip.x > expectUiW * 0.5)

	-- 9b) 筹签收束态 (talentModalActive=false) 按 L3 应触发穿梭器而非盲选隐藏本领卡
	gp:setFrameContext(makeCtx({
		modal = false,
		gameplayActive = true,
		talentOfferCount = 3,
		talentModalActive = false,
	}), 1 / 60)
	gp:setSimulatedState({ ls = true })
	input:update()
	check("collapsed talent drawer returns L3 to artifactTogglePressed instead of talentConfirm",
		input.artifactTogglePressed and not input.talentConfirm)
	gp:setSimulatedState({})
	input:update()
	input:consumeEdges()

	-- 9c) 连续档位（死区 / 透明度 / 缩放）以 delta=+1 调到顶时不回绕
	local tgt = targetMod.getActiveTarget()
	input.settings.deadzoneLeft = 0.28
	tgt:applySettingsDelta("deadzone", 1, input.settings, input)
	check("deadzone clamps at max on delta=+1 without wrapping", input.settings.deadzoneLeft == 0.28)
	input.settings.touchOpacity = 0.96
	tgt:applySettingsDelta("touchOpacity", 1, input.settings, input)
	check("touchOpacity clamps at max on delta=+1 without wrapping", input.settings.touchOpacity == 0.96)
	input.settings.touchScale = 1.14
	tgt:applySettingsDelta("touchScale", 1, input.settings, input)
	check("touchScale clamps at max on delta=+1 without wrapping", input.settings.touchScale == 1.14)
end

package.loaded["watch.target"] = nil
targetMod.resetActiveTarget()
root:cleanup()
print("HANDHELD VERIFY PASS " .. pass .. " / FAIL 0")
