-- 回归脚本用局部 <close> 持有此对象。脚本返回或断言中断时都恢复玩家的可写目录。
local Dora = require("Dora")
local Content = Dora.Content

return function(name)
    local original = Content.writablePath
    local base = Dora.Path(original, "_qa_" .. name)
    local path, suffix = base, 0
    while Content:exist(path) do
        suffix = suffix + 1
        path = base .. "_" .. suffix
    end
    assert(Content:mkdir(path), "无法建立测试目录 " .. path)
    Content.writablePath = path
    return setmetatable({}, {__close = function()
        Content.writablePath = original
        Content:remove(path)
    end})
end
