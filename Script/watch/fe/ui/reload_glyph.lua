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
	if uiArt ~= nil and instanceKey ~= nil and effect ~= "normal" then -- 32
		local slot = effect == "echo" and "fe_glyph_bell" or (effect == "light" and "fe_glyph_lamp" or "fe_glyph_push") -- 34
		local sz = math.floor(r * 2.2 + 0.5) -- 37
		if uiArt:tryPlace( -- 37
			slot, -- 38
			instanceKey, -- 38
			math.floor(cx + 0.5), -- 38
			math.floor(cy + 0.5), -- 38
			sz, -- 38
			sz, -- 38
			{ -- 38
				color = toColor(col, 255), -- 39
				opacity = alpha, -- 40
				layer = layer -- 41
			} -- 41
		) then -- 41
			return -- 43
		end -- 43
	end -- 43
	local stroke = toColor(col, 235 * alpha) -- 46
	local faint = toColor(col, 130 * alpha) -- 47
	if effect == "echo" then -- 47
		draw:drawPolygon( -- 51
			{ -- 51
				Vec2(cx - r * 0.56, cy - r * 0.36), -- 52
				Vec2(cx + r * 0.56, cy - r * 0.36), -- 53
				Vec2(cx + r * 0.34, cy + r * 0.42), -- 54
				Vec2(cx, cy + r * 0.62), -- 55
				Vec2(cx - r * 0.34, cy + r * 0.42) -- 56
			}, -- 56
			Color(0, 0, 0, 0), -- 57
			1.35, -- 57
			stroke -- 57
		) -- 57
		draw:drawDot( -- 58
			Vec2(cx, cy - r * 0.54), -- 58
			math.max(1.6, r * 0.16), -- 58
			stroke -- 58
		) -- 58
		draw:drawArc( -- 59
			Vec2(cx, cy + r * 0.04), -- 59
			r * 0.92, -- 59
			-32, -- 59
			32, -- 59
			1, -- 59
			faint -- 59
		) -- 59
		draw:drawArc( -- 60
			Vec2(cx, cy + r * 0.04), -- 60
			r * 0.92, -- 60
			148, -- 60
			212, -- 60
			1, -- 60
			faint -- 60
		) -- 60
		return -- 61
	end -- 61
	if effect == "light" then -- 61
		draw:drawPolygon( -- 66
			{ -- 66
				Vec2(cx, cy + r * 0.72), -- 67
				Vec2(cx + r * 0.48, cy + r * 0.28), -- 68
				Vec2(cx + r * 0.42, cy - r * 0.44), -- 69
				Vec2(cx, cy - r * 0.64), -- 70
				Vec2(cx - r * 0.42, cy - r * 0.44), -- 71
				Vec2(cx - r * 0.48, cy + r * 0.28) -- 72
			}, -- 72
			Color(0, 0, 0, 0), -- 73
			1.35, -- 73
			stroke -- 73
		) -- 73
		drawDiamond( -- 74
			draw, -- 74
			cx, -- 74
			cy, -- 74
			r * 0.22, -- 74
			r * 0.3, -- 74
			stroke -- 74
		) -- 74
		draw:drawSegment( -- 76
			Vec2(cx - r * 0.98, cy), -- 76
			Vec2(cx - r * 0.68, cy), -- 76
			1.1, -- 76
			faint -- 76
		) -- 76
		draw:drawSegment( -- 77
			Vec2(cx + r * 0.68, cy), -- 77
			Vec2(cx + r * 0.98, cy), -- 77
			1.1, -- 77
			faint -- 77
		) -- 77
		draw:drawSegment( -- 78
			Vec2(cx, cy + r * 0.8), -- 78
			Vec2(cx, cy + r * 1.04), -- 78
			1.1, -- 78
			faint -- 78
		) -- 78
		draw:drawSegment( -- 79
			Vec2(cx, cy - r * 0.74), -- 79
			Vec2(cx, cy - r * 1), -- 79
			1.1, -- 79
			faint -- 79
		) -- 79
		return -- 80
	end -- 80
	if effect == "knockback" then -- 80
		draw:drawSegment( -- 85
			Vec2(cx - r * 0.85, cy), -- 85
			Vec2(cx + r * 0.85, cy), -- 85
			1.6, -- 85
			stroke -- 85
		) -- 85
		draw:drawSegment( -- 86
			Vec2(cx + r * 0.24, cy + r * 0.54), -- 86
			Vec2(cx + r * 0.85, cy), -- 86
			1.5, -- 86
			stroke -- 86
		) -- 86
		draw:drawSegment( -- 87
			Vec2(cx + r * 0.24, cy - r * 0.54), -- 87
			Vec2(cx + r * 0.85, cy), -- 87
			1.5, -- 87
			stroke -- 87
		) -- 87
		draw:drawSegment( -- 88
			Vec2(cx - r * 0.34, cy + r * 0.36), -- 88
			Vec2(cx + r * 0.14, cy), -- 88
			1.1, -- 88
			faint -- 88
		) -- 88
		draw:drawSegment( -- 89
			Vec2(cx - r * 0.34, cy - r * 0.36), -- 89
			Vec2(cx + r * 0.14, cy), -- 89
			1.1, -- 89
			faint -- 89
		) -- 89
		return -- 90
	end -- 90
	draw:drawRing( -- 94
		Vec2(cx, cy), -- 94
		r * 0.52, -- 94
		r * 0.68, -- 94
		Color(0, 0, 0, 0), -- 94
		1.1, -- 94
		faint -- 94
	) -- 94
end -- 20
return ____exports -- 20