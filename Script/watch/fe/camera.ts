/**
 * 动态镜头导演（CameraDirector）：
 * 负责高清 16:9 视口下的平滑前瞻、剧情/战斗动态缩放、射击/受击阻尼震屏，
 * 并提供与渲染完全互逆的 worldToScreen / screenToWorld 矩阵换算，
 * 保证注入 Play.worldMapper 后鼠标点射与投瓶落点 0 误差。
 */

import { Play } from "Script/watch/play";
import { DEPTH_Y_SCALE } from "Script/watch/depth";
import { themeOf } from "Script/watch/fe/theme";

/** 基础竖直世界视野高度（zoom=1 时屏幕纵向容纳约 304 世界单位，1280×720 下约 2.37 px/单位） */
const BASE_VIEW_UNITS_H = 304;
/** 地面基准线落在屏幕从底往上的比例（约 22.5%，留出大气天际与底部叙事字幕带） */
const GROUND_SCREEN_FRAC = 0.225;

/** 双对齐点镜头锚定配置（供风台 24s 转景与特写镜头锁死脚底与门槛对齐点） */
export interface CameraAnchorLock {
    footWorldX: number;
    footWorldY: number;
    footDepth?: number;
    thresholdWorldX: number;
    screenFootFracX: number;
    screenFootFracY: number;
    /** 可选：门槛在屏幕上的目标水平占比；给出时按两点精确反推 ppu / zoom */
    screenThresholdFracX?: number;
    zoomOverride?: number;
}

export interface WorldProjectionResult {
    x: number;
    y: number;
    /** 目标是否位于相机前方（2D 恒为 true；3D 运镜下用于防止背面目标边缘箭标反转） */
    inFront: boolean;
    /** 从视口中心指向目标的方向向量（3D 背面时直接取相机空间 xCam/yCam 方向） */
    dirX: number;
    dirY: number;
}

export interface WorldProjection {
    worldToScreen(x: number, y: number, depth: number): { x: number; y: number };
    worldToScreenEx?(x: number, y: number, depth: number): WorldProjectionResult;
    screenToWorld(x: number, y: number): { x: number; y: number };
}

export class CameraDirector {
    projection: WorldProjection | undefined;
    /** 当前镜头中心（世界单位） */
    x = 0;
    y = 85;
    /** 当前平滑缩放倍率 */
    zoom = 1.0;
    /** 震屏强度与相位 */
    shakeAmp = 0;
    shakeX = 0;
    shakeY = 0;
    private shakePhase = 0;
    /** 方向性打击/射击冲击偏移（弹簧阻尼回正，单位：屏幕像素） */
    private kickX = 0;
    private kickY = 0;
    /** 可选的双对齐点镜头锁定；切房/重试 snap() 时自动清空 */
    private anchorLock: CameraAnchorLock | undefined;

    /** 当前帧视口缓存（供 screenToWorld 精确反算） */
    viewW = 1280;
    viewH = 720;
    ppu = 2.37;
    aspectComp = 1.0;
    wideComp = 1.0;
    groundScreenY = 162;

    /** 设置或解除双对齐点镜头锁定（供风台 24s 转景和镜头特写使用） */
    setAnchorLock(lock?: CameraAnchorLock): void {
        this.anchorLock = lock;
    }

    getAnchorLock(): CameraAnchorLock | undefined {
        return this.anchorLock;
    }

    /** 立即对齐到房间初始位置（切房或重置时调用） */
    snap(p: Play, w: number, h: number): void {
        this.anchorLock = undefined;
        const theme = themeOf(p.room.key);
        this.zoom = theme.defaultZoom;
        this.shakeAmp = 0;
        this.shakeX = 0;
        this.shakeY = 0;
        this.kickX = 0;
        this.kickY = 0;
        this.x = p.player.x + p.player.facing * 42;
        this.y = this.targetCamY(p);
        this.recomputeMetrics(p, w, h);
    }

    /** 施加阻尼震屏（单位：屏幕像素） */
    addShake(amount: number): void {
        if (amount > this.shakeAmp) {
            this.shakeAmp = Math.min(18, amount);
        } else {
            this.shakeAmp = Math.min(18, this.shakeAmp + amount * 0.45);
        }
    }

    /** 施加方向性镜头微冲（射击反坐 / 命中冲击，极速阻尼回正，提升拳拳到肉层次感） */
    addKick(dx: number, dy: number): void {
        this.kickX = Math.max(-14, Math.min(14, this.kickX + dx));
        this.kickY = Math.max(-10, Math.min(10, this.kickY + dy));
    }

    /** 每帧推进镜头前瞻、缩放、震屏与边界钳制 */
    update(dt: number, p: Play, w: number, h: number): void {
        if (this.anchorLock !== undefined) {
            this.shakeAmp = 0;
            this.shakeX = 0;
            this.shakeY = 0;
            this.kickX = 0;
            this.kickY = 0;
            this.recomputeMetrics(p, w, h);
            return;
        }
        const theme = themeOf(p.room.key);
        let desiredZoom = theme.defaultZoom;

        // 剧情与互动动态推拉镜（含无缝夜城与北山道室内外自然缩放）
        if ((p.room.key === "prologue" || p.room.key === "city_night") && p.phase === "prologue-give") {
            desiredZoom = 1.24;
        } else if (!p.childMode && p.escort.state === "calming") {
            desiredZoom = 1.20;
        } else if (p.room.key === "city_night") {
            if (p.phase === "gate-hold") {
                desiredZoom = 0.88;
            } else if (p.phase === "gate-count") {
                desiredZoom = 1.15;
            } else if (p.phase === "gate-wait") {
                desiredZoom = 1.12;
            } else if (p.phase === "gate-hand") {
                desiredZoom = 1.22;
            } else if (p.phase === "gate-send" || p.phase === "gate-farewell") {
                desiredZoom = 1.06;
            } else if (p.player.x < 650) {
                desiredZoom = 1.12; // 周家后屋室内近景
            } else if (p.player.x < 2740) {
                desiredZoom = 0.96; // 院外与城西集市布行
            } else if (p.player.x < 3880) {
                desiredZoom = 0.94; // 石牌楼与候检院
            } else if (p.player.x < 5340) {
                desiredZoom = 1.02; // 军粮棚室内剖面
            } else {
                desiredZoom = 0.88; // 北城门宏阔广场
            }
        } else if (p.room.key === "north_road") {
            if (p.player.x >= 2420 && p.player.x <= 3080) {
                desiredZoom = 1.08; // 山腰避风棚暖灯工台
            } else if (p.player.x >= 3600) {
                desiredZoom = 0.90; // 危崖破晓与远山北塔
            } else {
                desiredZoom = 0.94; // 城外残坊
            }
        } else if (p.room.key === "gate") {
            if (p.phase === "gate-hold") {
                desiredZoom = 0.88;
            } else if (p.phase === "gate-count") {
                desiredZoom = 1.15;
            } else if (p.phase === "gate-wait") {
                // 风台待机：风一直吹，镜头留在门边等她伸手。
                desiredZoom = 1.12;
            } else if (p.phase === "gate-hand") {
                desiredZoom = 1.22;
            } else if (p.phase === "gate-send" || p.phase === "gate-farewell") {
                desiredZoom = 1.06;
            }
        } else if (p.room.key === "museum") {
            // 馆内单人、长走廊：略收近，柜前与末厅都看得清。
            desiredZoom = p.phase === "museum-cabinet" ? 1.14 : 1.06;
        } else if (p.room.key === "xiaoman_journey") {
            const px = p.player.x;
            if (p.phase.indexOf("tower-") === 0 && p.phase !== "tower-wait") {
                desiredZoom = 1.22;
            } else if (px < 980) {
                desiredZoom = 0.94;
            } else if (px < 1850) {
                desiredZoom = 1.02;
            } else if (px >= 4240 && px <= 4430) {
                desiredZoom = px < 4360 ? 1.12 : 0.98;
            } else {
                desiredZoom = 1.00;
            }
        } else if (p.room.key === "outside") {
            // 上层拉车或钻拱附近保持能同时看见上层板车与下层拱洞
            desiredZoom = p.player.x < 560 ? 0.94 : 1.02;
        } else if (p.room.key === "forest" && p.player.x >= p.ox + 1160 && p.player.x <= p.ox + 1350) {
            // F02 溪湾初见：先微收聚焦水中塔灯倒影，临近林岸后再舒展抬头见真灯
            desiredZoom = p.player.x < p.ox + 1280 ? 1.12 : 0.98;
        } else if (p.room.key === "tower" && p.phase !== "tower-wait") {
            desiredZoom = 1.22;
        }

        const zk = Math.min(1, dt * 3.8);
        if (p.reloadOpen) {
            // 慢时换弹：镜头轻推近，把 3×3 盘与枪口一起收进画面。
            desiredZoom = Math.max(desiredZoom, 1.16);
        }
        this.zoom += (desiredZoom - this.zoom) * zk;

        // 水平前瞻：朝向 + 轻微鼠标偏向（军人瞄准时视野微展）
        let lookAhead = p.player.facing * 48;
        if (!p.childMode && p.aimX > 0 && w > 0) {
            const normMouse = (p.aimX / w - 0.5) * 2;
            lookAhead += normMouse * 36;
        }
        if (p.room.key === "outside" && p.player.x < 520) {
            // 城外剖面重点居中，让上层板车与下层拱同时构图完整
            lookAhead = p.player.x < 280 ? 96 : 18;
        } else if (p.room.key === "xiaoman_journey" && p.player.x >= 420 && p.player.x < 940) {
            lookAhead = p.player.x < 700 ? 72 : 18;
        }
        if ((p.room.key === "gate" || p.room.key === "city_night") && p.phase === "gate-hold") {
            lookAhead = 120;
        }
        if ((p.room.key === "prologue" || p.room.key === "city_night") && p.phase === "prologue-give") {
            lookAhead = (p.partner.x - p.player.x) * 0.5;
        }

        const tx = p.player.x + lookAhead;
        const ty = this.targetCamY(p);
        const followK = Math.min(1, dt * 6.5);
        this.x += (tx - this.x) * followK;
        this.y += (ty - this.y) * Math.min(1, dt * 5.0);

        // 震屏与方向性微冲合成衰减
        const kickDecay = Math.max(0, 1 - dt * 16.5);
        this.kickX *= kickDecay;
        this.kickY *= kickDecay;
        if (Math.abs(this.kickX) < 0.05) this.kickX = 0;
        if (Math.abs(this.kickY) < 0.05) this.kickY = 0;

        if (this.shakeAmp > 0.08) {
            this.shakePhase += dt * 68;
            this.shakeX = Math.sin(this.shakePhase * 1.3) * this.shakeAmp + this.kickX;
            this.shakeY = Math.cos(this.shakePhase * 1.7) * this.shakeAmp * 0.72 + this.kickY;
            this.shakeAmp *= Math.max(0, 1 - dt * 11.5);
        } else {
            this.shakeAmp = 0;
            this.shakeX = this.kickX;
            this.shakeY = this.kickY;
        }

        this.recomputeMetrics(p, w, h);
    }

    private targetCamY(p: Play): number {
        if ((p.room.key === "outside" || p.room.key === "xiaoman_journey") && p.player.y >= 60) {
            return 102;
        }
        return 82 + Math.max(0, p.player.y - 36) * 0.35;
    }

    private recomputeMetrics(p: Play, w: number, h: number): void {
        this.viewW = Math.max(320, w);
        this.viewH = Math.max(180, h);
        this.groundScreenY = this.viewH * GROUND_SCREEN_FRAC;

        // 非 16:9 紧凑屏（3:2 / 4:3）适度回退纵向缩放保横向视野；铺满超宽屏（> 16:9）温和补偿 ppu，
        // 缩小与 cover 远景底图之间的比例落差；标准 16:9 画幅两者均为 1.0 零变化。
        const aspect = this.viewW / Math.max(1, this.viewH);
        const aspectComp = aspect < (16 / 9)
            ? Math.max(0.82, Math.min(1.0, aspect / (16 / 9)))
            : 1.0;
        const wideComp = aspect > (16 / 9)
            ? Math.min(1.16, Math.sqrt(aspect / (16 / 9)))
            : 1.0;
        this.aspectComp = aspectComp;
        this.wideComp = wideComp;

        const lock = this.anchorLock;
        if (lock !== undefined) {
            const basePpu = (this.viewH / BASE_VIEW_UNITS_H) * aspectComp * wideComp;
            const worldSpan = lock.thresholdWorldX - lock.footWorldX;
            if (lock.screenThresholdFracX !== undefined && Math.abs(worldSpan) > 0.0001) {
                const effW = Math.min(this.viewW, this.viewH * (16 / 9) * wideComp);
                const screenSpan = (lock.screenThresholdFracX - lock.screenFootFracX) * effW;
                const solvedPpu = screenSpan / worldSpan;
                if (solvedPpu > 0.05) {
                    this.ppu = solvedPpu;
                    this.zoom = solvedPpu / basePpu;
                } else {
                    if (lock.zoomOverride !== undefined && lock.zoomOverride > 0.05) {
                        this.zoom = lock.zoomOverride;
                    }
                    this.ppu = basePpu * this.zoom;
                }
            } else {
                if (lock.zoomOverride !== undefined && lock.zoomOverride > 0.05) {
                    this.zoom = lock.zoomOverride;
                }
                this.ppu = basePpu * this.zoom;
            }
            const footDepth = lock.footDepth ?? 0;
            this.x = lock.footWorldX - ((lock.screenFootFracX - 0.5) * this.viewW) / this.ppu;
            const desiredYOffset = lock.footWorldY + footDepth * DEPTH_Y_SCALE - (lock.screenFootFracY * this.viewH - this.groundScreenY) / this.ppu;
            this.y = 82 + desiredYOffset / 0.45;
            return;
        }

        this.ppu = (this.viewH / BASE_VIEW_UNITS_H) * this.zoom * aspectComp * wideComp;

        // 水平钳制在房间边界内，避免露出房间外黑洞
        const halfWorldW = (this.viewW * 0.5) / this.ppu;
        const spanX = p.room.maxX - p.room.minX;
        if (spanX <= halfWorldW * 2) {
            this.x = (p.room.minX + p.room.maxX) * 0.5;
        } else {
            const minCam = p.room.minX + halfWorldW;
            const maxCam = p.room.maxX - halfWorldW;
            if (this.x < minCam) {
                this.x = minCam;
            }
            if (this.x > maxCam) {
                this.x = maxCam;
            }
        }
    }

    /** 世界 X → 屏幕局部 X（左下原点） */
    sx(wx: number): number {
        return this.viewW * 0.5 + (wx - this.x) * this.ppu + this.shakeX;
    }

    /** 高度与地面纵深（经透视系数 DEPTH_Y_SCALE 压缩）投影到屏幕同一轴。 */
    sy(wy: number, depth: number = 0): number {
        const yOffset = (this.y - 82) * 0.45;
        return this.groundScreenY + (wy + depth * DEPTH_Y_SCALE - yOffset) * this.ppu + this.shakeY;
    }

    /** 世界长度 → 屏幕像素长度 */
    len(worldLen: number): number {
        return worldLen * this.ppu;
    }

    /**
     * 2.5D 深度近大远小透视倍率（纯表现层，不改变物理碰撞）：
     * - lower (-32) ≈ 1.058，middle (0) = 1.000，upper (+32) ≈ 0.942；
     * - 2D 房间传 enabled=false 恒返回 1.0。
     */
    depthScale(depth: number, enabled: boolean = true): number {
        if (!enabled) {
            return 1.0;
        }
        const s = 1.0 - (depth / 44) * 0.08;
        return Math.max(0.88, Math.min(1.08, s));
    }

    /**
     * 2.5D 深度空气透视明度系数（远道微冷暗、近道高对比，帮助玩家一眼分辨所处车道）：
     * - lower (-32) = 1.00，middle (0) ≈ 0.94，upper (+32) ≈ 0.84。
     */
    depthShade(depth: number, enabled: boolean = true): number {
        if (!enabled) {
            return 1.0;
        }
        const t = Math.max(0, Math.min(1, (depth + 44) / 88));
        return 1.0 - t * 0.19;
    }

    /**
     * 地面石板与立体掩体顶面/侧面的单点水平透视收敛横坐标：
     * 越靠近后侧路缘（depth > 0），向视口中心轻微收敛，与横向卷轴视角协调一致。
     */
    perspectiveX(screenX: number, depth: number, enabled: boolean = true): number {
        if (!enabled) {
            return screenX;
        }
        const cx = this.viewW * 0.5;
        const scale = this.depthScale(depth, true);
        return cx + (screenX - cx) * scale;
    }

    /** 世界坐标 → 屏幕局部坐标（与 screenToWorld 严格互逆） */
    worldToScreen(wx: number, wy: number, depth: number = 0): { x: number; y: number } {
        if (this.projection !== undefined) {
            return this.projection.worldToScreen(wx, wy, depth);
        }
        return {
            x: this.sx(wx),
            y: this.sy(wy, depth),
        };
    }

    /** 扩展世界投影：同时返回是否位于相机前方及安全的边缘追踪方向向量（2D/2.5D/3D 通用） */
    worldToScreenEx(wx: number, wy: number, depth: number = 0): WorldProjectionResult {
        if (this.projection !== undefined && this.projection.worldToScreenEx !== undefined) {
            return this.projection.worldToScreenEx(wx, wy, depth);
        }
        const pt = this.worldToScreen(wx, wy, depth);
        return {
            x: pt.x,
            y: pt.y,
            inFront: true,
            dirX: pt.x - this.viewW * 0.5,
            dirY: pt.y - this.viewH * 0.5,
        };
    }

    /** 屏幕局部坐标 → 世界投影坐标。返回的 y 包含高度与纵深。 */
    screenToWorld(screenX: number, screenY: number): { x: number; y: number } {
        if (this.projection !== undefined) {
            return this.projection.screenToWorld(screenX, screenY);
        }
        const yOffset = (this.y - 82) * 0.45;
        return {
            x: this.x + (screenX - this.shakeX - this.viewW * 0.5) / this.ppu,
            y: yOffset + (screenY - this.shakeY - this.groundScreenY) / this.ppu,
        };
    }
}
