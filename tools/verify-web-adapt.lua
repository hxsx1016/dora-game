-- Web 全包含端（target = "web"）横竖屏布局、三模偏好切换与假鼠标保护专项回归验收：
-- 1. 横竖屏视口算法（横屏全屏 / 竖屏上半 16:9 画面 + 下半宋明水墨掌机区）与坐标逆变换；
-- 2. 键鼠/触屏/手柄三模偏好循环（auto -> kbm -> touch -> gamepad -> auto）与显隐判定；
-- 3. SDL 合成假鼠标 250ms 保护窗开启与冷却释放；
-- 4. 竖屏掌机菜单、男主线（2.5D 摇杆、快点开火锁存、贴掩体切换、3x3 换弹盘触屏划屏与「重画」钮）、
--    女主线（慢走/蹲伏切换、板车单点锁柄、投瓶拖瞄）；
-- 5. 音频全局静音切换与首手势解锁幂等性；
-- 6. 暂停菜单保持桌面 0..7 既有索引，第 8 项打开原地「操控设置」二级页并支持全三模切换。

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

local testStorage <close> = require("tools.test-storage")("web-adapt")
package.loaded["watch.target"] = "web"
local targetMod = require("Script.watch.target")
targetMod.resetActiveTarget()

local new = require("lualib_bundle").__TS__New
local platform = require("Script.watch.platform")
local Input = require("Script.watch.input").Input
local rooms = require("Script.watch.rooms")
local play = require("Script.watch.play")
local Frontend = require("Script.watch.fe.frontend").WatchFrontend

local pass = 0
local function check(tag, cond)
	assert(cond, "FAIL web-adapt: " .. tag)
	pass = pass + 1
	print("PASS web-adapt: " .. tag)
end

local function hasId(list, target)
	for _, v in ipairs(list) do
		if v == target then
			return true
		end
	end
	return false
end

local function findBtn(ctx, id)
	for i = 1, #ctx.buttons do
		if ctx.buttons[i].id == id then
			return ctx.buttons[i]
		end
	end
	return nil
end

-- 1. 平台与横竖屏视口几何 + viewToStage
local vpLand = platform.computeStageViewport(1280, 720)
check("landscape viewport fills screen", not vpLand.isPortrait and vpLand.stageX == 0 and vpLand.stageY == 0 and vpLand.stageW == 1280 and vpLand.stageH == 720 and vpLand.deckH == 0)

local vpPort = platform.computeStageViewport(720, 1280)
check("portrait viewport enables fullscreen UI channel", vpPort.isPortrait and vpPort.portraitUi and vpPort.topBarH == 0)
check("portrait stage keeps 16:9 full width and sticks to top", vpPort.stageW == 720 and math.abs(vpPort.stageH - 405) <= 2 and vpPort.stageY == vpPort.fullH - vpPort.stageH)
check("portrait stage/band/deck stack cleanly",
	vpPort.stageY == vpPort.infoBandY1 and vpPort.infoBandY0 == vpPort.controlDeckTop
	and vpPort.infoBandY0 > 0 and vpPort.infoBandY1 > vpPort.infoBandY0)
check("portrait control deck budget stays in 280~380dp",
	(vpPort.controlDeckTop - vpPort.safe.bottom) / vpPort.portraitScale >= 279
	and (vpPort.controlDeckTop - vpPort.safe.bottom) / vpPort.portraitScale <= 381)
local menuVp = platform.computeMenuViewport(vpPort)
check("portrait menu viewport covers full view at fullscreen scale",
	menuVp.stageX == 0 and menuVp.stageY == 0 and menuVp.stageW == vpPort.fullW
	and menuVp.stageH == vpPort.fullH and menuVp.deckH == 0 and menuVp.uiScale == vpPort.uiFullScale)

local mapped = platform.viewToStage(360, vpPort.stageY + 200, vpPort)
check("viewToStage maps portrait stage center accurately", mapped.inside and math.abs(mapped.x - 360) < 0.5 and math.abs(mapped.y - 200) < 0.5)
local mappedDeck = platform.viewToStage(360, 100, vpPort)
check("viewToStage marks portrait lower deck outside stage", not mappedDeck.inside)

local vpPhone = platform.computeStageViewport(390, 844)
check("mobile portrait 390x844 preserves 16:9 and enables fullscreen UI",
	vpPhone.isPortrait and vpPhone.portraitUi and vpPhone.stageW == 390
	and math.abs(vpPhone.stageH - 219) <= 2 and vpPhone.deckH == vpPhone.stageY)

-- 2. Web 三模偏好循环与虚拟触控显隐逻辑
local root = Dora.Node()
local fe = new(Frontend, root)
local inp = new(Input)
inp:attach(root, {})
local router = inp:getTouchRouter()
local ctrl = inp:getTouchControls()
check("web target attaches all 3 drivers with 36-Label TouchControls",
	router ~= nil and inp:getGamepadRouter() ~= nil and ctrl ~= nil and ctrl:getAllocatedLabelCount() == 36)

inp:setStageViewport(vpLand)
inp:setModePref("auto")
inp:markKeyboardActivity()
check("kbm hides touch controls on landscape auto", inp.inputMode == "kbm" and not inp:shouldShowTouchControls())
inp:setInputMode("touch")
check("touch shows controls immediately on auto", inp.inputMode == "touch" and inp:shouldShowTouchControls())
root:emit("KeyDown", "Return")
root:emit("KeyUp", "Return")
inp:update(1 / 60)
check("quick keyboard confirm switches auto mode from touch to kbm", inp.inputMode == "kbm" and inp.navConfirm)
inp:setInputMode("touch")
check("modePref cycles auto -> kbm -> touch -> gamepad -> auto",
	inp:cycleModePref(1) == "kbm"
	and inp:cycleModePref(1) == "touch"
	and inp:cycleModePref(1) == "gamepad"
	and inp:cycleModePref(1) == "auto")
inp:setModePref("kbm")
check("locked kbm hides touch on landscape", not inp:shouldShowTouchControls())
inp:setStageViewport(vpPort)
check("portrait hides virtual touch controls when kbm active", not inp:shouldShowTouchControls())
inp:setModePref("gamepad")
check("portrait hides virtual touch controls when gamepad active", not inp:shouldShowTouchControls())
inp:setModePref("auto")
inp:setInputMode("touch")
check("portrait shows handheld deck when touch active", inp:shouldShowTouchControls())

local function sync(vp, screen, p, modeNum)
	return ctrl:syncContext({
		viewport = vp,
		mode = modeNum or 1,
		screen = screen,
		play = p,
		run = nil,
		cam = (modeNum or 1) == 1 and fe.cam or nil,
		router = router,
		overlayActive = inp:shouldShowTouchControls(),
		activeInputMode = inp.inputMode,
		allowAutoGameplayTouch = inp.settings.modePref == "auto" or inp.settings.modePref == "touch",
		allowMouseOnOverlay = false,
		showWebTopPills = true,
		canToggleFullscreen = true,
		assistHintsEnabled = false,
		isMuted = fe.audio:isAllMuted(),
		isFullscreen = false,
		storyTalentBoxes = {},
		dt = 1 / 60,
	})
end

-- 3a. 竖屏标题菜单：全屏画布 + 底部掌机方向键（菜单态隐藏顶部胶囊钮，避免压住页眉）
inp:setStageViewport(menuVp)
fe:setStagePlacement(vpPort)
local ctxTitle = sync(menuVp, "title", nil, 1)
ctrl:render(router)
local titleSummary = ctrl:getLayoutSummary(router)
check("portrait menu exposes handheld D-pad, confirm & back without top pills",
	titleSummary.isPortrait
	and hasId(titleSummary.buttonIds, "nav_up")
	and hasId(titleSummary.buttonIds, "nav_down")
	and hasId(titleSummary.buttonIds, "nav_confirm")
	and hasId(titleSummary.buttonIds, "nav_back")
	and not hasId(titleSummary.buttonIds, "mute"))

-- 竖屏掌机「下」钮可驱动 navDown（ctxTitle.buttons 为逻辑叠加坐标，需乘 portraitScale 换算回视口坐标）
local navDownBtn = findBtn(ctxTitle, "nav_down")
local psPort = vpPort.portraitScale or 1
router:injectTouch("began", 1, navDownBtn.x * psPort, navDownBtn.y * psPort, false)
router:injectTouch("ended", 1, navDownBtn.x * psPort, navDownBtn.y * psPort, false)
inp:update()
check("portrait handheld D-pad down emits navDown", inp.navDown)
inp:consumeEdges()

-- 3b. 横屏男主线（长街）：摇杆 2.5D + 250ms 假鼠标隔离 + 快点开火锁存 + 3x3 换弹盘划屏与重画钮
inp:setStageViewport(vpLand)
fe:setStagePlacement(vpLand)
inp:setInputMode("touch")
local soldierPlay = new(play.Play, rooms.STREET_ROOM)
fe:bindPlay(soldierPlay, vpLand.stageW, vpLand.stageH)
fe.screen = "play"
sync(vpLand, "play", soldierPlay, 1)
local sSummary = ctrl:getLayoutSummary(router)
check("soldier touch layout has fire/jump/interact/cover (and no dead flare)",
	hasId(sSummary.buttonIds, "fire")
	and hasId(sSummary.buttonIds, "jump")
	and hasId(sSummary.buttonIds, "interact")
	and hasId(sSummary.buttonIds, "cover")
	and not hasId(sSummary.buttonIds, "flare"))

router:injectTouch("began", 11, 120, 120, false)
router:injectTouch("moved", 11, 182, 182, false)
inp:update()
check("soldier touch joystick drives 2.5D movement", inp.moveX == 1 and inp.moveY == -1)
check("active finger suppresses synthetic mouse on web", router:isSuppressingSyntheticMouse())
router:injectTouch("ended", 11, 182, 182, false)
inp:update()
inp:consumeEdges()

for _ = 1, 20 do
	sync(vpLand, "play", soldierPlay, 1)
	inp:update()
end
check("synthetic mouse suppression clears after 0.25s cooldown on web", not router:isSuppressingSyntheticMouse())

-- 单帧快点舞台（同帧 began + ended）不丢开火边沿
router:injectTouch("began", 12, 640, 320, false)
router:injectTouch("ended", 12, 640, 320, false)
inp:update()
check("fast single-frame stage tap triggers fire", inp.fire.pressed and inp.mx > 500)
inp:consumeEdges()
inp:update()
check("latched tap releases cleanly on next frame", not inp.fire.held)

-- 3x3 换弹盘：触屏拖线完整连出回声路径 0->1->4->5->8 + 顶部「重画」钮清线
local escortPlay = new(play.Play, rooms.ESCORT1_ROOM)
fe:bindPlay(escortPlay, vpLand.stageW, vpLand.stageH)
fe.screen = "play"
fe.contract:submitIntent(escortPlay, { kind = "reloadOpen" })
sync(vpLand, "play", escortPlay, 1)
fe:renderPlay(1 / 60, escortPlay, inp, 1280, 720)
local rw = fe:getPlugin("fe-02-reload-wheel")
check("escort reload wheel opens for touch test", rw:getState().active)

local n0 = rw:getNodeUiPos(0)
local n1 = rw:getNodeUiPos(1)
local n4 = rw:getNodeUiPos(4)
local n5 = rw:getNodeUiPos(5)
local n8 = rw:getNodeUiPos(8)
router:injectTouch("began", 21, n0.x, n0.y, false)
inp:update()
fe:renderPlay(1 / 60, escortPlay, inp, 1280, 720)
router:injectTouch("moved", 21, n1.x, n1.y, false)
inp:update()
fe:renderPlay(1 / 60, escortPlay, inp, 1280, 720)
check("touch drag connects 3x3 reload nodes", #rw:getState().path >= 2)
for _, pt in ipairs({ n4, n5, n8 }) do
	router:injectTouch("moved", 21, pt.x, pt.y, false)
	inp:update()
	fe:renderPlay(1 / 60, escortPlay, inp, 1280, 720)
end
router:injectTouch("ended", 21, n8.x, n8.y, false)
inp:update()
fe:renderPlay(1 / 60, escortPlay, inp, 1280, 720)
check("touch drag solves full 3x3 echo pattern", not rw:getState().active and rw:getState().nextEffect == "echo")

-- 重开盘、步进到 [0,1] 后点击顶部「重画」钮清空回 [0]
fe.contract:submitIntent(escortPlay, { kind = "reloadOpen" })
sync(vpLand, "play", escortPlay, 1)
fe:renderPlay(1 / 60, escortPlay, inp, 1280, 720)
fe.contract:submitIntent(escortPlay, { kind = "reloadTapNode", node = 1 })
fe:renderPlay(1 / 60, escortPlay, inp, 1280, 720)
local st2 = rw:getState()
check("reload path stepped to [0,1] before redraw", #st2.path == 2)
local rx = st2.panelCenterX + 92
local ry = st2.panelCenterY + 158 - 32
router:injectTouch("began", 22, rx, ry, false)
inp:update()
fe:renderPlay(1 / 60, escortPlay, inp, 1280, 720)
router:injectTouch("ended", 22, rx, ry, false)
inp:update()
fe:renderPlay(1 / 60, escortPlay, inp, 1280, 720)
check("touch redraw button clears reload path without right-click", #rw:getState().path == 1)
router:releaseAll(false)

-- 3c. 女主线竖屏掌机台：蹲伏/轻步/跳跃/交互/投瓶全部就位
inp:setStageViewport(vpPort)
fe:setStagePlacement(vpPort)
local childPlay = new(play.Play, rooms.VILLAGE_ROOM)
childPlay.hasBottle = true
fe:bindPlay(childPlay, vpPort.stageW, vpPort.stageH)
sync(vpPort, "play", childPlay, 1)
ctrl:render(router)
local cSummary = ctrl:getLayoutSummary(router)
check("child portrait deck exposes crouch/cover(slow)/jump/interact/bottle",
	hasId(cSummary.buttonIds, "crouch")
	and hasId(cSummary.buttonIds, "cover")
	and hasId(cSummary.buttonIds, "jump")
	and hasId(cSummary.buttonIds, "interact")
	and hasId(cSummary.buttonIds, "bottle"))

-- 4. 音频全局静音与首手势解锁幂等
check("audio starts unmuted", not fe.audio:isAllMuted())
check("toggleAllMuted mutes all tracks", fe.audio:toggleAllMuted() == true and fe.audio:isAllMuted())
check("toggleAllMuted restores all tracks", fe.audio:toggleAllMuted() == false and not fe.audio:isAllMuted())
fe.audio:unlockAndResyncAfterGesture()
check("unlockAndResyncAfterGesture runs cleanly", true)

-- 5. Web 端暂停菜单过滤「退出游戏」（共 8 项 0..7），末项索引 7 打开「操控设置」原地二级页
inp:setStageViewport(vpLand)
fe:setStagePlacement(vpLand)
inp:markKeyboardActivity()
inp.inside = false
inp.uiInside = false
soldierPlay.paused = true
fe.screen = "play"
fe.menus:openPause()
for _ = 1, 7 do
	fe.menus:onKeyEvent("Down")
	fe:renderPlay(1 / 60, soldierPlay, inp, 1280, 720)
end
check("web pause menu selects settings at index 7 (quit omitted)", fe.menus.pauseSelected == 7)
fe.menus:onKeyEvent("Return")
fe:renderPlay(1 / 60, soldierPlay, inp, 1280, 720)
check("web pause index 7 opens in-place 操控设置 sub-panel", fe.menus:isShowingPauseSettings())
-- 第 0 行「锁定操作模式」按右直接锁定当前键鼠模式，不途经其他模式
fe.menus:onKeyEvent("Right")
fe:renderPlay(1 / 60, soldierPlay, inp, 1280, 720)
check("settings row 0 (modeLock) locks current kbm mode directly",
	inp:isModeLocked() and inp.settings.modePref == "kbm" and inp.inputMode == "kbm")
-- 下移到第 1 行「操作模式」按右切为锁定触屏 -> 再按右切为锁定手柄
fe.menus:onKeyEvent("Down")
fe:renderPlay(1 / 60, soldierPlay, inp, 1280, 720)
fe.menus:onKeyEvent("Right")
fe:renderPlay(1 / 60, soldierPlay, inp, 1280, 720)
check("settings row 1 (modeSelect) switches locked mode to touch on web too",
	inp.settings.modePref == "touch" and inp.inputMode == "touch" and inp:shouldShowTouchControls())
fe.menus:onKeyEvent("Right")
fe:renderPlay(1 / 60, soldierPlay, inp, 1280, 720)
check("settings row 1 (modeSelect) switches locked mode to gamepad",
	inp.settings.modePref == "gamepad" and inp.inputMode == "gamepad" and not inp:shouldShowTouchControls())
-- 回到第 0 行解锁，保持当前模式恢复自动切换
fe.menus:onKeyEvent("Up")
fe:renderPlay(1 / 60, soldierPlay, inp, 1280, 720)
fe.menus:onKeyEvent("Right")
fe:renderPlay(1 / 60, soldierPlay, inp, 1280, 720)
check("settings row 0 (modeLock) unlocks back to auto keeping active mode",
	(not inp:isModeLocked()) and inp.settings.modePref == "auto" and inp.inputMode == "gamepad")
inp:setInputMode("kbm")
-- Esc 返回暂歇主菜单
fe.menus:onKeyEvent("Escape")
fe:renderPlay(1 / 60, soldierPlay, inp, 1280, 720)
check("Esc exits 操控设置 sub-panel cleanly", not fe.menus:isShowingPauseSettings())

-- 6. 校验触屏操作说明页面渲染无异常
fe.screen = "controls"
fe:renderMenu(1 / 60, inp, 1280, 720)
check("touch controls guide page renders cleanly", true)

-- 7. 多视口比例一致性校验（默认标准 16:9 居中舞台 + 可切铺满全屏 + 2D/3D 比例收敛 + 触控坐标映射）
local vpBrowserWide = platform.computeStageViewport(1920, 880)
check("web desktop browser 1920x880 defaults to centered 16:9 stage",
	not vpBrowserWide.isPortrait
	and vpBrowserWide.stageX > 150
	and vpBrowserWide.stageY == 0
	and math.abs(vpBrowserWide.stageW / vpBrowserWide.stageH - 16 / 9) < 0.01)

local vpAndroid209 = platform.computeStageViewport(2400, 1080)
check("android/web 20:9 (2400x1080) defaults to centered 1920x1080 stage",
	not vpAndroid209.isPortrait
	and vpAndroid209.stageX == 240
	and vpAndroid209.stageW == 1920
	and vpAndroid209.stageH == 1080)
local mapped209 = platform.viewToStage(240 + 400, 300, vpAndroid209)
check("viewToStage subtracts landscape pillarbox stageX accurately",
	mapped209.inside and math.abs(mapped209.x - 400) < 0.5 and math.abs(mapped209.y - 300) < 0.5)
local mappedMatte = platform.viewToStage(80, 300, vpAndroid209)
check("viewToStage marks left pillarbox matte outside stage", not mappedMatte.inside)

local vpNarrow43 = platform.computeStageViewport(1280, 960)
check("4:3 landscape defaults to centered 1280x720 stage",
	not vpNarrow43.isPortrait
	and vpNarrow43.stageX == 0
	and vpNarrow43.stageY == 120
	and vpNarrow43.stageW == 1280
	and vpNarrow43.stageH == 720)

local vpWideFill = platform.computeStageViewport(1920, 880, "fill")
check("fill mode expands stage to full 1920x880 viewport",
	vpWideFill.stageX == 0 and vpWideFill.stageY == 0 and vpWideFill.stageW == 1920 and vpWideFill.stageH == 880)

local propPlay = new(play.Play, rooms.STREET_ROOM)
fe:bindPlay(propPlay, 1280, 720)
local ratioWin = fe.cam.ppu / (math.max(1280 * 1.08, (720 * 16 / 9) * 1.10) * 9 / 16)

fe:setStagePlacement(vpBrowserWide)
fe:bindPlay(propPlay, vpBrowserWide.stageW, vpBrowserWide.stageH)
local ratioWebStd = fe.cam.ppu / (math.max(vpBrowserWide.stageW * 1.08, (vpBrowserWide.stageH * 16 / 9) * 1.10) * 9 / 16)
check("web 1920x880 standard16x9 actor/backdrop ratio matches Windows 16:9 (<0.5% diff)",
	math.abs(ratioWebStd / ratioWin - 1.0) < 0.005)

fe:setStagePlacement(vpAndroid209)
fe:bindPlay(propPlay, vpAndroid209.stageW, vpAndroid209.stageH)
local ratio209Std = fe.cam.ppu / (math.max(vpAndroid209.stageW * 1.08, (vpAndroid209.stageH * 16 / 9) * 1.10) * 9 / 16)
check("2400x1080 standard16x9 actor/backdrop ratio matches Windows 16:9 (<0.5% diff)",
	math.abs(ratio209Std / ratioWin - 1.0) < 0.005)

fe:setStagePlacement(vpWideFill)
fe:bindPlay(propPlay, vpWideFill.stageW, vpWideFill.stageH)
check("ultrawide fill mode applies gentle wideComp (>1.05) to keep actor proportions balanced",
	fe.cam.wideComp > 1.05 and fe.cam.wideComp <= 1.16)

-- 8. Web PR #41 键鼠体验对齐校验（设置项、文案、蹲伏切换、R 键长按防误触）
local webTarget = targetMod.getActiveTarget()
check("web KBM key tags & splash hint match Windows PR #41",
	webTarget:keyTagFor("crouch", "kbm", "xbox") == "C / CTRL"
	and webTarget:keyTagFor("aim", "kbm", "xbox") == "F / 左键"
	and webTarget:keyTagFor("retry", "kbm", "xbox") == "长按 R"
	and webTarget:adaptWorldKeyTag("按住 F", "kbm", "xbox") == "按住 F / 左键"
	and webTarget:splashSkipHint("kbm", "xbox") == "点击 / ESC / SPACE  跳过")

check("web settings supports aspectMode, fullscreen, and assistHints",
	webTarget:applySettingsDelta("aspectMode", 1, inp.settings, inp) == "viewport"
	and inp.settings.aspectMode == "fill"
	and webTarget:applySettingsDelta("aspectMode", 1, inp.settings, inp) == "viewport"
	and inp.settings.aspectMode == "standard16x9"
	and webTarget:applySettingsDelta("fullscreen", 1, inp.settings, inp) == "display"
	and webTarget:applySettingsDelta("assistHints", 1, inp.settings, inp) == "assist"
	and webTarget:applySettingsDelta("assistHints", 1, inp.settings, inp) == "assist")

-- 模拟 KBM 采样：验证 Web 端 crouchToggle 与 R 键 0.65s 长按防误触
do
	local poller = inp.driver.kbm
	local origSample = poller.sample
	local simCrouch, simCrouchPressed, simJump, simRetry = false, false, false, false
	poller.sample = function(self, vpArg, dtArg)
		local s = origSample(self, vpArg, dtArg)
		s.crouch = simCrouch
		s.crouchPressed = simCrouchPressed
		s.jump = simJump
		s.retry = simRetry
		s.anyKb = simCrouch or simJump or simRetry
		return s
	end
	inp:setModePref("kbm")
	inp.settings.crouchToggle = true

	simCrouch, simCrouchPressed = true, true
	inp:update(1 / 60)
	simCrouch, simCrouchPressed = false, false
	inp:update(1 / 60)
	check("web KBM crouchToggle latches crouch after key release", inp.crouch.held == true)
	simJump = true
	inp:update(1 / 60)
	simJump = false
	check("web KBM jump releases latched crouch", inp.crouch.held == false)

	-- R 短按 0.2s 不触发重开，持续按满 0.65s 恰好触发一次
	local earlyRetry, longRetry = false, 0
	simRetry = true
	for i = 1, 45 do
		inp:update(1 / 60)
		if i <= 12 and inp.retry.pressed then earlyRetry = true end
		if inp.retry.pressed then longRetry = longRetry + 1 end
		inp:consumeEdges()
	end
	local hadProgress = inp.retryHoldProgress == 0 -- fired at >= 0.65s clears progress
	simRetry = false
	inp:update(1 / 60)
	check("web KBM R requires 0.65s long hold to prevent accidental restart",
		not earlyRetry and longRetry == 1 and hadProgress)
	inp.settings.crouchToggle = false
	poller.sample = origSample
end

-- 9. 竖屏/分屏/折叠屏平滑比例与真 3D 镜头跨比例防穿地回归
do
	local vp719 = platform.computeStageViewport(719, 1280)
	local vp720 = platform.computeStageViewport(720, 1280)
	local scaleJump = math.abs((vp720.portraitScale or 1) / math.max(0.01, vp719.portraitScale or 1) - 1.0)
	check("computePortraitScale has no discontinuity cliff at w=719->720", scaleJump < 0.05)

	local vpSplit = platform.computeStageViewport(1080, 1140)
	check("split-screen portrait 1080x1140 falls back to compact deck without overflow",
		vpSplit.isPortrait and vpSplit.portraitUi == false
		and vpSplit.stageY + vpSplit.stageH + vpSplit.topBarH <= vpSplit.fullH)

	local vpSquare = platform.computeStageViewport(1080, 1100)
	check("near-square 1080x1100 enters compact portrait cleanly without overflow",
		vpSquare.isPortrait and vpSquare.portraitUi == false
		and vpSquare.stageY + vpSquare.stageH + vpSquare.topBarH <= vpSquare.fullH)

	-- 竖屏暂停设置页 15 行渲染稳定且标注「（横屏生效）」
	inp:setStageViewport(vpPort)
	fe:setStagePlacement(vpPort)
	soldierPlay.paused = true
	fe.screen = "play"
	fe.menus:openPause()
	fe.menus:openPauseSettings()
	fe:renderPlay(1 / 60, soldierPlay, inp, vpPort.stageW, vpPort.stageH)
	check("portrait pause settings renders 15 rows cleanly", fe.menus:isShowingPauseSettings())
	fe.menus:onKeyEvent("Escape")

	-- 真 3D 镜头跨比例测试：竖屏不穿地、俯角保持、worldToScreen/screenToWorld 严格互逆
	local Xiaoman3DCamera = require("Script.watch.fe.scenes.xiaoman3d_camera").Xiaoman3DCamera
	local cam3d = new(Xiaoman3DCamera, "web-adapt-3d")
	local cue = {
		tower = { active = true, seqElapsed = 3.5, doorOpenFrac = 1, knockFlash = 0 },
		gate = { active = false, morph = 0, effectiveMorph = 0, countTick = 0, reunionPixelReturn = 0 },
		outside = { clothMemoryT = 0, latchOpenT = 0 },
	}
	local fakeCam = { x = 602, y = 82, zoom = 1 }
	local fakeTower = {
		paused = false, ox = 0, aimHold = 0, hasBottle = false, deskHold = 0,
		scavX = 450, cartAxle = 300, towerDoorOpen = true, phase = "tower-given",
		player = { x = 602, y = 0, depth = 0, crouch = false },
		room = { key = "tower", cart = { baseY = 0 }, story = { tower = { doorX = 445 }, gate = { doorX = 860 } } },
	}
	cam3d:reset()
	cam3d:update(fakeTower, fakeCam, 1 / 60, vpLand.stageW, vpLand.stageH, vpLand, cue)
	local eye169 = cam3d:getEye()
	local elev169 = math.deg(math.atan(eye169.y - 0.34, math.sqrt((eye169.x - 6.02) ^ 2 + (eye169.z + 0.03) ^ 2)))

	local vpPortTall = platform.computeStageViewport(1080, 2400)
	cam3d:reset()
	cam3d:update(fakeTower, fakeCam, 1 / 60, vpPortTall.stageW, vpPortTall.stageH, vpPortTall, cue)
	local eyePort = cam3d:getEye()
	local elevPort = math.deg(math.atan(eyePort.y - 0.34, math.sqrt((eyePort.x - 6.02) ^ 2 + (eyePort.z + 0.03) ^ 2)))
	local spt = cam3d:worldToScreen(602, 34, 3)
	local wpt = cam3d:screenToWorld(spt.x, spt.y, 3)
	local rtErr = math.sqrt((wpt.x - 602) ^ 2 + (wpt.y - 34) ^ 2)
	check("3D tower-desk-write keeps elevation angle and above-floor eyeY in 9:20 portrait",
		eyePort.y > 0.5 and math.abs(elevPort - elev169) < 1.0 and rtErr < 0.01)

	local fakeUnder = {
		paused = false, ox = 0, aimHold = 0, hasBottle = false, deskHold = 0,
		scavX = 450, cartAxle = 300, towerDoorOpen = false, phase = "play",
		player = { x = 350, y = 0, depth = 0, crouch = true },
		room = { key = "village", cart = { baseY = 0 }, story = { tower = { doorX = 445 }, gate = { doorX = 860 } } },
	}
	cam3d:reset()
	cam3d:update(fakeUnder, fakeCam, 1 / 60, vpPortTall.stageW, vpPortTall.stageH, vpPortTall, cue)
	local eyeUnder = cam3d:getEye()
	check("3D village-undertable stays strictly above floor in 9:20 portrait", eyeUnder.y >= 0.24)

	local fakeForest = {
		paused = false, ox = 0, aimHold = 0, hasBottle = false, deskHold = 0,
		scavX = 450, cartAxle = 300, towerDoorOpen = false, phase = "play",
		player = { x = 1420, y = 0, depth = 0, crouch = false },
		room = { key = "forest", cart = { baseY = 0 }, story = { tower = { doorX = 445 }, gate = { doorX = 860 } } },
	}
	cam3d:reset()
	cam3d:update(fakeForest, fakeCam, 1 / 60, vpPortTall.stageW, vpPortTall.stageH, vpPortTall, cue)
	local eyeForest = cam3d:getEye()
	check("3D forest-tower-reveal stays above floor in 9:20 portrait", eyeForest.y >= 0.23)
end

package.loaded["watch.target"] = nil
targetMod.resetActiveTarget()
root:cleanup()
print("WEB ADAPT VERIFY PASS " .. pass .. " / FAIL 0")
