/**
 * 《向西守望》跨输入源单调事件序号器。
 *
 * 供 KbmPoller、TouchRouter、GamepadRouter 在各自异步事件回调与帧采样中共享同一逻辑时钟，
 * 使三模仲裁机可精确判定「最后一次合法触发的输入模式」（Last-Active-Wins，Minecraft 基岩版手感）。
 */

let seqCounter = 0;

/** 分配下一个严格递增的事件序号（非零正整数）。 */
export function nextInputEventSeq(): number {
    seqCounter += 1;
    return seqCounter;
}

/** 查询当前最新序号（只读，供诊断/单测使用）。 */
export function currentInputEventSeq(): number {
    return seqCounter;
}

/** 仅用于无头回归单测重置序号基线。 */
export function resetInputEventSeq(): void {
    seqCounter = 0;
}
