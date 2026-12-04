-- [ts]: aim_assist.ts
local ____exports = {} -- 1
local ____depth = require("Script.watch.depth") -- 7
local DEPTH_Y_SCALE = ____depth.DEPTH_Y_SCALE -- 7
local ____play = require("Script.watch.play") -- 8
local worldToScreen = ____play.worldToScreen -- 8
local DEFAULT_CONE_HALF_ANGLE_RAD = 26 * math.pi / 180 -- 21
local function clamp(v, lo, hi) -- 23
	return v < lo and lo or (v > hi and hi or v) -- 24
end -- 23
local function hypot(dx, dy) -- 27
	return math.sqrt(dx * dx + dy * dy) -- 28
end -- 27
--- Use the sprite camera when supplied by the renderer, otherwise project through Play.draw's viewport.
local function projectAimPoint(p, cam, x, y, depth) -- 32
	if cam ~= nil then -- 33
		return cam:worldToScreen(x, y, depth) -- 33
	end -- 33
	return worldToScreen(x, y + depth * DEPTH_Y_SCALE, p.cam, p.view) -- 34
end -- 32
function ____exports.projectMuzzle(p, cam) -- 37
	local a = p.player -- 38
	return projectAimPoint( -- 39
		p, -- 39
		cam, -- 39
		a.x + a.facing * 8, -- 39
		a.y + a.h * 0.72, -- 39
		a.depth -- 39
	) -- 39
end -- 37
function ____exports.collectAimTargets(p, cam, stageW, stageH) -- 42
	local out = {} -- 48
	local i = 0 -- 49
	do -- 49
		i = 0 -- 50
		while i < #p.enemies do -- 50
			do -- 50
				local e = p.enemies[i + 1] -- 51
				if not e.alive then -- 52
					goto __continue9 -- 52
				end -- 52
				local isShield = e.kind == "shield" and (e.shieldHp or 0) > 0 -- 53
				local aimWorldY = e.y + e.h * (isShield and 0.88 or 0.6) -- 54
				local pt = projectAimPoint( -- 55
					p, -- 55
					cam, -- 55
					e.x, -- 55
					aimWorldY, -- 55
					e.depth or 0 -- 55
				) -- 55
				if pt.x >= -64 and pt.x <= stageW + 64 and pt.y >= -48 and pt.y <= stageH + 48 then -- 56
					out[#out + 1] = { -- 57
						sx = pt.x, -- 57
						sy = pt.y, -- 57
						shield = isShield, -- 57
						occluded = not p:isEnemyLineClear(i) -- 57
					} -- 57
				end -- 57
			end -- 57
			::__continue9:: -- 57
			i = i + 1 -- 50
		end -- 50
	end -- 50
	return out -- 60
end -- 42
--- 屏幕点选轻度磁吸（用于触屏直点 / 拖滑点射）：仅在指定像素半径内吸附最近目标。
function ____exports.snapPointAim(stageX, stageY, targets, maxSnapPx, enabled) -- 64
	if not enabled or #targets == 0 or maxSnapPx <= 0 then -- 71
		return {x = stageX, y = stageY} -- 72
	end -- 72
	local bestScore = maxSnapPx -- 74
	local bestX = stageX -- 75
	local bestY = stageY -- 76
	local i = 0 -- 77
	do -- 77
		i = 0 -- 78
		while i < #targets do -- 78
			do -- 78
				local e = targets[i + 1] -- 79
				local d = hypot(e.sx - stageX, e.sy - stageY) -- 80
				if d > maxSnapPx then -- 81
					goto __continue15 -- 81
				end -- 81
				local score = d + (e.occluded == true and maxSnapPx * 0.45 or 0) -- 83
				if score < bestScore then -- 84
					bestScore = score -- 85
					bestX = e.sx -- 86
					bestY = e.sy -- 87
				end -- 87
			end -- 87
			::__continue15:: -- 87
			i = i + 1 -- 78
		end -- 78
	end -- 78
	return {x = bestX, y = bestY} -- 90
end -- 64
--- 方向锥轻度磁吸（用于手柄右摇杆 360° 瞄准与触屏开火摇杆精瞄）。
function ____exports.snapConeAim(originX, originY, dirX, dirY, reachPx, stageW, stageH, targets, enabled, halfAngleRad) -- 94
	if halfAngleRad == nil then -- 104
		halfAngleRad = DEFAULT_CONE_HALF_ANGLE_RAD -- 104
	end -- 104
	local baseX = clamp( -- 106
		originX + dirX * reachPx, -- 106
		12, -- 106
		math.max(24, stageW - 12) -- 106
	) -- 106
	local baseY = clamp( -- 107
		originY + dirY * reachPx, -- 107
		12, -- 107
		math.max(24, stageH - 12) -- 107
	) -- 107
	if not enabled or #targets == 0 then -- 109
		return {x = baseX, y = baseY} -- 110
	end -- 110
	local wantAngle = math.atan(dirY, dirX) -- 113
	local bestScore = 1000000000 -- 114
	local bestTarget -- 115
	local i = 0 -- 116
	do -- 116
		i = 0 -- 117
		while i < #targets do -- 117
			do -- 117
				local e = targets[i + 1] -- 118
				if e.sx < -24 or e.sx > stageW + 24 or e.sy < -24 or e.sy > stageH + 24 then -- 119
					goto __continue21 -- 120
				end -- 120
				local dx = e.sx - originX -- 122
				local dy = e.sy - originY -- 123
				local dist = hypot(dx, dy) -- 124
				if dist < 18 then -- 125
					goto __continue21 -- 125
				end -- 125
				local diff = math.atan(dy, dx) - wantAngle -- 126
				while diff > math.pi do -- 127
					diff = diff - math.pi * 2 -- 127
				end -- 127
				while diff < -math.pi do -- 128
					diff = diff + math.pi * 2 -- 128
				end -- 128
				local absDiff = math.abs(diff) -- 129
				if absDiff <= halfAngleRad then -- 130
					local score = absDiff * 420 + dist * 0.25 + (e.occluded == true and 220 or 0) -- 131
					if score < bestScore then -- 132
						bestScore = score -- 133
						bestTarget = e -- 134
					end -- 134
				end -- 134
			end -- 134
			::__continue21:: -- 134
			i = i + 1 -- 117
		end -- 117
	end -- 117
	if bestTarget ~= nil then -- 139
		return { -- 140
			x = clamp( -- 141
				bestTarget.sx, -- 141
				12, -- 141
				math.max(24, stageW - 12) -- 141
			), -- 141
			y = clamp( -- 142
				bestTarget.sy, -- 142
				12, -- 142
				math.max(24, stageH - 12) -- 142
			) -- 142
		} -- 142
	end -- 142
	return {x = baseX, y = baseY} -- 145
end -- 94
--- 触屏点按「开火」大钮时的智能锁敌目标（朝向优先 + 避开墙体遮挡；无可见敌人时沿朝向平射）。
function ____exports.pickSmartFireTarget(originX, originY, facing, stageW, stageH, uiScale, targets, aimAssist, fallback) -- 149
	local dir = facing < 0 and -1 or 1 -- 160
	local sc = math.max(0.25, uiScale) -- 161
	if aimAssist and #targets > 0 then -- 162
		local bestScore = 1000000000 -- 163
		local bestX = originX + dir * 220 * sc -- 164
		local bestY = originY -- 165
		local i = 0 -- 166
		do -- 166
			i = 0 -- 167
			while i < #targets do -- 167
				do -- 167
					local e = targets[i + 1] -- 168
					if e.sx < -32 or e.sx > stageW + 32 or e.sy < -32 or e.sy > stageH + 32 then -- 169
						goto __continue32 -- 170
					end -- 170
					local dx = e.sx - originX -- 172
					local d = hypot(dx, e.sy - originY) -- 173
					local inFront = dx * dir >= -24 * sc -- 174
					local behindPenalty = inFront and 0 or 280 * sc -- 175
					local occludePenalty = e.occluded == true and 920 * sc or 0 -- 176
					local score = d + behindPenalty + occludePenalty -- 177
					if score < bestScore then -- 178
						bestScore = score -- 179
						bestX = e.sx -- 180
						bestY = e.sy -- 181
					end -- 181
				end -- 181
				::__continue32:: -- 181
				i = i + 1 -- 167
			end -- 167
		end -- 167
		if bestScore < 900 * sc then -- 185
			return { -- 186
				x = clamp( -- 187
					bestX, -- 187
					12, -- 187
					math.max(24, stageW - 12) -- 187
				), -- 187
				y = clamp( -- 188
					bestY, -- 188
					12, -- 188
					math.max(24, stageH - 12) -- 188
				) -- 188
			} -- 188
		end -- 188
	end -- 188
	if fallback ~= nil then -- 192
		return fallback -- 193
	end -- 193
	local reach = 240 * sc -- 195
	return { -- 196
		x = clamp( -- 197
			originX + dir * reach, -- 197
			16, -- 197
			math.max(32, stageW - 16) -- 197
		), -- 197
		y = clamp( -- 198
			originY, -- 198
			16, -- 198
			math.max(32, stageH - 16) -- 198
		) -- 198
	} -- 198
end -- 149
return ____exports -- 149
