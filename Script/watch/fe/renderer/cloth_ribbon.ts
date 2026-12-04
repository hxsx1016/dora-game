/**
 * 《向西守望》实时 Verlet 像素飘带与红缨次级物理系统（ClothRibbonSystem）：
 *
 * 设计目标（对标《死亡细胞》标志性围巾拖尾的明代写实化演绎）：
 * - 严格消费世界时钟 worldDt（暂停瞬间归零冻结、换弹慢时优雅 0.25× 慢放、顿帧同步定格）；
 * - 驱动周戍「铁盔红缨 + 靛青抹额双带」、小满「双髻朱红发带」、朱缨头领「长赤缨」；
 * - 受场景风场 + 角色位移惯性 + 重力下垂 + 起跳/滑铲/受击瞬间脉冲共同作用，
 *   急停前甩、疾跑后曳、跃起下垂、坠落上扬，以克制明代暗色像素块渲染，零贴图膨胀、零光污染。
 */

import { Color, DrawNode, Vec2 } from "Dora";
import { CameraDirector } from "Script/watch/fe/camera";
import { RGBA } from "Script/watch/fe/theme";

interface VerletNode {
    x: number;
    y: number;
    px: number;
    py: number;
}

class RibbonChain {
    private nodes: VerletNode[] = [];
    private initialized = false;
    private segLen: number;
    private baseWidth: number;
    private tipWidth: number;
    private gravity: number;
    private windMul: number;
    private damping: number;
    private colRoot: RGBA;
    private colTip: RGBA;
    private colOutline: RGBA;

    constructor(
        count: number,
        segLen: number,
        baseWidth: number,
        tipWidth: number,
        gravity: number,
        windMul: number,
        damping: number,
        colRoot: RGBA,
        colTip: RGBA,
        colOutline: RGBA,
    ) {
        this.segLen = segLen;
        this.baseWidth = baseWidth;
        this.tipWidth = tipWidth;
        this.gravity = gravity;
        this.windMul = windMul;
        this.damping = damping;
        this.colRoot = colRoot;
        this.colTip = colTip;
        this.colOutline = colOutline;
        for (let i = 0; i < count; i++) {
            this.nodes.push({ x: 0, y: 0, px: 0, py: 0 });
        }
    }

    reset(): void {
        this.initialized = false;
    }

    snap(ax: number, ay: number, facing: number): void {
        const f = facing >= 0 ? 1 : -1;
        for (let i = 0; i < this.nodes.length; i++) {
            const nx = ax - f * i * this.segLen * 0.88;
            const ny = ay - i * this.segLen * 0.25;
            this.nodes[i].x = nx;
            this.nodes[i].y = ny;
            this.nodes[i].px = nx;
            this.nodes[i].py = ny;
        }
        this.initialized = true;
    }

    impulse(vx: number, vy: number): void {
        if (!this.initialized) {
            return;
        }
        for (let i = 1; i < this.nodes.length; i++) {
            const w = i / Math.max(1, this.nodes.length - 1);
            this.nodes[i].px -= vx * w * 0.016;
            this.nodes[i].py -= vy * w * 0.016;
        }
    }

    step(dt: number, ax: number, ay: number, facing: number, windX: number, windY: number, phaseTime: number, phaseOffset: number): void {
        const f = facing >= 0 ? 1 : -1;
        if (!this.initialized) {
            this.snap(ax, ay, f);
            return;
        }
        const jdx = ax - this.nodes[0].x;
        const jdy = ay - this.nodes[0].y;
        const jumpDist = Math.sqrt(jdx * jdx + jdy * jdy);
        if (jumpDist > 92) {
            this.snap(ax, ay, f);
            return;
        }
        if (dt <= 0) {
            return;
        }
        const safeDt = Math.min(0.033, dt);
        const dt2 = safeDt * safeDt;

        // 锚点绑定第 0 节点
        this.nodes[0].x = ax;
        this.nodes[0].y = ay;
        this.nodes[0].px = ax;
        this.nodes[0].py = ay;

        // Verlet 积分 + 阵风湍流（尾端波动略大，模拟丝绦飘拂）
        const nLen = this.nodes.length;
        for (let i = 1; i < nLen; i++) {
            const n = this.nodes[i];
            const frac = i / (nLen - 1);
            const vx = (n.x - n.px) * this.damping;
            const vy = (n.y - n.py) * this.damping;
            n.px = n.x;
            n.py = n.y;
            const flutter = Math.sin(phaseTime * 7.5 - i * 1.15 + phaseOffset) * (10 + 16 * frac);
            const gustX = (windX - f * 10) * this.windMul;
            const gustY = windY * this.windMul + flutter;
            n.x += vx + gustX * dt2;
            n.y += vy + (this.gravity + gustY) * dt2;
        }

        // 3 轮定长距离约束，保证红缨与发带紧致不拉丝
        for (let iter = 0; iter < 3; iter++) {
            this.nodes[0].x = ax;
            this.nodes[0].y = ay;
            for (let i = 1; i < nLen; i++) {
                const prev = this.nodes[i - 1];
                const cur = this.nodes[i];
                const dx = cur.x - prev.x;
                const dy = cur.y - prev.y;
                const dist = Math.sqrt(dx * dx + dy * dy);
                if (dist > 0.0001) {
                    const diff = (dist - this.segLen) / dist;
                    if (i === 1) {
                        cur.x -= dx * diff;
                        cur.y -= dy * diff;
                    } else {
                        prev.x += dx * diff * 0.25;
                        prev.y += dy * diff * 0.25;
                        cur.x -= dx * diff * 0.75;
                        cur.y -= dy * diff * 0.75;
                    }
                }
            }
        }
    }

    draw(draw: DrawNode.Type, cam: CameraDirector, depth: number, dScale: number, opacity: number, shadeMul: number): void {
        if (!this.initialized || opacity <= 0.02) {
            return;
        }
        const nLen = this.nodes.length;
        const pts: Vec2.Type[] = [];
        for (let i = 0; i < nLen; i++) {
            const n = this.nodes[i];
            pts.push(Vec2(Math.round(cam.sx(n.x)), Math.round(cam.sy(n.y, depth))));
        }
        const aOut = Math.round(220 * opacity);
        const outCol = Color(
            Math.round(this.colOutline.r * shadeMul),
            Math.round(this.colOutline.g * shadeMul),
            Math.round(this.colOutline.b * shadeMul),
            aOut,
        );
        // 先画克制墨色像素描边层，再画明代朱红/靛青主色层
        for (let i = 0; i < nLen - 1; i++) {
            const t = i / Math.max(1, nLen - 2);
            const w = Math.max(0.95, (this.baseWidth + (this.tipWidth - this.baseWidth) * t) * dScale * (cam.ppu / 2.37));
            draw.drawSegment(pts[i], pts[i + 1], w + 0.9, outCol);
        }
        for (let i = 0; i < nLen - 1; i++) {
            const t = i / Math.max(1, nLen - 2);
            const w = Math.max(0.85, (this.baseWidth + (this.tipWidth - this.baseWidth) * t) * dScale * (cam.ppu / 2.37));
            const r = Math.round((this.colRoot.r + (this.colTip.r - this.colRoot.r) * t) * shadeMul);
            const g = Math.round((this.colRoot.g + (this.colTip.g - this.colRoot.g) * t) * shadeMul);
            const b = Math.round((this.colRoot.b + (this.colTip.b - this.colRoot.b) * t) * shadeMul);
            draw.drawSegment(pts[i], pts[i + 1], w, Color(r, g, b, Math.round(235 * opacity)));
        }
    }
}

const PLUME_ROOT: RGBA = { r: 176, g: 52, b: 44, a: 255 };
const PLUME_TIP: RGBA = { r: 132, g: 34, b: 30, a: 255 };
const PLUME_OUT: RGBA = { r: 34, g: 18, b: 18, a: 255 };

const BAND_ROOT: RGBA = { r: 66, g: 82, b: 112, a: 255 };
const BAND_TIP: RGBA = { r: 44, g: 58, b: 84, a: 255 };
const BAND_OUT: RGBA = { r: 20, g: 24, b: 34, a: 255 };

const CHILD_RIB_ROOT: RGBA = { r: 204, g: 68, b: 54, a: 255 };
const CHILD_RIB_TIP: RGBA = { r: 162, g: 46, b: 38, a: 255 };

export class ClothRibbonSystem {
    private time = 0;
    private zsPlume = new RibbonChain(4, 2.5, 1.7, 0.9, -220, 0.9, 0.82, PLUME_ROOT, PLUME_TIP, PLUME_OUT);
    private zsBand = new RibbonChain(5, 2.4, 1.5, 0.8, -260, 1.0, 0.83, BAND_ROOT, BAND_TIP, BAND_OUT);
    private xmRibbonA = new RibbonChain(4, 2.2, 1.5, 0.8, -245, 0.95, 0.82, CHILD_RIB_ROOT, CHILD_RIB_TIP, PLUME_OUT);
    private xmRibbonB = new RibbonChain(4, 2.0, 1.3, 0.7, -265, 1.05, 0.81, CHILD_RIB_TIP, CHILD_RIB_ROOT, PLUME_OUT);
    private leaderTassels: RibbonChain[] = [];

    constructor() {
        for (let i = 0; i < 4; i++) {
            this.leaderTassels.push(
                new RibbonChain(5, 2.8, 1.7, 0.8, -230, 1.05, 0.83, PLUME_ROOT, PLUME_TIP, PLUME_OUT),
            );
        }
    }

    reset(): void {
        this.time = 0;
        this.zsPlume.reset();
        this.zsBand.reset();
        this.xmRibbonA.reset();
        this.xmRibbonB.reset();
        for (let i = 0; i < this.leaderTassels.length; i++) {
            this.leaderTassels[i].reset();
        }
    }

    impulseSoldier(vx: number, vy: number): void {
        this.zsPlume.impulse(vx, vy);
        this.zsBand.impulse(vx * 1.1, vy * 0.9);
    }

    impulseChild(vx: number, vy: number): void {
        this.xmRibbonA.impulse(vx, vy);
        this.xmRibbonB.impulse(vx * 1.05, vy * 0.9);
    }

    advanceClock(dt: number): void {
        if (dt > 0) {
            this.time += dt;
        }
    }

    private windAt(): { wx: number; wy: number } {
        const wx = -10 + Math.sin(this.time * 1.5) * 11 + Math.sin(this.time * 3.8) * 5;
        const wy = Math.cos(this.time * 2.2) * 7;
        return { wx, wy };
    }

    updateAndDrawSoldier(
        draw: DrawNode.Type,
        cam: CameraDirector,
        dt: number,
        wx: number,
        wy: number,
        h: number,
        depth: number,
        facing: number,
        dScale: number,
        shadeMul: number,
        crouchFactor: number,
        opacity: number = 1.0,
    ): void {
        const f = facing >= 0 ? 1 : -1;
        const wind = this.windAt();
        const effH = h * crouchFactor;
        // 铁盔顶红缨锚点（严格贴合 198px 盔顶 0.905*h） & 后颈靛青抹额锚点（0.805*h）
        const plumeX = wx - f * 1.0;
        const plumeY = wy + effH * 0.905;
        const bandX = wx - f * 3.6;
        const bandY = wy + effH * 0.805;

        this.zsPlume.step(dt, plumeX, plumeY, f, wind.wx, wind.wy, this.time, 0.0);
        this.zsBand.step(dt, bandX, bandY, f, wind.wx, wind.wy, this.time, 1.4);
        if (opacity <= 0.02) {
            return;
        }
        this.zsBand.draw(draw, cam, depth, dScale, 0.88 * opacity, shadeMul);
        this.zsPlume.draw(draw, cam, depth, dScale, 0.94 * opacity, shadeMul);
    }

    updateAndDrawChild(
        draw: DrawNode.Type,
        cam: CameraDirector,
        dt: number,
        wx: number,
        wy: number,
        h: number,
        depth: number,
        facing: number,
        dScale: number,
        shadeMul: number,
        crouching: boolean,
    ): void {
        const f = facing >= 0 ? 1 : -1;
        const wind = this.windAt();
        // 实测 144px 小满图双髻发结位于后颅 x = -f*2.6, y = 0.785*h（彻底消除浮空断节）
        const anchorX = crouching ? (wx - f * 1.6) : (wx - f * 2.6);
        const anchorY = crouching ? (wy + h * 0.80) : (wy + h * 0.785);

        this.xmRibbonA.step(dt, anchorX, anchorY, f, wind.wx, wind.wy, this.time, 0.7);
        this.xmRibbonB.step(dt, anchorX - f * 0.9, anchorY - 1.1, f, wind.wx, wind.wy, this.time, 2.3);
        this.xmRibbonB.draw(draw, cam, depth, dScale, 0.84, shadeMul);
        this.xmRibbonA.draw(draw, cam, depth, dScale, 0.94, shadeMul);
    }

    updateAndDrawLeader(
        draw: DrawNode.Type,
        cam: CameraDirector,
        dt: number,
        slotIndex: number,
        wx: number,
        wy: number,
        h: number,
        depth: number,
        facing: number,
        dScale: number,
        shadeMul: number,
        opacity: number,
    ): void {
        const idx = Math.abs(slotIndex) % this.leaderTassels.length;
        const chain = this.leaderTassels[idx];
        const f = facing >= 0 ? 1 : -1;
        const wind = this.windAt();
        chain.step(dt, wx - f * 1.0, wy + h * 0.99, f, wind.wx, wind.wy, this.time, idx * 1.7);
        chain.draw(draw, cam, depth, dScale, opacity * 0.94, shadeMul);
    }
}
