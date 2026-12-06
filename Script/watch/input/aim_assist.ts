/**
 * 《向西守望》共享瞄准目标采集与轻度敌兵磁吸辅助（仅安卓、掌机、Web 引入）。
 *
 * Windows 发行包不引入、不打包本模块。
 */

import { DEPTH_Y_SCALE } from "Script/watch/depth";
import { Play, worldToScreen } from "Script/watch/play";
import { CameraDirector } from "Script/watch/fe/camera";

export interface AimTargetCandidate {
    /** 主舞台局部坐标（左下原点，与 Input.mx / Input.my 一致） */
    sx: number;
    sy: number;
    /** 盾兵标记（有效持盾时瞄准点自动抬高至盾顶上方） */
    shield: boolean;
    /** 枪口到目标之间是否被实体墙体/掩体遮挡（灯纹穿掩体时为 false） */
    occluded?: boolean;
    /** 是否为可引爆火药陶瓮 */
    keg?: boolean;
    /** 火药陶瓮爆炸范围内是否有存活敌兵（供智能一键开火决定是否优先引爆） */
    kegHasEnemy?: boolean;
}

const DEFAULT_CONE_HALF_ANGLE_RAD = (26 * Math.PI) / 180;

function clamp(v: number, lo: number, hi: number): number {
    return v < lo ? lo : (v > hi ? hi : v);
}

function hypot(dx: number, dy: number): number {
    return Math.sqrt(dx * dx + dy * dy);
}

/** 使用 3D/2.5D 相机扩展投影并返回是否在相机前方，防止 3D 镜头背面目标反向吸附。 */
function projectAimPointEx(
    p: Play,
    cam: CameraDirector | undefined,
    x: number,
    y: number,
    depth: number,
): { x: number; y: number; inFront: boolean } {
    if (cam !== undefined) {
        const res = cam.worldToScreenEx(x, y, depth);
        return { x: res.x, y: res.y, inFront: res.inFront };
    }
    const pt = worldToScreen(x, y + depth * DEPTH_Y_SCALE, p.cam, p.view);
    return { x: pt.x, y: pt.y, inFront: true };
}

export function projectMuzzle(p: Play, cam: CameraDirector | undefined): { x: number; y: number } {
    const a = p.player;
    const pt = projectAimPointEx(p, cam, a.x + a.facing * 8, a.y + a.h * 0.72, a.depth);
    return { x: pt.x, y: pt.y };
}

export function collectAimTargets(
    p: Play,
    cam: CameraDirector | undefined,
    stageW: number,
    stageH: number,
): AimTargetCandidate[] {
    const out: AimTargetCandidate[] = [];
    let i = 0;
    for (i = 0; i < p.enemies.length; i++) {
        const e = p.enemies[i];
        if (!e.alive) continue;
        const isShield = e.kind === "shield" && (e.shieldHp ?? 0) > 0;
        const aimWorldY = e.y + e.h * (isShield ? 0.88 : 0.60);
        const pt = projectAimPointEx(p, cam, e.x, aimWorldY, e.depth ?? 0);
        if (!pt.inFront) continue;
        if (pt.x >= -64 && pt.x <= stageW + 64 && pt.y >= -48 && pt.y <= stageH + 48) {
            out.push({ sx: pt.x, sy: pt.y, shield: isShield, occluded: !p.isEnemyLineClear(i) });
        }
    }
    for (i = 0; i < p.kegs.length; i++) {
        const k = p.kegs[i];
        if (k.exploded) continue;
        const pt = projectAimPointEx(p, cam, k.x, k.y + 18, k.depth);
        if (!pt.inFront) continue;
        if (pt.x >= -64 && pt.x <= stageW + 64 && pt.y >= -48 && pt.y <= stageH + 48) {
            let hasEnemy = false;
            const r = k.radius;
            for (let ei = 0; ei < p.enemies.length; ei++) {
                const e = p.enemies[ei];
                if (!e.alive || e.kind === "target") continue;
                const dx = e.x - k.x;
                const dy = e.y - k.y;
                const dz = (e.depth ?? 0) - k.depth;
                if (dx * dx + dy * dy + dz * dz <= r * r) {
                    hasEnemy = true;
                    break;
                }
            }
            out.push({
                sx: pt.x,
                sy: pt.y,
                shield: false,
                occluded: !p.isKegLineClear(i),
                keg: true,
                kegHasEnemy: hasEnemy,
            });
        }
    }
    return out;
}

/** 屏幕点选轻度磁吸（用于触屏直点 / 拖滑点射）：仅在指定像素半径内吸附最近目标。 */
export function snapPointAim(
    stageX: number,
    stageY: number,
    targets: AimTargetCandidate[],
    maxSnapPx: number,
    enabled: boolean,
): { x: number; y: number } {
    if (!enabled || targets.length === 0 || maxSnapPx <= 0) {
        return { x: stageX, y: stageY };
    }
    let bestScore = maxSnapPx;
    let bestX = stageX;
    let bestY = stageY;
    let i = 0;
    for (i = 0; i < targets.length; i++) {
        const e = targets[i];
        const d = hypot(e.sx - stageX, e.sy - stageY);
        if (d > maxSnapPx) continue;
        // 优先吸附无遮挡目标（有遮挡时仅在更贴近指针时才吸附）
        const score = d + (e.occluded === true ? maxSnapPx * 0.45 : 0);
        if (score < bestScore) {
            bestScore = score;
            bestX = e.sx;
            bestY = e.sy;
        }
    }
    return { x: bestX, y: bestY };
}

/** 方向锥轻度磁吸（用于手柄右摇杆 360° 瞄准与触屏开火摇杆精瞄）。 */
export function snapConeAim(
    originX: number,
    originY: number,
    dirX: number,
    dirY: number,
    reachPx: number,
    stageW: number,
    stageH: number,
    targets: AimTargetCandidate[],
    enabled: boolean,
    halfAngleRad: number = DEFAULT_CONE_HALF_ANGLE_RAD,
): { x: number; y: number } {
    const baseX = clamp(originX + dirX * reachPx, 12, Math.max(24, stageW - 12));
    const baseY = clamp(originY + dirY * reachPx, 12, Math.max(24, stageH - 12));

    if (!enabled || targets.length === 0) {
        return { x: baseX, y: baseY };
    }

    const wantAngle = Math.atan2(dirY, dirX);
    let bestScore = 1e9;
    let bestTarget: AimTargetCandidate | undefined;
    let i = 0;
    for (i = 0; i < targets.length; i++) {
        const e = targets[i];
        if (e.sx < -24 || e.sx > stageW + 24 || e.sy < -24 || e.sy > stageH + 24) {
            continue;
        }
        const dx = e.sx - originX;
        const dy = e.sy - originY;
        const dist = hypot(dx, dy);
        if (dist < 18) continue;
        let diff = Math.atan2(dy, dx) - wantAngle;
        while (diff > Math.PI) diff -= Math.PI * 2;
        while (diff < -Math.PI) diff += Math.PI * 2;
        const absDiff = Math.abs(diff);
        if (absDiff <= halfAngleRad) {
            const score = absDiff * 420 + dist * 0.25 + (e.occluded === true ? 220 : 0);
            if (score < bestScore) {
                bestScore = score;
                bestTarget = e;
            }
        }
    }

    if (bestTarget !== undefined) {
        return {
            x: clamp(bestTarget.sx, 12, Math.max(24, stageW - 12)),
            y: clamp(bestTarget.sy, 12, Math.max(24, stageH - 12)),
        };
    }
    return { x: baseX, y: baseY };
}

/** 触屏点按「开火」大钮时的智能锁敌目标（朝向优先 + 避开墙体遮挡；无可见敌人时沿朝向平射）。 */
export function pickSmartFireTarget(
    originX: number,
    originY: number,
    facing: number,
    stageW: number,
    stageH: number,
    uiScale: number,
    targets: AimTargetCandidate[],
    aimAssist: boolean,
    fallback?: { x: number; y: number },
): { x: number; y: number } {
    const dir = facing < 0 ? -1 : 1;
    const sc = Math.max(0.25, uiScale);
    if (aimAssist && targets.length > 0) {
        let bestScore = 1e9;
        let bestX = originX + dir * 220 * sc;
        let bestY = originY;
        let i = 0;
        for (i = 0; i < targets.length; i++) {
            const e = targets[i];
            if (e.keg === true && e.kegHasEnemy !== true) {
                continue;
            }
            if (e.sx < -32 || e.sx > stageW + 32 || e.sy < -32 || e.sy > stageH + 32) {
                continue;
            }
            const dx = e.sx - originX;
            const d = hypot(dx, e.sy - originY);
            const inFront = dx * dir >= -24 * sc;
            const behindPenalty = inFront ? 0 : 280 * sc;
            const occludePenalty = e.occluded === true ? 920 * sc : 0;
            const kegBonus = e.keg === true && e.kegHasEnemy === true ? -60 * sc : 0;
            const score = d + behindPenalty + occludePenalty + kegBonus;
            if (score < bestScore) {
                bestScore = score;
                bestX = e.sx;
                bestY = e.sy;
            }
        }
        // 仅当存在至少一名无遮挡目标，或唯一可见目标离得足够近时才自动锁敌
        if (bestScore < 900 * sc) {
            return {
                x: clamp(bestX, 12, Math.max(24, stageW - 12)),
                y: clamp(bestY, 12, Math.max(24, stageH - 12)),
            };
        }
    }
    if (fallback !== undefined) {
        return fallback;
    }
    const reach = 240 * sc;
    return {
        x: clamp(originX + dir * reach, 16, Math.max(32, stageW - 16)),
        y: clamp(originY, 16, Math.max(32, stageH - 16)),
    };
}
