/**
 * 《向西守望》触控情境交互大钮文案推导（仅安卓、掌机、Web 触控覆盖层引入）。
 *
 * Windows 发行包不引入、不打包本模块。
 */

import { inReachDepth } from "Script/watch/depth";
import { Play } from "Script/watch/play";
import { WorldPrompt } from "Script/watch/fe/adapter";
import { InteractActionMeta } from "Script/watch/target_types";

export function deriveInteractActionMeta(
    p: Play,
    prompt: WorldPrompt | undefined,
    cartNearby: boolean,
    cartLatched: boolean,
): InteractActionMeta {
    if (cartNearby) {
        if (cartLatched || p.gripping) {
            return { label: "松手", subLabel: "推车中", urgent: false, progress: 0, available: true };
        }
        return {
            label: p.room.key === "outside" ? "拉车" : "推车",
            subLabel: "点按锁定",
            urgent: true,
            progress: 0,
            available: true,
        };
    }

    if (p.phase === "gate-wait") {
        const prog = Math.max(0, Math.min(1, p.handTicks / Math.max(1, p.handNeedTicks)));
        return { label: "牵手", subLabel: "长按", urgent: true, progress: prog, available: true };
    }
    if (p.phase === "tower-desk") {
        if (!p.isNearTowerDesk()) {
            return { label: "走近桌前", urgent: false, progress: 0, available: false };
        }
        const prog = Math.max(0, Math.min(1, p.deskHold / 36));
        return { label: "交物", subLabel: "长按", urgent: true, progress: prog, available: true };
    }
    if (p.craftT > 0) {
        const req = p.getScrapCraftRequiredTicks();
        return { label: "削楔", subLabel: "长按", urgent: true, progress: Math.min(1, p.craftT / req), available: true };
    }

    // 博物馆西窗展灯与五处馆藏展区优先于通用 E 提示：靠近西窗灯亮起「转灯」，靠近展品亮起「观展」
    if (p.room.key === "museum"
        && (p.phase === "museum-cabinet" || p.phase === "museum-hall" || p.phase === "museum-lamp")) {
        const localX = p.player.x - p.ox;
        if (localX >= 1058 && localX <= 1340) {
            return { label: "转灯", subLabel: "西窗", urgent: true, progress: 0, available: true };
        }
        const museumSpots: { x: number; reach: number; sub: string }[] = [
            { x: 113, reach: 74, sub: "舆图" },
            { x: 283, reach: 74, sub: "器物" },
            { x: 456, reach: 74, sub: "筑城" },
            { x: 638, reach: 78, sub: "腰牌" },
            { x: 810, reach: 78, sub: "北塔" },
        ];
        let bestSub = "";
        let bestDist = 9999;
        for (let si = 0; si < museumSpots.length; si++) {
            const sp = museumSpots[si];
            const d = Math.abs(localX - sp.x);
            if (d <= sp.reach && d < bestDist) {
                bestDist = d;
                bestSub = sp.sub;
            }
        }
        if (bestSub !== "") {
            return { label: "观展", subLabel: bestSub, urgent: false, progress: 0, available: true };
        }
    }

    if (prompt !== undefined) {
        const kt = prompt.keyTag;
        if (kt.indexOf("E") >= 0) {
            let short = "交互";
            if (prompt.label.indexOf("指南针") >= 0 || prompt.label.indexOf("针套") >= 0 || prompt.label.indexOf("腰牌") >= 0 || prompt.label.indexOf("布袋") >= 0) short = "递物";
            else if (prompt.label.indexOf("安抚") >= 0) short = "安抚";
            else if (prompt.label.indexOf("守门") >= 0) short = "守门";
            else if (prompt.label.indexOf("送小满") >= 0) short = "送别";
            else if (prompt.label.indexOf("工台") >= 0) short = "工台";
            else if (prompt.label.indexOf("窗板") >= 0) short = "窗板";
            else if (prompt.label.indexOf("木帘") >= 0) short = "木帘";
            else if (prompt.label.indexOf("门锁") >= 0) short = "抬锁";
            else if (prompt.label.indexOf("瓶") >= 0) short = "拾瓶";
            else if (prompt.label.indexOf("收枪") >= 0) short = "收枪";
            else if (prompt.label.indexOf("灯") >= 0) short = "转灯";
            else if (prompt.label.indexOf("敲") >= 0) short = "轻敲";
            return {
                label: short,
                subLabel: kt.indexOf("按住") >= 0 ? "长按" : undefined,
                urgent: prompt.urgent,
                progress: prompt.progress ?? 0,
                available: true,
            };
        }
    }

    const nearWell = Math.abs(p.player.x - (p.ox + p.wellX)) <= 44
        && p.player.y < 20 && inReachDepth(p.player.depth, 0);
    if ((p.room.key === "prologue" || p.room.key === "city_night") && p.phase === "prologue-wait" && nearWell
        && (p.wellOpen || (p.archive.artifactOwned && !p.archive.museumSeen))) {
        return {
            label: p.wellOpen ? "取器" : "入馆",
            urgent: true,
            progress: 0,
            available: true,
        };
    }

    // 六处可选剧情发现（同步 narrative.ts 触发坐标，使触屏交互钮高亮可发现）
    const px = p.player.x;
    const ox = p.ox;
    if (p.room.key === "prologue" && p.phase === "prologue-follow" && px <= ox + 175 && Math.abs(p.player.y) < 20) {
        return { label: "查看", subLabel: "风车", urgent: false, progress: 0, available: true };
    }
    if (p.room.key === "s2-drygoods" && px >= ox + 470 && px <= ox + 640 && Math.abs(p.player.y) < 20) {
        let boardOpen = false;
        let bi = 0;
        for (bi = 0; bi < p.boxes.length; bi++) {
            if (p.boxes[bi].id === "s2_board_cover" && !p.boxes[bi].hidden) {
                boardOpen = true;
                break;
            }
        }
        if (boardOpen) {
            return { label: "查看", subLabel: "影戏盘", urgent: false, progress: 0, available: true };
        }
    }
    if (p.room.key === "outside" && px >= ox + 830 && px <= ox + 950 && Math.abs(p.player.y) < 20) {
        return { label: "听铃", subLabel: "贝壳铃", urgent: false, progress: 0, available: true };
    }
    if (p.room.key === "village" && p.passed && px >= ox + 550 && px <= ox + 690) {
        return { label: "回应", subLabel: "暗渠", urgent: false, progress: 0, available: true };
    }
    if (p.room.key === "forest" && p.player.crouch && px >= ox + 300 && px <= ox + 400) {
        return { label: "拨叶", subLabel: "树洞", urgent: false, progress: 0, available: true };
    }
    if (p.room.key === "tower" && p.phase === "tower-wait" && px >= ox + 300 && px <= ox + 385) {
        return { label: "扶灯", subLabel: "门廊", urgent: false, progress: 0, available: true };
    }

    // 随身战备消耗品（钉楔 / 立楔 / 弹包 / 架盾 / 号牌）
    const tactical = p.getTacticalItemAction();
    if (tactical !== undefined) {
        return {
            label: tactical.label,
            subLabel: tactical.count > 1 ? ("×" + tactical.count) : "战备",
            urgent: tactical.kind === "ammo" || tactical.kind === "shield",
            progress: 0,
            available: true,
        };
    }

    if (p.canCraftWedgeFromScrap() && prompt === undefined) {
        return { label: "削楔", subLabel: "长按", urgent: false, progress: 0, available: true };
    }

    return { label: "交互", urgent: false, progress: 0, available: false };
}
