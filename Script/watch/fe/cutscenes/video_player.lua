-- [ts]: video_player.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 10
local Color = ____Dora.Color -- 10
local Content = ____Dora.Content -- 10
local Node = ____Dora.Node -- 10
local Rect = ____Dora.Rect -- 10
local Vec2 = ____Dora.Vec2 -- 10
local VideoNode = ____Dora.VideoNode -- 10
local ____theme = require("Script.watch.fe.theme") -- 13
local PALETTE = ____theme.PALETTE -- 13
local toColor = ____theme.toColor -- 13
____exports.CINEMATIC_VIDEOS = { -- 37
	brand_intro = { -- 38
		id = "brand_intro", -- 39
		path = "assets/video/brand_intro.ogv", -- 40
		durationSec = 6, -- 41
		skippable = true, -- 42
		subtitles = {} -- 43
	}, -- 43
	prologue_raid = { -- 45
		id = "prologue_raid", -- 46
		path = "assets/video/prologue_raid.ogv", -- 47
		durationSec = 14, -- 48
		skippable = true, -- 49
		subtitles = {{t0 = 0.6, t1 = 4, speaker = "父", text = "小满，醒醒！倭寇破城了……别哭，快钻到柜子后头。"}, {t0 = 5, t1 = 9.2, speaker = "父", text = "快躲好！千万别出声！"}, {t0 = 10.2, t1 = 13.6, text = "火光卷过门缝，豁口瓷碗滚落门槛。"}} -- 50
	}, -- 50
	gate_farewell = { -- 56
		id = "gate_farewell", -- 57
		path = "assets/video/gate_farewell.ogv", -- 58
		durationSec = 10, -- 59
		skippable = true, -- 60
		subtitles = {{t0 = 0.5, t1 = 4.5, speaker = "小满", text = "哥！你别关门……要是数到二十你还没出来呢？！"}, {t0 = 4.8, t1 = 8.8, speaker = "周戍", text = "小满，慢慢数到二十……别回头，往北塔走。"}} -- 61
	}, -- 61
	outside_sewing = { -- 66
		id = "outside_sewing", -- 67
		path = "assets/video/outside_sewing.ogv", -- 68
		durationSec = 8, -- 69
		skippable = true, -- 70
		subtitles = {{t0 = 0.8, t1 = 4.5, speaker = "小满", text = "这块旧红布……是娘当年亲手缝上的。"}, {t0 = 4.8, t1 = 7.6, speaker = "小满", text = "哥的蓝布袖口上，也是娘补的六针。"}} -- 71
	}, -- 71
	well_matchcut = { -- 76
		id = "well_matchcut", -- 77
		path = "assets/video/well_matchcut.ogv", -- 78
		durationSec = 10, -- 79
		skippable = true, -- 80
		subtitles = {{t0 = 1, t1 = 4.8, text = "青苔古井泛起微光，水底静卧着那枚辨西古铜器。"}, {t0 = 5.6, t1 = 9.4, text = "水波流转，数百年光阴化作展柜玻璃的一抹冷光。"}} -- 81
	} -- 81
} -- 81
____exports.CinematicVideoPlayer = __TS__Class() -- 88
local CinematicVideoPlayer = ____exports.CinematicVideoPlayer -- 88
CinematicVideoPlayer.name = "CinematicVideoPlayer" -- 88
function CinematicVideoPlayer.prototype.____constructor(self, parent, order) -- 98
	if order == nil then -- 98
		order = 55 -- 98
	end -- 98
	self.elapsed = 0 -- 92
	self.ended = false -- 93
	self.skipHold = 0 -- 94
	self.paused = false -- 95
	self.volume = 1 -- 96
	self.host = Node() -- 99
	self.host.order = order -- 100
	self.host.visible = false -- 101
	self.host:addTo(parent) -- 102
end -- 98
function CinematicVideoPlayer.prototype.isActive(self) -- 105
	return self.currentSpec ~= nil and not self.ended -- 106
end -- 105
function CinematicVideoPlayer.prototype.getCurrentId(self) -- 109
	local ____opt_0 = self.currentSpec -- 109
	return ____opt_0 and ____opt_0.id -- 110
end -- 109
function CinematicVideoPlayer.prototype.play(self, id, volume) -- 114
	if volume == nil then -- 114
		volume = 1 -- 114
	end -- 114
	self:stop() -- 115
	local spec = ____exports.CINEMATIC_VIDEOS[id] -- 116
	if spec == nil or not Content:exist(spec.path) then -- 116
		return false -- 118
	end -- 118
	do -- 118
		local function ____catch() -- 118
			self:stop() -- 140
			return true, false -- 141
		end -- 141
		local ____try, ____hasReturned, ____returnValue = pcall(function() -- 141
			local node = VideoNode(spec.path, false) -- 121
			if node == nil then -- 121
				return true, false -- 123
			end -- 123
			self.currentSpec = spec -- 125
			self.videoNode = node -- 126
			self.elapsed = 0 -- 127
			self.ended = false -- 128
			self.skipHold = 0 -- 129
			self.paused = false -- 130
			self.volume = math.max( -- 131
				0, -- 131
				math.min(1, volume) -- 131
			) -- 131
			node:onVideoEnd(function() -- 132
				self.ended = true -- 133
			end) -- 132
			self.host:addChild(node) -- 135
			self.host.visible = true -- 136
			self:applyAudioVolume() -- 137
			return true, true -- 138
		end) -- 138
		if not ____try then -- 138
			____hasReturned, ____returnValue = ____catch() -- 138
		end -- 138
		if ____hasReturned then -- 138
			return ____returnValue -- 120
		end -- 120
	end -- 120
end -- 114
function CinematicVideoPlayer.prototype.setVolume(self, vol) -- 145
	self.volume = math.max( -- 146
		0, -- 146
		math.min(1, vol) -- 146
	) -- 146
	self:applyAudioVolume() -- 147
end -- 145
function CinematicVideoPlayer.prototype.applyAudioVolume(self) -- 150
	if self.videoNode == nil then -- 150
		return -- 151
	end -- 151
	local audioChild = self.videoNode:getChildByTag("VideoAudio") -- 152
	if audioChild ~= nil then -- 152
		audioChild.volume = self.volume -- 154
	end -- 154
end -- 150
function CinematicVideoPlayer.prototype.setPaused(self, paused) -- 158
	if self.paused == paused then -- 158
		return -- 159
	end -- 159
	self.paused = paused -- 160
	if self.videoNode ~= nil then -- 160
		if paused then -- 160
			self.videoNode:pause() -- 163
		else -- 163
			self.videoNode:resume() -- 165
		end -- 165
	end -- 165
end -- 158
function CinematicVideoPlayer.prototype.stop(self) -- 170
	if self.videoNode ~= nil then -- 170
		self.videoNode:removeFromParent() -- 172
		self.videoNode = nil -- 173
	end -- 173
	self.currentSpec = nil -- 175
	self.elapsed = 0 -- 176
	self.ended = false -- 177
	self.skipHold = 0 -- 178
	self.paused = false -- 179
	self.host.visible = false -- 180
end -- 170
function CinematicVideoPlayer.prototype.updateAndDraw(self, dt, input, uiDraw, texts, stageW, stageH, uiW, uiH) -- 184
	if self.currentSpec == nil or self.videoNode == nil then -- 184
		return false -- 195
	end -- 195
	local safeDt = self.paused and 0 or math.max( -- 197
		0, -- 197
		math.min(0.05, dt) -- 197
	) -- 197
	self.elapsed = self.elapsed + safeDt -- 198
	self:applyAudioVolume() -- 199
	uiDraw:drawRect( -- 202
		Rect(0, 0, uiW, uiH), -- 202
		Color(4, 5, 8, 255) -- 202
	) -- 202
	local vidSize = self.videoNode.size -- 205
	local vw = math.max(1, vidSize.width) -- 206
	local vh = math.max(1, vidSize.height) -- 207
	local scale = math.min(uiW / vw, uiH / vh) -- 208
	self.videoNode.position = Vec2(uiW * 0.5, uiH * 0.5) -- 209
	self.videoNode.scaleX = scale -- 210
	self.videoNode.scaleY = scale -- 211
	local ____ = stageW -- 211
	local ____ = stageH -- 211
	local curT = math.max(self.elapsed, self.videoNode.currentTime) -- 216
	for ____, cue in ipairs(self.currentSpec.subtitles) do -- 217
		if curT >= cue.t0 and curT <= cue.t1 then -- 217
			local line = cue.speaker ~= nil and ((cue.speaker .. "：「") .. cue.text) .. "」" or cue.text -- 219
			texts:put( -- 220
				"sm", -- 221
				line, -- 222
				uiW * 0.5, -- 223
				48, -- 224
				toColor(PALETTE.textBright, 245), -- 225
				0.5, -- 226
				0.5, -- 227
				"Center", -- 228
				1.2, -- 229
				1, -- 230
				0.08 -- 231
			) -- 231
			break -- 233
		end -- 233
	end -- 233
	if self.currentSpec.skippable and self.elapsed > 0.6 then -- 233
		local skipTrig = input.navConfirm or input.navBack or input.uiPressed or input.interact.pressed -- 239
		if skipTrig then -- 239
			self.skipHold = self.skipHold + 1 -- 241
			if self.skipHold >= 1 then -- 241
				self.ended = true -- 243
			end -- 243
		end -- 243
		texts:put( -- 246
			"xs", -- 247
			"按 确认 / Esc / 点击 跳过过场", -- 248
			uiW - 28, -- 249
			uiH - 26, -- 250
			toColor(PALETTE.textDim, 190), -- 251
			1, -- 252
			0.5, -- 253
			"Right", -- 254
			0.6, -- 255
			0.9, -- 256
			0.06 -- 257
		) -- 257
	end -- 257
	if self.ended or self.elapsed > self.currentSpec.durationSec + 1.5 then -- 257
		self:stop() -- 262
		return false -- 263
	end -- 263
	return true -- 265
end -- 184
return ____exports -- 184