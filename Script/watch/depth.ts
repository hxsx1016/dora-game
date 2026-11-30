import type { DepthRange } from "Script/watch/rooms";

/** 角色脚下在前后方向占据的半宽。 */
export const ACTOR_DEPTH_HALF = 7;
export const INTERACT_DEPTH_REACH = 18;
/** 2.5D 地面纵深投影到屏幕 Y 轴的透视压扁系数（避免 1:1 映射把路面画成竖墙、把矮柜顶盖拉高 56 单位）。 */
export const DEPTH_Y_SCALE = 0.42;
const LANE_SPACING = 32;
const LANE_MARGIN = 12;

/** 关卡摆放用的占地区段。 */
export type DepthLane = "upper" | "middle" | "lower";
export const LANE_DEPTH: Record<DepthLane, number> = { upper: LANE_SPACING, middle: 0, lower: -LANE_SPACING };
export const LANE_ROAD: DepthRange = { min: LANE_DEPTH.lower - LANE_MARGIN, max: LANE_DEPTH.upper + LANE_MARGIN };

/** 普通障碍物最多占道路纵深的三分之一，保留原来的靠前/靠后摆位。 */
export function propFootprint(road: DepthRange, authored: DepthRange = road): DepthRange {
    const min = Math.max(road.min, authored.min);
    const max = Math.min(road.max, authored.max);
    const width = (road.max - road.min) / 3;
    if (max - min <= width) {
        return { min, max };
    }
    const mid = (road.min + road.max) * 0.5;
    // 横跨中路的宽道具收向中路，但不挪出原占地；靠墙件仍留在原来的一侧。
    const center = min <= mid && max >= mid
        ? Math.max(min + width * 0.5, Math.min(max - width * 0.5, mid))
        : (min + max) * 0.5;
    return { min: center - width * 0.5, max: center + width * 0.5 };
}

/** 相邻档位合成一块占地。分开的档位各生成一块，给中间留下通道。 */
export function laneFootprints(lanes: readonly DepthLane[]): DepthRange[] {
    const footprints: DepthRange[] = [];
    const ordered: DepthLane[] = ["lower", "middle", "upper"];
    let run: DepthRange | undefined;
    for (const lane of ordered) {
        if (!lanes.includes(lane)) {
            run = undefined;
            continue;
        }
        const center = LANE_DEPTH[lane];
        if (run === undefined) {
            run = { min: center - LANE_MARGIN, max: center + LANE_MARGIN };
            footprints.push(run);
        } else {
            run.max = center + LANE_MARGIN;
        }
    }
    return footprints;
}

export function overlapsDepth(depth: number, range: DepthRange | undefined, half: number): boolean {
    return range === undefined || (depth + half > range.min && depth - half < range.max);
}

export function inReachDepth(depth: number, target: number = 0): boolean {
    return Math.abs(depth - target) <= INTERACT_DEPTH_REACH;
}
