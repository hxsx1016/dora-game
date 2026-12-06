-- 《向西守望》实时 PCM 波形级音频回归测试（城外北道换弹慢时 + 先置低通 + 焦点失焦/回焦）
--
-- 用法：由 tools/verify-audio-pcm.py 在 SDL_AUDIODRIVER=disk 模式下驱动，
-- 实时推进真实游戏音频状态机 ~10.6 秒并录制 Float32 44.1kHz 立体声 PCM，
-- 随后由 Python 端校验：0 NaN、0 直流轨 (+0.937)、换弹后不丢声、失焦/回焦无爆音阶跃。

local testStorage <close> = require("tools.test-storage")("audio-pcm")
local Dora = require("Dora")
local new = require("lualib_bundle").__TS__New
local Input = require("Script.watch.input").Input
local Frontend = require("Script.watch.fe.frontend").WatchFrontend
local rooms = require("Script.watch.rooms")
local play = require("Script.watch.play")
local runmod = require("Script.watch.run")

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

-- 直接进入城外北道护送段（带 escort_combat BGM + escort_mountain_night_loop 环境底噪）
local rEsc = runmod.createRun(20261124, "official")
rEsc.story.route = "soldier"
rEsc.story.settled = true
local pEsc = new(play.Play, rooms.ESCORT1_ROOM, nil, rEsc)
fe.screen = "play"
fe:bindPlay(pEsc, 1280, 720)

-- 先预置一次真实的前置低通路径（序章橱柜 spaceMuffled + Esc 暂停）并保持环境音激活，
-- 完整复现旧版导致 BiquadResonantFilter 越界 NaN 毒化全游戏的先决条件。
local elapsed = 0.0
local phase = 0

local function logPhase(label)
	print(string.format("[PCM-PROBE t=%.2f] %s speed=%.2f bgmMode=%s envMode=%s att=%s/%s susp=%s gain=%.3f",
		elapsed, label, a.worldPlaySpeed, tostring(a.bgmFilterMode), tostring(a.envFilterMode),
		tostring(a.bgmFilterAttached), tostring(a.ambFilterAttached), tostring(a:isAppSuspended()), a:getSuspendGain()))
end

root:schedule(function(dt)
	local stepDt = math.min(0.05, math.max(0.001, dt))
	elapsed = elapsed + stepDt

	-- 使用真实 renderPlay 驱动音频 update、SoundscapeDirector 与双插件慢时仲裁
	fe:renderPlay(stepDt, pEsc, inp, 1280, 720)

	if phase == 0 and elapsed >= 0.8 then
		phase = 1
		a:setSpaceMuffled(true)
		logPhase("1:spaceMuffled=true")
	elseif phase == 1 and elapsed >= 1.5 then
		phase = 2
		a:setSpaceMuffled(false)
		pEsc.paused = true
		logPhase("2:spaceMuffled=false,paused=true")
	elseif phase == 2 and elapsed >= 2.2 then
		phase = 3
		pEsc.paused = false
		logPhase("3:paused=false (filters primed)")
	elseif phase == 3 and elapsed >= 3.0 then
		-- 触发换弹慢时（旧版此处 80ms 内必炸成 NaN -> +0.93697 DC 死音）
		phase = 4
		pEsc.reloadOpen = true
		pEsc.reloadT = 4.0
		logPhase("4:reloadOpen=true (slowmo 0.25x)")
	elseif phase == 4 and elapsed >= 5.2 then
		-- 退出换弹并收束肉鸽选卡，确保真正回到 1.0x 常速并触发空闲低通滤波器卸载
		phase = 5
		pEsc.reloadOpen = false
		pEsc.reloadT = 0
		fe.contract:submitIntent(pEsc, { kind = "chooseTalent", slot = 1 })
		a:setWorldPlaySpeed(1.0)
		logPhase("5:reloadOpen=false (restore 1.0x)")
	elseif phase == 5 and elapsed >= 7.0 then
		-- 模拟 Windows 失焦软挂起（旧版此处 +0.937 -> 0.0 阶跃爆音）
		phase = 6
		pEsc.paused = true
		a:setPaused(true)
		a:setAppSuspended(true)
		logPhase("6:focusLost(suspend)")
	elseif phase == 6 and elapsed >= 9.4 then
		-- 模拟 Windows 回焦恢复（旧版此处 0.0 -> +0.937 阶跃爆音且继续无声）
		phase = 7
		pEsc.paused = false
		a:setPaused(false)
		a:setAppSuspended(false)
		logPhase("7:focusGained(resume)")
	elseif phase == 7 and elapsed >= 11.6 then
		phase = 8
		logPhase("8:done")
		a:stopRoomTransient()
		a:stopBgm(0.05)
		a:stopMenuAmbience(0.05)
		Dora.thread(function()
			Dora.sleep(0.1)
			Dora.App:shutdown()
		end)
		return true
	end
	return false
end)
