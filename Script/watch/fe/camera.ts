/**
 * 《向西守望》统一 3D 镜头跟踪与投影桥接器（camera.ts）。
 * 负责平滑跟踪目标中心、动态缩放、方向性后坐与震屏，并将所有世界/屏幕互逆投影
 * 以及真 3D 射线瞄准代理给 World3D 的 UniversalCamera3D。
 */

import { Play } from "Script/watch/play";
import { themeOf } from "Script/watch/fe/theme";

const BASE_VIEW_UNITS_H = 304;
const GROUND_SCREEN_FRAC = 0.225;

export interface Ray3D {
    ox: number;
    oy: number;
    oz: number;
    dx: number;
    dy: number;
    dz: number;
}

export interface WorldProjectionResult {
    x: number;
    y: number;
    inFront: boolean;
    dirX: number;
    dirY: number;
}

export interface WorldProjection {
    worldToScreen(x: number, y: number, depth: number): { x: number; y: number };
    worldToScreenEx?(x: number, y: number, depth: number): WorldProjectionResult;
    screenToWorld(x: number, y: number, depth?: number): { x: number; y: number };
    screenRay3D?(x: number, y: number): Ray3D;
}

export class CameraDirector {
    projection: WorldProjection | undefined;
    x = 0;
    y = 85;
    zoom = 1.0;

    shakeAmp = 0;
    shakeX = 0;
    shakeY = 0;
    private shakePhase = 0;
    private kickX = 0;
    private kickY = 0;
    /** 射击/爆炸驱动的 FOV 弹性脉冲（度，正值略收紧，负值略张开） */
    fovKick = 0;

    viewW = 1280;
    viewH = 720;
    ppu = 2.37;
    aspectComp = 1.0;
    wideComp = 1.0;
    groundScreenY = 162;

    snap(p: Play, w: number, h: number): void {
        const theme = themeOf(p.room.key);
        this.zoom = theme.defaultZoom;
        this.shakeAmp = 0;
        this.shakeX = 0;
        this.shakeY = 0;
        this.kickX = 0;
        this.kickY = 0;
        this.fovKick = 0;
        this.x = p.player.x + p.player.facing * 42;
        this.y = this.targetCamY(p);
        this.recomputeMetrics(p, w, h);
    }

    addShake(amount: number): void {
        if (amount > this.shakeAmp) {
            this.shakeAmp = Math.min(20, amount);
        } else {
            this.shakeAmp = Math.min(20, this.shakeAmp + amount * 0.45);
        }
    }

    addKick(dx: number, dy: number, fovDelta: number = 0): void {
        this.kickX = Math.max(-16, Math.min(16, this.kickX + dx));
        this.kickY = Math.max(-12, Math.min(12, this.kickY + dy));
        if (fovDelta !== 0) {
            this.fovKick = Math.max(-3.5, Math.min(3.5, this.fovKick + fovDelta));
        }
    }

    getKick(): { x: number; y: number; fov: number } {
        return { x: this.kickX, y: this.kickY, fov: this.fovKick };
    }

    update(dt: number, p: Play, w: number, h: number): void {
        const theme = themeOf(p.room.key);
        let desiredZoom = theme.defaultZoom;

        if (p.room.key === "city_night" && p.phase === "prologue-give") {
            desiredZoom = 1.24;
        } else if (!p.childMode && p.escort.state === "calming") {
            desiredZoom = 1.18;
        } else if (p.room.key === "city_night") {
            if (p.phase === "gate-hold") {
                desiredZoom = 0.88;
            } else if (p.phase === "gate-count") {
                desiredZoom = 1.16;
            } else if (p.phase === "gate-wait") {
                desiredZoom = 1.12;
            } else if (p.phase === "gate-hand") {
                desiredZoom = 1.24;
            } else if (p.phase === "gate-send" || p.phase === "gate-farewell") {
                desiredZoom = 1.06;
            } else if (p.player.x < p.ox + 660) {
                desiredZoom = 1.08;
            } else if (p.player.x >= p.ox + 3860 && p.player.x <= p.ox + 5340) {
                desiredZoom = 1.04;
            }
        } else if (p.room.key === "north_road") {
            if (p.player.x >= p.ox + 2420 && p.player.x <= p.ox + 3120) {
                desiredZoom = 1.12;
            } else if (p.player.x >= p.ox + 4900) {
                desiredZoom = 0.94;
            }
        } else if (p.room.key === "village" && p.player.crouch && p.player.x > p.ox + 280 && p.player.x < p.ox + 440) {
            desiredZoom = 1.14;
        } else if (p.room.key === "tower" && (p.phase === "tower-desk" || p.phase === "tower-given" || p.phase === "tower-end")) {
            desiredZoom = 1.14;
        } else if (p.room.key === "museum") {
            desiredZoom = 1.04;
        } else if (p.reloadOpen) {
            desiredZoom *= 1.07;
        } else if (p.hasBottle && p.aimHold > 0) {
            desiredZoom *= 0.94;
        }

        const safeDt = Math.min(0.05, Math.max(0, dt));
        const zoomLerp = 1 - Math.exp(-4.5 * safeDt);
        this.zoom += (desiredZoom - this.zoom) * zoomLerp;

        let lead = p.player.facing * (p.childMode ? 38 : 66);
        if (p.hasBottle && p.aimHold > 0) {
            lead = p.player.facing * 92;
        } else if (p.phase === "gate-hold" && p.room.story?.gate !== undefined) {
            const gateCenter = p.room.story.gate.winchX + 360;
            lead = (gateCenter - p.player.x) * 0.42;
        }

        const targetX = p.player.x + lead;
        const targetY = this.targetCamY(p);
        const posLerp = 1 - Math.exp(-6.2 * safeDt);
        this.x += (targetX - this.x) * posLerp;
        this.y += (targetY - this.y) * posLerp;

        if (this.shakeAmp > 0.05) {
            this.shakePhase += safeDt * 46;
            this.shakeX = Math.sin(this.shakePhase * 1.31) * this.shakeAmp;
            this.shakeY = Math.cos(this.shakePhase * 1.73) * this.shakeAmp * 0.72;
            this.shakeAmp *= Math.exp(-12.5 * safeDt);
        } else {
            this.shakeAmp = 0;
            this.shakeX = 0;
            this.shakeY = 0;
        }

        const kickDecay = Math.exp(-22 * safeDt);
        this.kickX *= kickDecay;
        this.kickY *= kickDecay;
        this.fovKick *= Math.exp(-16 * safeDt);
        if (Math.abs(this.kickX) < 0.05) this.kickX = 0;
        if (Math.abs(this.kickY) < 0.05) this.kickY = 0;
        if (Math.abs(this.fovKick) < 0.01) this.fovKick = 0;

        this.recomputeMetrics(p, w, h);
    }

    private targetCamY(p: Play): number {
        const base = p.room.key === "outside" ? Math.max(84, p.player.y + 52) : 86;
        return base + Math.max(0, p.player.y - 30) * 0.42;
    }

    private recomputeMetrics(p: Play, w: number, h: number): void {
        this.viewW = Math.max(1, w);
        this.viewH = Math.max(1, h);
        const aspect = this.viewW / this.viewH;
        this.aspectComp = aspect < (16 / 9) ? Math.max(0.72, aspect / (16 / 9)) : 1.0;
        this.wideComp = aspect > (16 / 9) ? Math.min(1.18, aspect / (16 / 9)) : 1.0;
        this.ppu = (this.viewH / BASE_VIEW_UNITS_H) * this.zoom * this.aspectComp;
        this.groundScreenY = this.viewH * GROUND_SCREEN_FRAC;

        const halfWUnits = (this.viewW * 0.5) / Math.max(0.25, this.ppu);
        const minSpan = p.room.minX + halfWUnits;
        const maxSpan = p.room.maxX - halfWUnits;
        if (minSpan >= maxSpan) {
            this.x = (p.room.minX + p.room.maxX) * 0.5;
        } else {
            if (this.x < minSpan) this.x = minSpan;
            if (this.x > maxSpan) this.x = maxSpan;
        }
    }

    sx(worldX: number, depth: number = 0): number {
        return this.worldToScreen(worldX, 0, depth).x;
    }

    sy(worldY: number, depth: number = 0): number {
        return this.worldToScreen(this.x, worldY, depth).y;
    }

    len(worldLen: number): number {
        return worldLen * this.ppu;
    }

    worldToScreen(x: number, y: number, depth: number = 0): { x: number; y: number } {
        if (this.projection !== undefined) {
            return this.projection.worldToScreen(x, y, depth);
        }
        return {
            x: this.viewW * 0.5 + (x - this.x) * this.ppu + this.shakeX + this.kickX,
            y: this.groundScreenY + y * this.ppu + this.shakeY + this.kickY,
        };
    }

    worldToScreenEx(x: number, y: number, depth: number = 0): WorldProjectionResult {
        if (this.projection !== undefined && this.projection.worldToScreenEx !== undefined) {
            return this.projection.worldToScreenEx(x, y, depth);
        }
        const pt = this.worldToScreen(x, y, depth);
        return {
            x: pt.x,
            y: pt.y,
            inFront: true,
            dirX: pt.x - this.viewW * 0.5,
            dirY: pt.y - this.viewH * 0.5,
        };
    }

    screenToWorld(sx: number, sy: number, depth: number = 0): { x: number; y: number } {
        if (this.projection !== undefined) {
            return this.projection.screenToWorld(sx, sy, depth);
        }
        return {
            x: this.x + (sx - this.viewW * 0.5 - this.shakeX - this.kickX) / Math.max(0.25, this.ppu),
            y: (sy - this.groundScreenY - this.shakeY - this.kickY) / Math.max(0.25, this.ppu),
        };
    }

    screenRay3D(sx: number, sy: number): Ray3D | undefined {
        if (this.projection !== undefined && this.projection.screenRay3D !== undefined) {
            return this.projection.screenRay3D(sx, sy);
        }
        return undefined;
    }

    /** 计算 3D 相机在世界坐标中的大致可见水平宽（供音频立体声像归一化使用） */
    visibleWorldWidth(): number {
        return this.viewW / Math.max(0.25, this.ppu);
    }
}
