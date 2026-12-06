-- [ts]: aim_assist.ts
local ____exports = {} -- 1
local ____depth = require("Script.watch.depth") -- 7
local DEPTH_Y_SCALE = ____depth.DEPTH_Y_SCALE -- 7
local ____play = require("Script.watch.play") -- 8
local worldToScreen = ____play.worldToScreen -- 8
local DEFAULT_CONE_HALF_ANGLE_RAD = 26 * math.pi / 180 -- 25
local function clamp(v, lo, hi) -- 27
	return v < lo and lo or (v > hi and hi or v) -- 28
end -- 27
local function hypot(dx, dy) -- 31
	return math.sqrt(dx * dx + dy * dy) -- 32
end -- 31
--- 使用 3D/2.5D 相机扩展投影并返回是否在相机前方，防止 3D 镜头背面目标反向吸附。
local function projectAimPointEx(p, cam, x, y, depth) -- 36
	if cam ~= nil then -- 36
		local res = cam:worldToScreenEx(x, y, depth) -- 44
		return {x = res.x, y = res.y, inFront = res.inFront} -- 45
	end -- 45
	local pt = worldToScreen(x, y + depth * DEPTH_Y_SCALE, p.cam, p.view) -- 47
	return {x = pt.x, y = pt.y, inFront = true} -- 48
end -- 36
function ____exports.projectMuzzle(p, cam) -- 51
	local a = p.player -- 52
	local pt = projectAimPointEx( -- 53
		p, -- 53
		cam, -- 53
		a.x + a.facing * 8, -- 53
		a.y + a.h * 0.72, -- 53
		a.depth -- 53
	) -- 53
	return {x = pt.x, y = pt.y} -- 54
end -- 51
function ____exports.collectAimTargets(p, cam, stageW, stageH) -- 57
	local out = {} -- 63
	local i = 0 -- 64
	do -- 64
		i = 0 -- 65
		while i < #p.enemies do -- 65
			do -- 65
				local e = p.enemies[i + 1] -- 66
				if not e.alive then -- 66
					goto __continue9 -- 67
				end -- 67
				local isShield = e.kind == "shield" and (e.shieldHp or 0) > 0 -- 68
				local aimWorldY = e.y + e.h * (isShield and 0.88 or 0.6) -- 69
				local pt = projectAimPointEx( -- 70
					p, -- 70
					cam, -- 70
					e.x, -- 70
					aimWorldY, -- 70
					e.depth or 0 -- 70
				) -- 70
				if not pt.inFront then -- 70
					goto __continue9 -- 71
				end -- 71
				if pt.x >= -64 and pt.x <= stageW + 64 and pt.y >= -48 and pt.y <= stageH + 48 then -- 71
					out[#out + 1] = { -- 73
						sx = pt.x, -- 73
						sy = pt.y, -- 73
						shield = isShield, -- 73
						occluded = not p:isEnemyLineClear(i) -- 73
					} -- 73
				end -- 73
			end -- 73
			::__continue9:: -- 73
			i = i + 1 -- 65
		end -- 65
	end -- 65
	do -- 65
		i = 0 -- 76
		while i < #p.kegs do -- 76
			do -- 76
				local k = p.kegs[i + 1] -- 77
				if k.exploded then -- 77
					goto __continue14 -- 78
				end -- 78
				local pt = projectAimPointEx( -- 79
					p, -- 79
					cam, -- 79
					k.x, -- 79
					k.y + 18, -- 79
					k.depth -- 79
				) -- 79
				if not pt.inFront then -- 79
					goto __continue14 -- 80
				end -- 80
				if pt.x >= -64 and pt.x <= stageW + 64 and pt.y >= -48 and pt.y <= stageH + 48 then -- 80
					local hasEnemy = false -- 82
					local r = k.radius -- 83
					do -- 83
						local ei = 0 -- 84
						while ei < #p.enemies do -- 84
							do -- 84
								local e = p.enemies[ei + 1] -- 85
								if not e.alive or e.kind == "target" then -- 85
									goto __continue19 -- 86
								end -- 86
								local dx = e.x - k.x -- 87
								local dy = e.y - k.y -- 88
								local dz = (e.depth or 0) - k.depth -- 89
								if dx * dx + dy * dy + dz * dz <= r * r then -- 89
									hasEnemy = true -- 91
									break -- 92
								end -- 92
							end -- 92
							::__continue19:: -- 92
							ei = ei + 1 -- 84
						end -- 84
					end -- 84
					out[#out + 1] = { -- 95
						sx = pt.x, -- 96
						sy = pt.y, -- 97
						shield = false, -- 98
						occluded = not p:isKegLineClear(i), -- 99
						keg = true, -- 100
						kegHasEnemy = hasEnemy -- 101
					} -- 101
				end -- 101
			end -- 101
			::__continue14:: -- 101
			i = i + 1 -- 76
		end -- 76
	end -- 76
	return out -- 105
end -- 57
--- 屏幕点选轻度磁吸（用于触屏直点 / 拖滑点射）：仅在指定像素半径内吸附最近目标。
function ____exports.snapPointAim(stageX, stageY, targets, maxSnapPx, enabled) -- 109
	if not enabled or #targets == 0 or maxSnapPx <= 0 then -- 109
		return {x = stageX, y = stageY} -- 117
	end -- 117
	local bestScore = maxSnapPx -- 119
	local bestX = stageX -- 120
	local bestY = stageY -- 121
	local i = 0 -- 122
	do -- 122
		i = 0 -- 123
		while i < #targets do -- 123
			do -- 123
				local e = targets[i + 1] -- 124
				local d = hypot(e.sx - stageX, e.sy - stageY) -- 125
				if d > maxSnapPx then -- 125
					goto __continue25 -- 126
				end -- 126
				local score = d + (e.occluded == true and maxSnapPx * 0.45 or 0) -- 128
				if score < bestScore then -- 128
					bestScore = score -- 130
					bestX = e.sx -- 131
					bestY = e.sy -- 132
				end -- 132
			end -- 132
			::__continue25:: -- 132
			i = i + 1 -- 123
		end -- 123
	end -- 123
	return {x = bestX, y = bestY} -- 135
end -- 109
--- 方向锥轻度磁吸（用于手柄右摇杆 360° 瞄准与触屏开火摇杆精瞄）。
function ____exports.snapConeAim(originX, originY, dirX, dirY, reachPx, stageW, stageH, targets, enabled, halfAngleRad) -- 139
	if halfAngleRad == nil then -- 139
		halfAngleRad = DEFAULT_CONE_HALF_ANGLE_RAD -- 149
	end -- 149
	local baseX = clamp( -- 151
		originX + dirX * reachPx, -- 151
		12, -- 151
		math.max(24, stageW - 12) -- 151
	) -- 151
	local baseY = clamp( -- 152
		originY + dirY * reachPx, -- 152
		12, -- 152
		math.max(24, stageH - 12) -- 152
	) -- 152
	if not enabled or #targets == 0 then -- 152
		return {x = baseX, y = baseY} -- 155
	end -- 155
	local wantAngle = math.atan(dirY, dirX) -- 158
	local bestScore = 1000000000 -- 159
	local bestTarget -- 160
	local i = 0 -- 161
	do -- 161
		i = 0 -- 162
		while i < #targets do -- 162
			do -- 162
				local e = targets[i + 1] -- 163
				if e.sx < -24 or e.sx > stageW + 24 or e.sy < -24 or e.sy > stageH + 24 then -- 163
					goto __continue31 -- 165
				end -- 165
				local dx = e.sx - originX -- 167
				local dy = e.sy - originY -- 168
				local dist = hypot(dx, dy) -- 169
				if dist < 18 then -- 169
					goto __continue31 -- 170
				end -- 170
				local diff = math.atan(dy, dx) - wantAngle -- 171
				while diff > math.pi do -- 171
					diff = diff - math.pi * 2 -- 172
				end -- 172
				while diff < -math.pi do -- 172
					diff = diff + math.pi * 2 -- 173
				end -- 173
				local absDiff = math.abs(diff) -- 174
				if absDiff <= halfAngleRad then -- 174
					local score = absDiff * 420 + dist * 0.25 + (e.occluded == true and 220 or 0) -- 176
					if score < bestScore then -- 176
						bestScore = score -- 178
						bestTarget = e -- 179
					end -- 179
				end -- 179
			end -- 179
			::__continue31:: -- 179
			i = i + 1 -- 162
		end -- 162
	end -- 162
	if bestTarget ~= nil then -- 162
		return { -- 185
			x = clamp( -- 186
				bestTarget.sx, -- 186
				12, -- 186
				math.max(24, stageW - 12) -- 186
			), -- 186
			y = clamp( -- 187
				bestTarget.sy, -- 187
				12, -- 187
				math.max(24, stageH - 12) -- 187
			) -- 187
		} -- 187
	end -- 187
	return {x = baseX, y = baseY} -- 190
end -- 139
--- 触屏点按「开火」大钮时的智能锁敌目标（朝向优先 + 避开墙体遮挡；无可见敌人时沿朝向平射）。
function ____exports.pickSmartFireTarget(originX, originY, facing, stageW, stageH, uiScale, targets, aimAssist, fallback) -- 194
	local dir = facing < 0 and -1 or 1 -- 205
	local sc = math.max(0.25, uiScale) -- 206
	if aimAssist and #targets > 0 then -- 206
		local bestScore = 1000000000 -- 208
		local bestX = originX + dir * 220 * sc -- 209
		local bestY = originY -- 210
		local i = 0 -- 211
		do -- 211
			i = 0 -- 212
			while i < #targets do -- 212
				do -- 212
					local e = targets[i + 1] -- 213
					if e.keg == true and e.kegHasEnemy ~= true then -- 213
						goto __continue42 -- 215
					end -- 215
					if e.sx < -32 or e.sx > stageW + 32 or e.sy < -32 or e.sy > stageH + 32 then -- 215
						goto __continue42 -- 218
					end -- 218
					local dx = e.sx - originX -- 220
					local d = hypot(dx, e.sy - originY) -- 221
					local inFront = dx * dir >= -24 * sc -- 222
					local behindPenalty = inFront and 0 or 280 * sc -- 223
					local occludePenalty = e.occluded == true and 920 * sc or 0 -- 224
					local kegBonus = e.keg == true and e.kegHasEnemy == true and -60 * sc or 0 -- 225
					local score = d + behindPenalty + occludePenalty + kegBonus -- 226
					if score < bestScore then -- 226
						bestScore = score -- 228
						bestX = e.sx -- 229
						bestY = e.sy -- 230
					end -- 230
				end -- 230
				::__continue42:: -- 230
				i = i + 1 -- 212
			end -- 212
		end -- 212
		if bestScore < 900 * sc then -- 212
			return { -- 235
				x = clamp( -- 236
					bestX, -- 236
					12, -- 236
					math.max(24, stageW - 12) -- 236
				), -- 236
				y = clamp( -- 237
					bestY, -- 237
					12, -- 237
					math.max(24, stageH - 12) -- 237
				) -- 237
			} -- 237
		end -- 237
	end -- 237
	if fallback ~= nil then -- 237
		return fallback -- 242
	end -- 242
	local reach = 240 * sc -- 244
	return { -- 245
		x = clamp( -- 246
			originX + dir * reach, -- 246
			16, -- 246
			math.max(32, stageW - 16) -- 246
		), -- 246
		y = clamp( -- 247
			originY, -- 247
			16, -- 247
			math.max(32, stageH - 16) -- 247
		) -- 247
	} -- 247
end -- 194
return ____exports -- 194