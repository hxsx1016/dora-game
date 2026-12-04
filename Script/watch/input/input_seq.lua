-- [ts]: input_seq.ts
local ____exports = {} -- 1
--- 《向西守望》跨输入源单调事件序号器。
-- 
-- 供 KbmPoller、TouchRouter、GamepadRouter 在各自异步事件回调与帧采样中共享同一逻辑时钟，
-- 使三模仲裁机可精确判定「最后一次合法触发的输入模式」（Last-Active-Wins，Minecraft 基岩版手感）。
local seqCounter = 0 -- 8
--- 分配下一个严格递增的事件序号（非零正整数）。
function ____exports.nextInputEventSeq() -- 11
	seqCounter = seqCounter + 1 -- 12
	return seqCounter -- 13
end -- 11
--- 查询当前最新序号（只读，供诊断/单测使用）。
function ____exports.currentInputEventSeq() -- 17
	return seqCounter -- 18
end -- 17
--- 仅用于无头回归单测重置序号基线。
function ____exports.resetInputEventSeq() -- 22
	seqCounter = 0 -- 23
end -- 22
return ____exports -- 22
