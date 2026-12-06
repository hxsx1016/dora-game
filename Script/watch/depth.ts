import type { DepthRange } from "Script/watch/rooms";

/** 统一真实米制换算：52 逻辑单位 = 1 米（周戍 88u = 1.69m，小满 56u = 1.08m）。 */
export const UNITS_PER_METER = 52;
export const U2M = 1 / UNITS_PER_METER;

/** 角色脚下在前后方向占据的半宽（约 0.21m）。 */
export const ACTOR_DEPTH_HALF = 11;
/** 交互纵深判定容差（约 0.54m）。 */
export const INTERACT_DEPTH_REACH = 28;
/** 兼容旧 2.5D 投影辅助与无头回放回退用的纵深压扁系数（真 3D 渲染与射线瞄准不再依赖此值）。 */
export const DEPTH_Y_SCALE = 0.42;

/** 3D 战斗道路三档间距与边沿留白：总宽 190u ≈ 3.65m（lower=-60, middle=0, upper=+60）。 */
export const LANE_SPACING = 60;
export const LANE_MARGIN = 35;

/** 关卡摆放用的占地区段。 */
export type DepthLane = "upper" | "middle" | "lower";
export const LANE_DEPTH: Record<DepthLane, number> = { upper: LANE_SPACING, middle: 0, lower: -LANE_SPACING };
export const LANE_ROAD: DepthRange = { min: LANE_DEPTH.lower - LANE_MARGIN, max: LANE_DEPTH.upper + LANE_MARGIN };
/** 现代纪念展厅独立 3D 纵深边界（总宽 230u ≈ 4.42m）。 */
export const MUSEUM_DEPTH: DepthRange = { min: -115, max: 115 };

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
