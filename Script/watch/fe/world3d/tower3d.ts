/**
 * 《向西守望》双线统一 3D 北塔一镜到底演出导演（world3d/tower3d.ts）。
 *
 * 彻底消除原版「独行线 3D、同行线 2D」的割裂，双结局共用同一座精雕 3D 北塔形成镜像对称：
 * - 共用前半段：门外叩两下 → 门内回叩两下 → 双扇厚木门平开 → 步至值夜案长按 E 呈上红布荷包与军户铜腰牌 →
 *   3D 毛笔在案头高分 Surface3D 宣纸簿上写下第一行「肆拾壹 · 小满 · 已收」，移至「肆拾贰」悬停；
 * - 独行线《西窗留灯》：第二行悬笔留白（零文字、零印章）、热粥碗滑上案沿冒起 3D 暖气、老守卒提 3D 暖灯置西窗台；
 * - 同行线《兄妹团圆》：周戍报姓名后 3D 毛笔落墨写满「肆拾贰 · 周戍 · 已收（兄妹同行 · 归宁）」、晨光斜照、热粥暖案。
 */

import { Color, Content, DrawNode, Label, Model3D, Node, Node3D, Rect, Size, Surface3D, TextAlign, Vec2, Vec3 } from "Dora";
import { Play } from "Script/watch/play";
import { U2M } from "Script/watch/depth";
import { isMobilePlatform } from "Script/watch/platform";
import { TOWER_ENDING_TIMINGS } from "Script/watch/fe/cutscenes/cinematic_timings";
import { World3DVfxPool } from "Script/watch/fe/world3d/vfx3d";

const FONT_BODY = "assets/font/lxgw-neo-zhisong.ttf";
const FONT_BRUSH = "assets/font/longcang-brush.ttf";

const ROW1_CHARS: readonly string[] = ["小", "满", " ", "·", " ", "已", "收"];
const ROW1_SUB_CHILD: readonly string[] = ["城", "西", "至", "北", "塔", " ", "·", " ", "独", "行"];
const ROW1_SUB_SOLDIER: readonly string[] = ["城", "西", "至", "北", "塔", " ", "·", " ", "同", "行"];
const ROW2_CHARS_SOLDIER: readonly string[] = ["周", "戍", " ", "·", " ", "已", "收"];
const ROW2_SUB_SOLDIER: readonly string[] = ["宁", "村", "所", " ", "·", " ", "兄", "妹", "团", "圆"];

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

function safeMount(parent: Node3D.Type, paths: readonly string[]): Model3D.Type | undefined {
    for (const p of paths) {
        if (Content.exist(p)) {
            let mounted: Model3D.Type | undefined;
            try {
                const m = Model3D(p);
                if (m !== undefined) {
                    if (m.parent !== undefined) m.removeFromParent(false);
                    parent.addChild(m);
                    m.visible = false;
                    mounted = m;
                }
            } catch {
                mounted = undefined;
            }
            if (mounted !== undefined) {
                return mounted;
            }
        }
    }
    return undefined;
}

export class World3DTowerDirector {
    private container = Node3D();
    private doorPivot = Node3D();
    private door: Model3D.Type | undefined;
    private guard: Model3D.Type | undefined;
    private lantern: Model3D.Type | undefined;
    private ledger: Model3D.Type | undefined;
    private pouch: Model3D.Type | undefined;
    private brush: Model3D.Type | undefined;
    private bowl: Model3D.Type | undefined;
    private modelsLoaded = false;

    private paperSurface: Surface3D.Type | undefined;
    private paperDraw: DrawNode.Type | undefined;
    private paperReady = false;
    private lblHeader: Label.Type | undefined;
    private lblRow1Tag: Label.Type | undefined;
    private lblRow1Main: Label.Type | undefined;
    private lblRow1Sub: Label.Type | undefined;
    private lblRow2Tag: Label.Type | undefined;
    private lblRow2Main: Label.Type | undefined;
    private lblRow2Sub: Label.Type | undefined;
    private lblColophon: Label.Type | undefined;

    private lastRow1Count = -1;
    private lastSub1Count = -1;
    private lastRow2Count = -1;
    private lastSub2Count = -1;
    private lastHoverGlow = -1;
    private lastColophonAlpha = -1;
    private lastRoute: "child" | "soldier" = "child";

    private doorAnim = "";
    private guardAnim = "";
    private doorOpenFrac = 0;
    private guardWalkX = 9.4;
    private guardWalkZ = -0.2;
    private guardYaw = -90;
    private time = 0;
    private steamTimer = 0;
    private lastKnockCount = 0;
    private animatedModels: Model3D.Type[] = [];

    private lampOut = { x: 11.4, y: 1.5, z: -0.2, intensity: 4.2 };

    constructor(root: Node3D.Type) {
        root.addChild(this.container);
        this.container.addChild(this.doorPivot);
        this.doorPivot.visible = false;
    }

    private ensureModels(): void {
        if (this.modelsLoaded) return;
        this.modelsLoaded = true;
        this.door = safeMount(this.doorPivot, ["assets/models3d/props/tower_door.glb"]);
        this.guard = safeMount(this.container, ["assets/models3d/chars/guard.glb"]);
        this.lantern = safeMount(this.container, ["assets/models3d/props/lantern_ming.glb"]);
        this.ledger = safeMount(this.container, ["assets/models3d/props/ledger_book.glb"]);
        this.pouch = safeMount(this.container, ["assets/models3d/props/copper_tally_pouch.glb"]);
        this.brush = safeMount(this.container, ["assets/models3d/props/calligraphy_brush.glb"]);
        this.bowl = safeMount(this.container, ["assets/models3d/props/porridge_bowl.glb"]);
        if (this.door !== undefined) this.animatedModels.push(this.door);
        if (this.guard !== undefined) this.animatedModels.push(this.guard);
    }

    resetRoom(p: Play): void {
        const ox = p.ox * U2M;
        this.doorOpenFrac = p.towerDoorOpen ? 1 : 0;
        this.guardWalkX = ox + (p.towerDoorOpen ? 11.85 : 11.5);
        this.guardWalkZ = -1.02;
        this.guardYaw = p.towerDoorOpen ? -14 : -90;
        this.lastKnockCount = p.knocks;
        this.steamTimer = 0;
        this.lastRow1Count = -1;
        this.lastSub1Count = -1;
        this.lastRow2Count = -1;
        this.lastSub2Count = -1;
        this.lastHoverGlow = -1;
        this.lastColophonAlpha = -1;
    }

    hide(): void {
        this.doorPivot.visible = false;
        if (this.door !== undefined) this.door.visible = false;
        if (this.guard !== undefined) this.guard.visible = false;
        if (this.lantern !== undefined) this.lantern.visible = false;
        if (this.ledger !== undefined) this.ledger.visible = false;
        if (this.pouch !== undefined) this.pouch.visible = false;
        if (this.brush !== undefined) this.brush.visible = false;
        if (this.bowl !== undefined) this.bowl.visible = false;
        if (this.paperSurface !== undefined) this.paperSurface.visible = false;
    }

    setPaused(paused: boolean): void {
        for (const m of this.animatedModels) {
            if (paused) {
                if (!m.paused) m.pause();
            } else if (m.paused) {
                m.resume();
            }
        }
    }

    getDoorOpenFrac(): number {
        return this.doorOpenFrac;
    }

    getLampWorldPos(): { x: number; y: number; z: number; intensity: number } {
        return this.lampOut;
    }

    private ensurePaperSurface(): void {
        if (this.paperReady) return;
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

            this.lblHeader = mkLabel(FONT_BODY, 26, "北塔值夜收籍 · 末页", pw * 0.5, ph - 48, inkDark, TextAlign.Center);
            this.lblRow1Tag = mkLabel(FONT_BODY, 24, "肆拾壹", 64, ph - 138, vermilion, TextAlign.Left);
            this.lblRow1Main = mkLabel(FONT_BODY, 40, "", 168, ph - 138, inkDark, TextAlign.Left);
            this.lblRow1Sub = mkLabel(FONT_BODY, 22, "", 168, ph - 186, inkSub, TextAlign.Left);
            this.lblRow2Tag = mkLabel(FONT_BODY, 24, "肆拾贰", 64, ph - 278, vermilion, TextAlign.Left);
            this.lblRow2Main = mkLabel(FONT_BODY, 40, "", 168, ph - 278, inkDark, TextAlign.Left);
            this.lblRow2Sub = mkLabel(FONT_BODY, 22, "", 168, ph - 324, inkSub, TextAlign.Left);
            this.lblColophon = mkLabel(FONT_BRUSH, 32, "向西守望", pw - 94, 54, warmCol, TextAlign.Center);
            if (this.lblColophon !== undefined) this.lblColophon.opacity = 0;

            const surf = Surface3D(root2d, Size(0.64, 0.42), Size(Math.round(pw * texScale), Math.round(ph * texScale)));
            if (surf !== undefined) {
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
            this.redrawPaperBase(0, 0, 0);
        } catch {
            root2d?.cleanup();
            this.paperDraw = undefined;
            this.paperSurface = undefined;
        }
    }

    private redrawPaperBase(row1Frac: number, row2Frac: number, hoverGlow: number): void {
        const draw = this.paperDraw;
        if (draw === undefined) return;
        const pw = 640;
        const ph = 420;
        draw.clear();

        draw.drawRect(Rect(0, 0, pw, ph), Color(238, 229, 206, 255));
        draw.drawRect(Rect(10, 10, pw - 20, ph - 20), Color(244, 236, 215, 255));

        const redLine = Color(152, 62, 48, 175);
        const redSoft = Color(152, 62, 48, 110);
        const box = (x: number, y: number, w: number, h: number, th: number, c: Color.Type): void => {
            draw.drawSegment(Vec2(x, y), Vec2(x + w, y), th, c);
            draw.drawSegment(Vec2(x + w, y), Vec2(x + w, y + h), th, c);
            draw.drawSegment(Vec2(x + w, y + h), Vec2(x, y + h), th, c);
            draw.drawSegment(Vec2(x, y + h), Vec2(x, y), th, c);
        };
        box(22, 22, pw - 44, ph - 44, 2.4, redLine);
        box(29, 29, pw - 58, ph - 58, 1.1, redSoft);

        draw.drawRect(Rect(pw * 0.5 - 7, 22, 14, ph - 44), Color(188, 174, 146, 52));
        draw.drawSegment(Vec2(pw * 0.5, 22), Vec2(pw * 0.5, ph - 22), 1.0, Color(128, 112, 92, 95));

        draw.drawSegment(Vec2(32, ph - 82), Vec2(pw - 32, ph - 82), 1.6, redLine);
        draw.drawSegment(Vec2(32, ph - 224), Vec2(pw - 32, ph - 224), 1.4, redLine);
        draw.drawSegment(Vec2(32, ph - 354), Vec2(pw - 32, ph - 354), 1.1, redSoft);
        draw.drawSegment(Vec2(146, ph - 354), Vec2(146, ph - 82), 1.2, redSoft);

        if (row1Frac > 0.02) {
            draw.drawSegment(Vec2(166, ph - 160), Vec2(166 + 285 * clamp01(row1Frac), ph - 160), 1.6, Color(52, 44, 36, 72));
        }
        if (row2Frac > 0.02) {
            draw.drawSegment(Vec2(166, ph - 300), Vec2(166 + 285 * clamp01(row2Frac), ph - 300), 1.6, Color(52, 44, 36, 72));
        } else if (hoverGlow > 0.02) {
            draw.drawCircle(Vec2(215, ph - 278), 16, Color(34, 28, 22, Math.round(38 * hoverGlow)));
            draw.drawCircle(Vec2(215, ph - 278), 8, Color(20, 18, 16, Math.round(48 * hoverGlow)));
        }
    }

    private playClip(m: Model3D.Type | undefined, cur: string, next: string, loop: boolean): string {
        if (m === undefined || cur === next) return cur;
        m.play(next, loop);
        return next;
    }

    update(
        p: Play,
        dt: number,
        seqElapsed: number,
        route: "child" | "soldier",
        vfx: World3DVfxPool,
        onShake: (trauma: number) => void,
    ): void {
        this.ensureModels();
        this.ensurePaperSurface();

        const safeDt = p.paused ? 0 : Math.min(0.05, Math.max(0, dt));
        this.time += safeDt;
        const ox = p.ox * U2M;
        const isReunion = route === "soldier";
        const handed = p.phase === "tower-given" || p.phase === "tower-end";

        // ── 1. 双扇北塔厚木门（铰链在门框内后侧 x=8.62m, z=-0.80m） ──
        if (p.knocks > this.lastKnockCount) {
            this.lastKnockCount = p.knocks;
            this.doorAnim = this.playClip(this.door, this.doorAnim, "knock", false);
            onShake(0.24);
        }
        const wantOpen = p.towerDoorOpen || p.phase === "tower-enter" || p.phase === "tower-desk" || handed;
        if (wantOpen) {
            this.doorOpenFrac = Math.min(1, this.doorOpenFrac + safeDt * 1.15);
        }
        this.doorPivot.visible = true;
        this.doorPivot.position = Vec3(ox + 8.62, 0, -0.80);
        this.doorPivot.angles = Vec3(0, -96 * smoothstep(0, 1, this.doorOpenFrac), 0);
        if (this.door !== undefined) {
            this.door.visible = true;
            this.door.position = Vec3(0, 0, 0.80);
        }

        // ── 2. 值夜木案、红布荷包铜腰牌与宣纸收籍簿（案面 x=11.63m, y=0.62m） ──
        const deskX = ox + 11.63;
        const deskY = 0.62;
        const deskZ = 0.0;

        if (this.ledger !== undefined) {
            this.ledger.visible = true;
            this.ledger.position = Vec3(deskX - 0.04, deskY + 0.01, deskZ + 0.04);
        }
        if (this.pouch !== undefined) {
            this.pouch.visible = handed || p.phase === "tower-desk";
            this.pouch.position = Vec3(deskX - 0.56, deskY + 0.03, deskZ + 0.16);
            this.pouch.angles = Vec3(0, 18, 0);
        }

        // ── 3. 宣纸 Surface3D 实时逐字写录（双线对称分叉！） ──
        const row1Prog = handed
            ? clamp01((seqElapsed - TOWER_ENDING_TIMINGS.row1StartSec) / Math.max(0.01, TOWER_ENDING_TIMINGS.row1EndSec - TOWER_ENDING_TIMINGS.row1StartSec))
            : 0;
        const sub1Prog = handed
            ? clamp01((seqElapsed - (TOWER_ENDING_TIMINGS.row1StartSec + 0.50)) / 0.68)
            : 0;
        const row2Prog = handed && isReunion
            ? clamp01((seqElapsed - TOWER_ENDING_TIMINGS.pivotEndSec) / 1.15)
            : 0;
        const sub2Prog = handed && isReunion
            ? clamp01((seqElapsed - (TOWER_ENDING_TIMINGS.pivotEndSec + 0.55)) / 0.85)
            : 0;
        const hoverGlow = handed && !isReunion
            ? smoothstep(TOWER_ENDING_TIMINGS.pivotStartSec, TOWER_ENDING_TIMINGS.pivotStartSec + 0.25, seqElapsed)
              * (1 - smoothstep(TOWER_ENDING_TIMINGS.pivotEndSec + 0.8, TOWER_ENDING_TIMINGS.pivotEndSec + 1.5, seqElapsed))
            : 0;
        const colophonA = handed ? smoothstep(5.9, 6.8, seqElapsed) : 0;

        if (this.paperSurface !== undefined) {
            this.paperSurface.visible = wantOpen || handed;
            this.paperSurface.position = Vec3(deskX - 0.04, deskY + 0.045, deskZ + 0.04);

            const r1Count = Math.round(row1Prog * ROW1_CHARS.length);
            const sub1Src = isReunion ? ROW1_SUB_SOLDIER : ROW1_SUB_CHILD;
            const s1Count = Math.round(sub1Prog * sub1Src.length);
            const r2Count = Math.round(row2Prog * ROW2_CHARS_SOLDIER.length);
            const s2Count = Math.round(sub2Prog * ROW2_SUB_SOLDIER.length);
            const needRedraw = r1Count !== this.lastRow1Count
                || s1Count !== this.lastSub1Count
                || r2Count !== this.lastRow2Count
                || s2Count !== this.lastSub2Count
                || route !== this.lastRoute
                || Math.abs(hoverGlow - this.lastHoverGlow) > 0.05;

            if (needRedraw) {
                this.lastRow1Count = r1Count;
                this.lastSub1Count = s1Count;
                this.lastRow2Count = r2Count;
                this.lastSub2Count = s2Count;
                this.lastHoverGlow = hoverGlow;
                this.lastRoute = route;
                if (this.lblRow1Main !== undefined) this.lblRow1Main.text = ROW1_CHARS.slice(0, r1Count).join("");
                if (this.lblRow1Sub !== undefined) this.lblRow1Sub.text = sub1Src.slice(0, s1Count).join("");
                if (this.lblRow2Main !== undefined) this.lblRow2Main.text = isReunion ? ROW2_CHARS_SOLDIER.slice(0, r2Count).join("") : "";
                if (this.lblRow2Sub !== undefined) this.lblRow2Sub.text = isReunion ? ROW2_SUB_SOLDIER.slice(0, s2Count).join("") : "";
                this.redrawPaperBase(row1Prog, row2Prog, hoverGlow);
            }
            if (this.lblColophon !== undefined && Math.abs(colophonA - this.lastColophonAlpha) > 0.03) {
                this.lastColophonAlpha = colophonA;
                this.lblColophon.opacity = colophonA;
            }
        }

        // ── 4. 3D 竹管毛笔运笔与悬停 ──
        if (this.brush !== undefined) {
            const brushActive = handed && seqElapsed >= TOWER_ENDING_TIMINGS.row1StartSec - 0.3 && seqElapsed <= 6.2;
            this.brush.visible = brushActive;
            if (brushActive) {
                let bx = deskX - 0.16 + row1Prog * 0.34;
                let by = deskY + 0.06 + Math.abs(Math.sin(seqElapsed * 14)) * 0.015;
                let bz = deskZ - 0.04;
                if (seqElapsed >= TOWER_ENDING_TIMINGS.pivotStartSec) {
                    if (isReunion && seqElapsed >= TOWER_ENDING_TIMINGS.pivotEndSec) {
                        bx = deskX - 0.16 + row2Prog * 0.34;
                        by = deskY + 0.06 + Math.abs(Math.sin(seqElapsed * 14)) * 0.015;
                        bz = deskZ + 0.09;
                    } else {
                        bx = deskX - 0.12;
                        by = deskY + 0.14 + Math.sin(this.time * 3.0) * 0.012;
                        bz = deskZ + 0.09;
                    }
                }
                this.brush.position = Vec3(bx, by, bz);
                this.brush.angles = Vec3(-14, 0, -24);
            }
        }

        // ── 5. 粗陶热粥碗与 3D 袅袅热气 ──
        const bowlSlide = handed ? smoothstep(4.55, 5.45, seqElapsed) : 0;
        if (this.bowl !== undefined) {
            this.bowl.visible = bowlSlide > 0.02;
            const bowlX = lerp(deskX + 0.56, deskX + 0.42, bowlSlide);
            const bowlZ = lerp(deskZ - 0.25, deskZ + 0.18, bowlSlide);
            this.bowl.position = Vec3(bowlX, deskY + 0.02, bowlZ);
            if (bowlSlide > 0.45 && !p.paused) {
                this.steamTimer += safeDt;
                if (this.steamTimer >= 0.36) {
                    this.steamTimer = 0;
                    vfx.spawnSteam(bowlX / U2M, (deskY + 0.12) / U2M, -bowlZ / U2M);
                }
            }
        }

        // ── 6. 老守卒动作与 3D 西窗留灯运灯轨迹 ──
        const lampMoveT = handed && !isReunion ? smoothstep(4.85, 6.45, seqElapsed) : 0;
        let lx = deskX + 0.48;
        let ly = deskY + 0.04;
        let lz = deskZ - 0.22;
        if (lampMoveT > 0.01) {
            // 守卒提灯放到实体西窗台 (x = ox + 11.4, y = 1.48, z = -1.68)
            lx = lerp(deskX + 0.48, ox + 11.45, lampMoveT);
            ly = lerp(deskY + 0.04, 1.48, lampMoveT) + Math.sin(lampMoveT * Math.PI) * 0.28;
            lz = lerp(deskZ - 0.22, -1.68, lampMoveT);
        }
        if (this.lantern !== undefined) {
            this.lantern.visible = true;
            this.lantern.position = Vec3(lx, ly, lz);
        }
        this.lampOut.x = lx;
        this.lampOut.y = ly + 0.22;
        this.lampOut.z = lz + 0.18;
        this.lampOut.intensity = isReunion ? 4.0 : (3.6 + lampMoveT * 2.2);

        if (this.guard !== undefined) {
            this.guard.visible = wantOpen || handed;
            const targetGX = handed ? (lampMoveT > 0.1 ? lerp(deskX + 0.2, ox + 11.2, lampMoveT) : deskX + 0.18) : (ox + 11.5);
            const targetGZ = handed ? (lampMoveT > 0.1 ? lerp(-0.98, -1.32, lampMoveT) : -0.98) : -0.96;
            this.guardWalkX = lerp(this.guardWalkX, targetGX, 1 - Math.exp(-3.5 * safeDt));
            this.guardWalkZ = lerp(this.guardWalkZ, targetGZ, 1 - Math.exp(-3.5 * safeDt));
            this.guard.position = Vec3(this.guardWalkX, 0, this.guardWalkZ);
            this.guard.angles = Vec3(0, this.guardYaw, 0);

            let desiredGuardAnim = "idle";
            if (handed && seqElapsed >= TOWER_ENDING_TIMINGS.row1StartSec && seqElapsed <= TOWER_ENDING_TIMINGS.pivotStartSec) {
                desiredGuardAnim = "write";
            } else if (handed && !isReunion && seqElapsed > TOWER_ENDING_TIMINGS.pivotStartSec && seqElapsed < 4.8) {
                desiredGuardAnim = "hover";
            } else if (handed && isReunion && seqElapsed >= TOWER_ENDING_TIMINGS.pivotEndSec && seqElapsed <= 5.6) {
                desiredGuardAnim = "write";
            } else if (lampMoveT > 0.05 && lampMoveT < 0.96) {
                desiredGuardAnim = "carry_lamp";
            } else if (!handed) {
                desiredGuardAnim = "lantern";
            }
            this.guardAnim = this.playClip(this.guard, this.guardAnim, desiredGuardAnim, true);
        }
    }
}
