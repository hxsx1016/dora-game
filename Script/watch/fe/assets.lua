-- [ts]: assets.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__Delete = ____lualib.__TS__Delete -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__SparseArrayNew = ____lualib.__TS__SparseArrayNew -- 1
local __TS__SparseArrayPush = ____lualib.__TS__SparseArrayPush -- 1
local __TS__SparseArraySpread = ____lualib.__TS__SparseArraySpread -- 1
local __TS__StringSlice = ____lualib.__TS__StringSlice -- 1
local ____exports = {} -- 1
local ____Dora = require("Dora") -- 6
local Color = ____Dora.Color -- 6
local Content = ____Dora.Content -- 6
local Node = ____Dora.Node -- 6
local Size = ____Dora.Size -- 6
local Sprite = ____Dora.Sprite -- 6
local Vec2 = ____Dora.Vec2 -- 6
local function inkClip(name, preserveAspect) -- 44
	if preserveAspect == nil then -- 44
		preserveAspect = false -- 44
	end -- 44
	return {paths = {"assets/art/ui_ink.clip|" .. name}, anchorY = 0.5, preserveAspect = preserveAspect, smooth = true} -- 45
end -- 44
____exports.ASSET_SLOTS = { -- 48
	ink_ribbon_sweep = inkClip("ink_ribbon_sweep"), -- 49
	ink_mist_curve = inkClip("ink_mist_curve"), -- 50
	ink_veil_strip = inkClip("ink_veil_strip"), -- 51
	ink_hairline = inkClip("ink_hairline"), -- 52
	ink_bamboo_slip = inkClip("ink_bamboo_slip"), -- 53
	ink_bamboo_slot = inkClip("ink_bamboo_slot"), -- 54
	ink_frame_mask = inkClip("ink_frame_mask"), -- 55
	ink_vstream = inkClip("ink_vstream"), -- 56
	ink_knot_ornament = inkClip("ink_knot_ornament"), -- 57
	ink_corner_fine = inkClip("ink_corner_fine"), -- 58
	ink_seal_slender = inkClip("ink_seal_slender"), -- 59
	ink_blossom_dot = inkClip("ink_blossom_dot"), -- 60
	ink_enso_fine = inkClip("ink_enso_fine"), -- 61
	ink_petal_mist = inkClip("ink_petal_mist"), -- 62
	ink_song_paper = inkClip("ink_song_paper"), -- 63
	brand_game_logo_h = {paths = {"assets/art/brand/game_logo_h.png"}, anchorY = 0.5, preserveAspect = true, smooth = true}, -- 64
	brand_game_logo_v = {paths = {"assets/art/brand/game_logo_v.png"}, anchorY = 0.5, preserveAspect = true, smooth = true}, -- 65
	brand_team_logo = {paths = {"assets/art/brand/team_logo_dark.png"}, anchorY = 0.5, preserveAspect = true, smooth = true}, -- 66
	brand_team_badge = {paths = {"assets/art/brand/team_badge.png"}, anchorY = 0.5, preserveAspect = true, smooth = true} -- 67
} -- 67
local WHITE = Color(255, 255, 255, 255) -- 70
local FALLBACK_DYNAMIC_SLOTS = {} -- 71
local function sharedDynamicSlots() -- 73
	local g = _G -- 74
	local ____temp_0 -- 75
	if g.package ~= nil then -- 75
		____temp_0 = g.package.loaded -- 75
	else -- 75
		____temp_0 = nil -- 75
	end -- 75
	local loaded = ____temp_0 -- 75
	if loaded ~= nil then -- 75
		local existing = loaded["watch.fe.dynamic_slots"] -- 77
		if existing ~= nil and type(existing) == "table" then -- 77
			return existing -- 79
		end -- 79
		local created = {} -- 81
		loaded["watch.fe.dynamic_slots"] = created -- 82
		return created -- 83
	end -- 83
	return FALLBACK_DYNAMIC_SLOTS -- 85
end -- 73
function ____exports.registerDynamicSlot(key, cfg) -- 88
	sharedDynamicSlots()[key] = cfg -- 89
end -- 88
function ____exports.unregisterDynamicSlot(key) -- 92
	__TS__Delete( -- 93
		sharedDynamicSlots(), -- 93
		key -- 93
	) -- 93
end -- 92
____exports.AssetSlotHost = __TS__Class() -- 96
local AssetSlotHost = ____exports.AssetSlotHost -- 96
AssetSlotHost.name = "AssetSlotHost" -- 96
function AssetSlotHost.prototype.____constructor(self, parent, order, placeInScene) -- 105
	self.placeInScene = placeInScene -- 105
	self.sprites = {} -- 98
	self.unavailable = {} -- 99
	self.lastPlacement = {} -- 100
	self.visibleLastFrame = {} -- 101
	self.visibleThisFrame = {} -- 102
	self.localSlots = {} -- 103
	self.container = Node() -- 110
	self.container.order = order -- 111
	self.container:addTo(parent) -- 112
end -- 105
function AssetSlotHost.prototype.registerDynamicSlot(self, key, cfg) -- 115
	self.localSlots[key] = cfg -- 116
end -- 115
function AssetSlotHost.prototype.currentSprite(self, instanceKey, path) -- 119
	return self.visibleThisFrame[(instanceKey .. ":") .. path] -- 120
end -- 119
function AssetSlotHost.prototype.hideLastPlacement(self, instanceKey) -- 123
	local sprite = self.lastPlacement[instanceKey] -- 124
	if sprite ~= nil then -- 124
		sprite.visible = false -- 126
	end -- 126
end -- 123
function AssetSlotHost.prototype.beginFrame(self) -- 130
	self.visibleThisFrame = {} -- 131
end -- 130
function AssetSlotHost.prototype.tryPlace(self, slotKey, instanceKey, x, y, targetW, targetH, options) -- 134
	if options == nil then -- 134
		options = {} -- 138
	end -- 138
	local staticSlots = ____exports.ASSET_SLOTS -- 140
	local cfg = staticSlots[slotKey] or self.localSlots[slotKey] or sharedDynamicSlots()[slotKey] -- 141
	if cfg == nil or #cfg.paths == 0 or targetW <= 0 or targetH <= 0 then -- 141
		return false -- 143
	end -- 143
	local frame = math.abs(math.floor(options.frame or 0)) % #cfg.paths -- 145
	local path = cfg.paths[frame + 1] -- 146
	local anchorX = type(cfg.anchorX) == "number" and cfg.anchorX or (cfg.anchorX ~= nil and (cfg.anchorX[frame + 1] or 0.5) or 0.5) -- 147
	return self:placeResolvedPath( -- 150
		path, -- 151
		anchorX, -- 151
		cfg.anchorY, -- 151
		cfg.preserveAspect, -- 151
		cfg.smooth == true, -- 151
		instanceKey, -- 152
		x, -- 152
		y, -- 152
		targetW, -- 152
		targetH, -- 152
		options, -- 152
		nil, -- 152
		options.refHeight or cfg.refHeight -- 152
	) -- 152
end -- 134
function AssetSlotHost.prototype.tryPlacePath(self, path, instanceKey, x, y, targetW, targetH, options) -- 156
	if options == nil then -- 156
		options = {} -- 160
	end -- 160
	if path == "" or targetW <= 0 or targetH <= 0 then -- 160
		return false -- 163
	end -- 163
	local ____self_placeResolvedPath_3 = self.placeResolvedPath -- 165
	local ____array_2 = __TS__SparseArrayNew(path, options.anchorX or 0.5, options.anchorY or 0.5) -- 165
	local ____options_preserveAspect_1 = options.preserveAspect -- 169
	if ____options_preserveAspect_1 == nil then -- 169
		____options_preserveAspect_1 = false -- 169
	end -- 169
	__TS__SparseArrayPush( -- 169
		____array_2, -- 169
		____options_preserveAspect_1, -- 169
		options.smooth == true, -- 170
		instanceKey, -- 171
		x, -- 172
		y, -- 173
		targetW, -- 174
		targetH, -- 175
		options, -- 176
		nil, -- 177
		options.refHeight -- 178
	) -- 178
	return ____self_placeResolvedPath_3( -- 165
		self, -- 165
		__TS__SparseArraySpread(____array_2) -- 165
	) -- 165
end -- 156
function AssetSlotHost.prototype.placeResolvedPath(self, path, anchorX, anchorY, preserveAspect, smooth, instanceKey, x, y, targetW, targetH, options, textureRect, refHeight) -- 182
	local key = (instanceKey .. ":") .. path -- 194
	local sprite = self.sprites[key] -- 195
	if sprite == nil then -- 195
		if self.unavailable[path] then -- 195
			return false -- 198
		end -- 198
		local divider = (string.find(path, "|", nil, true) or 0) - 1 -- 200
		local file = divider < 0 and path or __TS__StringSlice(path, 0, divider) -- 201
		local ____Content_exist_result_4 -- 202
		if Content:exist(file) then -- 202
			____Content_exist_result_4 = Sprite(path) -- 202
		else -- 202
			____Content_exist_result_4 = nil -- 202
		end -- 202
		local loaded = ____Content_exist_result_4 -- 202
		if loaded == nil then -- 202
			self.unavailable[path] = true -- 204
			return false -- 205
		end -- 205
		if textureRect ~= nil then -- 205
			loaded.size = Size(textureRect.width, textureRect.height) -- 208
		end -- 208
		loaded.filter = smooth and "Anisotropic" or "Point" -- 210
		loaded:addTo(self.container) -- 211
		self.sprites[key] = loaded -- 212
		sprite = loaded -- 213
	end -- 213
	if textureRect ~= nil then -- 213
		sprite.textureRect = textureRect -- 217
	end -- 217
	local denomH = refHeight or (textureRect and textureRect.height or sprite.height) -- 219
	local baseScaleY = targetH / math.max(1, denomH) -- 220
	local baseScaleX = preserveAspect and baseScaleY or targetW / math.max(1, sprite.width) -- 221
	local scaleX = baseScaleX * (options.scaleXMul or 1) -- 222
	local scaleY = baseScaleY * (options.scaleYMul or 1) -- 223
	sprite.anchor = Vec2(anchorX, anchorY) -- 224
	sprite.position = textureRect == nil and Vec2( -- 225
		math.floor(x + 0.5), -- 225
		math.floor(y + 0.5) -- 225
	) or Vec2(x, y) -- 225
	sprite.scaleX = (options.facing or 1) < 0 and -scaleX or scaleX -- 226
	sprite.scaleY = options.flipY and -scaleY or scaleY -- 227
	sprite.angle = options.angle or 0 -- 228
	sprite.order = options.layer or 0 -- 229
	local col = options.color or WHITE -- 230
	sprite.color = col -- 231
	local baseA = col.a / 255 -- 232
	local op = options.opacity or 1 -- 233
	sprite.opacity = math.max( -- 234
		0, -- 234
		math.min(1, baseA * op) -- 234
	) -- 234
	sprite.visible = true -- 235
	self.visibleThisFrame[key] = sprite -- 236
	self.lastPlacement[instanceKey] = sprite -- 237
	if self.placeInScene ~= nil then -- 237
		self.placeInScene( -- 239
			sprite, -- 239
			key, -- 239
			instanceKey, -- 239
			x, -- 239
			y -- 239
		) -- 239
	end -- 239
	return true -- 241
end -- 182
function AssetSlotHost.prototype.endFrame(self) -- 244
	for key in pairs(self.visibleLastFrame) do -- 245
		if self.visibleThisFrame[key] == nil then -- 245
			self.visibleLastFrame[key].visible = false -- 247
		end -- 247
	end -- 247
	self.visibleLastFrame = self.visibleThisFrame -- 250
end -- 244
return ____exports -- 244