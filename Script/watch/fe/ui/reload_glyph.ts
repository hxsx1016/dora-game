/**
 * 换弹效果几何纹样绘制（纯渲染工具模块，零平台/输入/目标依赖）。
 *
 * 独立拆出以打破 `reload_wheel -> target -> android/index -> touch_hud_landscape -> talent_catalog -> reload_wheel`
 * 的顶层循环依赖，供 `reload_wheel` 与 `talent_catalog` 共同引用。
 */

import { Color, DrawNode, Vec2 } from "Dora";
import { AssetSlotHost } from "Script/watch/fe/assets";
import type { ReloadEffectKind } from "Script/watch/fe/contract";
import { RGBA, drawDiamond, toColor } from "Script/watch/fe/theme";

/**
 * 绘制静音/灰度可辨的效果几何纹样（供 reload_wheel 与 talent_catalog 共享同一符号体系）：
 * - knockback：双尖横冲箭矢（实线）
 * - echo：铜铃轮廓 + 两侧声波弧（虚/双弧）
 * - light：六角提灯轮廓 + 四向破障短芒
 * - normal：素墨空圆
 */
export function drawReloadPatternGlyph(
    draw: DrawNode.Type,
    cx: number,
    cy: number,
    radius: number,
    effect: ReloadEffectKind,
    col: RGBA,
    alpha: number = 1,
    uiArt?: AssetSlotHost,
    instanceKey?: string,
    layer: number = 4,
): void {
    const r = Math.max(5, radius);
    if (uiArt !== undefined && instanceKey !== undefined && effect !== "normal") {
        const slot = effect === "echo"
            ? "fe_glyph_bell"
            : (effect === "light" ? "fe_glyph_lamp" : "fe_glyph_push");
        const sz = Math.round(r * 2.2);
        if (uiArt.tryPlace(slot, instanceKey, Math.round(cx), Math.round(cy), sz, sz, {
            color: toColor(col, 255),
            opacity: alpha,
            layer,
        })) {
            return;
        }
    }
    const stroke = toColor(col, 235 * alpha);
    const faint = toColor(col, 130 * alpha);

    if (effect === "echo") {
        // 铜铃外形：圆顶 + 下撇铃口 + 铃舌 + 左右声波短弧
        draw.drawPolygon([
            Vec2(cx - r * 0.56, cy - r * 0.36),
            Vec2(cx + r * 0.56, cy - r * 0.36),
            Vec2(cx + r * 0.34, cy + r * 0.42),
            Vec2(cx, cy + r * 0.62),
            Vec2(cx - r * 0.34, cy + r * 0.42),
        ], Color(0, 0, 0, 0), 1.35, stroke);
        draw.drawDot(Vec2(cx, cy - r * 0.54), Math.max(1.6, r * 0.16), stroke);
        draw.drawArc(Vec2(cx, cy + r * 0.04), r * 0.92, -32, 32, 1.0, faint);
        draw.drawArc(Vec2(cx, cy + r * 0.04), r * 0.92, 148, 212, 1.0, faint);
        return;
    }

    if (effect === "light") {
        // 六角明式提灯 + 芯火菱点 + 四向短芒
        draw.drawPolygon([
            Vec2(cx, cy + r * 0.72),
            Vec2(cx + r * 0.48, cy + r * 0.28),
            Vec2(cx + r * 0.42, cy - r * 0.44),
            Vec2(cx, cy - r * 0.64),
            Vec2(cx - r * 0.42, cy - r * 0.44),
            Vec2(cx - r * 0.48, cy + r * 0.28),
        ], Color(0, 0, 0, 0), 1.35, stroke);
        drawDiamond(draw, cx, cy, r * 0.22, r * 0.30, stroke);
        // 四向破障短芒（灰度下立即可辨）
        draw.drawSegment(Vec2(cx - r * 0.98, cy), Vec2(cx - r * 0.68, cy), 1.1, faint);
        draw.drawSegment(Vec2(cx + r * 0.68, cy), Vec2(cx + r * 0.98, cy), 1.1, faint);
        draw.drawSegment(Vec2(cx, cy + r * 0.80), Vec2(cx, cy + r * 1.04), 1.1, faint);
        draw.drawSegment(Vec2(cx, cy - r * 0.74), Vec2(cx, cy - r * 1.0), 1.1, faint);
        return;
    }

    if (effect === "knockback") {
        // 推退：横冲笔锋箭矢 + 双重破风折翼
        draw.drawSegment(Vec2(cx - r * 0.85, cy), Vec2(cx + r * 0.85, cy), 1.6, stroke);
        draw.drawSegment(Vec2(cx + r * 0.24, cy + r * 0.54), Vec2(cx + r * 0.85, cy), 1.5, stroke);
        draw.drawSegment(Vec2(cx + r * 0.24, cy - r * 0.54), Vec2(cx + r * 0.85, cy), 1.5, stroke);
        draw.drawSegment(Vec2(cx - r * 0.34, cy + r * 0.36), Vec2(cx + r * 0.14, cy), 1.1, faint);
        draw.drawSegment(Vec2(cx - r * 0.34, cy - r * 0.36), Vec2(cx + r * 0.14, cy), 1.1, faint);
        return;
    }

    // normal：素墨空圆
    draw.drawRing(Vec2(cx, cy), r * 0.52, r * 0.68, Color(0, 0, 0, 0), 1.1, faint);
}
