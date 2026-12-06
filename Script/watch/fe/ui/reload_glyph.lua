-- [ts]: reload_glyph.ts
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 8
local Color = ____Dora.Color -- 8
local Vec2 = ____Dora.Vec2 -- 8
local ____theme = require("Script.watch.fe.theme") -- 11
local drawDiamond = ____theme.drawDiamond -- 11
local toColor = ____theme.toColor -- 11
--- 绘制静音/灰度可辨的效果几何纹样（供 reload_wheel 与 talent_catalog 共享同一符号体系）：
-- - knockback：双尖横冲箭矢（实线）
-- - echo：铜铃轮廓 + 两侧声波弧（虚/双弧）
-- - light：六角提灯轮廓 + 四向破障短芒
-- - normal：素墨空圆
function ____exports.drawReloadPatternGlyph(draw, cx, cy, radius, effect, col, alpha, uiArt, instanceKey, layer) -- 20
	if alpha == nil then -- 20
		alpha = 1 -- 27
	end -- 27
	if layer == nil then -- 27
		layer = 4 -- 30
	end -- 30
	local r = math.max(5, radius) -- 32
	local ____ = uiArt -- 32
	local ____ = instanceKey -- 32
	local ____ = layer -- 32
	local stroke = toColor(col, 235 * alpha) -- 36
	local faint = toColor(col, 130 * alpha) -- 37
	if effect == "echo" then -- 37
		draw:drawPolygon( -- 41
			{ -- 41
				Vec2(cx - r * 0.56, cy - r * 0.36), -- 42
				Vec2(cx + r * 0.56, cy - r * 0.36), -- 43
				Vec2(cx + r * 0.34, cy + r * 0.42), -- 44
				Vec2(cx, cy + r * 0.62), -- 45
				Vec2(cx - r * 0.34, cy + r * 0.42) -- 46
			}, -- 46
			Color(0, 0, 0, 0), -- 47
			1.35, -- 47
			stroke -- 47
		) -- 47
		draw:drawDot( -- 48
			Vec2(cx, cy - r * 0.54), -- 48
			math.max(1.6, r * 0.16), -- 48
			stroke -- 48
		) -- 48
		draw:drawArc( -- 49
			Vec2(cx, cy + r * 0.04), -- 49
			r * 0.92, -- 49
			-32, -- 49
			32, -- 49
			1, -- 49
			faint -- 49
		) -- 49
		draw:drawArc( -- 50
			Vec2(cx, cy + r * 0.04), -- 50
			r * 0.92, -- 50
			148, -- 50
			212, -- 50
			1, -- 50
			faint -- 50
		) -- 50
		return -- 51
	end -- 51
	if effect == "light" then -- 51
		draw:drawPolygon( -- 56
			{ -- 56
				Vec2(cx, cy + r * 0.72), -- 57
				Vec2(cx + r * 0.48, cy + r * 0.28), -- 58
				Vec2(cx + r * 0.42, cy - r * 0.44), -- 59
				Vec2(cx, cy - r * 0.64), -- 60
				Vec2(cx - r * 0.42, cy - r * 0.44), -- 61
				Vec2(cx - r * 0.48, cy + r * 0.28) -- 62
			}, -- 62
			Color(0, 0, 0, 0), -- 63
			1.35, -- 63
			stroke -- 63
		) -- 63
		drawDiamond( -- 64
			draw, -- 64
			cx, -- 64
			cy, -- 64
			r * 0.22, -- 64
			r * 0.3, -- 64
			stroke -- 64
		) -- 64
		draw:drawSegment( -- 66
			Vec2(cx - r * 0.98, cy), -- 66
			Vec2(cx - r * 0.68, cy), -- 66
			1.1, -- 66
			faint -- 66
		) -- 66
		draw:drawSegment( -- 67
			Vec2(cx + r * 0.68, cy), -- 67
			Vec2(cx + r * 0.98, cy), -- 67
			1.1, -- 67
			faint -- 67
		) -- 67
		draw:drawSegment( -- 68
			Vec2(cx, cy + r * 0.8), -- 68
			Vec2(cx, cy + r * 1.04), -- 68
			1.1, -- 68
			faint -- 68
		) -- 68
		draw:drawSegment( -- 69
			Vec2(cx, cy - r * 0.74), -- 69
			Vec2(cx, cy - r * 1), -- 69
			1.1, -- 69
			faint -- 69
		) -- 69
		return -- 70
	end -- 70
	if effect == "knockback" then -- 70
		draw:drawSegment( -- 75
			Vec2(cx - r * 0.85, cy), -- 75
			Vec2(cx + r * 0.85, cy), -- 75
			1.6, -- 75
			stroke -- 75
		) -- 75
		draw:drawSegment( -- 76
			Vec2(cx + r * 0.24, cy + r * 0.54), -- 76
			Vec2(cx + r * 0.85, cy), -- 76
			1.5, -- 76
			stroke -- 76
		) -- 76
		draw:drawSegment( -- 77
			Vec2(cx + r * 0.24, cy - r * 0.54), -- 77
			Vec2(cx + r * 0.85, cy), -- 77
			1.5, -- 77
			stroke -- 77
		) -- 77
		draw:drawSegment( -- 78
			Vec2(cx - r * 0.34, cy + r * 0.36), -- 78
			Vec2(cx + r * 0.14, cy), -- 78
			1.1, -- 78
			faint -- 78
		) -- 78
		draw:drawSegment( -- 79
			Vec2(cx - r * 0.34, cy - r * 0.36), -- 79
			Vec2(cx + r * 0.14, cy), -- 79
			1.1, -- 79
			faint -- 79
		) -- 79
		return -- 80
	end -- 80
	draw:drawRing( -- 84
		Vec2(cx, cy), -- 84
		r * 0.52, -- 84
		r * 0.68, -- 84
		Color(0, 0, 0, 0), -- 84
		1.1, -- 84
		faint -- 84
	) -- 84
end -- 20
return ____exports -- 20