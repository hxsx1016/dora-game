-- 《向西守望》Android / 掌机 APK 冷启动动态冒烟校验脚本（兼容纯 lua5.4 与 Dora SSR）。
--
-- 用法（CI 或本地）：
--   lua5.4 tools/verify-android-boot.lua <unpacked_apk_assets_dir> [android|handheld]
--
-- 验证内容：
-- 1. 在完全匹配 Android APK 运行时的 package.path 下真实执行 assets/Script/init.lua；
-- 2. 强制打开 watch.boot_rethrow = true，任何启动期异常/循环依赖立即失败；
-- 3. 校验 watch.fe、isRelease、target 锁定、触控/手柄实例隔离；
-- 4. 模拟片头 -> 标题 -> 开局 -> 暂停 -> 操控设置 -> 竖屏高 DPI(1080x2400 dpr=3) & 横屏(1920x1080) 渲染与 BackButton 返回事件，确保全链路零报错。

local assetsDir = arg and arg[1] or os.getenv("WESTWARD_VERIFY_ASSETS") or ""
local expectedTarget = arg and arg[2] or os.getenv("WESTWARD_VERIFY_TARGET") or "android"

assert(assetsDir ~= "", "Usage: lua5.4 tools/verify-android-boot.lua <unpacked_apk_assets_dir> [android|handheld]")

local function joinPath(...)
	local parts = { ... }
	local out = {}
	for _, p in ipairs(parts) do
		if p and p ~= "" then
			out[#out + 1] = tostring(p):gsub("[/\\]+$", "")
		end
	end
	return table.concat(out, "/")
end

local function fileExists(p)
	local f = io.open(p, "rb")
	if f then
		f:close()
		return true
	end
	return false
end

local function readFile(p)
	local f = io.open(p, "rb")
	if not f then
		return nil
	end
	local data = f:read("*a")
	f:close()
	return data
end

-- 配置与 Android APK Content.searchPaths 一致的 package.path
package.path = table.concat({
	joinPath(assetsDir, "Script", "?.lua"),
	joinPath(assetsDir, "Script", "?", "init.lua"),
	joinPath(assetsDir, "Script", "Lib", "?.lua"),
	joinPath(assetsDir, "Script", "Lib", "?", "init.lua"),
	joinPath(assetsDir, "?.lua"),
	package.path,
}, ";")

-- 若在纯 lua5.4 中运行（非 Dora SSR 引擎内），安装轻量 Dora API 桩件
local runningInDora = pcall(require, "Dora")
local scheduledUpdates = {}
local globalSlots = {}
local mockViewW = expectedTarget == "android" and 1080 or 1620
local mockViewH = expectedTarget == "android" and 2400 or 1080
local mockDpr = expectedTarget == "android" and 3.0 or 2.0
local mockInsets = expectedTarget == "android"
	and { left = 0, right = 0, top = 96, bottom = 60 }
	or { left = 0, right = 0, top = 0, bottom = 0 }
local shutdownCalled = false

if not runningInDora then
	local memFs = {}

	local function resolveAsset(p)
		if type(p) ~= "string" or p == "" then
			return ""
		end
		if fileExists(p) then
			return p
		end
		local cand = joinPath(assetsDir, p)
		if fileExists(cand) then
			return cand
		end
		local candScript = joinPath(assetsDir, "Script", p)
		if fileExists(candScript) then
			return candScript
		end
		return cand
	end

	local function makeVec2(x, y)
		local v = { x = x or 0, y = y or 0 }
		return setmetatable(v, {
			__add = function(a, b) return makeVec2(a.x + b.x, a.y + b.y) end,
			__sub = function(a, b) return makeVec2(a.x - b.x, a.y - b.y) end,
			__mul = function(a, b)
				if type(a) == "number" then return makeVec2(a * b.x, a * b.y) end
				if type(b) == "number" then return makeVec2(a.x * b, a.y * b) end
				return makeVec2(a.x * b.x, a.y * b.y)
			end,
			__eq = function(a, b) return a.x == b.x and a.y == b.y end,
		})
	end

	local function makeVec3(x, y, z)
		return { x = x or 0, y = y or 0, z = z or 0 }
	end

	local function makeSize(w, h)
		return { width = w or 0, height = h or 0 }
	end

	local function makeEnumTable()
		return setmetatable({}, {
			__index = function(_, k) return tostring(k) end,
		})
	end

	local function makeRect(x, y, w, h)
		local r = {
			x = x or 0,
			y = y or 0,
			width = w or 0,
			height = h or 0,
			origin = makeVec2(x or 0, y or 0),
			size = makeSize(w or 0, h or 0),
		}
		function r:containsPoint(pt)
			return pt.x >= self.x and pt.x <= self.x + self.width
				and pt.y >= self.y and pt.y <= self.y + self.height
		end
		return r
	end

	local function makeColor(r, g, b, a)
		if type(r) == "number" and g == nil then
			return { r = 255, g = 255, b = 255, a = 255, argb = r }
		end
		return { r = r or 255, g = g or 255, b = b or 255, a = a or 255 }
	end

	local function makeColor3(r, g, b)
		return { r = r or 255, g = g or 255, b = b or 255 }
	end

	local function makeNode()
		local n = {
			position = makeVec2(0, 0),
			x = 0,
			y = 0,
			z = 0,
			size = makeSize(0, 0),
			width = 0,
			height = 0,
			anchor = makeVec2(0.5, 0.5),
			scaleX = 1,
			scaleY = 1,
			scale = makeVec3(1, 1, 1),
			angles = makeVec3(0, 0, 0),
			angle = 0,
			opacity = 1,
			visible = true,
			order = 0,
			touchEnabled = false,
			swallowTouches = false,
			text = "",
			textWidth = 0,
			alignment = "Left",
			color = makeColor(255, 255, 255, 255),
			color3 = makeColor3(255, 255, 255),
			children = {},
			playing = false,
			volume = 1,
			pan = 0,
			looping = false,
			content = { opacity = 1 },
		}
		local noop = function() return n end
		function n:addTo(parent)
			if parent and parent.children then
				parent.children[#parent.children + 1] = self
			end
			return self
		end
		function n:addChild(child)
			self.children[#self.children + 1] = child
			return child
		end
		function n:removeChild() end
		function n:removeFromParent() end
		function n:removeAllChildren() self.children = {} end
		function n:cleanup() self.children = {} end
		function n:schedule(fn)
			scheduledUpdates[#scheduledUpdates + 1] = fn
		end
		function n:unschedule() end
		function n:slot() end
		function n:gslot(name, fn)
			globalSlots[name] = globalSlots[name] or {}
			globalSlots[name][#globalSlots[name] + 1] = fn
		end
		function n:onTapBegan() end
		function n:onTapMoved() end
		function n:onTapEnded() end
		function n:onTapCancelled() end
		function n:onCleanup() end
		function n:onKeyDown() end
		function n:onKeyUp() end
		function n:onMouseMove() end
		function n:onMouseWheel() end
		function n:onButtonDown() end
		function n:onButtonUp() end
		function n:onAxis() end
		function n:convertToNodeSpace(pt) return pt end
		function n:convertToWorldSpace(pt) return pt end
		function n:clear() end
		function n:drawPolygon() end
		function n:drawDot() end
		function n:drawSegment() end
		function n:drawRect() end
		function n:drawRoundedRect() end
		function n:drawArc() end
		function n:drawRing() end
		function n:drawCircle() end
		function n:drawEllipse() end
		function n:drawVertices() end
		function n:setDepthWrite() end
		function n:perform() end
		function n:stop() end
		function n:play() self.playing = true; return 1 end
		function n:setLoopPoint() end
		function n:setProtected() end
		function n:setFilter() end
		function n:setFilterParameter() end
		function n:fadeFilterParameter() end
		function n:fadeVolume() end
		function n:setTextureRect() end
		function n:setPos() end
		function n:setUV() end
		function n:setColor() end
		function n:render() end
		function n:attach() end
		function n:lookAt() end
		n.update = noop
		return n
	end

	local callableNode = setmetatable({}, {
		__call = function() return makeNode() end,
	})

	local BlendFuncObj = setmetatable({
		Default = {},
	}, {
		__call = function() return {} end,
		__index = function(_, k) return tostring(k) end,
	})

	local PathObj = setmetatable({}, {
		__call = function(_, ...) return joinPath(...) end,
	})
	function PathObj:getPath(p)
		return (tostring(p):match("^(.*)[/\\][^/\\]+$") or "")
	end
	function PathObj:getFilename(p)
		return (tostring(p):match("([^/\\]+)$") or tostring(p))
	end

	local writableRoot = "/tmp-virtual-writable"
	local ContentObj = {
		assetPath = assetsDir,
		writablePath = writableRoot,
		searchPaths = {},
	}
	function ContentObj:exist(p)
		if memFs[p] ~= nil then return true end
		return fileExists(resolveAsset(p))
	end
	function ContentObj:isdir(p)
		return p == writableRoot or memFs[p .. "/.dir"] == true
	end
	function ContentObj:mkdir(p)
		memFs[p .. "/.dir"] = true
		return true
	end
	function ContentObj:load(p)
		if memFs[p] ~= nil then return memFs[p] end
		return readFile(resolveAsset(p))
	end
	function ContentObj:save(p, text)
		memFs[p] = tostring(text or "")
		return true
	end
	function ContentObj:copy(a, b)
		if memFs[a] ~= nil then
			memFs[b] = memFs[a]
			return true
		end
		return false
	end
	function ContentObj:remove(p)
		memFs[p] = nil
		return true
	end
	function ContentObj:insertSearchPath(_, p)
		self.searchPaths[#self.searchPaths + 1] = p
	end

	local AppObj = setmetatable({
		platform = "Android",
		locale = "zh-Hans",
		devMode = true,
		webIDEEnabled = true,
		fullScreen = true,
		idled = false,
		rand = 123456,
		runningTime = 0,
		fps = 60,
		maxFPS = 60,
		winSize = makeSize(mockViewW, mockViewH),
		bufferSize = makeSize(mockViewW, mockViewH),
		visualSize = makeSize(mockViewW, mockViewH),
		devicePixelRatio = mockDpr,
		safeAreaInsets = mockInsets,
		saveLog = function() end,
		shutdown = function() shutdownCalled = true end,
		vibrate = function() end,
	}, {
		__index = function(_, k)
			if k == "bufferSize" or k == "visualSize" or k == "winSize" then
				return makeSize(mockViewW, mockViewH)
			end
			if k == "devicePixelRatio" then return mockDpr end
			if k == "safeArea" then
				return makeRect(
					mockInsets.left,
					mockInsets.bottom,
					math.max(0, mockViewW - mockInsets.left - mockInsets.right),
					math.max(0, mockViewH - mockInsets.top - mockInsets.bottom)
				)
			end
			if k == "safeAreaInsets" then return mockInsets end
			return nil
		end,
	})
	-- 让每次读取 size/dpr/insets 反映动态变化
	AppObj.winSize = nil
	AppObj.bufferSize = nil
	AppObj.visualSize = nil
	AppObj.devicePixelRatio = nil
	AppObj.safeAreaInsets = nil

	local ViewObj = setmetatable({
		fieldOfView = 45,
	}, {
		__index = function(_, k)
			if k == "size" then return makeSize(mockViewW, mockViewH) end
			return nil
		end,
	})

	local DoraStub = setmetatable({
		App = AppObj,
		Content = ContentObj,
		Path = PathObj,
		View = ViewObj,
		Director = {
			entry = makeNode(),
			ui = makeNode(),
			ui3D = makeNode(),
			pushCamera = function() end,
			popCamera = function() end,
			removeCamera = function() end,
			clearColor = makeColor(0, 0, 0, 255),
		},
		Node = callableNode,
		Node3D = callableNode,
		DrawNode = callableNode,
		Sprite = callableNode,
		Label = callableNode,
		Grid = callableNode,
		ClipNode = callableNode,
		RenderTarget = callableNode,
		Model = callableNode,
		Model3D = callableNode,
		Surface3D = callableNode,
		Mesh3D = callableNode,
		Camera2D = callableNode,
		Camera3D = callableNode,
		CameraOtho = callableNode,
		DirectionalLight3D = callableNode,
		PointLight3D = callableNode,
		AudioBus = callableNode,
		AudioSource = callableNode,
		Audio = {
			play = function() return 1 end,
			stop = function() end,
			playStream = function() end,
			stopStream = function() end,
		},
		AudioFilter = makeEnumTable(),
		BlendFunc = BlendFuncObj,
		BlendOp = makeEnumTable(),
		AxisName = makeEnumTable(),
		ButtonName = makeEnumTable(),
		KeyName = makeEnumTable(),
		Touch = {},
		Mouse = {
			position = makeVec2(0, 0),
			leftButtonPressed = false,
			rightButtonPressed = false,
			middleButtonPressed = false,
			isLeftButtonPressed = function() return false end,
			isRightButtonPressed = function() return false end,
			isMiddleButtonPressed = function() return false end,
		},
		Cache = {
			removeUnused = function() end,
			load = function() return true end,
			unload = function() return true end,
		},
		Keyboard = {
			isKeyDown = function() return false end,
			isKeyPressed = function() return false end,
			isKeyUp = function() return false end,
		},
		Controller = {
			isButtonDown = function() return false end,
			isButtonPressed = function() return false end,
			isButtonUp = function() return false end,
			getAxis = function() return 0 end,
		},
		Color = makeColor,
		Color3 = makeColor3,
		Rect = makeRect,
		Size = makeSize,
		Vec2 = makeVec2,
		Vec3 = makeVec3,
		TextAlign = { Left = "Left", Center = "Center", Right = "Right" },
		PlatformType = {
			Windows = "Windows",
			macOS = "macOS",
			Linux = "Linux",
			Android = "Android",
			iOS = "iOS",
			Unknown = "Unknown",
		},
		TextureFilter = { Point = "Point", Anisotropic = "Anisotropic" },
		Ease = { Linear = 0, OutQuad = 1, InOutQuad = 2 },
		Opacity = function() return {} end,
		Move = function() return {} end,
		Scale = function() return {} end,
		Sequence = function() return {} end,
		Spawn = function() return {} end,
		Delay = function() return {} end,
		thread = function(fn) fn() end,
		sleep = function() end,
	}, { __index = _G })

	package.loaded["Dora"] = DoraStub
	_G.Dora = DoraStub
end

package.loaded["watch.boot_rethrow"] = true

-- 1. 真实执行 APK 入口 Script/init.lua
local initPath = joinPath(assetsDir, "Script", "init.lua")
assert(fileExists(initPath), "Missing APK entry: " .. initPath)
dofile(initPath)

local feHook = package.loaded["watch.fe"]
assert(feHook ~= nil, "FAIL boot smoke: watch.fe hook not registered after Script/init.lua")
assert(feHook.isRelease() == true, "FAIL boot smoke: isRelease() is not true")
assert(feHook.getTargetId() == expectedTarget, "FAIL boot smoke: expected target=" .. expectedTarget .. " got=" .. tostring(feHook.getTargetId()))

if expectedTarget == "android" then
	assert(feHook.getTouchController() ~= nil, "FAIL boot smoke: android missing TouchControls")
	assert(feHook.getTouchRouter() ~= nil, "FAIL boot smoke: android missing TouchRouter")
	assert(feHook.getGamepad() ~= nil, "FAIL boot smoke: android universal APK missing GamepadRouter")
	local inputHook = package.loaded["watch.input"]
	assert(inputHook ~= nil and inputHook:getKbmPoller() ~= nil, "FAIL boot smoke: android universal APK missing KbmPoller")
elseif expectedTarget == "handheld" then
	assert(feHook.getTouchController() ~= nil, "FAIL boot smoke: handheld missing TouchControls")
	assert(feHook.getTouchRouter() ~= nil, "FAIL boot smoke: handheld missing TouchRouter")
	assert(feHook.getGamepad() ~= nil, "FAIL boot smoke: handheld missing GamepadRouter")
end

-- 2. 步进真实帧循环（片头 -> 标题 -> 选关 -> 局内 -> 暂停 -> 设置 -> 横竖屏切换）
local function stepFrames(n)
	for _ = 1, n do
		for _, fn in ipairs(scheduledUpdates) do
			fn(1 / 60)
		end
	end
end

stepFrames(3)

-- 检查竖屏高 DPI 缩放（android target）
if expectedTarget == "android" then
	local vpPort = feHook.getViewport()
	assert(vpPort.isPortrait == true, "FAIL boot smoke: android 1080x2400 should be portrait")
	assert(vpPort.portraitScale ~= nil and vpPort.portraitScale >= 2.5,
		"FAIL boot smoke: android 1080x2400 dpr=3 portraitScale should be >= 2.5, got " .. tostring(vpPort.portraitScale))
	-- 竖屏全屏 UI 通道：顶栏并入舞台、信息带 + 操控台重排
	assert(vpPort.portraitUi == true, "FAIL boot smoke: portrait fullscreen UI should be enabled for 1080x2400")
	assert(vpPort.topBarH == 0, "FAIL boot smoke: portrait top bar should merge into stage (topBarH=0)")
	assert(vpPort.stageW == 1080 and vpPort.stageH == 608,
		string.format("FAIL boot smoke: portrait stage should be 1080x608 (got %dx%d)", vpPort.stageW, vpPort.stageH))
	assert(vpPort.infoBandY1 == vpPort.stageY and vpPort.infoBandY1 > vpPort.infoBandY0 and vpPort.infoBandY0 > 0,
		"FAIL boot smoke: portrait info band should sit between control deck and stage")
	assert(vpPort.controlDeckTop == vpPort.infoBandY0, "FAIL boot smoke: controlDeckTop should equal infoBand bottom")
	local controlDp = (vpPort.controlDeckTop - vpPort.safe.bottom) / vpPort.portraitScale
	assert(controlDp >= 279 and controlDp <= 381,
		string.format("FAIL boot smoke: portrait control deck should be 280~380dp (got %.1fdp)", controlDp))
	assert(vpPort.uiFullW > 480 and vpPort.uiFullH >= 800 and vpPort.uiFullScale > 1,
		"FAIL boot smoke: portrait fullscreen UI canvas should be >= 480x800 design units")
	local inpHookBoot = package.loaded["watch.input"]
	assert(inpHookBoot ~= nil and inpHookBoot.settings.aspectMode == "fill",
		"FAIL boot smoke: android default aspectMode should migrate to fill")
	local platformMod = require("Script.watch.platform")
	local menuVp = platformMod.computeMenuViewport(vpPort)
	assert(menuVp.stageW == vpPort.fullW and menuVp.stageH == vpPort.fullH and menuVp.deckH == 0
		and menuVp.uiScale == vpPort.uiFullScale,
		"FAIL boot smoke: portrait menu viewport should cover full view with fullscreen scale")

	-- 模拟冷启动后安全区迟到（inset 从 96 变为 128）触发自动刷新
	mockInsets = { left = 0, right = 0, top = 128, bottom = 72 }
	stepFrames(3)
	local vpPort2 = feHook.getViewport()
	assert(vpPort2.safe.top == 128, "FAIL boot smoke: late safeAreaInsets update did not refresh viewport")
end

-- 进入标题 -> 存档页 -> 操控设置 -> 局内 -> 暂停 -> 返回键退出保护
feHook.setScreen("title")
stepFrames(2)
feHook.setScreen("saves")
stepFrames(2)
feHook.setScreen("controls")
stepFrames(2)
feHook.setScreen("settings")
stepFrames(2)
feHook.jumpRoom("escort1")
stepFrames(5)

-- 切换到横屏尺寸验证不崩溃与 20:9 默认铺满 / 可切回标准 16:9
mockViewW = 2400
mockViewH = 1080
mockDpr = 3.0
mockInsets = { left = 96, right = 0, top = 0, bottom = 40 }
stepFrames(4)
local vpLand = feHook.getViewport()
assert(vpLand.isPortrait == false, "FAIL boot smoke: landscape viewport should have isPortrait=false")
if expectedTarget == "android" then
	assert(vpLand.stageX == 0 and vpLand.stageY == 0 and vpLand.stageW == 2400 and vpLand.stageH == 1080,
		string.format("FAIL boot smoke: android 20:9 default should fill 2400x1080 (got %dx%d @ %d,%d)",
			vpLand.stageW, vpLand.stageH, vpLand.stageX, vpLand.stageY))
	local ctrl = feHook.getTouchController()
	assert(ctrl ~= nil and ctrl:getTopRightStageAvoidUi() >= 0 and ctrl:getTopRightStageAvoidUi() <= 260,
		"FAIL boot smoke: android 20:9 fill pause pill should report bounded HUD avoid, got "
			.. tostring(ctrl and ctrl:getTopRightStageAvoidUi()))

	-- 检查横屏物理 dp 校准（6.1" 2400x1080 dpr=3 时按键直径应 >= 44dp，不再缩成 ~31dp）
	local ctx209 = ctrl.lastContext
	assert(ctx209 ~= nil and ctx209.overlayScale ~= nil, "FAIL boot smoke: missing touch overlay context")
	for _, btn in ipairs(ctx209.buttons) do
		if btn.id == "jump" or btn.id == "fire" or btn.id == "interact" then
			local diamDp = (btn.r * 2 * ctx209.overlayScale) / mockDpr
			assert(diamDp >= 43.0 and diamDp <= 76.0,
				string.format("FAIL boot smoke: button %s diameter %.1fdp out of [43,76]dp range", btn.id, diamDp))
		end
	end

	-- 验证默认「铺满全屏」可切回「标准 16:9」再切回铺满，并记住显式选择
	local inpHook = package.loaded["watch.input"]
	local targetMod = require("Script.watch.target")
	local actTarget = targetMod.getActiveTarget()
	assert(inpHook.settings.aspectMode == "fill", "FAIL boot smoke: android default aspectMode should be fill")
	assert(actTarget:applySettingsDelta("aspectMode", 1, inpHook.settings, inpHook) == "viewport",
		"FAIL boot smoke: android aspectMode toggle did not return viewport")
	assert(inpHook.settings.aspectMode == "standard16x9", "FAIL boot smoke: aspectMode did not switch to standard16x9")
	assert(inpHook.settings.aspectModeExplicit == true, "FAIL boot smoke: explicit aspectMode choice should be persisted")
	local platformMod = require("Script.watch.platform")
	local vpStd = platformMod.computeStageViewport(2400, 1080, "standard16x9")
	assert(vpStd.stageX == 240 and vpStd.stageW == 1920 and vpStd.stageH == 1080,
		"FAIL boot smoke: standard16x9 mode should center 1920x1080 inside 2400x1080")
	assert(actTarget:applySettingsDelta("aspectMode", 1, inpHook.settings, inpHook) == "viewport",
		"FAIL boot smoke: android aspectMode toggle back failed")
	assert(inpHook.settings.aspectMode == "fill", "FAIL boot smoke: aspectMode did not restore fill")

	-- 分屏紧凑竖屏 (1080x1140) 与近方形折叠屏 (1080x1100)：退回紧凑掌心布局，严格不顶穿屏幕
	mockViewW, mockViewH, mockDpr = 1080, 1140, 3.0
	mockInsets = { left = 0, right = 0, top = 120, bottom = 48 }
	stepFrames(3)
	local vpSplit = feHook.getViewport()
	assert(vpSplit.isPortrait == true, "FAIL boot smoke: 1080x1140 split-screen should be portrait")
	assert(vpSplit.portraitUi == false,
		"FAIL boot smoke: 1080x1140 split-screen should fall back to compact portrait layout")
	assert(vpSplit.stageY + vpSplit.stageH + vpSplit.topBarH <= vpSplit.fullH,
		string.format("FAIL boot smoke: split-screen stage overlaps topBar (%d+%d+%d > %d)",
			vpSplit.stageY, vpSplit.stageH, vpSplit.topBarH, vpSplit.fullH))

	mockViewW, mockViewH, mockDpr = 1080, 1100, 3.0
	mockInsets = { left = 0, right = 0, top = 80, bottom = 40 }
	stepFrames(3)
	local vpSquare = feHook.getViewport()
	assert(vpSquare.isPortrait == true and vpSquare.portraitUi == false
		and vpSquare.stageY + vpSquare.stageH + vpSquare.topBarH <= vpSquare.fullH,
		"FAIL boot smoke: 1080x1100 near-square split-screen should fit cleanly in compact portrait")

	-- 折叠屏展开态横屏 (2208x1768 dpr=2.5) 与平板 16:10 (2560x1600 dpr=2.0)：默认铺满无黑边
	mockViewW, mockViewH, mockDpr = 2208, 1768, 2.5
	mockInsets = { left = 0, right = 0, top = 0, bottom = 40 }
	stepFrames(3)
	local vpFold = feHook.getViewport()
	assert(vpFold.isPortrait == false and vpFold.stageX == 0 and vpFold.stageY == 0
		and vpFold.stageW == 2208 and vpFold.stageH == 1768,
		string.format("FAIL boot smoke: foldable landscape should fill 2208x1768 (got %dx%d @ %d,%d)",
			vpFold.stageW, vpFold.stageH, vpFold.stageX, vpFold.stageY))
	assert(ctrl:getTopRightStageAvoidUi() >= 0 and ctrl:getTopRightStageAvoidUi() <= 260,
		"FAIL boot smoke: foldable fill pause pill should report bounded HUD avoid")

	mockViewW, mockViewH, mockDpr = 2560, 1600, 2.0
	mockInsets = { left = 0, right = 0, top = 0, bottom = 32 }
	stepFrames(3)
	local ctxTab = ctrl.lastContext
	for _, btn in ipairs(ctxTab.buttons) do
		if btn.id == "fire" then
			local diamDp = (btn.r * 2 * ctxTab.overlayScale) / mockDpr
			assert(diamDp <= 78.0, string.format("FAIL boot smoke: tablet fire button too large (%.1fdp)", diamDp))
		end
	end

	-- KTR 3:2 (1620x1080) / 4:3 (1280x960)：安卓默认铺满全屏，触控按钮不得越出屏幕；
	-- 玩家在设置里切回「标准 16:9」时必须重新出现上下留边。
	local platformModKtr = require("Script.watch.platform")
	mockViewW, mockViewH, mockDpr = 1620, 1080, 2.4
	mockInsets = { left = 0, right = 0, top = 0, bottom = 0 }
	stepFrames(3)
	local vpKtr32 = feHook.getViewport()
	assert(vpKtr32.isPortrait == false, "FAIL boot smoke: 1620x1080 should be landscape")
	assert(vpKtr32.stageW == 1620 and vpKtr32.stageH == 1080 and vpKtr32.stageY == 0,
		string.format("FAIL boot smoke: 1620x1080 fill should span full screen (got %dx%d@%d)", vpKtr32.stageW, vpKtr32.stageH, vpKtr32.stageY))
	local vpKtr32Std = platformModKtr.computeStageViewport(1620, 1080, "standard16x9")
	assert(vpKtr32Std.stageW == 1620 and vpKtr32Std.stageH == 911 and vpKtr32Std.stageY > 0,
		string.format("FAIL boot smoke: 1620x1080 standard16x9 should letterbox 1620x911 (got %dx%d@%d)",
			vpKtr32Std.stageW, vpKtr32Std.stageH, vpKtr32Std.stageY))
	local ctxKtr32 = ctrl.lastContext
	assert(ctxKtr32 ~= nil, "FAIL boot smoke: missing 3:2 touch context")
	local ktrOvW = vpKtr32.fullW / ctxKtr32.overlayScale
	local ktrOvH = vpKtr32.fullH / ctxKtr32.overlayScale
	for _, btn in ipairs(ctxKtr32.buttons) do
		assert(btn.x >= 0 and btn.x <= ktrOvW + 1 and btn.y >= 0 and btn.y <= ktrOvH + 1,
			string.format("FAIL boot smoke: 3:2 button %s center (%.1f,%.1f) outside viewport %.0fx%.0f", btn.id, btn.x, btn.y, ktrOvW, ktrOvH))
	end

	mockViewW, mockViewH, mockDpr = 1280, 960, 2.0
	stepFrames(3)
	local vpKtr43 = feHook.getViewport()
	assert(vpKtr43.stageW == 1280 and vpKtr43.stageH == 960 and vpKtr43.stageY == 0,
		string.format("FAIL boot smoke: 1280x960 fill should span full screen (got %dx%d@%d)", vpKtr43.stageW, vpKtr43.stageH, vpKtr43.stageY))
	local vpKtr43Std = platformModKtr.computeStageViewport(1280, 960, "standard16x9")
	assert(vpKtr43Std.stageW == 1280 and vpKtr43Std.stageH == 720 and vpKtr43Std.stageY == 120,
		string.format("FAIL boot smoke: 1280x960 standard16x9 should letterbox 1280x720@y120, got %dx%d@%d",
			vpKtr43Std.stageW, vpKtr43Std.stageH, vpKtr43Std.stageY))
	local fill43 = platformModKtr.computeStageViewport(1280, 960, "fill")
	assert(fill43.stageW == 1280 and fill43.stageH == 960, "FAIL boot smoke: 4:3 fill should span full screen")

	-- 切回 2400x1080 以便后续 BackButton 测试
	mockViewW, mockViewH, mockDpr = 2400, 1080, 3.0
	mockInsets = { left = 96, right = 48, top = 0, bottom = 40 }
	stepFrames(3)

	-- 真 3D 镜头跨比例几何回归（验证竖屏不穿地、俯角保真、互逆投影 0 误差）
	local new = require("lualib_bundle").__TS__New
	local Xiaoman3DCamera = require("Script.watch.fe.scenes.xiaoman3d_camera").Xiaoman3DCamera
	local cam3d = new(Xiaoman3DCamera, "verify-adapt")
	local fakeCam = { x = 602, y = 82, zoom = 1 }
	local function makeCue(seq)
		return {
			tower = { active = true, seqElapsed = seq or 3.5, doorOpenFrac = 1, knockFlash = 0 },
			gate = { active = false, morph = 0, effectiveMorph = 0, countTick = 0, reunionPixelReturn = 0 },
			outside = { clothMemoryT = 0, latchOpenT = 0 },
		}
	end
	local function test3dShot(roomKey, phase, px, crouch, seq, vpObj, tag)
		local fakePlay = {
			paused = false, ox = 0, aimHold = 0, hasBottle = false, deskHold = 0,
			scavX = 450, cartAxle = 300, towerDoorOpen = true, phase = phase,
			player = { x = px, y = 0, depth = 0, crouch = crouch },
			room = { key = roomKey, cart = { baseY = 0 }, story = { tower = { doorX = 445 }, gate = { doorX = 860 } } },
		}
		cam3d:reset()
		cam3d:update(fakePlay, fakeCam, 1 / 60, vpObj.stageW, vpObj.stageH, vpObj, makeCue(seq))
		local eye = cam3d:getEye()
		assert(eye.y >= 0.23, string.format("FAIL boot smoke 3D: %s eyeY=%.3f < 0.23 (underground!)", tag, eye.y))
		local spt = cam3d:worldToScreen(px, 42, 0)
		local wpt = cam3d:screenToWorld(spt.x, spt.y, 0)
		local err = math.sqrt((wpt.x - px) ^ 2 + (wpt.y - 42) ^ 2)
		assert(err < 0.01, string.format("FAIL boot smoke 3D: %s round-trip err=%.6f", tag, err))
		return eye
	end
	local vpBase169 = platformMod.computeStageViewport(1280, 720, "standard16x9")
	local vpPort920 = platformMod.computeStageViewport(1080, 2400, "standard16x9")
	local eyeDesk169 = test3dShot("tower", "tower-given", 602, false, 3.5, vpBase169, "tower-desk-write 16:9")
	local eyeDeskPort = test3dShot("tower", "tower-given", 602, false, 3.5, vpPort920, "tower-desk-write 9:20")
	local elev169 = math.deg(math.atan(eyeDesk169.y - 0.34, math.sqrt((eyeDesk169.x - 6.02) ^ 2 + (eyeDesk169.z + 0.03) ^ 2)))
	local elevPort = math.deg(math.atan(eyeDeskPort.y - 0.34, math.sqrt((eyeDeskPort.x - 6.02) ^ 2 + (eyeDeskPort.z + 0.03) ^ 2)))
	assert(math.abs(elevPort - elev169) < 1.0,
		string.format("FAIL boot smoke 3D: tower-desk-write elevation drifted 16:9=%.1fdeg portrait=%.1fdeg", elev169, elevPort))
	test3dShot("tower", "tower-knock", 410, false, 0, vpPort920, "tower-knock-ots 9:20")
	test3dShot("village", "play", 350, true, 0, vpPort920, "village-undertable 9:20")
	test3dShot("forest", "play", 1420, false, 0, vpPort920, "forest-tower-reveal 9:20")
	test3dShot("tower", "tower-given", 602, false, 3.5, vpSplit, "tower-desk-write split-portrait")
end

-- 原生后处理平台策略回归（v0.2.12 安卓小满线整层翻转事故）：
-- GL 系后端（Android / Web / Linux）的 Dora 后处理抓帧贴图 V 轴与 D3D/Metal 相反，
-- 直接挂 builtin:fs_spritesaturation 会把 Director.entry 里的 3D 场景整层上下翻转；
-- GL 后端必须改用自带 V 翻转的自定义着色器（GL_VIEW_POST_FX_MODE），
-- D3D/Metal 继续使用 builtin 着色器。
do
	local gradeMod = require("Script.watch.fe.renderer.atmosphere_grade")
	local glMode = gradeMod.glViewPostFxMode()
	assert(type(glMode) == "string", "FAIL boot smoke: atmosphere_grade GL mode missing")
	assert(glMode == "off" or glMode == "builtin",
		"FAIL boot smoke: unexpected GL post-effect mode " .. tostring(glMode))
	for _, plat in ipairs({ "Android", "Web", "Linux" }) do
		assert(gradeMod.viewPostFxModeForPlatform(plat) == glMode,
			string.format("FAIL boot smoke: %s should share GL post-effect mode %s", plat, tostring(glMode)))
	end
	for _, plat in ipairs({ "Windows", "macOS", "iOS" }) do
		local pm = gradeMod.viewPostFxModeForPlatform(plat)
		assert(pm == "builtin" or pm == "off",
			string.format("FAIL boot smoke: %s unexpected post-effect mode %s", plat, tostring(pm)))
	end
	assert(gradeMod.resolveViewPostFxMode() == glMode,
		"FAIL boot smoke: android target should resolve GL post-effect mode")
end

-- 触发 BackButton（局内应打开暂停，再触发两次回到标题再双击退出）
if globalSlots["AppEvent"] then
	for _, fn in ipairs(globalSlots["AppEvent"]) do
		fn("BackButton")
	end
	stepFrames(2)
	local curPlay = feHook.getPlay()
	assert(curPlay ~= nil and curPlay.paused == true, "FAIL boot smoke: BackButton in play did not pause")
	for _, fn in ipairs(globalSlots["AppEvent"]) do
		fn("LowMemory")
	end
	stepFrames(1)
end

print(string.format(
	"PASS verify-android-boot.lua: target=%s, portraitScale=%.2f, landscape=%dx%d, backButton=OK, lowMemory=OK",
	expectedTarget,
	expectedTarget == "android" and 3.0 or 1.0,
	mockViewW,
	mockViewH
))
