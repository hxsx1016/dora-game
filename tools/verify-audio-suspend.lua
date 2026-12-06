-- 《向西守望》音频挂起 / 交叉淡化零爆音与自愈验收（feature/audio-suspend）
--
-- 用法（引擎项目上下文）：dofile("tools/verify-audio-suspend.lua")
-- 覆盖范围：
-- 1. 挂起走「先总线淡出 140ms，再 freeze 声部」：挂起首帧只淡出、140ms 后全部总线归零；
-- 2. 恢复走「先 unfreeze + 先落暂停 duck 目标，再 200ms 淡入」：首帧绝不回满音量；
-- 3. 交叉淡化中途切曲：淡出槽从真实当前音量收敛，不再被拉回 100% 音量；
-- 4. 快速连续切曲：旧曲交给 SoLoud 淡出后延迟回收，不硬 stop，队列可清空；
-- 5. BGM 起播失败按间隔重试，不留下永久静音的死槽；
-- 6. 音频健康自检：循环 BGM 该响却不响 1.5s 后强制自愈；
-- 7. 慢时换弹 worldPlaySpeed 走引擎侧淡变，不再硬写 playSpeed（换弹完成瞬间不「咚」）；
-- 8. 诊断日志落盘（audio-diag.log）。

local testStorage <close> = require("tools.test-storage")("audio-suspend")
local Dora = require("Dora")
local new = require("lualib_bundle").__TS__New
local Input = require("Script.watch.input").Input
local Frontend = require("Script.watch.fe.frontend").WatchFrontend
local rooms = require("Script.watch.rooms")
local play = require("Script.watch.play")
local runmod = require("Script.watch.run")

local pass = 0
local fail = 0

local function check(tag, cond, detail)
	if cond then
		pass = pass + 1
		print(string.format("PASS suspend: %-40s %s", tag, detail or ""))
	else
		fail = fail + 1
		print(string.format("FAIL suspend: %-40s %s", tag, detail or ""))
	end
end

local function newInput()
	local i = new(Input)
	i.moveX = 0
	i.moveY = 0
	i.inside = true
	i.mx, i.my = 640, 360
	i.jump = { held = false, pressed = false, released = false }
	i.crouch = { held = false, pressed = false, released = false }
	i.cover = { held = false, pressed = false, released = false }
	i.interact = { held = false, pressed = false, released = false }
	i.aim = { held = false, pressed = false, released = false }
	i.fire = { held = false, pressed = false, released = false }
	i.retry = { held = false, pressed = false, released = false }
	i.pause = { held = false, pressed = false, released = false }
	return i
end

local root = Dora.Node()
local fe = new(Frontend, root)
local inp = newInput()
local a = fe.audio
local DT = 1 / 60

local function step(n)
	local i = 0
	for i = 1, n do
		a:update(DT)
	end
end

local function healthStep(n)
	local i = 0
	for i = 1, n do
		a:update(DT)
		a:noteFrameHealth(false)
	end
end

print("==== 《向西守望》音频挂起/交叉淡化验收开始 ====")

-- ---------------------------------------------------------------- 1. 基线：标题 BGM 起播并淡入完成
do
	fe.screen = "title"
	fe:renderMenu(DT, inp, 1280, 720)
	local i = 0
	for i = 1, 80 do
		a:update(DT)
	end
	check("1.1 标题页 BGM 起播", a:getCurrentBgmId() == "title", "id=" .. a:getCurrentBgmId())
	check("1.2 BGM 淡入完成", a.bgmCurrent ~= nil and a.bgmCurrent.currentFade > 0.95,
		"fade=" .. string.format("%.3f", a.bgmCurrent and a.bgmCurrent.currentFade or -1))
	check("1.3 BGM 总线音量正常", a.bgmBus ~= nil and a.bgmBus.volume > 0.5,
		"vol=" .. string.format("%.3f", a.bgmBus and a.bgmBus.volume or -1))
end

-- ---------------------------------------------------------------- 2. 挂起必须先淡出再 freeze
do
	local g0 = a:getSuspendGain()
	a:setAppSuspended(true)
	check("2.1 挂起标志置位", a:isAppSuspended() == true)
	check("2.2 挂起不清零瞬断（初始仍在播放音量）", a:getSuspendGain() > 0.9, "gain=" .. string.format("%.3f", a:getSuspendGain()))
	a:update(DT)
	check("2.3 挂起首帧只淡出一小步", a:getSuspendGain() < g0 and a:getSuspendGain() > 0.5,
		"gain=" .. string.format("%.3f", a:getSuspendGain()))
	step(12)
	check("2.4 140ms 后总线全部归零", a:getSuspendGain() == 0 and a.bgmBus.volume == 0,
		"gain=" .. string.format("%.4f", a:getSuspendGain()) .. " bus=" .. string.format("%.4f", a.bgmBus.volume))
	check("2.5 世界轨/UI 轨同步归零",
		a.buses.sfx.volume == 0 and a.buses.ambience.volume == 0 and a.uiBus.volume == 0,
		"sfx=" .. string.format("%.4f", a.buses.sfx.volume) .. " amb=" .. string.format("%.4f", a.buses.ambience.volume))
	step(30)
	check("2.6 挂起期间保持静默不抖", a.bgmBus.volume == 0 and a:getSuspendGain() == 0,
		"gain=" .. string.format("%.4f", a:getSuspendGain()))
end

-- ---------------------------------------------------------------- 3. 恢复必须先淡入，不能满音量回冲
do
	a:setAppSuspended(false)
	check("3.1 恢复标志清零", a:isAppSuspended() == false)
	a:update(DT)
	check("3.2 恢复首帧不是满音量", a:getSuspendGain() > 0 and a:getSuspendGain() < 0.35,
		"gain=" .. string.format("%.3f", a:getSuspendGain()))
	check("3.3 恢复首帧 BGM 总线仍很低", a.bgmBus.volume < 0.3, "vol=" .. string.format("%.3f", a.bgmBus.volume))
	step(20)
	check("3.4 200ms 后淡入完成", a:getSuspendGain() >= 0.999, "gain=" .. string.format("%.3f", a:getSuspendGain()))
	check("3.5 恢复后 BGM 真实发声", a.bgmCurrent ~= nil and a.bgmCurrent.source ~= nil and a.bgmCurrent.source.playing,
		"id=" .. a:getCurrentBgmId())
end

-- ---------------------------------------------------------------- 4. 暂停态挂起恢复：先落 duck 目标再淡入
do
	a:setPaused(true)
	step(12)
	local pausedBus = a.bgmBus.volume
	a:setAppSuspended(true)
	step(12)
	a:setAppSuspended(false)
	step(2)
	check("4.1 恢复时不再以满音量冲出", a.bgmBus.volume < 0.4,
		"vol=" .. string.format("%.3f", a.bgmBus.volume) .. " pausedBus=" .. string.format("%.3f", pausedBus))
	check("4.2 暂停 duck 目标直接落定", math.abs(a.bgmPauseGain - 0.42) < 0.01,
		"pauseGain=" .. string.format("%.3f", a.bgmPauseGain))
	step(20)
	check("4.3 淡入后保持暂停 duck 音量", math.abs(a.bgmBus.volume - 0.8 * 0.42) < 0.05,
		"vol=" .. string.format("%.3f", a.bgmBus.volume))
	a:setPaused(false)
	step(20)
end

-- ---------------------------------------------------------------- 5. 交叉淡化中途切曲：不把旧曲拉回满音量 / 不硬切
do
	a:playBgm("A", "assets/audio/bgm/checkpoint_granary.ogg", { volume = 0.8, fadeIn = 1.0, looping = true })
	step(10)
	local fadeA = a.bgmCurrent.currentFade
	a:playBgm("B", "assets/audio/bgm/street_alley_tension.ogg", { volume = 0.8, fadeIn = 1.0, looping = true })
	local fromA = a.bgmFading ~= nil and a.bgmFading.fadeFrom or -1
	check("5.1 淡出槽记录真实淡出起点", fromA > 0 and math.abs(fromA - fadeA) < 0.05,
		string.format("fadeA=%.3f from=%.3f", fadeA, fromA))
	a:update(DT)
	check("5.2 中途切曲不把旧曲拉回 100% 音量", a.bgmFading ~= nil and a.bgmFading.currentFade <= fromA + 0.01,
		"fading=" .. string.format("%.3f", a.bgmFading and a.bgmFading.currentFade or -1))
	step(70)
	check("5.3 交叉淡化正常收尾", a.bgmFading == nil and a.bgmCurrent ~= nil and a.bgmCurrent.currentFade > 0.9,
		"cur=" .. string.format("%.3f", a.bgmCurrent and a.bgmCurrent.currentFade or -1))
end

-- ---------------------------------------------------------------- 6. 快速连续切曲：延迟回收队列可清空
do
	local paths = {
		"assets/audio/bgm/reunion_hand_in_hand.ogg",
		"assets/audio/bgm/escort_combat.ogg",
		"assets/audio/bgm/child_lone_journey.ogg",
		"assets/audio/bgm/forest_stalk_and_creek.ogg",
		"assets/audio/bgm/creek_dawn_reflection.ogg",
	}
	local i = 0
	local ok = true
	for i = 1, #paths do
		local okOne, err = pcall(function()
			a:playBgm("fast" .. i, paths[i], { volume = 0.78, fadeIn = 0.8, looping = true })
			a:update(DT)
		end)
		if not okOne then
			ok = false
			print("  fast switch error: " .. tostring(err))
		end
	end
	check("6.1 快速连续切曲不抛异常", ok)
	step(90)
	check("6.2 旧曲回收队列已清空", #a.retiringBgm == 0, "retiring=" .. tostring(#a.retiringBgm))
	check("6.3 当前曲目仍在发声", a.bgmCurrent ~= nil and a.bgmCurrent.source ~= nil and a.bgmCurrent.source.playing,
		"id=" .. a:getCurrentBgmId())
end

-- ---------------------------------------------------------------- 7. BGM 起播失败重试
do
	a:playBgm("missing", "assets/audio/bgm/__missing_for_test__.ogg", { volume = 0.8, fadeIn = 0.2, looping = true })
	local slot = a.bgmCurrent
	check("7.1 缺失曲目不抛异常", slot ~= nil)
	check("7.2 失败槽位登记重试", slot ~= nil and slot.retryAt ~= nil and slot.retryAt >= 0,
		"retryAt=" .. tostring(slot and slot.retryAt))
	step(60)
	check("7.3 失败后按间隔重试过", slot ~= nil and slot.retryCount >= 1, "retry=" .. tostring(slot and slot.retryCount))
	a:playBgm("title", "assets/audio/bgm/title_westward_watch.ogg", { volume = 0.8, fadeIn = 0.3, looping = true })
	step(40)
	check("7.4 切回正常曲目恢复", a:getCurrentBgmId() == "title" and a.bgmCurrent.source ~= nil,
		"id=" .. a:getCurrentBgmId())
end

-- ---------------------------------------------------------------- 8. 音频健康自检：死槽 1.5s 内自愈
do
	local slot = a.bgmCurrent
	if slot ~= nil then
		slot.source = nil
		slot.handler = nil
		slot.retryAt = -1
	end
	healthStep(95)
	check("8.1 死槽在 1.5s 内被强制自愈",
		a.bgmCurrent ~= nil and a.bgmCurrent.source ~= nil and a.bgmCurrent.source.playing,
		"id=" .. a:getCurrentBgmId())
end

-- ---------------------------------------------------------------- 9. 慢时换弹：不改总线 playSpeed、滤波按期卸载、暂停优先级与无 60Hz 互掐
do
	a:setSpaceMuffled(true)
	step(4)
	a:setSpaceMuffled(false)
	step(25)
	check("9.0 空闲环境低通滤波器淡出后真正卸载",
		a.windFilterAttached == false and a.ambFilterAttached == false and a.waterFilterAttached == false,
		string.format("wind=%s amb=%s water=%s", tostring(a.windFilterAttached), tostring(a.ambFilterAttached), tostring(a.waterFilterAttached)))

	a:setWorldPlaySpeed(0.25)
	check("9.1 慢时速度与 BGM 闷音生效且总线 playSpeed 恒为 1.0",
		math.abs(a.worldPlaySpeed - 0.25) < 0.001
		and a.bgmMuffled == true
		and a.envFilterMode == "slowmo"
		and math.abs(a.buses.ambience.playSpeed - 1.0) < 0.001
		and math.abs(a.buses.wind.playSpeed - 1.0) < 0.001,
		string.format("speed=%.2f ambPS=%.2f envMode=%s", a.worldPlaySpeed, a.buses.ambience.playSpeed, tostring(a.envFilterMode)))

	-- 暂停优先级高于慢时（换弹中按 Esc 暂停切到 pause 1350Hz，恢复后回到 slowmo 950Hz）
	a:setPaused(true)
	check("9.2 暂停优先级高于慢时滤波", a.bgmFilterMode == "pause" and a.envFilterMode == "pause",
		"bgm=" .. tostring(a.bgmFilterMode) .. " env=" .. tostring(a.envFilterMode))
	a:setPaused(false)
	check("9.3 取消暂停回到慢时滤波", a.bgmFilterMode == "slowmo" and a.envFilterMode == "slowmo",
		"bgm=" .. tostring(a.bgmFilterMode) .. " env=" .. tostring(a.envFilterMode))

	a:setWorldPlaySpeed(1.0)
	check("9.4 恢复常速且解除闷音",
		math.abs(a.worldPlaySpeed - 1.0) < 0.001 and a.bgmMuffled == false,
		"speed=" .. string.format("%.2f", a.worldPlaySpeed))
	step(25)
	check("9.5 BGM/环境低通回到 none 并卸载滤波器",
		a.bgmFilterMode == "none" and a.envFilterMode == "none"
		and a.bgmFilterAttached == false and a.ambFilterAttached == false,
		string.format("mode=%s/%s att=%s/%s", tostring(a.bgmFilterMode), tostring(a.envFilterMode), tostring(a.bgmFilterAttached), tostring(a.ambFilterAttached)))

	-- 肉鸽展卷抽屉与换弹共存：renderPlay 连续 30 帧不得 60Hz 互掐或刷屏 slowmo-exit
	local rEsc = runmod.createRun(20261124, "official")
	rEsc.story.route = "soldier"
	rEsc.story.settled = true
	local pEsc = new(play.Play, rooms.ESCORT1_ROOM, nil, rEsc)
	fe.screen = "play"
	fe:bindPlay(pEsc, 1280, 720)
	local diagBefore = #a.diagLines
	for _ = 1, 30 do
		fe:renderPlay(DT, pEsc, inp, 1280, 720)
	end
	local slowmoExits = 0
	for idx = diagBefore + 1, #a.diagLines do
		if string.find(a.diagLines[idx], "slowmo-exit", 1, true) ~= nil then
			slowmoExits = slowmoExits + 1
		end
	end
	check("9.6 肉鸽选卡与换弹插件单点仲裁无 60Hz 乒乓",
		slowmoExits == 0 and a.worldPlaySpeed < 0.5 and a.bgmMuffled == true,
		string.format("exits=%d speed=%.2f muffled=%s", slowmoExits, a.worldPlaySpeed, tostring(a.bgmMuffled)))
	a:stopRoomTransient()
	fe.screen = "title"
	fe:renderMenu(DT, inp, 1280, 720)
	step(20)
end

-- ---------------------------------------------------------------- 10. 幂等、立刻冻结、静音、序章不泄漏、自愈上限与诊断日志
do
	-- 10.1/10.2 幂等与即时冻结（移动端/Web 后台冻结不依赖 9 帧淡出）
	a:setAppSuspended(true)
	step(15)
	check("10.0 桌面软淡出+静音保持结束后 isSuspendFadingOut 为 false",
		a:isSuspendFadingOut() == false and a:getSuspendGain() == 0)
	a:setAppSuspended(true)
	check("10.1 重复挂起幂等", a:isAppSuspended() == true and a:getSuspendGain() == 0)
	a:setAppSuspended(false)
	a:setAppSuspended(false)
	check("10.2 重复恢复幂等", a:isAppSuspended() == false)
	step(20)

	-- 即时冻结模式 + 挂起态起播延迟到恢复后启动
	a:setAppSuspended(true, true)
	check("10.3 即时挂起首帧总线立刻归零且无 pending",
		a:isAppSuspended() == true and a:getSuspendGain() == 0 and a.bgmBus.volume == 0 and a:isSuspendFadingOut() == false,
		string.format("gain=%.3f bus=%.3f", a:getSuspendGain(), a.bgmBus.volume))
	a:playBgm("deferred_test", "assets/audio/bgm/reunion_hand_in_hand.ogg", { volume = 0.8, fadeIn = 0.3, looping = true })
	check("10.4 挂起期间切曲不提前启动未冻结声部",
		a:getCurrentBgmId() == "deferred_test" and a.bgmCurrent.source == nil,
		"src=" .. tostring(a.bgmCurrent and a.bgmCurrent.source))
	a:setAppSuspended(false)
	step(20)
	check("10.5 恢复后延迟曲目自动补起播放",
		a:getCurrentBgmId() == "deferred_test" and a.bgmCurrent.source ~= nil and a.bgmCurrent.source.playing,
		"playing=" .. tostring(a.bgmCurrent and a.bgmCurrent.source and a.bgmCurrent.source.playing))

	-- 静音一致性与调大音量自动解静音
	a:setAllMuted(true)
	check("10.6 isAllMuted 同时检查 bgmMuted", a:isAllMuted() == true)
	a.bgmMuted = false
	check("10.7 仅 BGM 未静音时 isAllMuted 返回 false", a:isAllMuted() == false)
	a:setAllMuted(true)
	a:applyUserVolumes({ masterVol = 0.2, bgmVol = 0.8, sfxVol = 0.9, voiceVol = 1.0 })
	a:applyUserVolumes({ masterVol = 0.8, bgmVol = 0.8, sfxVol = 0.9, voiceVol = 1.0 })
	check("10.8 调高总音量滑块自动解除静音", a:isAllMuted() == false, "muted=" .. tostring(a:isAllMuted()))
	a:applyUserVolumes({ masterVol = 1.0, bgmVol = 0.8, sfxVol = 0.9, voiceVol = 1.0 })

	-- 序章 fe03_night_fire 离开 prologue-wake 后立刻停播不泄漏
	local pCity = new(play.Play, rooms.PROLOGUE_ROOM)
	pCity.phase = "prologue-wake"
	fe.screen = "play"
	fe:bindPlay(pCity, 1280, 720)
	fe:renderPlay(DT, pCity, inp, 1280, 720)
	local hasFireInWake = a.activeLoops["fe03_night_fire"] ~= nil
	pCity.phase = "prologue-shadow"
	fe:renderPlay(DT, pCity, inp, 1280, 720)
	local hasFireInShadow = a.activeLoops["fe03_night_fire"] ~= nil
	check("10.9 序章离开 prologue-wake 后停掉 fe03_night_fire 不与 scene_main_amb 双播泄漏",
		hasFireInWake == true and hasFireInShadow == false,
		string.format("wake=%s shadow=%s", tostring(hasFireInWake), tostring(hasFireInShadow)))
	a:stopRoomTransient()

	-- 健康自检遵守最大重试上限（缺失文件不再无限 recoverBgm）
	a:playBgm("broken_cap", "assets/audio/bgm/__missing_cap__.ogg", { volume = 0.8, fadeIn = 0.1, looping = true })
	healthStep(380) -- > 4 轮 90 帧
	check("10.10 健康自检遵守单曲最大恢复上限（不无限刷盘）",
		a.bgmRecoverAttempts <= 3,
		"attempts=" .. tostring(a.bgmRecoverAttempts))
	a:playBgm("title", "assets/audio/bgm/title_westward_watch.ogg", { volume = 0.8, fadeIn = 0.2, looping = true })
	step(20)

	a:diagEvent("verify-probe")
	a:flushDiag()
	local diagPath = Dora.Path(Dora.Content.writablePath, "audio-diag.log")
	local diagText = Dora.Content:exist(diagPath) and Dora.Content:load(diagPath) or ""
	check("10.11 诊断日志可落盘", type(diagText) == "string" and string.find(diagText, "verify-probe", 1, true) ~= nil,
		"path=" .. tostring(diagPath) .. " len=" .. tostring(type(diagText) == "string" and #diagText or -1))
end

a:stopRoomTransient()
a:stopBgm(0)
a:stopMenuAmbience(0)
root:removeFromParent(true)

print(string.format("==== 音频挂起/交叉淡化验收结束：PASS=%d FAIL=%d ====", pass, fail))
if fail > 0 then
	error("verify-audio-suspend failed with " .. fail .. " failure(s)")
end
