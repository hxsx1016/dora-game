-- 统一触屏多指路由、手柄双模切换、复杂交互、Android 独立包退出策略与生命周期专项验收（target = "android" 通用安卓目标）：
-- 覆盖：多指并发与鼠标合成事件隔离、2.5D 纵深与小满内圈慢走/防误蹲、推拉车握柄锁定、
-- 空村投瓶拖拽与取消圈、3x3 换弹盘触控滑连与重画钮、选章两段确认、
-- 时间穿梭器按钮、男主线折笺选卡与折戟小结触控、Android BackButton 状态机与切后台防卡键。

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

local testStorage <close> = require("tools.test-storage")("touch-input")
package.loaded["watch.target"] = "android"
local targetMod = require("Script.watch.target")
targetMod.resetActiveTarget()

local new = require("lualib_bundle").__TS__New
local rooms = require("Script.watch.rooms")
local play = require("Script.watch.play")
local platform = require("Script.watch.platform")
local Input = require("Script.watch.input").Input
local Frontend = require("Script.watch.fe.frontend").WatchFrontend
local createRun = require("Script.watch.run").createRun

local pass = 0
local function check(tag, cond)
	assert(cond, "FAIL touch: " .. tag)
	pass = pass + 1
	print("PASS touch: " .. tag)
end

local function findBtn(ctx, id)
	for i = 1, #ctx.buttons do
		if ctx.buttons[i].id == id then
			return ctx.buttons[i]
		end
	end
	return nil
end

local function findZone(ctx, id)
	for i = 1, #ctx.rectZones do
		if ctx.rectZones[i].id == id then
			return ctx.rectZones[i]
		end
	end
	return nil
end

local root = Dora.Node()
local fe = new(Frontend, root)
local input = new(Input)
input:attach(root, {})
local router = input:getTouchRouter()
local ctrl = input:getTouchControls()
check("android target creates TouchRouter, GamepadRouter and TouchControls",
	router ~= nil and ctrl ~= nil and input:getGamepadRouter() ~= nil)
check("slim TouchControls allocates 36 SDF Labels (down from 178)", ctrl:getAllocatedLabelCount() == 36)

local W, H = 1280, 720
local vp = platform.computeStageViewport(W, H)
input:setStageViewport(vp)
fe:setStagePlacement(vp)
input.settings.haptics = false

local function syncTouch(screen, p, modeNum, runObj, talentBoxes, deathBoxes)
	return ctrl:syncContext({
		viewport = vp,
		mode = modeNum or 1,
		screen = screen,
		play = p,
		run = runObj,
		cam = (modeNum or 1) == 1 and fe.cam or nil,
		router = router,
		overlayActive = true,
		allowAutoGameplayTouch = true,
		allowMouseOnOverlay = false,
		showWebTopPills = false,
		canToggleFullscreen = false,
		assistHintsEnabled = false,
		isMuted = false,
		isFullscreen = false,
		storyTalentBoxes = talentBoxes or {},
		escortDeathBoxes = deathBoxes,
		dt = 1 / 60,
	})
end

-- 1. 周戍街道：多指并发（左手摇杆右推 + 右屏点射互不串触，2.5D 上下纵深有效 + 鼠标合成事件直接忽略）
local streetRun = createRun(20261124, "debug")
local pStreet = new(play.Play, rooms.STREET_ROOM, nil, streetRun)
fe.screen = "play"
fe:bindPlay(pStreet, W, H)
syncTouch("play", pStreet, 1, streetRun)

-- Android 通用目标直接忽略鼠标合成事件（enableMouseCompat=false）
router:injectTouch("began", 99, 860, 260, true)
router:injectTouch("ended", 99, 860, 260, true)
input:update()
check("android ignores synthetic mouse events", not input.fire.pressed)

router:injectTouch("began", 1, 150, 150, false)
router:injectTouch("moved", 1, 208, 195, false)
input:update()
check("stick moves right without false shot", input.moveX == 1 and input.moveY == -1 and not input.fire.pressed)

router:injectTouch("began", 2, 860, 260, false)
input:update()
check("second finger aims on touch-down without premature blind shot", input.moveX == 1 and not input.fire.pressed and input.mx > 500)
router:injectTouch("ended", 2, 860, 260, false)
input:update()
check("second finger shoots on release while stick stays right", input.moveX == 1 and input.fire.pressed and input.mx > 500)
router:injectTouch("ended", 1, 208, 195, false)
input:update()
check("releasing fingers zeroes stick", input.moveX == 0 and input.moveY == 0)

-- 2. 小满空村：3D 空村下推向前景走且不误蹲 + 内圈慢走 + 蹲伏切跳顺滑起身
local pVillage = new(play.Play, rooms.VILLAGE_ROOM)
pVillage.storyRoute, pVillage.storyRouteSettled, pVillage.childMode = "child", true, true
fe:bindPlay(pVillage, W, H)
fe:renderPlay(1 / 60, pVillage, input, W, H)
syncTouch("play", pVillage, 1)

router:injectTouch("began", 3, 150, 150, false)
router:injectTouch("moved", 3, 150, 95, false)
input:update()
local startDepth = pVillage.player.depth
input:beginStep(true)
pVillage:update(play.STEP, input)
input:endStep()
check("child downward stick walks toward foreground without crouching",
	fe.xiaoman3d.active and input.moveY == 1 and pVillage.player.depth < startDepth
	and not input.crouch.held and not pVillage.player.crouch)

router:injectTouch("moved", 3, 174, 150, false)
input:update()
check("child inner stick ring triggers slow walk", input.moveX == 1 and input.cover.held)

router:injectTouch("moved", 3, 210, 150, false)
input:update()
check("child outer stick ring exits slow walk", input.moveX == 1 and not input.cover.held)
router:injectTouch("ended", 3, 210, 150, false)
input:update()

local ctxV = syncTouch("play", pVillage, 1)
local crouchBtn = findBtn(ctxV, "crouch")
local jumpBtn = findBtn(ctxV, "jump")
check("child layout has crouch and jump buttons", crouchBtn ~= nil and jumpBtn ~= nil)
router:injectTouch("began", 4, crouchBtn.x, crouchBtn.y, false)
router:injectTouch("ended", 4, crouchBtn.x, crouchBtn.y, false)
input:update()
check("tapping crouch toggles crouch ON", input.crouch.held)
router:injectTouch("began", 5, jumpBtn.x, jumpBtn.y, false)
router:injectTouch("ended", 5, jumpBtn.x, jumpBtn.y, false)
input:update()
check("tapping jump auto-clears crouch toggle and emits jump", not input.crouch.held and input.jump.pressed)

-- 3. 空村投瓶：按住投瓶拖拽预览 -> 拖回取消圈放弃不误投 -> 拖向砖地松手精准投出
pVillage.hasBottle = true
local ctxBottle = syncTouch("play", pVillage, 1)
local bottleBtn = findBtn(ctxBottle, "bottle")
check("bottle button appears when holding bottle", bottleBtn ~= nil)

router:injectTouch("began", 10, bottleBtn.x, bottleBtn.y, false)
for _ = 1, 12 do
	syncTouch("play", pVillage, 1)
	router:injectTouch("moved", 10, 740, 220, false)
	input:update()
	pVillage.aimX = input.mx
	pVillage.aimY = input.my
	input:beginStep(true)
	pVillage:update(1 / 60, input)
	input:endStep()
end
check("bottle aim builds aimHold while dragging", pVillage.aimHold >= 0.12 and pVillage.hasBottle)
local cancelC = ctxBottle.bottleCancelCenter
router:injectTouch("moved", 10, cancelC.x, cancelC.y, false)
input:update()
check("hovering cancel ring does not prematurely throw", pVillage.hasBottle and pVillage.bottleFly == nil)
router:injectTouch("ended", 10, cancelC.x, cancelC.y, false)
input:update()
check("releasing in cancel ring flags bottleCanceled", input.bottleCanceled and not input.aim.released)
pVillage.aimHold = 0
pVillage.bottleAimX = -1
input:beginStep(true)
pVillage:update(1 / 60, input)
input:endStep()
check("canceled bottle remains in hand", pVillage.hasBottle and pVillage.bottleFly == nil)

router:injectTouch("began", 11, bottleBtn.x, bottleBtn.y, false)
for _ = 1, 12 do
	syncTouch("play", pVillage, 1)
	router:injectTouch("moved", 11, 760, 220, false)
	input:update()
	pVillage.aimX = input.mx
	pVillage.aimY = input.my
	input:beginStep(true)
	pVillage:update(1 / 60, input)
	input:endStep()
end
router:injectTouch("ended", 11, 760, 220, false)
input:update()
check("releasing outside cancel emits aim.released", input.aim.released and not input.bottleCanceled)
input:beginStep(true)
pVillage:update(1 / 60, input)
input:endStep()
check("bottle is thrown cleanly on release", (not pVillage.hasBottle) and pVillage.bottleFly ~= nil)

-- 4. 城外推/拉车握柄锁定（点一次锁定 -> 抬手后左手推摇杆拉车 -> 再点松手）
local pOutside = new(play.Play, rooms.OUTSIDE_ROOM)
fe:bindPlay(pOutside, W, H)
router:clearRoomStates()
pOutside.player.x = pOutside.cartAxle + pOutside.room.cart.handleOffset
pOutside.player.y = pOutside.room.cart.baseY
local startAxle = pOutside.cartAxle
local ctxCart = syncTouch("play", pOutside, 1)
local interBtn = findBtn(ctxCart, "interact")
check("outside cart interact button labeled 拉车", interBtn ~= nil and interBtn.label == "拉车")
router:injectTouch("began", 12, interBtn.x, interBtn.y, false)
router:injectTouch("ended", 12, interBtn.x, interBtn.y, false)
input:update()
input:beginStep(true)
pOutside:update(1 / 60, input)
input:endStep()
check("cart grip latched engages gripping even after finger lift", router.cartGripLatched and pOutside.gripping)

router:injectTouch("began", 13, 150, 150, false)
router:injectTouch("moved", 13, 210, 150, false)
for _ = 1, 10 do
	syncTouch("play", pOutside, 1)
	input:update()
	input:beginStep(true)
	pOutside:update(1 / 60, input)
	input:endStep()
end
check("cart moves smoothly with hands-free grip latch", pOutside.cartAxle > startAxle + 2 and pOutside.gripping)
router:injectTouch("ended", 13, 210, 150, false)

local ctxCart2 = syncTouch("play", pOutside, 1)
local releaseBtn = findBtn(ctxCart2, "interact")
check("latched cart button shows 松手", releaseBtn ~= nil and releaseBtn.label == "松手")
router:injectTouch("began", 14, releaseBtn.x, releaseBtn.y, false)
router:injectTouch("ended", 14, releaseBtn.x, releaseBtn.y, false)
input:update()
input:beginStep(true)
pOutside:update(1 / 60, input)
input:endStep()
check("second tap cleanly ungrips cart", (not router.cartGripLatched) and (not pOutside.gripping))

-- 5. 男主线 escort1：居中央折笺三选一轻暂停直点 -> 选毕切回战斗浮钮 + 时间穿梭器钮 + 3x3 换弹盘滑连
local escRun = createRun(20261124, "official", { childCleared = true, soldierCleared = true, artifactOwned = true, museumPhase = "done", museumSeen = true })
escRun.story.route = "soldier"
escRun.story.settled = true
local pEsc = new(play.Play, rooms.ESCORT1_ROOM, nil, escRun)
fe:bindPlay(pEsc, W, H)
router:clearRoomStates()
local tBoxes = fe:getStoryTalentBoxes(pEsc, W, H, true)
local ctxDraft = syncTouch("play", pEsc, 1, escRun, tBoxes)
check("talent draft modal suppresses gameplay fire button", pEsc.talentModalActive and findBtn(ctxDraft, "fire") == nil)
local tZone0 = findZone(ctxDraft, "talent:0")
check("talent:0 rectZone registered", tZone0 ~= nil)
router:injectTouch("began", 16, tZone0.rect.x + 20, tZone0.rect.y + 20, false)
router:injectTouch("ended", 16, tZone0.rect.x + 20, tZone0.rect.y + 20, false)
input:update()
check("tapping talent card emits zoneTap without firing", input.touchZoneTap == "talent:0" and not input.fire.pressed)
pEsc:chooseTalent(0)
check("choosing talent exits folded-slip modal", not pEsc.talentModalActive and #pEsc:getStoryTalentOffers() == 0)

local ctxEsc = syncTouch("play", pEsc, 1, escRun, {})
local artBtn = findBtn(ctxEsc, "artifact")
local flareBtn = findBtn(ctxEsc, "flare")
check("artifact button appears when artifactOwned=true", artBtn ~= nil)
check("escort reloadPuzzle room exposes live flare manual-reload button", flareBtn ~= nil and flareBtn.label == "换弹")
router:injectTouch("began", 15, artBtn.x, artBtn.y, false)
router:injectTouch("ended", 15, artBtn.x, artBtn.y, false)
input:update()
check("artifact tap emits artifactTogglePressed", input.artifactTogglePressed)
check("toggleArtifactWeapon equips time_shuttler", pEsc:toggleArtifactWeapon() and pEsc.equippedWeapon == "time_shuttler")

-- 点触「换弹」钮真触发 3x3 换弹并一笔触控滑连 0 -> 4 -> 8
router:injectTouch("began", 16, flareBtn.x, flareBtn.y, false)
router:injectTouch("ended", 16, flareBtn.x, flareBtn.y, false)
input:update()
check("tapping flare touch button raises input.flare.pressed", input.flare.pressed)
input:beginStep(true)
pEsc:update(1 / 60, input)
input:endStep()
syncTouch("play", pEsc, 1, escRun)
fe:renderPlay(1 / 60, pEsc, input, W, H)
local rw = fe:getPlugin("fe-02-reload-wheel")
check("reload wheel active from touch flare button", pEsc.reloadOpen and rw ~= nil)
local n0 = rw:getNodeUiPos(0)
local n4 = rw:getNodeUiPos(4)
local n8 = rw:getNodeUiPos(8)
router:injectTouch("began", 17, n0.x, n0.y, false)
input:update()
fe:renderPlay(1 / 60, pEsc, input, W, H)
router:injectTouch("moved", 17, n4.x, n4.y, false)
input:update()
fe:renderPlay(1 / 60, pEsc, input, W, H)
router:injectTouch("moved", 17, n8.x, n8.y, false)
input:update()
fe:renderPlay(1 / 60, pEsc, input, W, H)
router:injectTouch("ended", 17, n8.x, n8.y, false)
input:update()
check("touch pattern swipe 0->4->8 solves echo reload", (not pEsc.reloadOpen) and pEsc.reloadPendingEffect == "echo")

-- 6. 选章页触控松手确认 + 防误触：按下不误跳，首点松手预看，二次松手才跳转
fe.screen = "chapters"
fe.menus:openChapters()
syncTouch("chapters", nil, 1)
fe:renderMenu(1 / 60, input, W, H)
local box2 = assert(fe.menus:getChapterStationBox(2, W, H), "station 2 hitbox missing")
local st2x = box2.x + box2.width * 0.5
local st2y = box2.y + box2.height * 0.5
router:injectTouch("began", 18, st2x, st2y, false)
input:update()
local act1Down = fe:renderMenu(1 / 60, input, W, H)
router:injectTouch("ended", 18, st2x, st2y, false)
input:update()
local act1 = fe:renderMenu(1 / 60, input, W, H)
check("first touch on unselected chapter previews on release without jumping",
	act1Down.type == "none" and act1.type == "none" and fe.menus.chapterSelected == 2)
router:injectTouch("began", 19, st2x, st2y, false)
input:update()
local act2Down = fe:renderMenu(1 / 60, input, W, H)
router:injectTouch("ended", 19, st2x, st2y, false)
input:update()
local act2 = fe:renderMenu(1 / 60, input, W, H)
check("second touch on same chapter confirms jump on release", act2Down.type == "none" and act2.type == "jump")

-- 6b. 史话页左右滑翻页
fe.screen = "history"
fe.menus:openHistory(false)
syncTouch("history", nil, 1)
fe:renderMenu(1 / 60, input, W, H)
local startHistIdx = fe.menus.historyCardIndex
router:injectTouch("began", 40, 720, 360, false)
input:update()
fe:renderMenu(1 / 60, input, W, H)
router:injectTouch("moved", 40, 560, 360, false)
input:update()
fe:renderMenu(1 / 60, input, W, H)
router:injectTouch("ended", 40, 560, 360, false)
input:update()
fe:renderMenu(1 / 60, input, W, H)
check("history screen swipe left advances card", fe.menus.historyCardIndex == startHistIdx + 1)

-- 6c. P0/P1/P2 专项验收：开火取消圈、摇杆 20° 轴向防串道、纯纵深轻步、随身战备、换弹取消/弹包、工台二段、静默房精简、竖屏下屏换弹大盘
fe.screen = "play"
fe:bindPlay(pStreet, W, H)
local ctxFireTest = syncTouch("play", pStreet, 1, streetRun)
local fireBtn = findBtn(ctxFireTest, "fire")
local fireCancel = ctxFireTest.fireCancelCenter
router:injectTouch("began", 41, fireBtn.x, fireBtn.y, false)
input:update()
check("fire button touch-down previews aim without premature shot", not input.fire.pressed)
router:injectTouch("moved", 41, fireCancel.x, fireCancel.y, false)
input:update()
router:injectTouch("ended", 41, fireCancel.x, fireCancel.y, false)
input:update()
check("dragging fire button into cancel ring aborts shot cleanly", not input.fire.pressed)

-- 摇杆轻微 18° 斜推保持纯横走不误串纵深
router:injectTouch("began", 42, 150, 150, false)
router:injectTouch("moved", 42, 210, 170, false)
input:update()
check("shallow 18-deg joystick slant stays pure horizontal without depth drift", input.moveX == 1 and input.moveY == 0)
router:injectTouch("ended", 42, 210, 170, false)
input:update()

-- 小满纯纵深内圈轻步 + 博物馆静默房无开火钮 + 博物馆西窗灯交互钮高亮
fe:bindPlay(pVillage, W, H)
syncTouch("play", pVillage, 1)
router:injectTouch("began", 43, 150, 150, false)
router:injectTouch("moved", 43, 150, 122, false)
input:update()
check("child pure-depth inner ring triggers slow walk", input.moveX == 0 and input.moveY == 1 and input.cover.held)
router:injectTouch("ended", 43, 150, 122, false)
input:update()

-- 空村直接拖动舞台画面即可瞄投（无需按投瓶钮）
pVillage.hasBottle = true
pVillage.bottleFly = nil
pVillage.aimHold = 0
syncTouch("play", pVillage, 1)
router:injectTouch("began", 44, 780, 260, false)
for _ = 1, 10 do
	syncTouch("play", pVillage, 1)
	router:injectTouch("moved", 44, 790, 260, false)
	input:update()
	pVillage.aimX = input.mx
	pVillage.aimY = input.my
	input:beginStep(true)
	pVillage:update(1 / 60, input)
	input:endStep()
end
check("direct stage drag builds bottle aimHold without pressing bottle button", pVillage.aimHold >= 0.12)
router:injectTouch("ended", 44, 790, 260, false)
input:update()
input:beginStep(true)
pVillage:update(1 / 60, input)
input:endStep()
check("direct stage release throws bottle cleanly", (not pVillage.hasBottle) and pVillage.bottleFly ~= nil)

local pMuseum = new(play.Play, rooms.MUSEUM_ROOM)
pMuseum.phase = "museum-hall"
pMuseum.player.x = pMuseum.ox + 1245
fe:bindPlay(pMuseum, W, H)
local ctxMuseum = syncTouch("play", pMuseum, 1)
local museumInter = findBtn(ctxMuseum, "interact")
check("museum peaceful room hides combat fire/cover buttons and lights up lamp interact",
	findBtn(ctxMuseum, "fire") == nil and findBtn(ctxMuseum, "cover") == nil
	and museumInter ~= nil and museumInter.label == "转灯" and museumInter.highlighted)

-- 护送段随身战备独立钮 + 换弹盘收起与备用弹包 + 工台二段确认
local pEsc3 = new(play.Play, rooms.ESCORT3_ROOM, nil, escRun)
pEsc3.talentModalActive = false
pEsc3.run.inventory.shield = 1
pEsc3.run.inventory.ammo = 1
pEsc3.run.inventory.wood = 1
pEsc3.run.inventory.bell = 1
fe:bindPlay(pEsc3, W, H)
local ctxTac = syncTouch("play", pEsc3, 1, escRun)
local tacZone = findZone(ctxTac, "tactical:use")
check("escort room exposes dedicated tactical:use consumable zone", tacZone ~= nil)
check("useTacticalItem deploys braced shield directly", pEsc3:useTacticalItem() and pEsc3.bracedShield ~= nil)

fe.contract:submitIntent(pEsc3, { kind = "reloadOpen" })
syncTouch("play", pEsc3, 1, escRun)
fe:renderPlay(1 / 60, pEsc3, input, W, H)
check("reload wheel supports ammo-pack instant close intent",
	fe.contract:submitIntent(pEsc3, { kind = "reloadUseAmmo" }) and not pEsc3.reloadOpen and pEsc3.run.inventory.ammo == 0)

-- 竖屏掌机台：换弹大九宫格映射 + 掩体/蹲伏移至右手区
local vpPort = platform.computeStageViewport(430, 932)
input:setStageViewport(vpPort)
fe:setStagePlacement(vpPort)
pEsc3.reloadPendingEffect = ""
local ctxPortNorm = ctrl:syncContext({
	viewport = vpPort, mode = 1, screen = "play", play = pEsc3, run = escRun, cam = fe.cam,
	overlayActive = true, allowAutoGameplayTouch = true, allowMouseOnOverlay = false,
	showWebTopPills = false, canToggleFullscreen = false, router = router,
	assistHintsEnabled = false, isMuted = false, isFullscreen = false, storyTalentBoxes = {}, dt = 1 / 60,
})
local portCover = findBtn(ctxPortNorm, "cover")
check("portrait soldier places cover button on right-hand side",
	portCover ~= nil and portCover.x > (vpPort.fullW / vpPort.portraitScale) * 0.5)

fe.contract:submitIntent(pEsc3, { kind = "reloadOpen" })
fe:renderPlay(1 / 60, pEsc3, input, vpPort.stageW, vpPort.stageH)
local ctxPortReload = ctrl:syncContext({
	viewport = vpPort, mode = 1, screen = "play", play = pEsc3, run = escRun, cam = fe.cam,
	overlayActive = true, allowAutoGameplayTouch = true, allowMouseOnOverlay = false,
	showWebTopPills = false, canToggleFullscreen = false, router = router,
	assistHintsEnabled = false, isMuted = false, isFullscreen = false, storyTalentBoxes = {},
	reloadWheelLayout = fe:getReloadWheelLayout(), dt = 1 / 60,
})
check("portrait reload modal builds lower-deck 3x3 pad and cancel zone",
	ctxPortReload.portraitReloadPad ~= nil and findZone(ctxPortReload, "reload:cancel") ~= nil)
local portDeckTopOv = (vpPort.portraitUi and vpPort.controlDeckTop > 0 and vpPort.controlDeckTop or vpPort.deckH) / math.max(0.25, vpPort.portraitScale)
check("portrait reload pad stays strictly below controlDeckTop (no info-band leak)",
	ctxPortReload.portraitReloadPad.rect.y + ctxPortReload.portraitReloadPad.rect.height <= portDeckTopOv + 1)
fe.contract:submitIntent(pEsc3, { kind = "reloadCancel" })

-- 切回横屏供后续用例继续
input:setStageViewport(vp)
fe:setStagePlacement(vp)
fe:bindPlay(pEsc, W, H)

-- 7. 男主线肉鸽「折戟山道」轮回小结触控热区：重整再赴 / 返回标题
fe.screen = "play"
pEsc.hp = 0
pEsc:campaignFailed()
check("escort defeat opens death summary modal", pEsc.escortFailed == true)
local dBoxes = fe:getEscortDeathBoxes(pEsc, W, H)
local ctxDeath = syncTouch("play", pEsc, 1, escRun, {}, dBoxes)
local retryZ = findZone(ctxDeath, "escort:retry")
local titleZ = findZone(ctxDeath, "escort:title")
check("escort death summary exposes retry and title touch zones", retryZ ~= nil and titleZ ~= nil)
router:injectTouch("began", 20, retryZ.rect.x + 20, retryZ.rect.y + 20, false)
router:injectTouch("ended", 20, retryZ.rect.x + 20, retryZ.rect.y + 20, false)
input:update()
check("tapping escort:retry emits zoneTap without firing", input.touchZoneTap == "escort:retry" and not input.fire.pressed)

-- 7b. 演练关快捷钮与随用随教卡关闭钮：rectZones 注册 + 触屏 zoneTap 不误射
local RectCtor = Dora.Rect
local ctxQuick = ctrl:syncContext({
	viewport = vp, mode = 1, screen = "play", play = pEsc, run = escRun, cam = fe.cam,
	overlayActive = true, allowAutoGameplayTouch = true, allowMouseOnOverlay = false,
	showWebTopPills = false, canToggleFullscreen = false, router = router,
	assistHintsEnabled = true, isMuted = false, isFullscreen = false, storyTalentBoxes = {},
	tutorialQuick = { reset = RectCtor(W - 210, H - 120, 78, 26), skip = RectCtor(W - 120, H - 120, 78, 26) },
	jitTipClose = RectCtor(W - 110, H - 300, 62, 22),
	dt = 1 / 60,
})
check("tutorial quick buttons register touch zones",
	findZone(ctxQuick, "tutorial:reset") ~= nil and findZone(ctxQuick, "tutorial:skip") ~= nil)
check("jit tip close registers touch zone", findZone(ctxQuick, "jit:dismiss") ~= nil)
local skipZ = findZone(ctxQuick, "tutorial:skip")
router:injectTouch("began", 33, skipZ.rect.x + 10, skipZ.rect.y + 10, false)
router:injectTouch("ended", 33, skipZ.rect.x + 10, skipZ.rect.y + 10, false)
input:update()
check("tapping tutorial:skip emits zoneTap without firing",
	input.touchZoneTap == "tutorial:skip" and not input.fire.pressed)

-- 8. 触控配置切换与 BackButton 状态机（依托 app.start 完整钩子）
local origOpacity = router.settings.touchOpacity
router:cycleOpacity()
check("touch opacity cycles cleanly", router.settings.touchOpacity ~= origOpacity)
router:cycleScale()
router:toggleAimAssist()
router:toggleAimAssist()
check("touch aimAssist toggles cleanly", router.settings.aimAssist == true)

local app = require("Script.watch.app")
local appRoot = Dora.Node()
app.start(appRoot, 1, "play")
local hook = package.loaded["watch.fe"]
local appTouch = package.loaded["watch.touch"]
local appGamepad = package.loaded["watch.gamepad"]
check("app exposes watch.touch and watch.gamepad hooks on android target",
	appTouch ~= nil and appGamepad ~= nil and hook.getTargetId() == "android")
-- 验证手柄输入自动切入手柄态并在游戏触控后切回触屏态
local appInput = package.loaded["watch.input"]
appInput:setModePref("auto")
hook.setGamepadSim({ a = true })
appInput:update()
check("android auto-switches to gamepad mode on controller input", appInput:isGamepadMode() and not appInput:shouldShowTouchControls())
hook.setGamepadSim({})
appInput:update()
hook.setGamepadSim(nil)
hook.setInputMode("touch")
local appPlay = hook.getPlay()
check("app play starts unpaused", appPlay ~= nil and not appPlay.paused)
hook.handleBackButton()
check("BackButton during play pauses game", appPlay.paused == true)
hook.handleBackButton()
local appFe = hook.getFrontend()
local resumeAct = appFe:renderPlay(1 / 60, appPlay, appInput, W, H)
check("BackButton during pause emits resume", resumeAct.type == "resume")

-- 模拟切后台释放全部触点
hook.setInputMode("touch")
hook.injectTouch("began", 30, 150, 150, false)
hook.injectTouch("moved", 30, 200, 150, false)
appTouch:releaseAll(true)
appInput:update()
check("background releaseAll clears stick completely", appInput.moveX == 0 and appInput.moveY == 0)

-- 端到端 app.ts 锁模验证：锁定触屏后，局内键盘快捷键（E/Space/Escape/1）彻底不穿透
appPlay.paused = false
appFe.screen = "play"
appInput:setModePref("touch")
appInput:consumeEdges()
appInput.pickRoom = 0
appRoot:emit("KeyDown", "Space")
appRoot:emit("KeyDown", "E")
appRoot:emit("KeyDown", "Escape")
appRoot:emit("KeyDown", "1")
appInput:update(1 / 60)
check("app.ts blocks gameplay keyboard shortcuts (Space/E/Esc/1) when locked to touch",
	appInput:isTouchMode()
	and (not appInput.jump.pressed)
	and (not appInput.interact.pressed)
	and (not appInput.pause.pressed)
	and appInput.pickRoom == 0)
appRoot:emit("KeyUp", "Space")
appRoot:emit("KeyUp", "E")
appRoot:emit("KeyUp", "Escape")
appRoot:emit("KeyUp", "1")
appInput:consumeEdges()

-- 端到端自动模式验证：未锁定时首按 Space 不丢键并自动切入 kbm
appInput:setModePref("auto")
appInput:setInputMode("touch")
appInput:consumeEdges()
appRoot:emit("KeyDown", "Space")
appInput:update(1 / 60)
check("app.ts auto mode keeps Space first-tap and switches touch -> kbm",
	appInput:isKbmMode() and appInput.jump.pressed)
appRoot:emit("KeyUp", "Space")
appInput:consumeEdges()
appInput:update(1 / 60)

-- 端到端 P0 Android 防变砖：锁定 kbm 后进入设置页，真手指点第 0 行「锁定操作模式」直接解锁回 auto
local vpApp = hook.applyViewportForTest(1280, 720)
appInput:setModePref("kbm")
hook.setScreen("settings")
appInput:syncFrame({
	viewport = vpApp,
	mode = 1,
	screen = "settings",
	play = appPlay,
	run = nil,
	cam = nil,
	input = appInput,
	assistHintsEnabled = false,
	isMuted = false,
	isFullscreen = false,
	storyTalentBoxes = {},
	settingsOpen = true,
	dt = 1 / 60,
})
appFe:renderMenu(1 / 60, appInput, 1280, 720)
check("android settings enters cleanly while locked to kbm",
	appInput:isModeLocked() and appInput.settings.modePref == "kbm" and appInput:isKbmMode())
-- 设置页第 0 行在 y = (720 - 56 - 58) = 606 附近，中心 x = 640
hook.injectTouch("began", 31, 640, 620, false)
appInput:update(1 / 60)
appFe:renderMenu(1 / 60, appInput, 1280, 720)
hook.injectTouch("ended", 31, 640, 620, false)
appInput:update(1 / 60)
check("android locked kbm can be unlocked by finger tap on settings row 0 (anti-brick e2e)",
	(not appInput:isModeLocked()) and appInput.settings.modePref == "auto" and appInput:isKbmMode())
hook.applyViewportForTest(nil, nil)

package.loaded["watch.target"] = nil
targetMod.resetActiveTarget()
appRoot:cleanup()
root:cleanup()
print("TOUCH INPUT VERIFY PASS " .. pass .. " / FAIL 0")
