/**
 * 《向西守望》纯 3D 版 UI 与品牌资源槽宿主（assets.ts）。
 * 全面移除旧 2D 角色/场景/幻灯片/动作图集，仅保留宋明水墨 UI（ui_ink.clip）与品牌母图（brand/*）。
 */

import { Color, Content, Node, Rect, Size, Sprite, TextureFilter, Vec2 } from "Dora";

export type AssetSlotKey =
    | "ink_ribbon_sweep" | "ink_mist_curve" | "ink_veil_strip" | "ink_hairline"
    | "ink_bamboo_slip" | "ink_bamboo_slot" | "ink_frame_mask" | "ink_vstream"
    | "ink_knot_ornament" | "ink_corner_fine" | "ink_seal_slender" | "ink_blossom_dot"
    | "ink_enso_fine" | "ink_petal_mist" | "ink_song_paper"
    | "brand_game_logo_h" | "brand_game_logo_v" | "brand_team_logo" | "brand_team_badge";

export interface AssetSlotConfig {
    paths: string[];
    anchorX?: number | number[];
    anchorY: number;
    preserveAspect: boolean;
    smooth?: boolean;
    refHeight?: number;
}

export interface SpritePlacement {
    facing?: number;
    flipY?: boolean;
    opacity?: number;
    color?: Color.Type;
    frame?: number;
    angle?: number;
    layer?: number;
    scaleXMul?: number;
    scaleYMul?: number;
    refHeight?: number;
}

export interface PathPlacementOptions extends SpritePlacement {
    anchorX?: number;
    anchorY?: number;
    preserveAspect?: boolean;
    smooth?: boolean;
}

function inkClip(name: string, preserveAspect: boolean = false): AssetSlotConfig {
    return { paths: ["assets/art/ui_ink.clip|" + name], anchorY: 0.5, preserveAspect, smooth: true };
}

export const ASSET_SLOTS: Record<AssetSlotKey, AssetSlotConfig> = {
    ink_ribbon_sweep: inkClip("ink_ribbon_sweep"),
    ink_mist_curve: inkClip("ink_mist_curve"),
    ink_veil_strip: inkClip("ink_veil_strip"),
    ink_hairline: inkClip("ink_hairline"),
    ink_bamboo_slip: inkClip("ink_bamboo_slip"),
    ink_bamboo_slot: inkClip("ink_bamboo_slot"),
    ink_frame_mask: inkClip("ink_frame_mask"),
    ink_vstream: inkClip("ink_vstream"),
    ink_knot_ornament: inkClip("ink_knot_ornament"),
    ink_corner_fine: inkClip("ink_corner_fine"),
    ink_seal_slender: inkClip("ink_seal_slender"),
    ink_blossom_dot: inkClip("ink_blossom_dot"),
    ink_enso_fine: inkClip("ink_enso_fine"),
    ink_petal_mist: inkClip("ink_petal_mist"),
    ink_song_paper: inkClip("ink_song_paper"),
    brand_game_logo_h: { paths: ["assets/art/brand/game_logo_h.png"], anchorY: 0.5, preserveAspect: true, smooth: true },
    brand_game_logo_v: { paths: ["assets/art/brand/game_logo_v.png"], anchorY: 0.5, preserveAspect: true, smooth: true },
    brand_team_logo: { paths: ["assets/art/brand/team_logo_dark.png"], anchorY: 0.5, preserveAspect: true, smooth: true },
    brand_team_badge: { paths: ["assets/art/brand/team_badge.png"], anchorY: 0.5, preserveAspect: true, smooth: true },
};

const WHITE = Color(255, 255, 255, 255);
const FALLBACK_DYNAMIC_SLOTS: Record<string, AssetSlotConfig> = {};

function sharedDynamicSlots(): Record<string, AssetSlotConfig> {
    const g = globalThis as unknown as { package?: { loaded?: Record<string, unknown> } };
    const loaded = g.package !== undefined ? g.package.loaded : undefined;
    if (loaded !== undefined) {
        const existing = loaded["watch.fe.dynamic_slots"];
        if (existing !== undefined && typeof existing === "object") {
            return existing as Record<string, AssetSlotConfig>;
        }
        const created: Record<string, AssetSlotConfig> = {};
        loaded["watch.fe.dynamic_slots"] = created;
        return created;
    }
    return FALLBACK_DYNAMIC_SLOTS;
}

export function registerDynamicSlot(key: string, cfg: AssetSlotConfig): void {
    sharedDynamicSlots()[key] = cfg;
}

export function unregisterDynamicSlot(key: string): void {
    delete sharedDynamicSlots()[key];
}

export class AssetSlotHost {
    private container: Node.Type;
    private sprites: Record<string, Sprite.Type> = {};
    private unavailable: Record<string, boolean> = {};
    private lastPlacement: Record<string, Sprite.Type> = {};
    private visibleLastFrame: Record<string, Sprite.Type> = {};
    private visibleThisFrame: Record<string, Sprite.Type> = {};
    private localSlots: Record<string, AssetSlotConfig> = {};

    constructor(
        parent: Node.Type,
        order: number,
        private placeInScene?: (sprite: Sprite.Type, key: string, instance: string, x: number, y: number) => void,
    ) {
        this.container = Node();
        this.container.order = order;
        this.container.addTo(parent);
    }

    registerDynamicSlot(key: string, cfg: AssetSlotConfig): void {
        this.localSlots[key] = cfg;
    }

    currentSprite(instanceKey: string, path: string): Sprite.Type | undefined {
        return this.visibleThisFrame[instanceKey + ":" + path];
    }

    hideLastPlacement(instanceKey: string): void {
        const sprite = this.lastPlacement[instanceKey];
        if (sprite !== undefined) {
            sprite.visible = false;
        }
    }

    beginFrame(): void {
        this.visibleThisFrame = {};
    }

    tryPlace(
        slotKey: AssetSlotKey | string,
        instanceKey: string,
        x: number, y: number, targetW: number, targetH: number,
        options: SpritePlacement = {},
    ): boolean {
        const staticSlots = ASSET_SLOTS as Record<string, AssetSlotConfig | undefined>;
        const cfg = staticSlots[slotKey] ?? this.localSlots[slotKey] ?? sharedDynamicSlots()[slotKey];
        if (cfg === undefined || cfg.paths.length === 0 || targetW <= 0 || targetH <= 0) {
            return false;
        }
        const frame = Math.abs(Math.floor(options.frame ?? 0)) % cfg.paths.length;
        const path = cfg.paths[frame];
        const anchorX = typeof cfg.anchorX === "number"
            ? cfg.anchorX
            : (cfg.anchorX !== undefined ? (cfg.anchorX[frame] ?? 0.5) : 0.5);
        return this.placeResolvedPath(
            path, anchorX, cfg.anchorY, cfg.preserveAspect, cfg.smooth === true,
            instanceKey, x, y, targetW, targetH, options, undefined, options.refHeight ?? cfg.refHeight,
        );
    }

    tryPlacePath(
        path: string,
        instanceKey: string,
        x: number, y: number, targetW: number, targetH: number,
        options: PathPlacementOptions = {},
    ): boolean {
        if (path === "" || targetW <= 0 || targetH <= 0) {
            return false;
        }
        return this.placeResolvedPath(
            path,
            options.anchorX ?? 0.5,
            options.anchorY ?? 0.5,
            options.preserveAspect ?? false,
            options.smooth === true,
            instanceKey,
            x,
            y,
            targetW,
            targetH,
            options,
            undefined,
            options.refHeight,
        );
    }

    private placeResolvedPath(
        path: string,
        anchorX: number,
        anchorY: number,
        preserveAspect: boolean,
        smooth: boolean,
        instanceKey: string,
        x: number, y: number, targetW: number, targetH: number,
        options: SpritePlacement,
        textureRect?: Rect.Type,
        refHeight?: number,
    ): boolean {
        const key = instanceKey + ":" + path;
        let sprite = this.sprites[key];
        if (sprite === undefined) {
            if (this.unavailable[path]) {
                return false;
            }
            const divider = path.indexOf("|");
            const file = divider < 0 ? path : path.slice(0, divider);
            const loaded = Content.exist(file) ? Sprite(path) : undefined;
            if (loaded === undefined) {
                this.unavailable[path] = true;
                return false;
            }
            if (textureRect !== undefined) {
                loaded.size = Size(textureRect.width, textureRect.height);
            }
            loaded.filter = smooth ? TextureFilter.Anisotropic : TextureFilter.Point;
            loaded.addTo(this.container);
            this.sprites[key] = loaded;
            sprite = loaded;
        }

        if (textureRect !== undefined) {
            sprite.textureRect = textureRect;
        }
        const denomH = refHeight ?? (textureRect?.height ?? sprite.height);
        const baseScaleY = targetH / Math.max(1, denomH);
        const baseScaleX = preserveAspect ? baseScaleY : targetW / Math.max(1, sprite.width);
        const scaleX = baseScaleX * (options.scaleXMul ?? 1);
        const scaleY = baseScaleY * (options.scaleYMul ?? 1);
        sprite.anchor = Vec2(anchorX, anchorY);
        sprite.position = textureRect === undefined ? Vec2(Math.round(x), Math.round(y)) : Vec2(x, y);
        sprite.scaleX = (options.facing ?? 1) < 0 ? -scaleX : scaleX;
        sprite.scaleY = options.flipY ? -scaleY : scaleY;
        sprite.angle = options.angle ?? 0;
        sprite.order = options.layer ?? 0;
        const col = options.color ?? WHITE;
        sprite.color = col;
        const baseA = col.a / 255;
        const op = options.opacity ?? 1;
        sprite.opacity = Math.max(0, Math.min(1, baseA * op));
        sprite.visible = true;
        this.visibleThisFrame[key] = sprite;
        this.lastPlacement[instanceKey] = sprite;
        if (this.placeInScene !== undefined) {
            this.placeInScene(sprite, key, instanceKey, x, y);
        }
        return true;
    }

    endFrame(): void {
        for (const key in this.visibleLastFrame) {
            if (this.visibleThisFrame[key] === undefined) {
                this.visibleLastFrame[key].visible = false;
            }
        }
        this.visibleLastFrame = this.visibleThisFrame;
    }
}
