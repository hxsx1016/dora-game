-- [ts]: touch_interact_meta.ts
local ____exports = {} -- 1
local ____depth = require("Script.watch.depth") -- 7
local inReachDepth = ____depth.inReachDepth -- 7
function ____exports.deriveInteractActionMeta(p, prompt, cartNearby, cartLatched) -- 12
	if cartNearby then -- 12
		if cartLatched or p.gripping then -- 12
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
	if p.phase == "gate-wait" then -- 27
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
	if p.phase == "tower-desk" then -- 33
		if not p:isNearTowerDesk() then -- 33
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
	if p.craftT > 0 then -- 40
		local req = p:getScrapCraftRequiredTicks() -- 43
		return { -- 44
			label = "削楔", -- 44
			subLabel = "长按", -- 44
			urgent = true, -- 44
			progress = math.min(1, p.craftT / req), -- 44
			available = true -- 44
		} -- 44
	end -- 44
	if p.room.key == "museum" and (p.phase == "museum-cabinet" or p.phase == "museum-hall" or p.phase == "museum-lamp") then -- 44
		local localX = p.player.x - p.ox -- 50
		if localX >= 1058 and localX <= 1340 then -- 50
			return { -- 52
				label = "转灯", -- 52
				subLabel = "西窗", -- 52
				urgent = true, -- 52
				progress = 0, -- 52
				available = true -- 52
			} -- 52
		end -- 52
		local museumSpots = { -- 54
			{x = 113, reach = 74, sub = "舆图"}, -- 55
			{x = 283, reach = 74, sub = "器物"}, -- 56
			{x = 456, reach = 74, sub = "筑城"}, -- 57
			{x = 638, reach = 78, sub = "腰牌"}, -- 58
			{x = 810, reach = 78, sub = "北塔"} -- 59
		} -- 59
		local bestSub = "" -- 61
		local bestDist = 9999 -- 62
		do -- 62
			local si = 0 -- 63
			while si < #museumSpots do -- 63
				local sp = museumSpots[si + 1] -- 64
				local d = math.abs(localX - sp.x) -- 65
				if d <= sp.reach and d < bestDist then -- 65
					bestDist = d -- 67
					bestSub = sp.sub -- 68
				end -- 68
				si = si + 1 -- 63
			end -- 63
		end -- 63
		if bestSub ~= "" then -- 63
			return { -- 72
				label = "观展", -- 72
				subLabel = bestSub, -- 72
				urgent = false, -- 72
				progress = 0, -- 72
				available = true -- 72
			} -- 72
		end -- 72
	end -- 72
	if prompt ~= nil then -- 72
		local kt = prompt.keyTag -- 77
		if (string.find(kt, "E", nil, true) or 0) - 1 >= 0 then -- 77
			local short = "交互" -- 79
			if (string.find(prompt.label, "指南针", nil, true) or 0) - 1 >= 0 or (string.find(prompt.label, "针套", nil, true) or 0) - 1 >= 0 or (string.find(prompt.label, "腰牌", nil, true) or 0) - 1 >= 0 or (string.find(prompt.label, "布袋", nil, true) or 0) - 1 >= 0 then -- 79
				short = "递物" -- 80
			elseif (string.find(prompt.label, "安抚", nil, true) or 0) - 1 >= 0 then -- 80
				short = "安抚" -- 81
			elseif (string.find(prompt.label, "守门", nil, true) or 0) - 1 >= 0 then -- 81
				short = "守门" -- 82
			elseif (string.find(prompt.label, "送小满", nil, true) or 0) - 1 >= 0 then -- 82
				short = "送别" -- 83
			elseif (string.find(prompt.label, "工台", nil, true) or 0) - 1 >= 0 then -- 83
				short = "工台" -- 84
			elseif (string.find(prompt.label, "窗板", nil, true) or 0) - 1 >= 0 then -- 84
				short = "窗板" -- 85
			elseif (string.find(prompt.label, "木帘", nil, true) or 0) - 1 >= 0 then -- 85
				short = "木帘" -- 86
			elseif (string.find(prompt.label, "门锁", nil, true) or 0) - 1 >= 0 then -- 86
				short = "抬锁" -- 87
			elseif (string.find(prompt.label, "瓶", nil, true) or 0) - 1 >= 0 then -- 87
				short = "拾瓶" -- 88
			elseif (string.find(prompt.label, "收枪", nil, true) or 0) - 1 >= 0 then -- 88
				short = "收枪" -- 89
			elseif (string.find(prompt.label, "灯", nil, true) or 0) - 1 >= 0 then -- 89
				short = "转灯" -- 90
			elseif (string.find(prompt.label, "敲", nil, true) or 0) - 1 >= 0 then -- 90
				short = "轻敲" -- 91
			end -- 91
			return { -- 92
				label = short, -- 93
				subLabel = (string.find(kt, "按住", nil, true) or 0) - 1 >= 0 and "长按" or nil, -- 94
				urgent = prompt.urgent, -- 95
				progress = prompt.progress or 0, -- 96
				available = true -- 97
			} -- 97
		end -- 97
	end -- 97
	local nearWell = math.abs(p.player.x - (p.ox + p.wellX)) <= 44 and p.player.y < 20 and inReachDepth(p.player.depth, 0) -- 102
	if (p.room.key == "prologue" or p.room.key == "city_night") and p.phase == "prologue-wait" and nearWell and (p.wellOpen or p.archive.artifactOwned and not p.archive.museumSeen) then -- 102
		return {label = p.wellOpen and "取器" or "入馆", urgent = true, progress = 0, available = true} -- 106
	end -- 106
	local px = p.player.x -- 115
	local ox = p.ox -- 116
	if p.room.key == "prologue" and p.phase == "prologue-follow" and px <= ox + 175 and math.abs(p.player.y) < 20 then -- 116
		return { -- 118
			label = "查看", -- 118
			subLabel = "风车", -- 118
			urgent = false, -- 118
			progress = 0, -- 118
			available = true -- 118
		} -- 118
	end -- 118
	if p.room.key == "s2-drygoods" and px >= ox + 470 and px <= ox + 640 and math.abs(p.player.y) < 20 then -- 118
		local boardOpen = false -- 121
		local bi = 0 -- 122
		do -- 122
			bi = 0 -- 123
			while bi < #p.boxes do -- 123
				if p.boxes[bi + 1].id == "s2_board_cover" and not p.boxes[bi + 1].hidden then -- 123
					boardOpen = true -- 125
					break -- 126
				end -- 126
				bi = bi + 1 -- 123
			end -- 123
		end -- 123
		if boardOpen then -- 123
			return { -- 130
				label = "查看", -- 130
				subLabel = "影戏盘", -- 130
				urgent = false, -- 130
				progress = 0, -- 130
				available = true -- 130
			} -- 130
		end -- 130
	end -- 130
	if p.room.key == "outside" and px >= ox + 830 and px <= ox + 950 and math.abs(p.player.y) < 20 then -- 130
		return { -- 134
			label = "听铃", -- 134
			subLabel = "贝壳铃", -- 134
			urgent = false, -- 134
			progress = 0, -- 134
			available = true -- 134
		} -- 134
	end -- 134
	if p.room.key == "village" and p.passed and px >= ox + 550 and px <= ox + 690 then -- 134
		return { -- 137
			label = "回应", -- 137
			subLabel = "暗渠", -- 137
			urgent = false, -- 137
			progress = 0, -- 137
			available = true -- 137
		} -- 137
	end -- 137
	if p.room.key == "forest" and p.player.crouch and px >= ox + 300 and px <= ox + 400 then -- 137
		return { -- 140
			label = "拨叶", -- 140
			subLabel = "树洞", -- 140
			urgent = false, -- 140
			progress = 0, -- 140
			available = true -- 140
		} -- 140
	end -- 140
	if p.room.key == "tower" and p.phase == "tower-wait" and px >= ox + 300 and px <= ox + 385 then -- 140
		return { -- 143
			label = "扶灯", -- 143
			subLabel = "门廊", -- 143
			urgent = false, -- 143
			progress = 0, -- 143
			available = true -- 143
		} -- 143
	end -- 143
	local tactical = p:getTacticalItemAction() -- 147
	if tactical ~= nil then -- 147
		return { -- 149
			label = tactical.label, -- 150
			subLabel = tactical.count > 1 and "×" .. tostring(tactical.count) or "战备", -- 151
			urgent = tactical.kind == "ammo" or tactical.kind == "shield", -- 152
			progress = 0, -- 153
			available = true -- 154
		} -- 154
	end -- 154
	if p:canCraftWedgeFromScrap() and prompt == nil then -- 154
		return { -- 159
			label = "削楔", -- 159
			subLabel = "长按", -- 159
			urgent = false, -- 159
			progress = 0, -- 159
			available = true -- 159
		} -- 159
	end -- 159
	return {label = "交互", urgent = false, progress = 0, available = false} -- 162
end -- 12
return ____exports -- 12