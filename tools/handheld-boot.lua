-- 《向西守望》Android 掌机（KT-R1 / KT-R2）独立发行包启动引导（注入至 APK 内 assets/Script/init.lua）
--
-- 1. 启用独立发行模式并绑定 target="handheld"（仅触屏 + 手柄，锁定横屏，零键鼠与竖屏代码）；
-- 2. 锁定 APK 内资源搜索路径，加载 TSTL 编译入口 Script.main；
-- 3. 存档落于应用私有 Content.writablePath/watch-save/。

local _ENV = Dora

local App <const> = App
local Content <const> = Content
local Path <const> = Path
local require <const> = require

App.devMode = false
if App.webIDEEnabled ~= nil then
	pcall(function()
		App.webIDEEnabled = false
	end)
end

local version = "release"
local versionFile = Path(Content.assetPath, "VERSION.txt")
if Content:exist(versionFile) then
	local raw = Content:load(versionFile)
	if raw and raw ~= "" then
		local firstLine = raw:match("^([^\r\n]+)")
		if firstLine and firstLine ~= "" then
			version = firstLine
		end
	end
end

package.loaded["watch.target"] = "handheld"
package.loaded["watch.release"] = {
	isRelease = true,
	version = version,
	platform = "Android",
	target = "handheld",
	portableSave = false,
}

Content.searchPaths = {
	Path(Content.assetPath, "Script"),
	Path(Content.assetPath, "Script", "Lib"),
	Path(Content.assetPath, "Script", "Lib", "Dora", App.locale:match("^zh") and "zh-Hans" or "en"),
	Content.assetPath,
}

local bootOk, bootErr = xpcall(function()
	require("Script.main")
end, debug.traceback)

if not bootOk then
	local errText = tostring(bootErr or "unknown boot error")
	print("WestwardWatch Handheld boot error (" .. tostring(version) .. "):\n" .. errText)
	local logsDir = Path(Content.writablePath, "logs")
	pcall(function()
		Content:mkdir(logsDir)
	end)
	local crashPath = Path(logsDir, "boot-crash.log")
	pcall(function()
		App:saveLog(Path(logsDir, "engine.log"))
	end)
	pcall(function()
		Content:save(
			crashPath,
			"WestwardWatch Handheld boot error (" .. tostring(version) .. ", target=handheld):\n" .. errText .. "\n"
		)
	end)
	if package.loaded["watch.boot_rethrow"] == true then
		error(bootErr, 0)
	end
	pcall(function()
		local root = Node()
		local vw = math.max(320, View.size.width)
		local vh = math.max(240, View.size.height)
		local scale = math.max(1, math.min(4, App.devicePixelRatio or 1))
		local bg = DrawNode()
		bg:drawRect(Rect(-vw * 0.5, -vh * 0.5, vw, vh), Color(18, 20, 28, 255))
		bg:addTo(root)

		local font = Content:exist("assets/font/lxgw-neo-zhisong.ttf")
			and "assets/font/lxgw-neo-zhisong.ttf"
			or "sarasa-mono-sc-regular"
		local function addLine(text, fontSize, yOffset, col)
			local lbl = Label(font, math.max(12, math.floor(fontSize * scale)))
			if lbl then
				lbl.text = text
				lbl.color = col
				lbl.alignment = TextAlign.Center
				lbl.textWidth = math.max(240, vw - 48 * scale)
				lbl.position = Vec2(0, yOffset)
				lbl:addTo(root)
			end
		end

		local firstLine = errText:match("^([^\r\n]+)") or errText
		if #firstLine > 200 then
			firstLine = firstLine:sub(1, 200) .. "..."
		end
		addLine("向西守望（掌机版）· 启动异常 (" .. tostring(version) .. ")", 20, vh * 0.18, Color(235, 198, 132, 255))
		addLine(firstLine, 14, 0, Color(235, 228, 214, 255))
		addLine("已写入日志：" .. tostring(crashPath), 12, -vh * 0.16, Color(160, 172, 190, 255))
		addLine("按系统返回键退出应用", 12, -vh * 0.24, Color(186, 132, 120, 255))

		root:gslot("AppEvent", function(ev)
			if ev == "BackButton" then
				App:shutdown()
			end
		end)
		root:addTo(Director.entry)
	end)
end
