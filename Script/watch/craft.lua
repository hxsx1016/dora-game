-- [ts]: craft.ts
local ____exports = {} -- 1
____exports.ARTIFACT_WEAPON_ID = "time_shuttler" -- 11
--- 兼容所有「时间穿梭器」彩蛋武器标识（原位于 afterimage_artifact.ts，现统一收口至核心玩法层）。
____exports.ARTIFACT_WEAPON_IDS = { -- 14
	"time_shuttler", -- 15
	"time_shuttle", -- 16
	"shuttler", -- 17
	"time_artifact", -- 18
	"artifact", -- 19
	"时间穿梭器" -- 20
} -- 20
function ____exports.isArtifactWeaponId(weaponId) -- 23
	local i = 0 -- 24
	do -- 24
		i = 0 -- 25
		while i < #____exports.ARTIFACT_WEAPON_IDS do -- 25
			if ____exports.ARTIFACT_WEAPON_IDS[i + 1] == weaponId then -- 25
				return true -- 27
			end -- 27
			i = i + 1 -- 25
		end -- 25
	end -- 25
	return false -- 30
end -- 23
--- 本轮唯一的两张配方：木纹筹两枚 / 木纹筹一枚 + 铃纹筹一枚。
____exports.CRAFT_RECIPES = {{ -- 47
	id = "guide_lantern_gun", -- 49
	name = "引路灯铳", -- 50
	desc = "两枚木纹筹改制；灯纹照亮更远，命中后余明不散，能照穿一道薄掩体", -- 51
	enhancedEffect = "light", -- 52
	cost = {wood = 2} -- 53
}, { -- 53
	id = "echo_gun", -- 56
	name = "回声铳", -- 57
	desc = "一枚木纹筹与一枚铃纹筹改制；铃纹回声一次惊起两处声源", -- 58
	enhancedEffect = "echo", -- 59
	cost = {wood = 1, bell = 1} -- 60
}} -- 60
function ____exports.findRecipe(id) -- 64
	local i = 0 -- 65
	do -- 65
		i = 0 -- 66
		while i < #____exports.CRAFT_RECIPES do -- 66
			if ____exports.CRAFT_RECIPES[i + 1].id == id then -- 66
				return ____exports.CRAFT_RECIPES[i + 1] -- 68
			end -- 68
			i = i + 1 -- 66
		end -- 66
	end -- 66
	return nil -- 71
end -- 64
--- 配方还差哪些材料；空数组表示可以做。
function ____exports.missingMaterials(inv, recipe) -- 75
	local missing = {} -- 76
	if recipe.cost.wood ~= nil and inv.wood < recipe.cost.wood then -- 76
		missing[#missing + 1] = "木纹筹 " .. tostring(recipe.cost.wood - inv.wood) -- 78
	end -- 78
	if recipe.cost.bell ~= nil and inv.bell < recipe.cost.bell then -- 78
		missing[#missing + 1] = "铃纹筹 " .. tostring(recipe.cost.bell - inv.bell) -- 81
	end -- 81
	return missing -- 83
end -- 75
--- 扣一份配方材料；材料不足时不扣任何东西。
function ____exports.payMaterials(inv, recipe) -- 87
	if #____exports.missingMaterials(inv, recipe) > 0 then -- 87
		return false -- 89
	end -- 89
	if recipe.cost.wood ~= nil then -- 89
		inv.wood = inv.wood - recipe.cost.wood -- 92
	end -- 92
	if recipe.cost.bell ~= nil then -- 92
		inv.bell = inv.bell - recipe.cost.bell -- 95
	end -- 95
	return true -- 97
end -- 87
function ____exports.weaponEffectOf(weapon) -- 100
	if weapon == "guide_lantern_gun" or ____exports.isArtifactWeaponId(weapon) then -- 100
		return "light" -- 102
	end -- 102
	if weapon == "echo_gun" then -- 102
		return "echo" -- 105
	end -- 105
	return "" -- 107
end -- 100
function ____exports.weaponNameOf(weapon) -- 110
	if ____exports.isArtifactWeaponId(weapon) then -- 110
		return "时间穿梭器" -- 112
	end -- 112
	local recipe = ____exports.findRecipe(weapon) -- 114
	return recipe == nil and "标准铳" or recipe.name -- 115
end -- 110
--- 材料与武器的一句话读数，给 HUD / 回放日志用。
function ____exports.craftSnapshotText(inv, weapon, crafted) -- 119
	return ((((("木 " .. tostring(inv.wood)) .. " · 铃 ") .. tostring(inv.bell)) .. " · 装备 ") .. ____exports.weaponNameOf(weapon)) .. (crafted == "" and " · 未改制" or " · 已改制 " .. ____exports.weaponNameOf(crafted)) -- 120
end -- 119
return ____exports -- 119