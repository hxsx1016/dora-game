-- [ts]: depth.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__ArrayIncludes = ____lualib.__TS__ArrayIncludes -- 1
local ____exports = {} -- 1
--- 统一真实米制换算：52 逻辑单位 = 1 米（周戍 88u = 1.69m，小满 56u = 1.08m）。
____exports.UNITS_PER_METER = 52 -- 4
____exports.U2M = 1 / ____exports.UNITS_PER_METER -- 5
--- 角色脚下在前后方向占据的半宽（约 0.21m）。
____exports.ACTOR_DEPTH_HALF = 11 -- 8
--- 交互纵深判定容差（约 0.54m）。
____exports.INTERACT_DEPTH_REACH = 28 -- 10
--- 兼容旧 2.5D 投影辅助与无头回放回退用的纵深压扁系数（真 3D 渲染与射线瞄准不再依赖此值）。
____exports.DEPTH_Y_SCALE = 0.42 -- 12
--- 3D 战斗道路三档间距与边沿留白：总宽 190u ≈ 3.65m（lower=-60, middle=0, upper=+60）。
____exports.LANE_SPACING = 60 -- 15
____exports.LANE_MARGIN = 35 -- 16
____exports.LANE_DEPTH = {upper = ____exports.LANE_SPACING, middle = 0, lower = -____exports.LANE_SPACING} -- 20
____exports.LANE_ROAD = {min = ____exports.LANE_DEPTH.lower - ____exports.LANE_MARGIN, max = ____exports.LANE_DEPTH.upper + ____exports.LANE_MARGIN} -- 21
--- 现代纪念展厅独立 3D 纵深边界（总宽 230u ≈ 4.42m）。
____exports.MUSEUM_DEPTH = {min = -115, max = 115} -- 23
--- 相邻档位合成一块占地。分开的档位各生成一块，给中间留下通道。
function ____exports.laneFootprints(lanes) -- 26
	local footprints = {} -- 27
	local ordered = {"lower", "middle", "upper"} -- 28
	local run -- 29
	for ____, lane in ipairs(ordered) do -- 30
		do -- 30
			if not __TS__ArrayIncludes(lanes, lane) then -- 30
				run = nil -- 32
				goto __continue3 -- 33
			end -- 33
			local center = ____exports.LANE_DEPTH[lane] -- 35
			if run == nil then -- 35
				run = {min = center - ____exports.LANE_MARGIN, max = center + ____exports.LANE_MARGIN} -- 37
				footprints[#footprints + 1] = run -- 38
			else -- 38
				run.max = center + ____exports.LANE_MARGIN -- 40
			end -- 40
		end -- 40
		::__continue3:: -- 40
	end -- 40
	return footprints -- 43
end -- 26
function ____exports.overlapsDepth(depth, range, half) -- 46
	return range == nil or depth + half > range.min and depth - half < range.max -- 47
end -- 46
function ____exports.inReachDepth(depth, target) -- 50
	if target == nil then -- 50
		target = 0 -- 50
	end -- 50
	return math.abs(depth - target) <= ____exports.INTERACT_DEPTH_REACH -- 51
end -- 50
return ____exports -- 50