-- [ts]: depth.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__ArrayIncludes = ____lualib.__TS__ArrayIncludes -- 1
local ____exports = {} -- 1
--- 角色脚下在前后方向占据的半宽。
____exports.ACTOR_DEPTH_HALF = 7 -- 4
____exports.INTERACT_DEPTH_REACH = 18 -- 5
--- 2.5D 地面纵深投影到屏幕 Y 轴的透视压扁系数（避免 1:1 映射把路面画成竖墙、把矮柜顶盖拉高 56 单位）。
____exports.DEPTH_Y_SCALE = 0.42 -- 7
local LANE_SPACING = 32 -- 8
local LANE_MARGIN = 12 -- 9
____exports.LANE_DEPTH = {upper = LANE_SPACING, middle = 0, lower = -LANE_SPACING} -- 13
____exports.LANE_ROAD = {min = ____exports.LANE_DEPTH.lower - LANE_MARGIN, max = ____exports.LANE_DEPTH.upper + LANE_MARGIN} -- 14
--- 普通障碍物最多占道路纵深的三分之一，保留原来的靠前/靠后摆位。
function ____exports.propFootprint(road, authored) -- 17
	if authored == nil then -- 17
		authored = road -- 17
	end -- 17
	local min = math.max(road.min, authored.min) -- 18
	local max = math.min(road.max, authored.max) -- 19
	local width = (road.max - road.min) / 3 -- 20
	if max - min <= width then -- 20
		return {min = min, max = max} -- 22
	end -- 22
	local mid = (road.min + road.max) * 0.5 -- 24
	local center = min <= mid and max >= mid and math.max( -- 26
		min + width * 0.5, -- 27
		math.min(max - width * 0.5, mid) -- 27
	) or (min + max) * 0.5 -- 27
	return {min = center - width * 0.5, max = center + width * 0.5} -- 29
end -- 17
--- 相邻档位合成一块占地。分开的档位各生成一块，给中间留下通道。
function ____exports.laneFootprints(lanes) -- 33
	local footprints = {} -- 34
	local ordered = {"lower", "middle", "upper"} -- 35
	local run -- 36
	for ____, lane in ipairs(ordered) do -- 37
		do -- 37
			if not __TS__ArrayIncludes(lanes, lane) then -- 37
				run = nil -- 39
				goto __continue5 -- 40
			end -- 40
			local center = ____exports.LANE_DEPTH[lane] -- 42
			if run == nil then -- 42
				run = {min = center - LANE_MARGIN, max = center + LANE_MARGIN} -- 44
				footprints[#footprints + 1] = run -- 45
			else -- 45
				run.max = center + LANE_MARGIN -- 47
			end -- 47
		end -- 47
		::__continue5:: -- 47
	end -- 47
	return footprints -- 50
end -- 33
function ____exports.overlapsDepth(depth, range, half) -- 53
	return range == nil or depth + half > range.min and depth - half < range.max -- 54
end -- 53
function ____exports.inReachDepth(depth, target) -- 57
	if target == nil then -- 57
		target = 0 -- 57
	end -- 57
	return math.abs(depth - target) <= ____exports.INTERACT_DEPTH_REACH -- 58
end -- 57
return ____exports -- 57