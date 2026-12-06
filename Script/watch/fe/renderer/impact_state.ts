/**
 * 《向西守望》纯 3D 战斗打击感标量状态机（impact_state.ts）。
 * 替代原 2D vfx.ts，专注于六维打击感反馈：
 * - 精准顿帧（Hitstop：普通命中 40ms / 击杀破盾 55ms / 陶瓮爆炸 65ms / 擦弹 30ms）
 * - 方向性 3D 相机反坐踢回 + FOV 弹性脉冲 + 创伤震屏
 * - 屏幕级克制受击红边、掩体格挡冰青闪、擦弹疾风微闪、准星弹跳
 */

import { Color, DrawNode, Rect } from "Dora";
import { Play } from "Script/watch/play";
import { FrameEvents } from "Script/watch/fe/adapter";
import { CameraDirector } from "Script/watch/fe/camera";
import { PALETTE, fillHGradRect, fillVGradRect, toColor } from "Script/watch/fe/theme";

export class ImpactState {
    /** 受击暗朱屏边脉冲（0..1） */
    hitVignette = 0;
    /** 掩体格挡微闪（0..1）与世界坐标 */
    deflectFlash = 0;
    deflectX = 0;
    deflectY = 0;
    deflectDepth = 0;
    /** 极限擦弹闪避疾风微闪（0..1） */
    grazeFlash = 0;
    /** 火药陶瓮引爆强闪（0..1） */
    kegFlash = 0;
    /** 准星开火跳动（像素） */
    crosshairKick = 0;
    /** 纯表现层顿帧剩余秒数（仅冻结角色动画与微震，不阻塞 60Hz 逻辑时钟） */
    private hitstopTimer = 0;
    /** 枪口/火药瞬态点光触发计数（供 lights3d 消费） */
    muzzleFlashT = 0;
    muzzleX = 0;
    muzzleY = 0;
    muzzleDepth = 0;
    kegLightT = 0;
    kegLightX = 0;
    kegLightY = 0;
    kegLightDepth = 0;

    reset(): void {
        this.hitVignette = 0;
        this.deflectFlash = 0;
        this.grazeFlash = 0;
        this.kegFlash = 0;
        this.crosshairKick = 0;
        this.hitstopTimer = 0;
        this.muzzleFlashT = 0;
        this.kegLightT = 0;
    }

    isHitstopped(): boolean {
        return this.hitstopTimer > 0;
    }

    ingest(ev: FrameEvents, p: Play, cam: CameraDirector): void {
        if (ev.shotFired) {
            this.crosshairKick = Math.min(18, this.crosshairKick + 12.5);
            this.muzzleFlashT = 0.085;
            this.muzzleX = p.player.x + p.player.facing * 26;
            this.muzzleY = p.player.y + (p.player.crouch ? 38 : 62);
            this.muzzleDepth = p.player.depth;

            let kickDir = -p.player.facing;
            if (ev.shotTrace !== undefined) {
                const dx = ev.shotTrace.x1 - ev.shotTrace.x0;
                if (Math.abs(dx) > 4) {
                    kickDir = dx >= 0 ? -1 : 1;
                }
            }
            if (ev.shotHit) {
                cam.addShake(6.2);
                cam.addKick(kickDir * 6.0, 1.8, 0.95);
                this.hitstopTimer = Math.max(this.hitstopTimer, 0.042);
            } else {
                cam.addShake(3.2);
                cam.addKick(kickDir * 3.8, 1.0, 0.55);
            }
        }

        if (ev.enemyKilledX > -9000) {
            cam.addShake(7.0);
            cam.addKick(-p.player.facing * 5.6, 2.0, 1.15);
            this.hitstopTimer = Math.max(this.hitstopTimer, 0.055);
        }

        if (ev.playerHit) {
            this.hitVignette = 1.0;
            cam.addShake(9.8);
            cam.addKick(-p.player.facing * 7.8, -2.6, -1.2);
            this.hitstopTimer = Math.max(this.hitstopTimer, 0.052);
        }

        if (ev.coverDeflect) {
            this.deflectFlash = 1.0;
            this.deflectX = p.player.x + p.player.facing * 22;
            this.deflectY = p.player.y + 44;
            this.deflectDepth = p.player.depth;
            cam.addShake(3.0);
            cam.addKick(-p.player.facing * 2.4, 0.8, 0.3);
        }

        if (ev.grazeDodge) {
            this.grazeFlash = 1.0;
            cam.addShake(2.4);
            cam.addKick(p.player.facing * 2.0, 0, -0.65);
            this.hitstopTimer = Math.max(this.hitstopTimer, 0.030);
        }

        if (ev.kegExploded) {
            this.kegFlash = 1.0;
            this.kegLightT = 0.24;
            this.kegLightX = ev.kegExplodeX;
            this.kegLightY = ev.kegExplodeY + 26;
            this.kegLightDepth = ev.kegExplodeDepth;
            cam.addShake(14.0);
            cam.addKick(0, -4.5, -1.8);
            this.hitstopTimer = Math.max(this.hitstopTimer, 0.065);
        }
    }

    update(dt: number): void {
        const safeDt = Math.max(0, Math.min(0.05, dt));
        if (this.hitstopTimer > 0) {
            this.hitstopTimer = Math.max(0, this.hitstopTimer - safeDt);
        }
        this.hitVignette = Math.max(0, this.hitVignette - safeDt * 2.4);
        this.deflectFlash = Math.max(0, this.deflectFlash - safeDt * 4.2);
        this.grazeFlash = Math.max(0, this.grazeFlash - safeDt * 4.8);
        this.kegFlash = Math.max(0, this.kegFlash - safeDt * 4.0);
        this.muzzleFlashT = Math.max(0, this.muzzleFlashT - safeDt);
        this.kegLightT = Math.max(0, this.kegLightT - safeDt);
        this.crosshairKick *= Math.exp(-15 * safeDt);
        if (this.crosshairKick < 0.05) {
            this.crosshairKick = 0;
        }
    }

    /** 绘制极克制的屏幕级物理受击/擦弹/爆闪边缘反馈（位于 3D 之上、HUD 之下） */
    drawScreenFeedback(overlay: DrawNode.Type, glow: DrawNode.Type, w: number, h: number): void {
        if (this.hitVignette > 0.01) {
            const a = Math.round(135 * this.hitVignette);
            const band = Math.round(Math.min(w, h) * 0.16);
            fillVGradRect(overlay, 0, h - band, w, band, Color(148, 28, 26, 0), Color(148, 28, 26, a));
            fillVGradRect(overlay, 0, 0, w, band, Color(148, 28, 26, a), Color(148, 28, 26, 0));
            fillHGradRect(overlay, 0, 0, band, h, Color(148, 28, 26, a), Color(148, 28, 26, 0));
            fillHGradRect(overlay, w - band, 0, band, h, Color(148, 28, 26, 0), Color(148, 28, 26, a));
        }

        if (this.grazeFlash > 0.01) {
            const a = Math.round(68 * this.grazeFlash);
            const band = Math.round(Math.min(w, h) * 0.09);
            fillHGradRect(glow, 0, 0, band, h, toColor(PALETTE.cyanCore, a), Color(120, 210, 224, 0));
            fillHGradRect(glow, w - band, 0, band, h, Color(120, 210, 224, 0), toColor(PALETTE.cyanCore, a));
        }

        if (this.kegFlash > 0.01) {
            const a = Math.round(72 * this.kegFlash * this.kegFlash);
            glow.drawRect(Rect(0, 0, w, h), Color(255, 178, 92, a));
        }
    }
}
