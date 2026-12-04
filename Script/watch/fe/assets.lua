-- [ts]: assets.ts
local ____lualib = require("lualib_bundle") -- 1
local __TS__ArrayMap = ____lualib.__TS__ArrayMap -- 1
local __TS__ObjectAssign = ____lualib.__TS__ObjectAssign -- 1
local __TS__Delete = ____lualib.__TS__Delete -- 1
local __TS__Class = ____lualib.__TS__Class -- 1
local __TS__SparseArrayNew = ____lualib.__TS__SparseArrayNew -- 1
local __TS__SparseArrayPush = ____lualib.__TS__SparseArrayPush -- 1
local __TS__SparseArraySpread = ____lualib.__TS__SparseArraySpread -- 1
local __TS__StringSlice = ____lualib.__TS__StringSlice -- 1
local ____exports = {} -- 1
local FALLBACK_DYNAMIC_SLOTS -- 1
local ____Dora = require("Dora") -- 1
local Color = ____Dora.Color -- 1
local Content = ____Dora.Content -- 1
local Node = ____Dora.Node -- 1
local Rect = ____Dora.Rect -- 1
local Size = ____Dora.Size -- 1
local Sprite = ____Dora.Sprite -- 1
local Vec2 = ____Dora.Vec2 -- 1
local function backdrop(name, smooth) -- 83
	if smooth == nil then -- 83
		smooth = false -- 83
	end -- 83
	return smooth and ({paths = {("assets/art/" .. name) .. ".png"}, anchorY = 0, preserveAspect = false, smooth = true}) or ({paths = {("assets/art/" .. name) .. ".png"}, anchorY = 0, preserveAspect = false}) -- 84
end -- 83
local function clip(names, anchorY, preserveAspect, anchorX) -- 89
	if anchorY == nil then -- 89
		anchorY = 0 -- 91
	end -- 91
	if preserveAspect == nil then -- 91
		preserveAspect = false -- 92
	end -- 92
	local frames = type(names) == "string" and ({names}) or names -- 95
	return { -- 96
		paths = __TS__ArrayMap( -- 96
			frames, -- 96
			function(____, name) return "assets/art/sprites.clip|" .. name end -- 96
		), -- 96
		anchorX = anchorX, -- 96
		anchorY = anchorY, -- 96
		preserveAspect = preserveAspect -- 96
	} -- 96
end -- 89
local function inkClip(name, preserveAspect) -- 99
	if preserveAspect == nil then -- 99
		preserveAspect = false -- 99
	end -- 99
	return {paths = {"assets/art/ui_ink.clip|" .. name}, anchorY = 0.5, preserveAspect = preserveAspect, smooth = true} -- 100
end -- 99
local function actor(names, anchorX) -- 103
	return clip(names, 0, true, anchorX) -- 104
end -- 103
local function slide(name) -- 107
	return {paths = {("assets/art/slides/" .. name) .. ".png"}, anchorY = 0.5, preserveAspect = false} -- 108
end -- 107
local function feClip(names, anchorY, preserveAspect, anchorX) -- 111
	if anchorY == nil then -- 111
		anchorY = 0.5 -- 113
	end -- 113
	if preserveAspect == nil then -- 113
		preserveAspect = true -- 114
	end -- 114
	local frames = type(names) == "string" and ({names}) or names -- 117
	return { -- 118
		paths = __TS__ArrayMap( -- 118
			frames, -- 118
			function(____, name) return "assets/art/sprites_fe.clip|" .. name end -- 118
		), -- 118
		anchorX = anchorX, -- 118
		anchorY = anchorY, -- 118
		preserveAspect = preserveAspect -- 118
	} -- 118
end -- 111
--- 角色统一解剖参考高度（像素），与 tools/build_character_motion_v3.py 严格同步
____exports.SOLDIER_REF_H = 198 -- 122
____exports.CHILD_REF_H = 144 -- 123
____exports.ENEMY_GUN_REF_H = 192 -- 124
____exports.ENEMY_SHD_REF_H = 188 -- 125
____exports.ENEMY_BRK_REF_H = 192 -- 126
____exports.ENEMY_LDR_REF_H = 196 -- 127
____exports.SCAV_REF_H = 184 -- 128
____exports.DOG_REF_H = 80 -- 129
____exports.GUARD_REF_H = 190 -- 130
local function character(names, refHeight) -- 132
	local frames = type(names) == "string" and ({names}) or names -- 133
	local resolvedRef = refHeight or ((string.find(frames[1], "child", nil, true) or 0) - 1 == 0 and ____exports.CHILD_REF_H or ____exports.SOLDIER_REF_H) -- 134
	return { -- 135
		paths = __TS__ArrayMap( -- 135
			frames, -- 135
			function(____, name) return "assets/art/actors-hd.clip|" .. name end -- 135
		), -- 135
		anchorY = 0, -- 135
		preserveAspect = true, -- 135
		refHeight = resolvedRef -- 135
	} -- 135
end -- 132
____exports.RUN_FRAME_COUNT = 160 -- 138
____exports.RUN_TRANSITION_PHASES = 8 -- 139
____exports.RUN_TRANSITION_LEVELS = 12 -- 140
____exports.SLIDE_FRAME_COUNT = 64 -- 141
local ATLAS_GUTTER = 2 -- 142
local RUN_ATLASES = {soldier = { -- 152
	path = "assets/art/zhoushu-run.png", -- 153
	width = 180, -- 153
	height = 200, -- 153
	columns = 10, -- 153
	refHeight = ____exports.SOLDIER_REF_H -- 153
}, child = { -- 153
	path = "assets/art/xiaoman-run.png", -- 154
	width = 144, -- 154
	height = 164, -- 154
	columns = 10, -- 154
	refHeight = ____exports.CHILD_REF_H -- 154
}} -- 154
local RUN_TRANSITIONS = { -- 156
	soldier = __TS__ObjectAssign({}, RUN_ATLASES.soldier, {path = "assets/art/zhoushu-run-transition.png", columns = ____exports.RUN_TRANSITION_PHASES}), -- 157
	child = __TS__ObjectAssign({}, RUN_ATLASES.child, {path = "assets/art/xiaoman-run-transition.png", columns = ____exports.RUN_TRANSITION_PHASES}) -- 158
} -- 158
local SLIDE_ATLAS = { -- 160
	path = "assets/art/zhoushu-slide.png", -- 161
	width = 300, -- 161
	height = 198, -- 161
	columns = 8, -- 161
	refHeight = ____exports.SOLDIER_REF_H -- 161
} -- 161
____exports.ASSET_SLOTS = { -- 164
	bgFar_prologue = backdrop("prologue"), -- 165
	bgFar_street = backdrop("street"), -- 166
	bgFar_checkpoint = backdrop("checkpoint"), -- 167
	bgFar_gate = backdrop("gate"), -- 168
	bgFar_outside = backdrop("outside"), -- 169
	bgFar_village = backdrop("village"), -- 170
	bgFar_forest = backdrop("forest"), -- 171
	bgFar_tower = backdrop("tower"), -- 172
	bgFar_crossroad_drygoods = backdrop("bg_crossroad_drygoods"), -- 173
	bgFar_archway_yard = backdrop("bg_archway_yard"), -- 174
	bgFar_granary = backdrop("bg_granary"), -- 175
	bgFar_escort_ridge = backdrop("bg_escort_ridge"), -- 176
	bgFar_museum = backdrop("bg_museum_hall", true), -- 177
	title_backdrop = backdrop("title"), -- 178
	soldier_idle = character("soldier_idle"), -- 179
	soldier_run = character({"soldier_run", "soldier_step"}), -- 180
	soldier_roll = character("soldier_roll"), -- 181
	soldier_slide = character({"soldier_slide_0", "soldier_slide_1", "soldier_slide_2", "soldier_slide_3"}), -- 182
	soldier_cover = character("soldier_cover"), -- 183
	soldier_push = character({"soldier_push", "soldier_push_step"}), -- 184
	soldier_hold = character("soldier_hold"), -- 185
	soldier_offer = character("soldier_offer"), -- 186
	soldier_knock = character({"soldier_cover", "soldier_knock"}), -- 187
	soldier_hit = character("soldier_hit"), -- 188
	soldier_fire = character("soldier_fire"), -- 189
	soldier_fire_move = character({"soldier_fire_run", "soldier_fire", "soldier_fire_run_step", "soldier_fire"}), -- 190
	child_idle = character("child_idle"), -- 191
	child_run = character({"child_run", "child_step"}), -- 192
	child_crouch = character({"child_crouch", "child_crouch_step"}), -- 193
	child_fear = character("child_fear"), -- 194
	child_peek = character("child_peek"), -- 195
	child_pull = character({"child_pull", "child_pull_step"}), -- 196
	child_aim = character("child_aim"), -- 197
	child_throw = character("child_throw"), -- 198
	child_knock = character("child_knock"), -- 199
	child_offer = character("child_offer"), -- 200
	enemy_idle = actor("enemy_idle", 0.5), -- 201
	enemy_aim = actor("enemy_aim", 0.51), -- 202
	enemy_down = actor("enemy_down"), -- 203
	enemy_hit = actor("enemy_hit", 0.48), -- 204
	scavenger = actor({"scavenger_idle", "scavenger_walk", "scavenger_turn", "scavenger_run"}, {0.52, 0.52, 0.48, 0.52}), -- 205
	dog = actor({"dog_idle", "dog_alert", "dog_run", "dog_sniff"}, {0.5, 0.5, 0.54, 0.58}), -- 206
	prop_cart = clip("cart", 0, false, 0.44), -- 207
	prop_bottle = clip("bottle", 0.5, true), -- 208
	prop_tower_door = clip("door"), -- 209
	prop_lantern = clip("lantern", 0.5, true), -- 210
	prop_table = clip("table"), -- 211
	prop_compass = clip("compass", 0.5, true), -- 212
	prop_winch = clip("winch", 0.5, true), -- 213
	wall = clip("wall"), -- 214
	cover_wood = clip("cover_wood"), -- 215
	cover_stone = clip("cover_stone"), -- 216
	fence = clip("fence"), -- 217
	slab = clip("slab"), -- 218
	eaves = clip("eaves"), -- 219
	pine = clip("pine"), -- 220
	grass = clip("grass"), -- 221
	grass_low = clip("grass_low"), -- 222
	stone_chips = clip("stone_chips", 0.5, true), -- 223
	ui_corner = clip("ui_corner"), -- 224
	ui_corner_c = clip("ui_corner", 0.5, false), -- 225
	ui_paper = clip("paper", 0.5), -- 226
	ink_ribbon_sweep = inkClip("ink_ribbon_sweep"), -- 227
	ink_mist_curve = inkClip("ink_mist_curve"), -- 228
	ink_veil_strip = inkClip("ink_veil_strip"), -- 229
	ink_hairline = inkClip("ink_hairline"), -- 230
	ink_bamboo_slip = inkClip("ink_bamboo_slip"), -- 231
	ink_bamboo_slot = inkClip("ink_bamboo_slot"), -- 232
	ink_frame_mask = inkClip("ink_frame_mask"), -- 233
	ink_vstream = inkClip("ink_vstream"), -- 234
	ink_knot_ornament = inkClip("ink_knot_ornament"), -- 235
	ink_corner_fine = inkClip("ink_corner_fine"), -- 236
	ink_seal_slender = inkClip("ink_seal_slender"), -- 237
	ink_blossom_dot = inkClip("ink_blossom_dot"), -- 238
	ink_enso_fine = inkClip("ink_enso_fine"), -- 239
	ink_petal_mist = inkClip("ink_petal_mist"), -- 240
	ink_song_paper = inkClip("ink_song_paper"), -- 241
	brand_game_logo_h = {paths = {"assets/art/brand/game_logo_h.png"}, anchorY = 0.5, preserveAspect = true, smooth = true}, -- 242
	brand_game_logo_v = {paths = {"assets/art/brand/game_logo_v.png"}, anchorY = 0.5, preserveAspect = true, smooth = true}, -- 243
	brand_team_logo = {paths = {"assets/art/brand/team_logo_dark.png"}, anchorY = 0.5, preserveAspect = true, smooth = true}, -- 244
	brand_team_badge = {paths = {"assets/art/brand/team_badge.png"}, anchorY = 0.5, preserveAspect = true, smooth = true}, -- 245
	slide_p01_01 = slide("p01_01_curtain"), -- 247
	slide_p01_02 = slide("p01_02_hand"), -- 248
	slide_p01_03 = slide("p01_03_door"), -- 249
	slide_p02_01 = slide("p02_01_shadows"), -- 250
	slide_p02_02 = slide("p02_02_cut"), -- 251
	slide_p02_03 = slide("p02_03_bowl_roll"), -- 252
	slide_p02_04 = slide("p02_04_bowl_stop"), -- 253
	slide_p02_05 = slide("p02_05_cabinet"), -- 254
	slide_cuff_p03_01 = slide("cuff_p03_01"), -- 255
	slide_cuff_p03_02 = slide("cuff_p03_02"), -- 256
	slide_cuff_p03_03 = slide("cuff_p03_03"), -- 257
	slide_cuff_p03_04 = slide("cuff_p03_04"), -- 258
	slide_cuff_p05_01 = slide("cuff_p05_01"), -- 259
	slide_cuff_p05_02 = slide("cuff_p05_02"), -- 260
	slide_cuff_p05_03 = slide("cuff_p05_03"), -- 261
	slide_cuff_p05_04 = slide("cuff_p05_04"), -- 262
	slide_cuff_g05_01 = slide("cuff_g05_01"), -- 263
	slide_cuff_g05_02 = slide("cuff_g05_02"), -- 264
	slide_cuff_g05_03 = slide("cuff_g05_03"), -- 265
	slide_cuff_g05_04 = slide("cuff_g05_04"), -- 266
	slide_gate_01 = {paths = {"assets/art/slides/gate_stage_01.png"}, anchorY = 0, preserveAspect = false}, -- 267
	slide_gate_02 = {paths = {"assets/art/slides/gate_stage_02.png"}, anchorY = 0, preserveAspect = false}, -- 268
	slide_gate_03 = {paths = {"assets/art/slides/gate_stage_03.png"}, anchorY = 0, preserveAspect = false}, -- 269
	slide_gate_04 = {paths = {"assets/art/slides/gate_stage_04.png"}, anchorY = 0, preserveAspect = false}, -- 270
	slide_tower_porch_f03_closed = slide("tower_porch_f03_closed"), -- 271
	slide_tower_porch_f03_open = slide("tower_porch_f03_open"), -- 272
	slide_tower_porch_m03_closed = slide("tower_porch_m03_closed"), -- 273
	slide_tower_porch_m03_open = slide("tower_porch_m03_open"), -- 274
	slide_tower_room_f03_cold = slide("tower_room_f03_cold"), -- 275
	slide_tower_room_f03_lit = slide("tower_room_f03_lit"), -- 276
	slide_tower_room_m03_warm = slide("tower_room_m03_warm"), -- 277
	slide_tower_interior_live = {paths = {"assets/art/slides/tower_interior_live.png"}, anchorY = 0, preserveAspect = false}, -- 278
	slide_e01_well = slide("e01_01_well"), -- 279
	slide_e01_compass = slide("e01_02_compass"), -- 280
	slide_e01_vitrine = slide("e01_03_vitrine"), -- 281
	slide_e02_museum_hall = {paths = {"assets/art/slides/e02_museum_hall.png"}, anchorY = 0, preserveAspect = false}, -- 282
	slide_e02_window_dawn = slide("e02_window_dawn"), -- 283
	slide_e02_return_cabinet = slide("e02_return_cabinet"), -- 284
	slide_f01_sewing = slide("f01_sewing_memory"), -- 285
	slide_m02_lantern_gun = slide("m02_handover_lantern"), -- 286
	slide_m02_echo_gun = slide("m02_handover_echo"), -- 287
	fe_carry_idle = feClip("carry_idle", 0, true, 0.5), -- 289
	fe_carry_walk = feClip({"carry_walk_a", "carry_idle", "carry_walk_b", "carry_idle"}, 0, true, {0.5, 0.5, 0.5, 0.5}), -- 290
	fe_carry_reload = feClip("carry_reload", 0, true, 0.48), -- 291
	fe_soldier_kneel_mount = feClip("soldier_kneel_mount", 0, true, 0.5), -- 292
	fe_child_listen_door = feClip("child_listen_door", 0, true, 0.5), -- 293
	fe_soldier_hand_hold = feClip("soldier_hand_hold", 0, true, 0.5), -- 294
	fe_tower_guard_lantern = feClip("tower_guard_lantern", 0, true, 0.5), -- 295
	fe_tower_brush_hand = feClip("tower_brush_hand", 0.08, true, 0.06), -- 296
	fe_reload_hand_tap = feClip("reload_hand_tap", 0.9, true, 0.14), -- 297
	fe_reload_hand_trace = feClip("reload_hand_trace", 0.58, true, 0.92), -- 298
	fe_tower_cuff_rest = feClip("tower_cuff_rest", 0.5, true, 0.05), -- 299
	fe_tower_bowl_solo = feClip("tower_bowl_solo", 0.25, true, 0.5), -- 300
	fe_tower_bowl_hands = feClip("tower_bowl_hands", 0.4, true, 0.5), -- 301
	fe_tower_pouch_note = feClip("tower_pouch_note", 0.42, true, 0.5), -- 302
	fe_tower_lantern_detail = feClip("tower_lantern_detail", 0.14, true, 0.5), -- 303
	fe_basin_flat = feClip("prop_basin_flat", 0, true, 0.5), -- 304
	fe_basin_tilt = feClip("prop_basin_tilt", 0, true, 0.5), -- 305
	fe_well_rim = feClip("prop_well_rim", 0, true, 0.5), -- 306
	fe_outside_arch = feClip("prop_outside_arch", 0, false, 0.5), -- 307
	fe_straw_target = feClip("prop_straw_target", 0, true, 0.5), -- 308
	fe_workbench = feClip("prop_workbench", 0, false, 0.5), -- 309
	fe_bottle_rack = feClip("prop_bottle_rack", 0, true, 0.5), -- 310
	fe_braced_shield = feClip("prop_braced_shield", 0, true, 0.5), -- 311
	fe_weapon_lantern_gun = feClip("weapon_lantern_gun", 0.5, true, 0.5), -- 312
	fe_weapon_echo_gun = feClip("weapon_echo_gun", 0.5, true, 0.5), -- 313
	fe_lamp_bracket = feClip("prop_lamp_bracket", 0, true, 0.5), -- 314
	fe_icon_wood_tally = feClip("icon_wood_tally", 0.5, true, 0.5), -- 315
	fe_icon_bell_tally = feClip("icon_bell_tally", 0.5, true, 0.5), -- 316
	fe_gear_rattan_shield = feClip("gear_rattan_shield", 0.5, true, 0.5), -- 317
	fe_root_arch = feClip("prop_root_arch", 0, false, 0.5), -- 318
	fe_culvert_grate = feClip("prop_culvert_grate", 0, false, 0.5), -- 319
	fe_red_cloth = feClip({"prop_red_cloth_01", "prop_red_cloth_02", "prop_red_cloth_03"}, 0.5, true, 0.9), -- 320
	fe_vfx_muzzle = feClip({"vfx_muzzle_01", "vfx_muzzle_02", "vfx_muzzle_03"}, 0.5, true, 0.12), -- 321
	fe_vfx_hit_spark = feClip({"vfx_hit_spark_01", "vfx_hit_spark_02", "vfx_hit_spark_03"}, 0.5, true, 0.5), -- 322
	fe_vfx_smoke = feClip({"vfx_smoke_01", "vfx_smoke_02", "vfx_smoke_03", "vfx_smoke_04"}, 0.5, true, 0.5), -- 323
	fe_vfx_steam = feClip({"vfx_steam_01", "vfx_steam_02", "vfx_steam_03"}, 0, true, 0.5), -- 324
	fe_vfx_creek_reflect = feClip({"vfx_creek_reflect_01", "vfx_creek_reflect_02", "vfx_creek_reflect_03"}, 0.5, false, 0.5), -- 325
	fe_glyph_bell = feClip("glyph_bell", 0.5, true, 0.5), -- 326
	fe_glyph_lamp = feClip("glyph_lamp", 0.5, true, 0.5), -- 327
	fe_glyph_push = feClip("glyph_push", 0.5, true, 0.5), -- 328
	fe_ground_brick = feClip("ground_brick_patch", 0, false, 0.5), -- 329
	fe_ground_soft = feClip("ground_soft_patch", 0, false, 0.5), -- 330
	fe_pillar_wood = feClip("pillar_wood", 0, false, 0.5), -- 331
	fe_beam_wood = feClip("beam_wood", 0, false, 0.5), -- 332
	fe_road_stone = feClip("road_stone", 0, false, 0.5), -- 333
	fe_fg_table_top = feClip("fg_table_top", 1, false, 0.5), -- 334
	fe_fg_table_leg = feClip("fg_table_leg", 1, false, 0.5), -- 335
	fe_fg_pine_bough = feClip("fg_pine_bough", 1, false, 1) -- 336
} -- 336
local WHITE = Color(255, 255, 255, 255) -- 339
--- 并行分支动态注册资源槽（与静态 ASSET_SLOTS 隔离，不破坏 verify-integration 全量槽位断言）。
-- 挂在 package.loaded 共享表上，避免不同 Dora 编译版本以 "Script.watch.*" 与 "watch.*" 双路径加载时产生双份表。
local function sharedDynamicSlots() -- 345
	local g = _G -- 346
	local ____temp_0 -- 347
	if g.package ~= nil then -- 347
		____temp_0 = g.package.loaded -- 347
	else -- 347
		____temp_0 = nil -- 347
	end -- 347
	local loaded = ____temp_0 -- 347
	if loaded ~= nil then -- 347
		local existing = loaded["watch.fe.dynamic_slots"] -- 349
		if existing ~= nil and type(existing) == "table" then -- 349
			return existing -- 351
		end -- 351
		local created = {} -- 353
		loaded["watch.fe.dynamic_slots"] = created -- 354
		return created -- 355
	end -- 355
	return FALLBACK_DYNAMIC_SLOTS -- 357
end -- 345
FALLBACK_DYNAMIC_SLOTS = {} -- 360
--- 全局动态注册贴图/图集槽位，供 Wave 1/2 插件零冲突挂载新资源
function ____exports.registerDynamicSlot(key, cfg) -- 363
	sharedDynamicSlots()[key] = cfg -- 364
end -- 363
function ____exports.unregisterDynamicSlot(key) -- 367
	__TS__Delete( -- 368
		sharedDynamicSlots(), -- 368
		key -- 368
	) -- 368
end -- 367
____exports.AssetSlotHost = __TS__Class() -- 371
local AssetSlotHost = ____exports.AssetSlotHost -- 371
AssetSlotHost.name = "AssetSlotHost" -- 371
function AssetSlotHost.prototype.____constructor(self, parent, order, placeInScene) -- 380
	self.placeInScene = placeInScene -- 380
	self.sprites = {} -- 373
	self.unavailable = {} -- 374
	self.lastPlacement = {} -- 375
	self.visibleLastFrame = {} -- 376
	self.visibleThisFrame = {} -- 377
	self.localSlots = {} -- 378
	self.container = Node() -- 381
	self.container.order = order -- 382
	self.container:addTo(parent) -- 383
end -- 380
function AssetSlotHost.prototype.registerDynamicSlot(self, key, cfg) -- 387
	self.localSlots[key] = cfg -- 388
end -- 387
function AssetSlotHost.prototype.currentSprite(self, instanceKey, path) -- 392
	return self.visibleThisFrame[(instanceKey .. ":") .. path] -- 393
end -- 392
function AssetSlotHost.prototype.hideLastPlacement(self, instanceKey) -- 397
	local sprite = self.lastPlacement[instanceKey] -- 398
	if sprite ~= nil then -- 398
		sprite.visible = false -- 400
	end -- 400
end -- 397
function AssetSlotHost.prototype.beginFrame(self) -- 404
	self.visibleThisFrame = {} -- 405
end -- 404
function AssetSlotHost.prototype.tryPlace(self, slotKey, instanceKey, x, y, targetW, targetH, options) -- 408
	if options == nil then -- 408
		options = {} -- 412
	end -- 412
	local staticSlots = ____exports.ASSET_SLOTS -- 414
	local cfg = staticSlots[slotKey] or self.localSlots[slotKey] or sharedDynamicSlots()[slotKey] -- 415
	if cfg == nil or #cfg.paths == 0 or targetW <= 0 or targetH <= 0 then -- 415
		return false -- 417
	end -- 417
	local frame = math.abs(math.floor(options.frame or 0)) % #cfg.paths -- 419
	local path = cfg.paths[frame + 1] -- 420
	local anchorX = type(cfg.anchorX) == "number" and cfg.anchorX or (cfg.anchorX ~= nil and (cfg.anchorX[frame + 1] or 0.5) or 0.5) -- 421
	return self:placeResolvedPath( -- 424
		path, -- 424
		anchorX, -- 424
		cfg.anchorY, -- 424
		cfg.preserveAspect, -- 424
		cfg.smooth == true, -- 424
		instanceKey, -- 424
		x, -- 424
		y, -- 424
		targetW, -- 424
		targetH, -- 424
		options, -- 424
		nil, -- 424
		options.refHeight or cfg.refHeight -- 424
	) -- 424
end -- 408
function AssetSlotHost.prototype.tryPlaceRun(self, actor, instanceKey, x, y, targetW, targetH, cycles, options, effort) -- 429
	if options == nil then -- 429
		options = {} -- 434
	end -- 434
	if effort == nil then -- 434
		effort = 1 -- 435
	end -- 435
	if effort < 1 and self:tryPlaceRunTransition( -- 435
		actor, -- 437
		instanceKey, -- 437
		x, -- 437
		y, -- 437
		targetW, -- 437
		targetH, -- 437
		cycles, -- 437
		effort, -- 437
		options -- 437
	) then -- 437
		return true -- 438
	end -- 438
	local frame = math.floor((cycles - math.floor(cycles)) * ____exports.RUN_FRAME_COUNT) -- 440
	return self:tryPlaceMotionFrame( -- 441
		RUN_ATLASES[actor], -- 441
		frame, -- 441
		instanceKey, -- 441
		x, -- 441
		y, -- 441
		targetW, -- 441
		targetH, -- 441
		options -- 441
	) -- 441
end -- 429
function AssetSlotHost.prototype.tryPlaceRunTransition(self, actor, instanceKey, x, y, targetW, targetH, cycles, effort, options) -- 445
	if options == nil then -- 445
		options = {} -- 450
	end -- 450
	local phase = math.floor((cycles - math.floor(cycles)) * ____exports.RUN_TRANSITION_PHASES + 0.5) % ____exports.RUN_TRANSITION_PHASES -- 452
	local level = math.max( -- 453
		0, -- 453
		math.min( -- 453
			____exports.RUN_TRANSITION_LEVELS - 1, -- 453
			math.floor(effort * (____exports.RUN_TRANSITION_LEVELS + 1) + 0.5) - 1 -- 453
		) -- 453
	) -- 453
	return self:tryPlaceMotionFrame( -- 454
		RUN_TRANSITIONS[actor], -- 454
		level * ____exports.RUN_TRANSITION_PHASES + phase, -- 454
		instanceKey, -- 455
		x, -- 455
		y, -- 455
		targetW, -- 455
		targetH, -- 455
		options -- 455
	) -- 455
end -- 445
function AssetSlotHost.prototype.tryPlaceSlide(self, instanceKey, x, y, targetW, targetH, progress, options) -- 458
	if options == nil then -- 458
		options = {} -- 462
	end -- 462
	local frame = math.max( -- 464
		0, -- 464
		math.min( -- 464
			____exports.SLIDE_FRAME_COUNT - 1, -- 464
			math.floor(progress * ____exports.SLIDE_FRAME_COUNT) -- 464
		) -- 464
	) -- 464
	return self:tryPlaceMotionFrame( -- 465
		SLIDE_ATLAS, -- 465
		frame, -- 465
		instanceKey, -- 465
		x, -- 465
		y, -- 465
		targetW, -- 465
		targetH, -- 465
		options -- 465
	) -- 465
end -- 458
function AssetSlotHost.prototype.tryPlaceMotionFrame(self, atlas, frame, instanceKey, x, y, targetW, targetH, options) -- 468
	if targetW <= 0 or targetH <= 0 then -- 468
		return false -- 476
	end -- 476
	local ____atlas_1 = atlas -- 478
	local path = ____atlas_1.path -- 478
	local width = ____atlas_1.width -- 478
	local height = ____atlas_1.height -- 478
	local columns = ____atlas_1.columns -- 478
	local col = frame % columns -- 479
	local row = math.floor(frame / columns) -- 480
	local rect = Rect(col * (width + 2 * ATLAS_GUTTER) + ATLAS_GUTTER, row * (height + 2 * ATLAS_GUTTER) + ATLAS_GUTTER, width, height) -- 481
	return self:placeResolvedPath( -- 483
		path, -- 483
		0.5, -- 483
		0, -- 483
		true, -- 483
		false, -- 483
		instanceKey, -- 483
		x, -- 483
		y, -- 483
		targetW, -- 483
		targetH, -- 483
		options, -- 483
		rect, -- 483
		options.refHeight or atlas.refHeight -- 483
	) -- 483
end -- 468
function AssetSlotHost.prototype.tryPlacePath(self, path, instanceKey, x, y, targetW, targetH, options) -- 487
	if options == nil then -- 487
		options = {} -- 491
	end -- 491
	if path == "" or targetW <= 0 or targetH <= 0 then -- 491
		return false -- 494
	end -- 494
	local ____self_placeResolvedPath_4 = self.placeResolvedPath -- 496
	local ____array_3 = __TS__SparseArrayNew(path, options.anchorX or 0.5, options.anchorY or 0.5) -- 496
	local ____options_preserveAspect_2 = options.preserveAspect -- 500
	if ____options_preserveAspect_2 == nil then -- 500
		____options_preserveAspect_2 = false -- 500
	end -- 500
	__TS__SparseArrayPush( -- 500
		____array_3, -- 500
		____options_preserveAspect_2, -- 500
		options.smooth == true, -- 501
		instanceKey, -- 502
		x, -- 503
		y, -- 504
		targetW, -- 505
		targetH, -- 506
		options, -- 507
		nil, -- 508
		options.refHeight -- 509
	) -- 509
	return ____self_placeResolvedPath_4( -- 496
		self, -- 496
		__TS__SparseArraySpread(____array_3) -- 496
	) -- 496
end -- 487
function AssetSlotHost.prototype.placeResolvedPath(self, path, anchorX, anchorY, preserveAspect, smooth, instanceKey, x, y, targetW, targetH, options, textureRect, refHeight) -- 513
	local key = (instanceKey .. ":") .. path -- 525
	local sprite = self.sprites[key] -- 526
	if sprite == nil then -- 526
		if self.unavailable[path] then -- 526
			return false -- 529
		end -- 529
		local divider = (string.find(path, "|", nil, true) or 0) - 1 -- 531
		local file = divider < 0 and path or __TS__StringSlice(path, 0, divider) -- 532
		local ____Content_exist_result_5 -- 533
		if Content:exist(file) then -- 533
			____Content_exist_result_5 = Sprite(path) -- 533
		else -- 533
			____Content_exist_result_5 = nil -- 533
		end -- 533
		local loaded = ____Content_exist_result_5 -- 533
		if loaded == nil then -- 533
			self.unavailable[path] = true -- 535
			return false -- 536
		end -- 536
		if textureRect ~= nil then -- 536
			loaded.size = Size(textureRect.width, textureRect.height) -- 540
		end -- 540
		loaded.filter = smooth and "Anisotropic" or "Point" -- 543
		loaded:addTo(self.container) -- 544
		self.sprites[key] = loaded -- 545
		sprite = loaded -- 546
	end -- 546
	if textureRect ~= nil then -- 546
		sprite.textureRect = textureRect -- 550
	end -- 550
	local denomH = refHeight or (textureRect and textureRect.height or sprite.height) -- 552
	local baseScaleY = targetH / math.max(1, denomH) -- 553
	local baseScaleX = preserveAspect and baseScaleY or targetW / math.max(1, sprite.width) -- 554
	local scaleX = baseScaleX * (options.scaleXMul or 1) -- 555
	local scaleY = baseScaleY * (options.scaleYMul or 1) -- 556
	sprite.anchor = Vec2(anchorX, anchorY) -- 557
	sprite.position = textureRect == nil and Vec2( -- 558
		math.floor(x + 0.5), -- 558
		math.floor(y + 0.5) -- 558
	) or Vec2(x, y) -- 558
	sprite.scaleX = (options.facing or 1) < 0 and -scaleX or scaleX -- 559
	sprite.scaleY = options.flipY and -scaleY or scaleY -- 560
	sprite.angle = options.angle or 0 -- 561
	sprite.order = options.layer or 0 -- 562
	local col = options.color or WHITE -- 563
	sprite.color = col -- 564
	local baseA = col.a / 255 -- 565
	local op = options.opacity or 1 -- 566
	sprite.opacity = math.max( -- 567
		0, -- 567
		math.min(1, baseA * op) -- 567
	) -- 567
	sprite.visible = true -- 568
	self.visibleThisFrame[key] = sprite -- 569
	self.lastPlacement[instanceKey] = sprite -- 570
	if self.placeInScene ~= nil then -- 570
		self.placeInScene( -- 572
			sprite, -- 572
			key, -- 572
			instanceKey, -- 572
			x, -- 572
			y -- 572
		) -- 572
	end -- 572
	return true -- 574
end -- 513
function AssetSlotHost.prototype.endFrame(self) -- 577
	for key in pairs(self.visibleLastFrame) do -- 578
		if self.visibleThisFrame[key] == nil then -- 578
			self.visibleLastFrame[key].visible = false -- 580
		end -- 580
	end -- 580
	self.visibleLastFrame = self.visibleThisFrame -- 583
end -- 577
return ____exports -- 577