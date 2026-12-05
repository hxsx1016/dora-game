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
		local prog = math.max( -- 36
			0, -- 36
			math.min(1, p.deskHold / 36) -- 36
		) -- 36
		return { -- 37
			label = "交物", -- 37
			subLabel = "长按", -- 37
			urgent = true, -- 37
			progress = prog, -- 37
			available = true -- 37
		} -- 37
	end -- 37
	if p.craftT > 0 then -- 39
		local req = p:getScrapCraftRequiredTicks() -- 40
		return { -- 41
			label = "削楔", -- 41
			subLabel = "长按", -- 41
			urgent = true, -- 41
			progress = math.min(1, p.craftT / req), -- 41
			available = true -- 41
		} -- 41
	end -- 41
	if prompt ~= nil then -- 44
		local kt = prompt.keyTag -- 45
		if (string.find(kt, "E", nil, true) or 0) - 1 >= 0 then -- 46
			local short = "交互" -- 47
			if (string.find(prompt.label, "指南针", nil, true) or 0) - 1 >= 0 or (string.find(prompt.label, "针套", nil, true) or 0) - 1 >= 0 or (string.find(prompt.label, "腰牌", nil, true) or 0) - 1 >= 0 or (string.find(prompt.label, "布袋", nil, true) or 0) - 1 >= 0 then -- 48
				short = "递物" -- 48
			elseif (string.find(prompt.label, "安抚", nil, true) or 0) - 1 >= 0 then -- 49
				short = "安抚" -- 49
			elseif (string.find(prompt.label, "守门", nil, true) or 0) - 1 >= 0 then -- 50
				short = "守门" -- 50
			elseif (string.find(prompt.label, "送小满", nil, true) or 0) - 1 >= 0 then -- 51
				short = "送别" -- 51
			elseif (string.find(prompt.label, "工台", nil, true) or 0) - 1 >= 0 then -- 52
				short = "工台" -- 52
			elseif (string.find(prompt.label, "窗板", nil, true) or 0) - 1 >= 0 then -- 53
				short = "窗板" -- 53
			elseif (string.find(prompt.label, "木帘", nil, true) or 0) - 1 >= 0 then -- 54
				short = "木帘" -- 54
			elseif (string.find(prompt.label, "门锁", nil, true) or 0) - 1 >= 0 then -- 55
				short = "抬锁" -- 55
			elseif (string.find(prompt.label, "瓶", nil, true) or 0) - 1 >= 0 then -- 56
				short = "拾瓶" -- 56
			elseif (string.find(prompt.label, "收枪", nil, true) or 0) - 1 >= 0 then -- 57
				short = "收枪" -- 57
			elseif (string.find(prompt.label, "灯", nil, true) or 0) - 1 >= 0 then -- 58
				short = "转灯" -- 58
			elseif (string.find(prompt.label, "敲", nil, true) or 0) - 1 >= 0 then -- 59
				short = "轻敲" -- 59
			end -- 59
			return { -- 60
				label = short, -- 61
				subLabel = (string.find(kt, "按住", nil, true) or 0) - 1 >= 0 and "长按" or nil, -- 62
				urgent = prompt.urgent, -- 63
				progress = prompt.progress or 0, -- 64
				available = true -- 65
			} -- 65
		end -- 65
	end -- 65
	if p.room.key == "museum" and (p.phase == "museum-hall" or p.phase == "museum-lamp") then -- 71
		local lampX = p.ox + 1250 -- 72
		if math.abs(p.player.x - lampX) <= 76 then -- 73
			return { -- 74
				label = "转灯", -- 74
				subLabel = "西窗", -- 74
				urgent = true, -- 74
				progress = 0, -- 74
				available = true -- 74
			} -- 74
		end -- 74
	end -- 74
	local nearWell = math.abs(p.player.x - (p.ox + p.wellX)) <= 44 and p.player.y < 20 and inReachDepth(p.player.depth, 0) -- 78
	if p.room.key == "prologue" and p.phase == "prologue-wait" and nearWell and (p.wellOpen or p.archive.artifactOwned and not p.archive.museumSeen) then -- 80
		return {label = p.wellOpen and "取器" or "入馆", urgent = true, progress = 0, available = true} -- 82
	end -- 82
	local px = p.player.x -- 91
	local ox = p.ox -- 92
	if p.room.key == "prologue" and p.phase == "prologue-follow" and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 93
		return { -- 94
			label = "查看", -- 94
			subLabel = "风车", -- 94
			urgent = false, -- 94
			progress = 0, -- 94
			available = true -- 94
		} -- 94
	end -- 94
	if p.room.key == "s2-drygoods" and px >= ox + 470 and px <= ox + 640 and math.abs(p.player.y) < 20 then -- 96
		local boardOpen = false -- 97
		local bi = 0 -- 98
		do -- 98
			bi = 0 -- 99
			while bi < #p.boxes do -- 99
				if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 100
					boardOpen = true -- 101
					break -- 102
				end -- 102
				bi = bi + 1 -- 99
			end -- 99
		end -- 99
		if boardOpen then -- 105
			return { -- 106
				label = "查看", -- 106
				subLabel = "影戏盘", -- 106
				urgent = false, -- 106
				progress = 0, -- 106
				available = true -- 106
			} -- 106
		end -- 106
	end -- 106
	if p.room.key == "outside" and px >= ox + 830 and px <= ox + 950 and math.abs(p.player.y) < 20 then -- 109
		return { -- 110
			label = "听铃", -- 110
			subLabel = "贝壳铃", -- 110
			urgent = false, -- 110
			progress = 0, -- 110
			available = true -- 110
		} -- 110
	end -- 110
	if p.room.key == "village" and p.passed and px >= ox + 550 and px <= ox + 690 then -- 112
		return { -- 113
			label = "回应", -- 113
			subLabel = "暗渠", -- 113
			urgent = false, -- 113
			progress = 0, -- 113
			available = true -- 113
		} -- 113
	end -- 113
	if p.room.key == "forest" and p.player.crouch and px >= ox + 300 and px <= ox + 400 then -- 115
		return { -- 116
			label = "拨叶", -- 116
			subLabel = "树洞", -- 116
			urgent = false, -- 116
			progress = 0, -- 116
			available = true -- 116
		} -- 116
	end -- 116
	if p.room.key == "tower" and p.phase == "tower-wait" and px >= ox + 300 and px <= ox + 385 then -- 118
		return { -- 119
			label = "扶灯", -- 119
			subLabel = "门廊", -- 119
			urgent = false, -- 119
			progress = 0, -- 119
			available = true -- 119
		} -- 119
	end -- 119
	local tactical = p:getTacticalItemAction() -- 123
	if tactical ~= nil then -- 124
		return { -- 125
			label = tactical.label, -- 126
			subLabel = tactical.count > 1 and "×" .. tostring(tactical.count) or "战备", -- 127
			urgent = tactical.kind == "ammo" or tactical.kind == "shield", -- 128
			progress = 0, -- 129
			available = true -- 130
		} -- 130
	end -- 130
	if p:canCraftWedgeFromScrap() and prompt == nil then -- 134
		return { -- 135
			label = "削楔", -- 135
			subLabel = "长按", -- 135
			urgent = false, -- 135
			progress = 0, -- 135
			available = true -- 135
		} -- 135
	end -- 135
	return {label = "交互", urgent = false, progress = 0, available = false} -- 138
end -- 12
return ____exports -- 12
