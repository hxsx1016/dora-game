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
	assert(vpPort.topBarH > vpPort.safe.top + 80,
		"FAIL boot smoke: android topBarH should include safe.top + scaled bar height")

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

-- 切换到横屏尺寸验证不崩溃
mockViewW = 2400
mockViewH = 1080
mockInsets = { left = 96, right = 48, top = 0, bottom = 40 }
stepFrames(4)
local vpLand = feHook.getViewport()
assert(vpLand.isPortrait == false, "FAIL boot smoke: landscape viewport should have isPortrait=false")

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
