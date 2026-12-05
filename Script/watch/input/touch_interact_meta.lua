-- [ts]: touch_interact_meta.ts
local ____exports = {} -- 1
local ____depth = require("Script.watch.depth") -- 7
local inReachDepth = ____depth.inReachDepth -- 7
function ____exports.deriveInteractActionMeta(p, prompt, cartNearby, cartLatched) -- 12
	if cartNearby then -- 18
		if cartLatched or p.gripping then -- 19
			return { -- 20
				label = "松手", -- 20
				subLabel = "推车中", -- 20
				urgent = false, -- 20
				progress = 0, -- 20
				available = true -- 20
			} -- 20
		end -- 20
		return { -- 22
			label = p.room.key == "outside" and "拉车" or "推车", -- 23
			subLabel = "点按锁定", -- 24
			urgent = true, -- 25
			progress = 0, -- 26
			available = true -- 27
		} -- 27
	end -- 27
	if p.phase == "gate-wait" then -- 31
		local prog = math.max( -- 32
			0, -- 32
			math.min( -- 32
				1, -- 32
				p.handTicks / math.max(1, p.handNeedTicks) -- 32
			) -- 32
		) -- 32
		return { -- 33
			label = "牵手", -- 33
			subLabel = "长按", -- 33
			urgent = true, -- 33
			progress = prog, -- 33
			available = true -- 33
		} -- 33
	end -- 33
	if p.phase == "tower-desk" then -- 35
		if not p:isNearTowerDesk() then -- 36
			return {label = "走近桌前", urgent = false, progress = 0, available = false} -- 37
		end -- 37
		local prog = math.max( -- 39
			0, -- 39
			math.min(1, p.deskHold / 36) -- 39
		) -- 39
		return { -- 40
			label = "交物", -- 40
			subLabel = "长按", -- 40
			urgent = true, -- 40
			progress = prog, -- 40
			available = true -- 40
		} -- 40
	end -- 40
	if p.craftT > 0 then -- 42
		local req = p:getScrapCraftRequiredTicks() -- 43
		return { -- 44
			label = "削楔", -- 44
			subLabel = "长按", -- 44
			urgent = true, -- 44
			progress = math.min(1, p.craftT / req), -- 44
			available = true -- 44
		} -- 44
	end -- 44
	if prompt ~= nil then -- 47
		local kt = prompt.keyTag -- 48
		if (string.find(kt, "E", nil, true) or 0) - 1 >= 0 then -- 49
			local short = "交互" -- 50
			if (string.find(prompt.label, "指南针", nil, true) or 0) - 1 >= 0 or (string.find(prompt.label, "针套", nil, true) or 0) - 1 >= 0 or (string.find(prompt.label, "腰牌", nil, true) or 0) - 1 >= 0 or (string.find(prompt.label, "布袋", nil, true) or 0) - 1 >= 0 then -- 51
				short = "递物" -- 51
			elseif (string.find(prompt.label, "安抚", nil, true) or 0) - 1 >= 0 then -- 52
				short = "安抚" -- 52
			elseif (string.find(prompt.label, "守门", nil, true) or 0) - 1 >= 0 then -- 53
				short = "守门" -- 53
			elseif (string.find(prompt.label, "送小满", nil, true) or 0) - 1 >= 0 then -- 54
				short = "送别" -- 54
			elseif (string.find(prompt.label, "工台", nil, true) or 0) - 1 >= 0 then -- 55
				short = "工台" -- 55
			elseif (string.find(prompt.label, "窗板", nil, true) or 0) - 1 >= 0 then -- 56
				short = "窗板" -- 56
			elseif (string.find(prompt.label, "木帘", nil, true) or 0) - 1 >= 0 then -- 57
				short = "木帘" -- 57
			elseif (string.find(prompt.label, "门锁", nil, true) or 0) - 1 >= 0 then -- 58
				short = "抬锁" -- 58
			elseif (string.find(prompt.label, "瓶", nil, true) or 0) - 1 >= 0 then -- 59
				short = "拾瓶" -- 59
			elseif (string.find(prompt.label, "收枪", nil, true) or 0) - 1 >= 0 then -- 60
				short = "收枪" -- 60
			elseif (string.find(prompt.label, "灯", nil, true) or 0) - 1 >= 0 then -- 61
				short = "转灯" -- 61
			elseif (string.find(prompt.label, "敲", nil, true) or 0) - 1 >= 0 then -- 62
				short = "轻敲" -- 62
			end -- 62
			return { -- 63
				label = short, -- 64
				subLabel = (string.find(kt, "按住", nil, true) or 0) - 1 >= 0 and "长按" or nil, -- 65
				urgent = prompt.urgent, -- 66
				progress = prompt.progress or 0, -- 67
				available = true -- 68
			} -- 68
		end -- 68
	end -- 68
	if p.room.key == "museum" and (p.phase == "museum-hall" or p.phase == "museum-lamp") then -- 74
		local lampX = p.ox + 1250 -- 75
		if math.abs(p.player.x - lampX) <= 76 then -- 76
			return { -- 77
				label = "转灯", -- 77
				subLabel = "西窗", -- 77
				urgent = true, -- 77
				progress = 0, -- 77
				available = true -- 77
			} -- 77
		end -- 77
	end -- 77
	local nearWell = math.abs(p.player.x - (p.ox + p.wellX)) <= 44 and p.player.y < 20 and inReachDepth(p.player.depth, 0) -- 81
	if p.room.key == "prologue" and p.phase == "prologue-wait" and nearWell and (p.wellOpen or p.archive.artifactOwned and not p.archive.museumSeen) then -- 83
		return {label = p.wellOpen and "取器" or "入馆", urgent = true, progress = 0, available = true} -- 85
	end -- 85
	local px = p.player.x -- 94
	local ox = p.ox -- 95
	if p.room.key == "prologue" and p.phase == "prologue-follow" and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 96
		return { -- 97
			label = "查看", -- 97
			subLabel = "风车", -- 97
			urgent = false, -- 97
			progress = 0, -- 97
			available = true -- 97
		} -- 97
	end -- 97
	if p.room.key == "s2-drygoods" and px >= ox + 470 and px <= ox + 640 and math.abs(p.player.y) < 20 then -- 99
		local boardOpen = false -- 100
		local bi = 0 -- 101
		do -- 101
			bi = 0 -- 102
			while bi < #p.boxes do -- 102
				if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 103
					boardOpen = true -- 104
					break -- 105
				end -- 105
				bi = bi + 1 -- 102
			end -- 102
		end -- 102
		if boardOpen then -- 108
			return { -- 109
				label = "查看", -- 109
				subLabel = "影戏盘", -- 109
				urgent = false, -- 109
				progress = 0, -- 109
				available = true -- 109
			} -- 109
		end -- 109
	end -- 109
	if p.room.key == "outside" and px >= ox + 830 and px <= ox + 950 and math.abs(p.player.y) < 20 then -- 112
		return { -- 113
			label = "听铃", -- 113
			subLabel = "贝壳铃", -- 113
			urgent = false, -- 113
			progress = 0, -- 113
			available = true -- 113
		} -- 113
	end -- 113
	if p.room.key == "village" and p.passed and px >= ox + 550 and px <= ox + 690 then -- 115
		return { -- 116
			label = "回应", -- 116
			subLabel = "暗渠", -- 116
			urgent = false, -- 116
			progress = 0, -- 116
			available = true -- 116
		} -- 116
	end -- 116
	if p.room.key == "forest" and p.player.crouch and px >= ox + 300 and px <= ox + 400 then -- 118
		return { -- 119
			label = "拨叶", -- 119
			subLabel = "树洞", -- 119
			urgent = false, -- 119
			progress = 0, -- 119
			available = true -- 119
		} -- 119
	end -- 119
	if p.room.key == "tower" and p.phase == "tower-wait" and px >= ox + 300 and px <= ox + 385 then -- 121
		return { -- 122
			label = "扶灯", -- 122
			subLabel = "门廊", -- 122
			urgent = false, -- 122
			progress = 0, -- 122
			available = true -- 122
		} -- 122
	end -- 122
	local tactical = p:getTacticalItemAction() -- 126
	if tactical ~= nil then -- 127
		return { -- 128
			label = tactical.label, -- 129
			subLabel = tactical.count > 1 and "×" .. tostring(tactical.count) or "战备", -- 130
			urgent = tactical.kind == "ammo" or tactical.kind == "shield", -- 131
			progress = 0, -- 132
			available = true -- 133
		} -- 133
	end -- 133
	if p:canCraftWedgeFromScrap() and prompt == nil then -- 137
		return { -- 138
			label = "削楔", -- 138
			subLabel = "长按", -- 138
			urgent = false, -- 138
			progress = 0, -- 138
			available = true -- 138
		} -- 138
	end -- 138
	return {label = "交互", urgent = false, progress = 0, available = false} -- 141
end -- 12
return ____exports -- 12
