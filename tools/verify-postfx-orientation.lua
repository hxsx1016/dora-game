-- 《向西守望》原生后处理朝向回归（View.postEffect × GL 抓帧整层翻转事故）
--
-- 背景：v0.2.12 的 AtmosphereGradeSystem 在 GL 系后端（Android / Web / Linux）挂
-- `View.postEffect = builtin:fs_spritesaturation` 时，Dora 后处理抓帧贴图 V 轴与 D3D/Metal
-- 相反，导致 Director.entry 里的 3D 场景层整体上下翻转（安卓小满线“横屏反着、竖屏上下分体”）。
-- 本脚本在同一台 GL 引擎上实拍验证：无论当前策略是 `off` 还是 `vflip`，3D 场景层都必须正向渲染。
--
-- 用法：
--   1) 引擎项目上下文：`Dora cli run -p . --entry tools/verify-postfx-orientation.lua`
--   2) 被无头实拍 harness dofile：设置环境变量后 dofile 本文件（见 tools/README 或提交说明）
--
-- 通过标准（全部满足）：
--   1. 平台策略表自洽：全平台（Android/Web/Linux/Windows/macOS/iOS）均收口为 off（避免 Dora 1.10.2 View.postEffect 盖死 UI 与 GL 翻转）；
--   2. resolveViewPostFxMode() 与当前运行平台策略一致；
--   3. 小满 3D 房间实拍 1920x1080 与 1080x2400：舞台中心上方的 3D 标记必须渲染在下方标记之上，且顶部 Director.ui 正常显示在 3D 之上；
--   4. Xiaoman3DScene 不向 Director.entry 泄漏 2D 子节点，且 effects/groundSurface 正常创建；
--   5. postEffectActive 与实际策略一致（off 不挂载）。

local Dora = require("Dora")
local Content = Dora.Content
local Director = Dora.Director
local Node = Dora.Node
local Size = Dora.Size
local Vec2 = Dora.Vec2
local Vec3 = Dora.Vec3
local View = Dora.View
local App = Dora.App
local Path = Dora.Path
local Rect = Dora.Rect
local Color = Dora.Color

local function log(msg)
	print("[postfx-orientation] " .. tostring(msg))
end

local pass = 0
local fail = 0
local function check(tag, cond, detail)
	if cond then
		pass = pass + 1
		log(string.format("PASS %-52s %s", tag, detail or ""))
	else
		fail = fail + 1
		log(string.format("FAIL %-52s %s", tag, detail or ""))
	end
	return cond
end

-- ================================================================ 1. 仓库根定位
local scriptPath = (debug.getinfo(1, "S").source or ""):gsub("^@", "")
local function probeRoot(candidate)
	if candidate == nil or candidate == "" then
		return ""
	end
	if Content:exist(Path(candidate, "init.lua")) or Content:exist(Path(candidate, "init.ts")) then
		return candidate
	end
	return ""
end
local repoRoot = probeRoot(Path:getPath(Path:getPath(scriptPath)))
if repoRoot == "" then
	repoRoot = probeRoot(Content.assetPath)
end
if repoRoot ~= "" then
	Content:insertSearchPath(1, repoRoot)
	Content:insertSearchPath(2, Path(repoRoot, "Script"))
	Content:insertSearchPath(3, Path(repoRoot, "Script", "Lib"))
end

package.loaded["watch.boot_rethrow"] = true
package.loaded["watch.target"] = package.loaded["watch.target"] or "android"
if package.loaded["watch.release"] == nil then
	package.loaded["watch.release"] = {
		isRelease = true,
		version = "postfx-orientation",
		platform = "Android",
		target = "android",
		portableSave = false,
	}
end

local gradeMod = require("Script.watch.fe.renderer.atmosphere_grade")
local rooms = require("Script.watch.rooms")
local app = require("Script.watch.app")

local shotDir = os.getenv("SHOT_OUT")
if shotDir == nil or shotDir == "" then
	shotDir = Path(Content.writablePath, "verify-postfx-orientation")
end
pcall(function()
	Content:mkdir(shotDir)
end)

-- ================================================================ 2. 平台策略断言
local GL_MODE = gradeMod.glViewPostFxMode()
local plat = tostring(App.platform)
local expectedMode = gradeMod.viewPostFxModeForPlatform(plat)
do
	local ok = true
	local i
	for i = 1, 3 do
		local p = ({ "Android", "Web", "Linux" })[i]
		if gradeMod.viewPostFxModeForPlatform(p) ~= GL_MODE then
			ok = false
		end
	end
	check("平台策略：GL 系后端共用 GL_VIEW_POST_FX_MODE", ok, "GL_MODE=" .. tostring(GL_MODE))
	local allOffOk = true
	for i = 1, 6 do
		local p = ({ "Android", "Web", "Linux", "Windows", "macOS", "iOS" })[i]
		if gradeMod.viewPostFxModeForPlatform(p) ~= "off" then
			allOffOk = false
		end
	end
	check("平台策略：全平台收口为 off（防 3D/Surface3D 盖死 UI 与 GL 翻转）", allOffOk)
	check("平台策略：当前平台解析一致", gradeMod.resolveViewPostFxMode() == expectedMode,
		string.format("platform=%s mode=%s", plat, tostring(expectedMode)))
	check("平台策略：GL 模式取值合法", GL_MODE == "off", "GL_MODE=" .. tostring(GL_MODE))
end

-- ================================================================ 3. 常规 App 场景
local W = View.size.width
local H = View.size.height
local root = Node()
root.size = Size(W, H)
root.anchor = Vec2(0, 0)
root.position = Vec2(-W / 2, -H / 2)
Director.ui:addChild(root)
app.start(root, 1, "splash")

local hooks = package.loaded["watch.fe"]
assert(hooks ~= nil, "watch.fe hooks not registered")
local roomIdx = -1
do
	local i
	for i = 1, #rooms.ROOMS do
		if rooms.ROOMS[i].key == "outside" then
			roomIdx = i - 1
		end
	end
end
assert(roomIdx >= 0, "room 'outside' not found")

-- ================================================================ 4. 3D 标记
local Node3D = Dora.Node3D
local Surface3D = Dora.Surface3D
local DrawNode = Dora.DrawNode

local markerRoot = Node3D()
Director.entry:addChild(markerRoot)

-- 标记世界尺寸：2m 前方时横屏约 100px、竖屏约 230px（竖屏 fullH 更大、焦距更长）
local MARKER_WORLD_SIZE = 0.16
-- 舞台内像素偏移：舞台中心上下各 200px（16:9 舞台在竖屏只有 608 高，仍落在舞台内）
local MARKER_STAGE_PX_OFFSET = 200

local function makeMarker(r, g, b)
	local draw = DrawNode()
	draw:drawRect(Rect(-30, -30, 60, 60), Color(r, g, b, 255))
	local surface = Surface3D(draw, Size(MARKER_WORLD_SIZE, MARKER_WORLD_SIZE), Size(60, 60))
	if surface ~= nil then
		markerRoot:addChild(surface)
	end
	return surface
end
-- 舞台中心上方：品红；下方：亮绿（3D 场景层内，受 View.postEffect 抓帧影响）
local markerUp = makeMarker(255, 0, 255)
local markerDown = makeMarker(0, 255, 0)
local markerUpScreen = nil
local markerDownScreen = nil

--- 用引擎自己的 screenToWorld 反推「舞台中心上方/下方」的世界点：
--- 竖屏 3D 相机会沿光轴倾斜，直接按相机 forward 放标记会落到舞台外被 2D 操控台遮住。
--- 这里固定放在镜头前 2m 的空中，屏幕上恰好落在 16:9 舞台中心上下 200px。
local function stageMarkerWorld(offsetPx)
	local fe = hooks.getFrontend()
	local vp = hooks.getViewport and hooks.getViewport() or nil
	if fe == nil or vp == nil then
		return nil
	end
	local st = fe.xiaoman3d:getDebugState()
	local depth = -(st.cameraPos.z - 2.0) * 100
	local screenX = vp.stageW * 0.5
	local screenY = vp.stageH * 0.5 + offsetPx
	local world = fe.xiaoman3d:screenToWorld(screenX, screenY, depth)
	return {
		stageX = screenX,
		stageY = screenY,
		pos = Vec3(world.x / 100, world.y / 100, -depth / 100),
	}
end

local function updateMarkers()
	local up = stageMarkerWorld(MARKER_STAGE_PX_OFFSET)
	local down = stageMarkerWorld(-MARKER_STAGE_PX_OFFSET)
	if up ~= nil and markerUp ~= nil then
		markerUp.position = up.pos
	end
	if down ~= nil and markerDown ~= nil then
		markerDown.position = down.pos
	end
	markerUpScreen = up
	markerDownScreen = down
end

-- ================================================================ 5. TGA 解析
local function byteAt(raw, i0)
	return string.byte(raw, i0 + 1) or 0
end

local function parseTga(raw)
	if raw == nil or #raw < 18 then
		return nil, "empty tga"
	end
	local idLen = byteAt(raw, 0)
	local imageType = byteAt(raw, 2)
	if imageType ~= 2 then
		return nil, "unsupported tga imageType=" .. tostring(imageType) .. " (only uncompressed RGB/RGBA type 2 supported)"
	end
	local width = byteAt(raw, 12) + byteAt(raw, 13) * 256
	local height = byteAt(raw, 14) + byteAt(raw, 15) * 256
	local bpp = byteAt(raw, 16)
	local descriptor = byteAt(raw, 17)
	if bpp ~= 24 and bpp ~= 32 then
		return nil, "unsupported tga bpp=" .. tostring(bpp)
	end
	local pixelSize = bpp / 8
	local topDown = math.floor(descriptor / 32) % 2 == 1
	local offset = 18 + idLen
	local function pixel(x, yTop)
		local row = topDown and yTop or (height - 1 - yTop)
		local i = offset + (row * width + x) * pixelSize
		return byteAt(raw, i + 2), byteAt(raw, i + 1), byteAt(raw, i)
	end
	return { width = width, height = height, topDown = topDown, pixel = pixel }
end

-- ================================================================ 6. 验收驱动
local driver = Node()
driver:addTo(Director.entry)
local t = 0
local roomEntered = false
local captures = {
	{ tag = "landscape-16x9", w = 1920, h = 1080 },
	{ tag = "portrait-9x20", w = 1080, h = 2400 },
}
local captureIndex = 0
local pending = nil
local finished = false
local orientationOk = true

local function shotPath(name)
	return Path(shotDir, name .. ".tga")
end

local function requestShot()
	local name = "postfx-" .. pending.tag
	local path = shotPath(name)
	local fe = hooks.getFrontend()
	local vp = hooks.getViewport and hooks.getViewport() or nil
	local st = fe.xiaoman3d:getDebugState()
	local function stageOf(marker)
		if marker == nil then
			return -1, -1
		end
		local p = fe.xiaoman3d:worldToScreen(marker.pos.x * 100, marker.pos.y * 100, -marker.pos.z * 100)
		return p.x, p.y
	end
	local upX, upY = stageOf(markerUpScreen)
	local downX, downY = stageOf(markerDownScreen)
	log(string.format(
		"预拍 %s view=%dx%d stage=(%d,%d %dx%d) cam=(%.2f,%.2f,%.2f) upStage=(%.1f,%.1f) downStage=(%.1f,%.1f)",
		name, View.size.width, View.size.height,
		vp and vp.stageX or -1, vp and vp.stageY or -1, vp and vp.stageW or -1, vp and vp.stageH or -1,
		st.cameraPos.x, st.cameraPos.y, st.cameraPos.z, upX, upY, downX, downY
	))
	local grade = fe.atmosphereGrade:getDebugState()
	local entryChildren = Director.entry.children
	local entryChildCount = entryChildren ~= nil and entryChildren.count or 0
	pending.shot = {
		name = name,
		path = path,
		sizeTag = pending.tag,
		requestedAt = t,
		viewW = View.size.width,
		viewH = View.size.height,
		expectedW = pending.w,
		expectedH = pending.h,
		postEffectActive = grade.postEffectActive,
		postEffectMode = grade.postEffectMode,
		effectsReady = st.effectsReady,
		groundSurfaceReady = st.groundSurfaceReady,
		entryChildCount = entryChildCount,
	}
	pcall(function()
		Content:remove(path)
	end)
	pcall(function()
		App:saveScreenshot(path)
	end)
end

local function assertShot(shot)
	local ok, raw = pcall(function()
		return Content:load(shot.path)
	end)
	if not check("实拍文件可读：" .. shot.name, ok and raw ~= nil and raw ~= "", tostring(shot.path)) then
		return false
	end
	local img, err = parseTga(raw)
	if img == nil then
		return check("实拍 TGA 可解析：" .. shot.name, false, tostring(err))
	end
	log(string.format("shot=%s target=%dx%d view=%dx%d file=%dx%d", shot.name, shot.expectedW, shot.expectedH, shot.viewW, shot.viewH, img.width, img.height))
	if img.width ~= shot.expectedW or img.height ~= shot.expectedH then
		return check("实拍尺寸匹配目标分辨率：" .. shot.name, false,
			string.format("file=%dx%d expect=%dx%d", img.width, img.height, shot.expectedW, shot.expectedH))
	end
	local upCount, upY, downCount, downY = 0, 0, 0, 0
	local x, y
	for y = 0, img.height - 1, 2 do
		for x = 0, img.width - 1, 2 do
			local r, g, b = img.pixel(x, y)
			-- 上方标记：品红；后处理降饱和后约 r≈193,g≈24,b≈193
			if r >= 150 and b >= 150 and g <= 90 then
				upCount = upCount + 1
				upY = upY + y
			-- 下方标记：亮绿；后处理降饱和后约 r≈62,g≈230,b≈62
			elseif g >= 180 and r <= 100 and b <= 100 then
				downCount = downCount + 1
				downY = downY + y
			end
		end
	end
	local hasBoth = check(
		"两枚 3D 标记均渲染：" .. shot.name,
		upCount > 120 and downCount > 120,
		string.format("up=%d down=%d (%dx%d)", upCount, downCount, img.width, img.height)
	)
	if not hasBoth then
		return false
	end
	local upCenter = upY / upCount
	local downCenter = downY / downCount
	local upright = upCenter < downCenter
	orientationOk = orientationOk and upright
	check(
		"3D 场景层正向（上方标记在下方标记之上）：" .. shot.name,
		upright,
		string.format("upY=%.0f downY=%.0f", upCenter, downCenter)
	)
	if expectedMode == "off" then
		check(
			"策略 off：不挂载 View.postEffect：" .. shot.name,
			shot.postEffectActive == false and View.postEffect == nil,
			string.format("active=%s mode=%s", tostring(shot.postEffectActive), tostring(shot.postEffectMode))
		)
	else
		check(
			"策略 " .. tostring(expectedMode) .. "：已挂载对应后处理：" .. shot.name,
			shot.postEffectActive == true and shot.postEffectMode == expectedMode,
			string.format("active=%s mode=%s", tostring(shot.postEffectActive), tostring(shot.postEffectMode))
		)
	end
	-- driver 自身占 1 个 Director.entry 2D 子节点；游戏侧 Xiaoman3DScene 必须 0 泄漏且两张 Surface3D 创建成功
	check(
		"Xiaoman3DScene 无 2D 节点泄漏进 Director.entry 且辅助画布就绪：" .. shot.name,
		shot.entryChildCount <= 1 and shot.effectsReady == true and shot.groundSurfaceReady == true,
		string.format("entry2d=%d effects=%s ground=%s",
			tonumber(shot.entryChildCount) or -1, tostring(shot.effectsReady), tostring(shot.groundSurfaceReady))
	)
	-- 顶部 HUD/任务指引条（亮字/亮边）必须在 3D 场景之上可见（非空画面）
	local hudBright = 0
	local topBandH = math.min(img.height - 1, math.floor(img.height * 0.14))
	for y = 4, topBandH, 2 do
		for x = math.floor(img.width * 0.15), math.floor(img.width * 0.85), 2 do
			local r, g, b = img.pixel(x, y)
			if r >= 180 and g >= 165 and b >= 120 then
				hudBright = hudBright + 1
			end
		end
	end
	check(
		"3D 顶部 HUD/任务目标卡可见（未被 3D 场景覆盖）：" .. shot.name,
		hudBright >= 60,
		string.format("hudBrightPx=%d topBandH=%d", hudBright, topBandH)
	)
	return true
end

local function finish()
	finished = true
	pcall(function()
		markerRoot.visible = false
	end)
	log(string.format(
		"==== POSTFX ORIENTATION 完成：PASS=%d FAIL=%d platform=%s GL_MODE=%s shots=%s ====",
		pass, fail, plat, tostring(GL_MODE), shotDir
	))
	if fail > 0 then
		error(string.format("verify-postfx-orientation failed (%d failures)", fail), 0)
	end
	pcall(function()
		App:shutdown()
	end)
end

driver:schedule(function(dt)
	t = t + dt
	pcall(updateMarkers)
	if finished then
		return false
	end
	if not roomEntered then
		if t > 0.9 then
			roomEntered = true
			pcall(function()
				hooks.previewChapter(roomIdx, "child")
			end)
		end
		return false
	end
	if pending == nil then
		if captureIndex >= #captures then
			finish()
			return false
		end
		captureIndex = captureIndex + 1
		local spec = captures[captureIndex]
		pending = { tag = spec.tag, w = spec.w, h = spec.h, state = "resize", since = t }
		return false
	end
	if pending.state == "resize" then
		pcall(function()
			App.winSize = Size(pending.w, pending.h)
		end)
		pending.state = "settle"
		pending.since = t
	elseif pending.state == "settle" then
		if t - pending.since > 0.9
			and View.size.width == pending.w
			and View.size.height == pending.h then
			requestShot()
			pending.state = "wait"
			pending.reqAt = t
			pending.retries = 0
		elseif t - pending.since > 6.0 then
			check("窗口缩放到位超时：" .. pending.tag, false,
				string.format("view=%dx%d expect=%dx%d", View.size.width, View.size.height, pending.w, pending.h))
			pending = nil
		end
	elseif pending.state == "wait" then
		if t - pending.reqAt > 0.7 then
			local ok, raw = pcall(function()
				return Content:load(pending.shot.path)
			end)
			local img = nil
			if ok and raw ~= nil and raw ~= "" then
				img = parseTga(raw)
			end
			if img ~= nil and img.width == pending.w and img.height == pending.h then
				local shot = pending.shot
				pending = nil
				assertShot(shot)
			elseif t - pending.reqAt > 4.0 then
				pending.retries = (pending.retries or 0) + 1
				if pending.retries > 3 then
					check("实拍截图重试超限：" .. pending.tag, false, tostring(pending.shot.path))
					pending = nil
				else
					log("重试截图：" .. pending.tag .. " (#" .. tostring(pending.retries) .. ")")
					requestShot()
					pending.reqAt = t
				end
			end
		end
	end
	return false
end)
