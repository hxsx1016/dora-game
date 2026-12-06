/**
 * 《向西守望》北塔全 3D 一镜到底演出控制器（xiaoman3d_tower.ts）。
 *
 * 彻底消除北塔叩门/开门/桌面写字的 2D 闪切与平面弹窗，全靠 3D 动画 + 实体桌面 Surface3D 宣纸 + 3D 运镜呈现：
 * - 第一幕（叩门与开门）：铰链在门框内后侧 (4.48, 0, -0.42) 的 3D 厚木门 + 双面动画黄铜门环，
 *   支持叩门微颤、门内回叩振动与向室内平滑平开 96°；守卒提 3D 暖灯迎门，再缓步回值夜桌后；
 * - 第二幕（俯冲桌面实体写字）：在 3D ledger.glb 纸面上方 3mm 铺设高分 Surface3D 宣纸簿页，
 *   3D 竹杆毛笔 (brush.glb) 笔尖沿第一行「小满 · 已收」逐笔落墨推进，行至第二行「肆拾贰」上方悬笔微顿，留白零盖章；
 * - 第三幕（热碗与西窗留灯）：3D 粗陶热粥碗 (bowl.glb) 滑上案沿并升起 3D 暖气，
 *   守卒拾起 3D 暖灯 (lantern.glb + 实时 PointLight3D) 稳步放到实体开孔的 3D 西窗木窗台上，
 *   暖光照亮整间值夜室并与窗外冷月远山形成强烈冷暖对比。
 */

import { Color, Color3, DirectionalLight3D, DrawNode, Label, Model3D, Node, Node3D, PointLight3D, Rect, Size, Surface3D, TextAlign, Vec2, Vec3 } from "Dora";
import { Play } from "Script/watch/play";
import { XIAOMAN_WORLD } from "Script/watch/rooms";
import { isMobilePlatform } from "Script/watch/platform";
import { Xiaoman3DVfx } from "Script/watch/fe/scenes/xiaoman3d_vfx";
import { TOWER_ENDING_TIMINGS } from "Script/watch/fe/cutscenes/tower_endings";

const PATH_DOOR     = "assets/xiaoman3d/door.glb";
const PATH_DOOR_EXT = "assets/xiaoman3d/door_ext.glb";
const PATH_GUARD    = "assets/xiaoman3d/guard.glb";
const PATH_LANTERN = "assets/xiaoman3d/lantern.glb";
const PATH_LEDGER  = "assets/xiaoman3d/ledger.glb";
const PATH_POUCH   = "assets/xiaoman3d/pouch.glb";
const PATH_BRUSH   = "assets/xiaoman3d/brush.glb";
const PATH_BOWL    = "assets/xiaoman3d/bowl.glb";

const FONT_BODY  = "assets/font/lxgw-neo-zhisong.ttf";
const FONT_BRUSH = "assets/font/longcang-brush.ttf";

const ROW1_FULL_TEXT = "小满 · 已收";
const ROW1_SUB_TEXT  = "城西至北塔 · 独行";
const HEADER_TEXT    = "北塔值夜收籍 · 末页";
const ROW1_LABEL     = "肆拾壹";
const ROW2_LABEL     = "肆拾贰";
const COLOPHON_TEXT  = "向西守望";

// UTF-8 字符逐字切片（纯 3-byte 中文与 ASCII 混合安全）
const ROW1_CHARS: readonly string[] = ["小", "满", " ", "·", " ", "已", "收"];
const ROW1_SUB_CHARS: readonly string[] = ["城", "西", "至", "北", "塔", " ", "·", " ", "独", "行"];

function clamp01(v: number): number {
    if (v <= 0) return 0;
    if (v >= 1) return 1;
    return v;
}

function smoothstep(e0: number, e1: number, x: number): number {
    const t = clamp01((x - e0) / Math.max(0.0001, e1 - e0));
    return t * t * (3 - 2 * t);
}

function lerp(a: number, b: number, t: number): number {
    return a + (b - a) * t;
}

function mountModel(parent: Node3D.Type, path: string): Model3D.Type {
    const m = Model3D(path);
    if (m.parent !== undefined) {
        m.removeFromParent(false);
    }
    parent.addChild(m);
    m.visible = false;
    return m;
}

export interface Tower3DDebugState {
    doorOpenFrac: number;
    guardAnim: string;
    doorAnim: string;
    paperVisible: boolean;
    brushVisible: boolean;
    bowlVisible: boolean;
    lampAtWindow: boolean;
    row1CharsShown: number;
}

export class Xiaoman3DTowerController {
    private container = Node3D();
    private doorPivot = Node3D();
    private doorExtPivot = Node3D();
    private door: Model3D.Type | undefined;
    private doorExt: Model3D.Type | undefined;
    private guard: Model3D.Type | undefined;
    private lantern: Model3D.Type | undefined;
    private ledger: Model3D.Type | undefined;
    private pouch: Model3D.Type | undefined;
    private brush: Model3D.Type | undefined;
    private bowl: Model3D.Type | undefined;

    // 铺在 3D ledger.glb 书页上的高分实体宣纸 Surface3D
    private paperSurface: Surface3D.Type | undefined;
    private paperDraw: DrawNode.Type | undefined;
    private paperReady = false;
    private lblHeader: Label.Type | undefined;
    private lblRow1Tag: Label.Type | undefined;
    private lblRow1Main: Label.Type | undefined;
    private lblRow1Sub: Label.Type | undefined;
    private lblRow2Tag: Label.Type | undefined;
    private lblColophon: Label.Type | undefined;
    private lastRow1Count = -1;
    private lastSubCount = -1;
    private lastHoverGlow = -1;
    private lastColophonAlpha = -1;

    private doorAnim = "";
    private guardAnim = "";
    private doorOpenFrac = 0;
    private guardWalkX = 4.92;
    private guardWalkZ = -0.10;
    private guardYaw = -90;
    private time = 0;
    private steamTimer = 0;
    private lastKnockCount = 0;
    private lastReplyTriggered = false;
    private animatedModels: Model3D.Type[] = [];

    constructor(root: Node3D.Type) {
        root.addChild(this.container);
        this.container.addChild(this.doorPivot);
        this.doorPivot.addChild(this.doorExtPivot);
        this.doorPivot.visible = false;
        this.doorExtPivot.visible = false;
    }

    private towerOriginMeters(p: Play): number {
        return p.room.key === "xiaoman_journey" ? XIAOMAN_WORLD.towerOffset / 100 : p.ox / 100;
    }

    resetRoom(p: Play): void {
        const ox = this.towerOriginMeters(p);
        this.doorOpenFrac = p.towerDoorOpen ? 1 : 0;
        this.guardWalkX = ox + (p.towerDoorOpen ? 6.16 : 4.92);
        this.guardWalkZ = p.towerDoorOpen ? -0.46 : -0.10;
        this.guardYaw = p.towerDoorOpen ? -12 : -90;
        this.lastKnockCount = p.knocks;
        this.lastReplyTriggered = p.towerDoorOpen;
        this.steamTimer = 0;
        this.lastRow1Count = -1;
        this.lastSubCount = -1;
        this.lastHoverGlow = -1;
        this.lastColophonAlpha = -1;
    }

    hide(): void {
        this.doorPivot.visible = false;
        this.doorExtPivot.visible = false;
        if (this.door !== undefined) this.door.visible = false;
        if (this.doorExt !== undefined) this.doorExt.visible = false;
        if (this.guard !== undefined) this.guard.visible = false;
        if (this.lantern !== undefined) this.lantern.visible = false;
        if (this.ledger !== undefined) this.ledger.visible = false;
        if (this.pouch !== undefined) this.pouch.visible = false;
        if (this.brush !== undefined) this.brush.visible = false;
        if (this.bowl !== undefined) this.bowl.visible = false;
        if (this.paperSurface !== undefined) this.paperSurface.visible = false;
    }

    setPaused(paused: boolean): void {
        let i = 0;
        for (i = 0; i < this.animatedModels.length; i++) {
            const m = this.animatedModels[i];
            if (paused) {
                if (!m.paused) m.pause();
            } else if (m.paused) {
                m.resume();
            }
        }
    }

    private ensurePaperSurface(): void {
        if (this.paperReady) {
            return;
        }
        this.paperReady = true;
        const mobile = isMobilePlatform();
        const texScale = mobile ? 0.5 : 1.0;
        const pw = 640;
        const ph = 420;
        let root2d: Node.Type | undefined;
        try {
            root2d = Node();
            root2d.size = Size(pw, ph);
            root2d.scaleX = texScale;
            root2d.scaleY = texScale;

            const draw = DrawNode();
            this.paperDraw = draw;
            root2d.addChild(draw);

            // 预创建宣纸簿页中文 Label（字体与 tower_endings 100% 共享，零缺字）
            const mkLabel = (font: string, sz: number, text: string, x: number, y: number, col: Color.Type, align: TextAlign = TextAlign.Left): Label.Type => {
                const lb = Label(font, sz);
                if (lb !== undefined) {
                    lb.text = text;
                    lb.alignment = align;
                    lb.color = col;
                    lb.anchor = Vec2(align === TextAlign.Center ? 0.5 : 0, 0.5);
                    lb.position = Vec2(x, y);
                    root2d!.addChild(lb);
                }
                return lb!;
            };

            const inkDark = Color(30, 26, 22, 245);
            const inkSub = Color(78, 66, 54, 215);
            const vermilion = Color(148, 56, 44, 210);
            const warmCol = Color(98, 72, 46, 220);

            this.lblHeader = mkLabel(FONT_BODY, 26, HEADER_TEXT, pw * 0.5, ph - 48, inkDark, TextAlign.Center);
            this.lblRow1Tag = mkLabel(FONT_BODY, 24, ROW1_LABEL, 64, ph - 138, vermilion, TextAlign.Left);
            this.lblRow1Main = mkLabel(FONT_BODY, 40, "", 168, ph - 138, inkDark, TextAlign.Left);
            this.lblRow1Sub = mkLabel(FONT_BODY, 22, "", 168, ph - 186, inkSub, TextAlign.Left);
            this.lblRow2Tag = mkLabel(FONT_BODY, 24, ROW2_LABEL, 64, ph - 278, vermilion, TextAlign.Left);
            this.lblColophon = mkLabel(FONT_BRUSH, 32, COLOPHON_TEXT, pw - 94, 54, warmCol, TextAlign.Center);
            if (this.lblColophon !== undefined) {
                this.lblColophon.opacity = 0;
            }

            // 物理尺寸 0.345m x 0.226m，严丝合缝贴合 ledger.glb 展开纸页
            const surf = Surface3D(root2d, Size(0.345, 0.226), Size(Math.round(pw * texScale), Math.round(ph * texScale)));
            if (surf !== undefined) {
                // 纯平铺桌面（angles=(90,0,0) 零万向节歪斜，scaleX=-1 与 scaleY=-1 使中文左到右、上到下正向朝向镜头！）
                surf.angles = Vec3(90, 0, 0);
                surf.scale = Vec3(-1, -1, 1);
                surf.visible = false;
                this.paperSurface = surf;
                this.container.addChild(surf);
            } else {
                root2d.cleanup();
                this.paperDraw = undefined;
                this.paperSurface = undefined;
            }
            this.redrawPaperBase(0, 0);
        } catch {
            root2d?.cleanup();
            this.paperDraw = undefined;
            this.paperSurface = undefined;
        }
    }

    private redrawPaperBase(row1StrokeFrac: number, hoverGlow: number): void {
        const draw = this.paperDraw;
        if (draw === undefined) {
            return;
        }
        const pw = 640;
        const ph = 420;
        draw.clear();

        // 宣纸底色 + 温和老纸边缘晕染
        draw.drawRect(Rect(0, 0, pw, ph), Color(238, 229, 206, 255));
        draw.drawRect(Rect(10, 10, pw - 20, ph - 20), Color(244, 236, 215, 255));

        // 明代朱丝栏外框与双边线
        const redLine = Color(152, 62, 48, 175);
        const redSoft = Color(152, 62, 48, 110);
        const drawBorder = (x: number, y: number, w: number, h: number, th: number, c: Color.Type): void => {
            draw.drawSegment(Vec2(x, y), Vec2(x + w, y), th, c);
            draw.drawSegment(Vec2(x + w, y), Vec2(x + w, y + h), th, c);
            draw.drawSegment(Vec2(x + w, y + h), Vec2(x, y + h), th, c);
            draw.drawSegment(Vec2(x, y + h), Vec2(x, y), th, c);
        };
        drawBorder(22, 22, pw - 44, ph - 44, 2.4, redLine);
        drawBorder(29, 29, pw - 58, ph - 58, 1.1, redSoft);

        // 中缝折痕阴影（呼应实体线装书折页）
        draw.drawRect(Rect(pw * 0.5 - 7, 22, 14, ph - 44), Color(188, 174, 146, 52));
        draw.drawSegment(Vec2(pw * 0.5, 22), Vec2(pw * 0.5, ph - 22), 1.0, Color(128, 112, 92, 95));

        // 栏线：标题栏 / 第一行 / 第二行
        draw.drawSegment(Vec2(32, ph - 82), Vec2(pw - 32, ph - 82), 1.6, redLine);
        draw.drawSegment(Vec2(32, ph - 224), Vec2(pw - 32, ph - 224), 1.4, redLine);
        draw.drawSegment(Vec2(32, ph - 344), Vec2(pw - 32, ph - 344), 1.1, redSoft);
        draw.drawSegment(Vec2(146, ph - 344), Vec2(146, ph - 82), 1.2, redSoft);

        // 第一行书写时的轻微墨迹下划线韵律
        if (row1StrokeFrac > 0.02) {
            const lineLen = 285 * clamp01(row1StrokeFrac);
            draw.drawSegment(Vec2(166, ph - 160), Vec2(166 + lineLen, ph - 160), 1.6, Color(52, 44, 36, 72));
        }

        // 第二行悬笔留白时的微弱笔尖落影（绝无文字、绝无印章！）
        if (hoverGlow > 0.02) {
            draw.drawCircle(Vec2(215, ph - 278), 16, Color(34, 28, 22, Math.round(38 * hoverGlow)));
            draw.drawCircle(Vec2(215, ph - 278), 8, Color(20, 18, 16, Math.round(48 * hoverGlow)));
        }
    }

    private updatePaperContent(seq: number, handed: boolean): void {
        if (this.paperSurface === undefined) {
            return;
        }
        const row1Prog = handed
            ? clamp01((seq - TOWER_ENDING_TIMINGS.row1StartSec) / Math.max(0.01, TOWER_ENDING_TIMINGS.row1EndSec - TOWER_ENDING_TIMINGS.row1StartSec))
            : 0;
        const subProg = handed
            ? clamp01((seq - (TOWER_ENDING_TIMINGS.row1StartSec + 0.55)) / 0.70)
            : 0;
        const hoverGlow = handed
            ? smoothstep(TOWER_ENDING_TIMINGS.pivotStartSec, TOWER_ENDING_TIMINGS.pivotStartSec + 0.25, seq)
              * (1 - smoothstep(TOWER_ENDING_TIMINGS.pivotEndSec, TOWER_ENDING_TIMINGS.pivotEndSec + 0.45, seq))
            : 0;
        const colophonA = handed ? smoothstep(6.20, 7.10, seq) : 0;

        const r1Count = Math.round(row1Prog * ROW1_CHARS.length);
        const subCount = Math.round(subProg * ROW1_SUB_CHARS.length);

        if (r1Count !== this.lastRow1Count) {
            this.lastRow1Count = r1Count;
            if (this.lblRow1Main !== undefined) {
                let txt = "";
                let i = 0;
                for (i = 0; i < r1Count; i++) txt += ROW1_CHARS[i];
                this.lblRow1Main.text = txt;
            }
        }
        if (subCount !== this.lastSubCount) {
            this.lastSubCount = subCount;
            if (this.lblRow1Sub !== undefined) {
                let txt = "";
                let i = 0;
                for (i = 0; i < subCount; i++) txt += ROW1_SUB_CHARS[i];
                this.lblRow1Sub.text = txt;
            }
        }
        const qHover = Math.round(hoverGlow * 20);
        if (qHover !== this.lastHoverGlow || (r1Count > 0 && row1Prog < 1)) {
            this.lastHoverGlow = qHover;
            this.redrawPaperBase(row1Prog, hoverGlow);
        }
        if (this.lblColophon !== undefined && Math.abs(colophonA - this.lastColophonAlpha) > 0.02) {
            this.lastColophonAlpha = colophonA;
            this.lblColophon.opacity = colophonA;
        }
    }

    update(
        p: Play,
        dt: number,
        seqElapsed: number,
        moonLight: DirectionalLight3D.Type,
        fillLight: DirectionalLight3D.Type,
        roomLightA: PointLight3D.Type,
        roomLightB: PointLight3D.Type,
        vfx: Xiaoman3DVfx,
        onShake: (trauma: number) => void,
        applyLights: boolean = true,
    ): Tower3DDebugState {
        const ox = this.towerOriginMeters(p);
        const doorX = (p.room.story?.tower?.doorX ?? (ox * 100 + 445)) / 100;
        const knockTicks = p.room.story?.tower?.knockTicks ?? 90;
        const paused = p.paused || dt <= 0;
        const safeDt = paused ? 0 : Math.min(0.05, dt);
        if (!paused) {
            this.time += safeDt;
        }

        // 1. 懒加载全部北塔 3D 资产与实体宣纸 Surface3D
        if (this.door === undefined) {
            this.door = mountModel(this.doorPivot, PATH_DOOR);
            this.animatedModels.push(this.door);
        }
        if (this.doorExt === undefined) {
            this.doorExt = mountModel(this.doorExtPivot, PATH_DOOR_EXT);
        }
        if (this.guard === undefined) {
            this.guard = mountModel(this.container, PATH_GUARD);
            this.animatedModels.push(this.guard);
        }
        if (this.lantern === undefined) {
            this.lantern = mountModel(this.container, PATH_LANTERN);
        }
        if (this.ledger === undefined) {
            this.ledger = mountModel(this.container, PATH_LEDGER);
        }
        if (this.pouch === undefined) {
            this.pouch = mountModel(this.container, PATH_POUCH);
        }
        if (this.brush === undefined) {
            this.brush = mountModel(this.container, PATH_BRUSH);
        }
        if (this.bowl === undefined) {
            this.bowl = mountModel(this.container, PATH_BOWL);
        }
        this.ensurePaperSurface();

        const phase = p.phase;
        const handed = p.towerHanded || phase === "tower-given" || phase === "tower-end";

        // 2. 第一幕：3D 双折厚木塔门（总宽 1.60m 覆盖 d=-1.16..+0.44 齐平石坪前缘，杜绝肉眼可绕错觉；
        //    开门时内扇绕后铰链 (4.48, 0, -0.44) 向室内平开 +92° 仅探至 x=5.28 远离值夜桌 5.60，外折扇同步 -170° 对折贴合零穿模！）
        const inKnock = phase === "tower-knock";
        const replyTick = Math.round(knockTicks * 0.48); // ~44 拍门内回叩
        const preCreak = inKnock ? smoothstep(knockTicks * 0.72, knockTicks, p.phaseTick) * 0.22 : 0;
        const targetOpen = p.towerDoorOpen ? 1.0 : preCreak;
        if (!paused) {
            const openRate = p.towerDoorOpen ? 3.8 : 6.0;
            this.doorOpenFrac += (targetOpen - this.doorOpenFrac) * Math.min(1, safeDt * openRate);
            if (Math.abs(targetOpen - this.doorOpenFrac) < 0.004) {
                this.doorOpenFrac = targetOpen;
            }
        }

        // 叩门与门内回叩瞬时震动 + 灰尘粒子触发
        if (inKnock && p.knocks > this.lastKnockCount) {
            this.lastKnockCount = p.knocks;
            onShake(0.32);
            vfx.spawnKnockDust(doorX, 0.56, 0.04);
        }
        if (inKnock && p.phaseTick >= replyTick && !this.lastReplyTriggered) {
            this.lastReplyTriggered = true;
            onShake(0.24);
            vfx.spawnKnockDust(doorX, 0.54, -0.04);
        }

        // 门环动画（idle / knock / reply）
        let nextDoorAnim = "idle";
        if (inKnock) {
            nextDoorAnim = p.phaseTick >= replyTick ? "reply" : "knock";
        }
        if (this.doorAnim !== nextDoorAnim) {
            this.doorAnim = nextDoorAnim;
            this.door.play(nextDoorAnim, false);
        }
        const doorJitter = inKnock
            ? ((p.phaseTick < 26 || (p.phaseTick >= replyTick && p.phaseTick <= replyTick + 22))
                ? Math.sin(this.time * 52) * 1.35 : 0)
            : 0;
        this.doorPivot.visible = true;
        this.doorPivot.position = Vec3(doorX + 0.03, 0.0, -0.44);
        this.doorPivot.angles = Vec3(0, this.doorOpenFrac * 92 + doorJitter, 0);
        this.door.visible = true;
        this.door.position = Vec3(0, 0, 0);
        this.door.scale = Vec3(1.0, 1.0, 1.0);
        this.door.angles = Vec3(0, 0, 0);
        this.doorExtPivot.visible = true;
        this.doorExtPivot.position = Vec3(-0.03, 0.0, 0.80);
        this.doorExtPivot.angles = Vec3(0, -this.doorOpenFrac * 170, 0);
        this.doorExt.visible = true;
        this.doorExt.position = Vec3(0, 0, 0);
        this.doorExt.scale = Vec3(1.0, 1.0, 1.0);
        this.doorExt.angles = Vec3(0, 0, 0);

        // 3. 实体桌面：3D 登记簿 + Surface3D 宣纸 + 3D 针套指南针（正向平摆，零斜角穿模）
        const ledgerX = ox + 6.06;
        const ledgerY = 0.32;
        const ledgerZ = -0.04;
        this.ledger.visible = true;
        this.ledger.position = Vec3(ledgerX, ledgerY, ledgerZ);
        this.ledger.angles = Vec3(0, 0, 0);

        if (this.paperSurface !== undefined) {
            this.paperSurface.visible = true;
            // 严丝合缝铺在 ledger.glb 书页顶面 (+0.036m) 之上，零 Z 冲突、零斜切穿书
            this.paperSurface.position = Vec3(ledgerX - 0.008, ledgerY + 0.036, ledgerZ);
            this.paperSurface.angles = Vec3(90, 0, 0);
            this.paperSurface.scale = Vec3(-1, -1, 1);
            this.updatePaperContent(seqElapsed, handed);
        }

        // 针套、指南针与折纸：长按 deskHold 期间从手边平顺轻放上桌
        const showPouch = p.deskHold >= 12 || handed;
        this.pouch.visible = showPouch;
        if (showPouch) {
            const settle = handed ? 1.0 : smoothstep(12, 26, p.deskHold);
            this.pouch.position = Vec3(ox + 5.72, ledgerY + (1 - settle) * 0.14, 0.10);
            this.pouch.angles = Vec3(0, 14, 0);
        }

        // 4. 3D 竹杆毛笔（笔尖原点直抵 Surface3D 宣纸第一行逐笔推进，3.4s..4.2s 在第二行上方悬停！）
        const writeProg = handed
            ? clamp01((seqElapsed - TOWER_ENDING_TIMINGS.row1StartSec) / Math.max(0.01, TOWER_ENDING_TIMINGS.row1EndSec - TOWER_ENDING_TIMINGS.row1StartSec))
            : 0;
        const inWrite = handed && seqElapsed >= TOWER_ENDING_TIMINGS.row1StartSec - 0.18 && seqElapsed < TOWER_ENDING_TIMINGS.pivotStartSec;
        const inHover = handed && seqElapsed >= TOWER_ENDING_TIMINGS.pivotStartSec && seqElapsed < TOWER_ENDING_TIMINGS.pivotEndSec + 0.35;
        const retract = handed ? smoothstep(TOWER_ENDING_TIMINGS.pivotEndSec + 0.15, TOWER_ENDING_TIMINGS.pivotEndSec + 0.85, seqElapsed) : 0;

        const brushVisible = handed && seqElapsed >= 1.55;
        this.brush.visible = brushVisible;
        if (brushVisible) {
            const paperTopY = ledgerY + 0.035;
            if (seqElapsed < TOWER_ENDING_TIMINGS.row1StartSec) {
                // 从砚台蘸墨移向第一行起点
                const dipT = smoothstep(1.55, TOWER_ENDING_TIMINGS.row1StartSec, seqElapsed);
                const bx = lerp(ledgerX + 0.24, ledgerX - 0.08, dipT);
                const by = paperTopY + Math.sin(dipT * Math.PI) * 0.055;
                const bz = lerp(ledgerZ - 0.01, ledgerZ - 0.035, dipT);
                this.brush.position = Vec3(bx, by, bz);
                this.brush.angles = Vec3(-14, 10, -22);
            } else if (inWrite) {
                // 沿第一行「小满 · 已收」平滑运笔，带自然提按顿挫
                const strokeOsc = Math.sin(writeProg * 28.0);
                const bx = lerp(ledgerX - 0.085, ledgerX + 0.075, writeProg);
                const bz = ledgerZ - 0.036 + Math.cos(writeProg * 22.0) * 0.008;
                const by = paperTopY + Math.max(0, strokeOsc) * 0.007;
                this.brush.position = Vec3(bx, by, bz);
                this.brush.angles = Vec3(-18 + strokeOsc * 5, 12, -20 + strokeOsc * 4);
            } else if (inHover) {
                // 笔尖移至第二行「肆拾贰」上方悬停 0.022m，轻微呼吸起伏，不落墨！
                const slideDown = smoothstep(TOWER_ENDING_TIMINGS.pivotStartSec, TOWER_ENDING_TIMINGS.pivotStartSec + 0.26, seqElapsed);
                const bx = lerp(ledgerX + 0.075, ledgerX - 0.042, slideDown);
                const bz = lerp(ledgerZ - 0.036, ledgerZ + 0.036, slideDown);
                const breathY = 0.022 + Math.sin(this.time * 2.6) * 0.004;
                this.brush.position = Vec3(bx, paperTopY + breathY, bz);
                this.brush.angles = Vec3(-12, 8, -16);
            } else {
                // 轻轻收笔搁回砚台旁，保持第二行洁净留白
                const bx = lerp(ledgerX - 0.042, ledgerX + 0.25, retract);
                const by = lerp(paperTopY + 0.022, ledgerY + 0.022, retract) + Math.sin(retract * Math.PI) * 0.045;
                const bz = lerp(ledgerZ + 0.036, ledgerZ + 0.045, retract);
                this.brush.position = Vec3(bx, by, bz);
                this.brush.angles = Vec3(lerp(-12, 82, retract), 18, lerp(-16, 12, retract));
            }
        }

        // 5. 3D 粗陶热粥碗（4.35s 推上案沿，并冒出柔和的真 3D 暖气）
        const bowlSlide = handed ? smoothstep(4.30, 5.05, seqElapsed) : 0;
        this.bowl.visible = bowlSlide > 0.01;
        if (this.bowl.visible) {
            const bowlX = lerp(ox + 6.56, ox + 6.32, bowlSlide);
            const bowlY = ledgerY + 0.002;
            const bowlZ = lerp(0.28, 0.16, bowlSlide);
            this.bowl.position = Vec3(bowlX, bowlY, bowlZ);
            this.bowl.angles = Vec3(0, 22, 0);
            if (!paused && bowlSlide > 0.45) {
                this.steamTimer += safeDt;
                if (this.steamTimer >= 0.42) {
                    this.steamTimer = 0;
                    vfx.spawnWisp(
                        bowlX + Math.sin(this.time * 2.3) * 0.016,
                        bowlY + 0.072,
                        bowlZ + Math.cos(this.time * 1.9) * 0.014,
                        0.006,
                        0.095,
                        -0.004,
                        0.28,
                        216,
                        204,
                        180,
                        1.25,
                    );
                }
            }
        }

        // 6. 3D 北塔守卒调度（迎门提灯 → 回桌写录 → 悬笔 → 提灯放到实体开孔西窗台！）
        const lampMoveT = handed ? smoothstep(5.15, 6.75, seqElapsed) : 0;
        const guardVisible = this.doorOpenFrac > 0.06 || p.towerDoorOpen || handed;
        this.guard.visible = guardVisible;

        let targetGuardX = ox + 4.92;
        let targetGuardZ = -0.10;
        let targetGuardYaw = -90;
        let nextGuardAnim = "lantern";

        if (handed) {
            if (lampMoveT > 0.02 && lampMoveT < 0.96) {
                // 5.15s..6.75s：守卒提起暖灯稳步走向开孔西窗台 (6.64, -0.78)
                targetGuardX = lerp(ox + 6.16, ox + 6.62, lampMoveT);
                targetGuardZ = lerp(-0.46, -0.76, lampMoveT);
                targetGuardYaw = lerp(-18, -152, smoothstep(0.05, 0.35, lampMoveT));
                nextGuardAnim = "carry_lamp";
            } else if (lampMoveT >= 0.96) {
                // 放稳暖灯后退立西窗左侧（绝不顶住木窗台底沿），安静微侧望向小满与案上热碗
                targetGuardX = ox + 6.18;
                targetGuardZ = -0.78;
                targetGuardYaw = -16;
                nextGuardAnim = "idle";
            } else if (inHover) {
                targetGuardX = ox + 6.16;
                targetGuardZ = -0.46;
                targetGuardYaw = -18;
                nextGuardAnim = "hover";
            } else if (inWrite || seqElapsed >= 1.40) {
                targetGuardX = ox + 6.16;
                targetGuardZ = -0.46;
                targetGuardYaw = -16;
                nextGuardAnim = seqElapsed < TOWER_ENDING_TIMINGS.pivotEndSec ? "write" : "idle";
            } else {
                targetGuardX = ox + 6.16;
                targetGuardZ = -0.46;
                targetGuardYaw = -18;
                nextGuardAnim = "idle";
            }
        } else if (phase === "tower-desk" || p.deskHold >= 12) {
            targetGuardX = ox + 6.16;
            targetGuardZ = -0.46;
            targetGuardYaw = -22;
            nextGuardAnim = p.deskHold >= 20 ? "write" : "idle";
        } else if (phase === "tower-enter") {
            const stepIn = smoothstep(doorX + 0.10, ox + 5.20, p.player.x / 100);
            targetGuardX = lerp(ox + 4.96, ox + 6.16, stepIn);
            targetGuardZ = lerp(-0.14, -0.46, stepIn);
            targetGuardYaw = stepIn > 0.12 && stepIn < 0.88 ? 78 : lerp(-86, -22, stepIn);
            nextGuardAnim = stepIn > 0.12 && stepIn < 0.88 ? "walk" : (this.doorOpenFrac < 0.65 ? "open_door" : "lantern");
        } else {
            targetGuardX = ox + 4.92;
            targetGuardZ = -0.10;
            targetGuardYaw = -88;
            nextGuardAnim = "open_door";
        }

        if (!paused) {
            const gRate = handed && lampMoveT > 0.02 ? 7.0 : 4.2;
            this.guardWalkX += (targetGuardX - this.guardWalkX) * Math.min(1, safeDt * gRate);
            this.guardWalkZ += (targetGuardZ - this.guardWalkZ) * Math.min(1, safeDt * gRate);
            this.guardYaw += (targetGuardYaw - this.guardYaw) * Math.min(1, safeDt * 6.0);
        }
        this.guard.position = Vec3(this.guardWalkX, 0.0, this.guardWalkZ);
        this.guard.angles = Vec3(0, this.guardYaw, 0);

        if (this.guardAnim !== nextGuardAnim) {
            this.guardAnim = nextGuardAnim;
            this.guard.play(nextGuardAnim, nextGuardAnim !== "open_door");
        }

        // 7. 3D 暖灯 (lantern.glb) + 实时暖点光源：从迎门提灯 → 桌面右角 (6.44,-0.16) 侧照登记簿与守卒零遮挡 → 放上西窗台 (6.70,0.95,-1.24)！
        let lx = ox + 6.44;
        let ly = ledgerY;
        let lz = -0.16;

        if (!p.towerDoorOpen && !handed) {
            // 门未开前，灯在门后微微晃动，暖光从门缝透出
            lx = doorX + 0.45;
            ly = 0.46;
            lz = -0.05;
        } else if (phase === "tower-enter" && p.player.x / 100 < ox + 5.10) {
            // 守卒在门口提灯照见小满腕上针套，再随脚步放回桌右角
            const stepIn = smoothstep(doorX + 0.10, ox + 5.10, p.player.x / 100);
            lx = lerp(this.guardWalkX - 0.18, ox + 6.44, stepIn);
            ly = lerp(0.56, ledgerY, stepIn);
            lz = lerp(this.guardWalkZ + 0.10, -0.16, stepIn);
        } else if (lampMoveT > 0.005) {
            // 第三幕高光：暖灯沿自然手提弧线从桌右角升至实体西窗木窗台 (6.70, 0.95, -1.24)！
            const arcLift = Math.sin(lampMoveT * Math.PI) * 0.24;
            lx = lerp(ox + 6.44, ox + 6.70, lampMoveT);
            ly = lerp(ledgerY, 0.95, lampMoveT) + arcLift;
            lz = lerp(-0.16, -1.24, lampMoveT);
        }

        this.lantern.visible = true;
        this.lantern.position = Vec3(lx, ly, lz);
        const lanternSway = (lampMoveT > 0.05 && lampMoveT < 0.92)
            ? Math.sin(this.time * 5.2) * 8.0
            : Math.sin(this.time * 1.9) * 1.4;
        this.lantern.angles = Vec3(0, 0, lanternSway);

        // 8. 实时 3D 冷暖剧场布光（西窗留灯时全室由拂晓微冷转向温润灯火，窗外保持深冷月夜）
        if (applyLights) {
            const warmShift = lampMoveT;
            const lampPulse = 0.94 + Math.sin(this.time * 2.8) * 0.06;

            moonLight.color = Color3(
                Math.round(lerp(126, 134, warmShift)),
                Math.round(lerp(158, 166, warmShift)),
                Math.round(lerp(208, 218, warmShift)),
            );
            moonLight.intensity = lerp(1.32, 1.05, warmShift);
            moonLight.angles = Vec3(-42, -34, 0);

            fillLight.color = Color3(
                Math.round(lerp(62, 108, warmShift)),
                Math.round(lerp(80, 92, warmShift)),
                Math.round(lerp(108, 86, warmShift)),
            );
            fillLight.intensity = lerp(0.48, 0.62, warmShift);

            // 主暖点光紧跟 3D 暖灯实时移动，门开瞬间带来温暖入室反差，投射出真实动态光影变化！
            roomLightA.color = Color3(255, 198, 110);
            roomLightA.intensity = (1.15 + this.doorOpenFrac * 2.55 + warmShift * 1.25) * lampPulse;
            roomLightA.range = 6.2;
            roomLightA.position = Vec3(lx, ly + 0.22, lz + 0.14);

            // 辅光：门未开时为门缝漏暖；入室后为桌面阅读温柔顶补光，让宣纸字迹清晰通透
            if (!p.towerDoorOpen && !handed) {
                const replyPulse = (inKnock && p.phaseTick >= replyTick) ? 1.45 : 1.0;
                roomLightB.color = Color3(255, 204, 122);
                roomLightB.intensity = 1.55 * replyPulse * lampPulse;
                roomLightB.range = 3.2;
                roomLightB.position = Vec3(doorX - 0.08, 0.72, 0.25);
            } else {
                roomLightB.color = Color3(252, 224, 168);
                roomLightB.intensity = (1.10 + (handed ? 0.65 : 0.25)) * lampPulse;
                roomLightB.range = 3.6;
                roomLightB.position = Vec3(ledgerX - 0.06, 0.92, ledgerZ + 0.22);
            }
        }

        return {
            doorOpenFrac: this.doorOpenFrac,
            guardAnim: this.guardAnim,
            doorAnim: this.doorAnim,
            paperVisible: this.paperSurface !== undefined && this.paperSurface.visible,
            brushVisible,
            bowlVisible: this.bowl.visible,
            lampAtWindow: lampMoveT >= 0.92,
            row1CharsShown: Math.max(0, this.lastRow1Count),
        };
    }
}
