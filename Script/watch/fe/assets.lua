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
local function backdrop(name, smooth) -- 78
	if smooth == nil then -- 78
		smooth = false -- 78
	end -- 78
	return smooth and ({paths = {("assets/art/" .. name) .. ".png"}, anchorY = 0, preserveAspect = false, smooth = true}) or ({paths = {("assets/art/" .. name) .. ".png"}, anchorY = 0, preserveAspect = false}) -- 79
end -- 78
local function clip(names, anchorY, preserveAspect, anchorX) -- 84
	if anchorY == nil then -- 84
		anchorY = 0 -- 86
	end -- 86
	if preserveAspect == nil then -- 86
		preserveAspect = false -- 87
	end -- 87
	local frames = type(names) == "string" and ({names}) or names -- 90
	return { -- 91
		paths = __TS__ArrayMap( -- 91
			frames, -- 91
			function(____, name) return "assets/art/sprites.clip|" .. name end -- 91
		), -- 91
		anchorX = anchorX, -- 91
		anchorY = anchorY, -- 91
		preserveAspect = preserveAspect -- 91
	} -- 91
end -- 84
local function inkClip(name, preserveAspect) -- 94
	if preserveAspect == nil then -- 94
		preserveAspect = false -- 94
	end -- 94
	return {paths = {"assets/art/ui_ink.clip|" .. name}, anchorY = 0.5, preserveAspect = preserveAspect, smooth = true} -- 95
end -- 94
local function actor(names, anchorX) -- 98
	return clip(names, 0, true, anchorX) -- 99
end -- 98
local function slide(name) -- 102
	return {paths = {("assets/art/slides/" .. name) .. ".png"}, anchorY = 0.5, preserveAspect = false} -- 103
end -- 102
local function feClip(names, anchorY, preserveAspect, anchorX) -- 106
	if anchorY == nil then -- 106
		anchorY = 0.5 -- 108
	end -- 108
	if preserveAspect == nil then -- 108
		preserveAspect = true -- 109
	end -- 109
	local frames = type(names) == "string" and ({names}) or names -- 112
	return { -- 113
		paths = __TS__ArrayMap( -- 113
			frames, -- 113
			function(____, name) return "assets/art/sprites_fe.clip|" .. name end -- 113
		), -- 113
		anchorX = anchorX, -- 113
		anchorY = anchorY, -- 113
		preserveAspect = preserveAspect -- 113
	} -- 113
end -- 106
local function character(names) -- 116
	local frames = type(names) == "string" and ({names}) or names -- 117
	return { -- 118
		paths = __TS__ArrayMap( -- 118
			frames, -- 118
			function(____, name) return "assets/art/actors-hd.clip|" .. name end -- 118
		), -- 118
		anchorY = 0, -- 118
		preserveAspect = true -- 118
	} -- 118
end -- 116
--- 敌方单位沿用主角同一套 HD 像素骨架，只换暖褐配色，画风与比例一致。
local function enemyCharacter(names) -- 122
	local frames = type(names) == "string" and ({names}) or names -- 123
	return { -- 124
		paths = __TS__ArrayMap( -- 124
			frames, -- 124
			function(____, name) return "assets/art/actors-enemy-hd.clip|" .. name end -- 124
		), -- 124
		anchorY = 0, -- 124
		preserveAspect = true -- 124
	} -- 124
end -- 122
____exports.RUN_FRAME_COUNT = 160 -- 127
____exports.RUN_TRANSITION_PHASES = 8 -- 128
____exports.RUN_TRANSITION_LEVELS = 12 -- 129
____exports.SLIDE_FRAME_COUNT = 64 -- 130
local ATLAS_GUTTER = 2 -- 131
local RUN_ATLASES = {soldier = {path = "assets/art/zhoushu-run.png", width = 180, height = 200, columns = 10}, child = {path = "assets/art/xiaoman-run.png", width = 144, height = 164, columns = 10}} -- 140
local RUN_TRANSITIONS = { -- 144
	soldier = __TS__ObjectAssign({}, RUN_ATLASES.soldier, {path = "assets/art/zhoushu-run-transition.png", columns = ____exports.RUN_TRANSITION_PHASES}), -- 145
	child = __TS__ObjectAssign({}, RUN_ATLASES.child, {path = "assets/art/xiaoman-run-transition.png", columns = ____exports.RUN_TRANSITION_PHASES}) -- 146
} -- 146
local SLIDE_ATLAS = {path = "assets/art/zhoushu-slide.png", width = 300, height = 198, columns = 8} -- 148
____exports.ASSET_SLOTS = { -- 152
	bgFar_prologue = backdrop("prologue"), -- 153
	bgFar_street = backdrop("street"), -- 154
	bgFar_checkpoint = backdrop("checkpoint"), -- 155
	bgFar_gate = backdrop("gate"), -- 156
	bgFar_outside = backdrop("outside"), -- 157
	bgFar_village = backdrop("village"), -- 158
	bgFar_forest = backdrop("forest"), -- 159
	bgFar_tower = backdrop("tower"), -- 160
	bgFar_crossroad_drygoods = backdrop("bg_crossroad_drygoods", true), -- 161
	bgFar_archway_yard = backdrop("bg_archway_yard", true), -- 162
	bgFar_granary = backdrop("bg_granary", true), -- 163
	bgFar_escort_ridge = backdrop("bg_escort_ridge"), -- 165
	bgFar_museum = backdrop("bg_museum_hall", true), -- 166
	title_backdrop = backdrop("title"), -- 167
	soldier_idle = actor("soldier_idle"), -- 169
	soldier_run = actor({"soldier_run", "soldier_step"}), -- 170
	soldier_roll = actor("soldier_roll"), -- 171
	soldier_slide = actor("soldier_roll"), -- 172
	soldier_cover = actor("soldier_cover"), -- 173
	soldier_push = actor({"soldier_push", "soldier_push_step"}), -- 174
	soldier_hold = actor("soldier_hold"), -- 175
	soldier_offer = actor("soldier_offer"), -- 176
	soldier_knock = actor({"soldier_cover", "soldier_knock"}), -- 177
	soldier_hit = actor("soldier_hit"), -- 178
	soldier_fire = actor("soldier_fire"), -- 179
	soldier_fire_move = actor({"soldier_fire_run", "soldier_fire", "soldier_fire_run_step", "soldier_fire"}), -- 180
	child_idle = actor("child_idle"), -- 181
	child_run = actor({"child_run", "child_step"}), -- 182
	child_crouch = actor({"child_crouch", "child_crouch_step"}), -- 183
	child_fear = actor("child_fear"), -- 184
	child_peek = actor("child_peek"), -- 185
	child_pull = actor({"child_pull", "child_pull_step"}), -- 186
	child_aim = actor("child_aim"), -- 187
	child_throw = actor("child_throw"), -- 188
	child_knock = actor("child_knock"), -- 189
	child_offer = actor("child_offer"), -- 190
	enemy_idle = actor("enemy_idle", 0.5), -- 191
	enemy_aim = actor("enemy_aim", 0.51), -- 192
	enemy_down = actor("enemy_down"), -- 193
	enemy_hit = actor("enemy_hit", 0.48), -- 194
	enemy_hd_idle = enemyCharacter("enemy_hd_idle"), -- 195
	enemy_hd_run = enemyCharacter({"enemy_hd_run", "enemy_hd_step"}), -- 196
	enemy_hd_cover = enemyCharacter("enemy_hd_cover"), -- 197
	enemy_hd_hold = enemyCharacter("enemy_hd_hold"), -- 198
	enemy_hd_hit = enemyCharacter("enemy_hd_hit"), -- 199
	enemy_hd_fire = enemyCharacter("enemy_hd_fire"), -- 200
	enemy_hd_fire_move = enemyCharacter({"enemy_hd_fire_run", "enemy_hd_fire", "enemy_hd_fire_run_step", "enemy_hd_fire"}), -- 201
	enemy_hd_down = {paths = {"assets/art/enemy_down_hd.png"}, anchorY = 0, preserveAspect = true}, -- 202
	scavenger = actor({"scavenger_idle", "scavenger_walk", "scavenger_turn", "scavenger_run"}, {0.52, 0.52, 0.48, 0.52}), -- 203
	dog = actor({"dog_idle", "dog_alert", "dog_run", "dog_sniff"}, {0.5, 0.5, 0.54, 0.58}), -- 204
	prop_cart = clip("cart", 0, false, 0.44), -- 205
	prop_bottle = clip("bottle", 0.5, true), -- 206
	prop_tower_door = clip("door"), -- 207
	prop_lantern = clip("lantern", 0.5, true), -- 208
	prop_table = clip("table"), -- 209
	prop_compass = clip("compass", 0.5, true), -- 210
	prop_winch = clip("winch", 0.5, true), -- 211
	wall = clip("wall"), -- 212
	cover_wood = clip("cover_wood"), -- 213
	cover_stone = clip("cover_stone"), -- 214
	fence = clip("fence"), -- 215
	slab = clip("slab"), -- 216
	eaves = clip("eaves"), -- 217
	pine = clip("pine"), -- 218
	grass = clip("grass"), -- 219
	grass_low = clip("grass_low"), -- 220
	stone_chips = clip("stone_chips", 0.5, true), -- 221
	ui_corner = clip("ui_corner"), -- 222
	ui_corner_c = clip("ui_corner", 0.5, false), -- 223
	ui_paper = clip("paper", 0.5), -- 224
	ink_ribbon_sweep = inkClip("ink_ribbon_sweep"), -- 225
	ink_mist_curve = inkClip("ink_mist_curve"), -- 226
	ink_veil_strip = inkClip("ink_veil_strip"), -- 227
	ink_hairline = inkClip("ink_hairline"), -- 228
	ink_bamboo_slip = inkClip("ink_bamboo_slip"), -- 229
	ink_bamboo_slot = inkClip("ink_bamboo_slot"), -- 230
	ink_frame_mask = inkClip("ink_frame_mask"), -- 231
	ink_vstream = inkClip("ink_vstream"), -- 232
	ink_knot_ornament = inkClip("ink_knot_ornament"), -- 233
	ink_corner_fine = inkClip("ink_corner_fine"), -- 234
	ink_seal_slender = inkClip("ink_seal_slender"), -- 235
	ink_blossom_dot = inkClip("ink_blossom_dot"), -- 236
	ink_enso_fine = inkClip("ink_enso_fine"), -- 237
	ink_petal_mist = inkClip("ink_petal_mist"), -- 238
	ink_song_paper = inkClip("ink_song_paper"), -- 239
	brand_game_logo_h = {paths = {"assets/art/brand/game_logo_h.png"}, anchorY = 0.5, preserveAspect = true, smooth = true}, -- 240
	brand_game_logo_v = {paths = {"assets/art/brand/game_logo_v.png"}, anchorY = 0.5, preserveAspect = true, smooth = true}, -- 241
	brand_team_logo = {paths = {"assets/art/brand/team_logo_dark.png"}, anchorY = 0.5, preserveAspect = true, smooth = true}, -- 242
	brand_team_badge = {paths = {"assets/art/brand/team_badge.png"}, anchorY = 0.5, preserveAspect = true, smooth = true}, -- 243
	slide_p01_01 = slide("p01_01_curtain"), -- 245
	slide_p01_02 = slide("p01_02_hand"), -- 246
	slide_p01_03 = slide("p01_03_door"), -- 247
	slide_p02_01 = slide("p02_01_shadows"), -- 248
	slide_p02_02 = slide("p02_02_cut"), -- 249
	slide_p02_03 = slide("p02_03_bowl_roll"), -- 250
	slide_p02_04 = slide("p02_04_bowl_stop"), -- 251
	slide_p02_05 = slide("p02_05_cabinet"), -- 252
	slide_cuff_p03_01 = slide("cuff_p03_01"), -- 253
	slide_cuff_p03_02 = slide("cuff_p03_02"), -- 254
	slide_cuff_p03_03 = slide("cuff_p03_03"), -- 255
	slide_cuff_p03_04 = slide("cuff_p03_04"), -- 256
	slide_cuff_p05_01 = slide("cuff_p05_01"), -- 257
	slide_cuff_p05_02 = slide("cuff_p05_02"), -- 258
	slide_cuff_p05_03 = slide("cuff_p05_03"), -- 259
	slide_cuff_p05_04 = slide("cuff_p05_04"), -- 260
	slide_cuff_g05_01 = slide("cuff_g05_01"), -- 261
	slide_cuff_g05_02 = slide("cuff_g05_02"), -- 262
	slide_cuff_g05_03 = slide("cuff_g05_03"), -- 263
	slide_cuff_g05_04 = slide("cuff_g05_04"), -- 264
	slide_gate_01 = {paths = {"assets/art/slides/gate_stage_01.png"}, anchorY = 0, preserveAspect = false}, -- 265
	slide_gate_02 = {paths = {"assets/art/slides/gate_stage_02.png"}, anchorY = 0, preserveAspect = false}, -- 266
	slide_gate_03 = {paths = {"assets/art/slides/gate_stage_03.png"}, anchorY = 0, preserveAspect = false}, -- 267
	slide_gate_04 = {paths = {"assets/art/slides/gate_stage_04.png"}, anchorY = 0, preserveAspect = false}, -- 268
	slide_tower_porch_f03_closed = slide("tower_porch_f03_closed"), -- 269
	slide_tower_porch_f03_open = slide("tower_porch_f03_open"), -- 270
	slide_tower_porch_m03_closed = slide("tower_porch_m03_closed"), -- 271
	slide_tower_porch_m03_open = slide("tower_porch_m03_open"), -- 272
	slide_tower_room_f03_cold = slide("tower_room_f03_cold"), -- 273
	slide_tower_room_f03_lit = slide("tower_room_f03_lit"), -- 274
	slide_tower_room_m03_warm = slide("tower_room_m03_warm"), -- 275
	slide_tower_interior_live = {paths = {"assets/art/slides/tower_interior_live.png"}, anchorY = 0, preserveAspect = false}, -- 276
	slide_e01_well = slide("e01_01_well"), -- 277
	slide_e01_compass = slide("e01_02_compass"), -- 278
	slide_e01_vitrine = slide("e01_03_vitrine"), -- 279
	slide_e02_museum_hall = {paths = {"assets/art/slides/e02_museum_hall.png"}, anchorY = 0, preserveAspect = false}, -- 280
	slide_e02_window_dawn = slide("e02_window_dawn"), -- 281
	slide_e02_return_cabinet = slide("e02_return_cabinet"), -- 282
	slide_f01_sewing = slide("f01_sewing_memory"), -- 283
	slide_m02_lantern_gun = slide("m02_handover_lantern"), -- 284
	slide_m02_echo_gun = slide("m02_handover_echo"), -- 285
	fe_carry_idle = feClip("carry_idle", 0, true, 0.5), -- 287
	fe_carry_walk = feClip({"carry_walk_a", "carry_idle", "carry_walk_b", "carry_idle"}, 0, true, {0.5, 0.5, 0.5, 0.5}), -- 288
	fe_carry_reload = feClip("carry_reload", 0, true, 0.48), -- 289
	fe_soldier_kneel_mount = feClip("soldier_kneel_mount", 0, true, 0.5), -- 290
	fe_child_listen_door = feClip("child_listen_door", 0, true, 0.5), -- 291
	fe_soldier_hand_hold = feClip("soldier_hand_hold", 0, true, 0.5), -- 292
	fe_tower_guard_lantern = feClip("tower_guard_lantern", 0, true, 0.5), -- 293
	fe_tower_brush_hand = feClip("tower_brush_hand", 0.08, true, 0.06), -- 294
	fe_reload_hand_tap = feClip("reload_hand_tap", 0.9, true, 0.14), -- 295
	fe_reload_hand_trace = feClip("reload_hand_trace", 0.58, true, 0.92), -- 296
	fe_tower_cuff_rest = feClip("tower_cuff_rest", 0.5, true, 0.05), -- 297
	fe_tower_bowl_solo = feClip("tower_bowl_solo", 0.25, true, 0.5), -- 298
	fe_tower_bowl_hands = feClip("tower_bowl_hands", 0.4, true, 0.5), -- 299
	fe_tower_pouch_note = feClip("tower_pouch_note", 0.42, true, 0.5), -- 300
	fe_tower_lantern_detail = feClip("tower_lantern_detail", 0.14, true, 0.5), -- 301
	fe_basin_flat = feClip("prop_basin_flat", 0, true, 0.5), -- 302
	fe_basin_tilt = feClip("prop_basin_tilt", 0, true, 0.5), -- 303
	fe_well_rim = feClip("prop_well_rim", 0, true, 0.5), -- 304
	fe_outside_arch = feClip("prop_outside_arch", 0, false, 0.5), -- 305
	fe_straw_target = feClip("prop_straw_target", 0, true, 0.5), -- 306
	fe_workbench = feClip("prop_workbench", 0, false, 0.5), -- 307
	fe_bottle_rack = feClip("prop_bottle_rack", 0, true, 0.5), -- 308
	fe_braced_shield = feClip("prop_braced_shield", 0, true, 0.5), -- 309
	fe_weapon_lantern_gun = feClip("weapon_lantern_gun", 0.5, true, 0.5), -- 310
	fe_weapon_echo_gun = feClip("weapon_echo_gun", 0.5, true, 0.5), -- 311
	fe_lamp_bracket = feClip("prop_lamp_bracket", 0, true, 0.5), -- 312
	fe_icon_wood_tally = feClip("icon_wood_tally", 0.5, true, 0.5), -- 313
	fe_icon_bell_tally = feClip("icon_bell_tally", 0.5, true, 0.5), -- 314
	fe_gear_rattan_shield = feClip("gear_rattan_shield", 0.5, true, 0.5), -- 315
	fe_root_arch = feClip("prop_root_arch", 0, false, 0.5), -- 316
	fe_culvert_grate = feClip("prop_culvert_grate", 0, false, 0.5), -- 317
	fe_red_cloth = feClip({"prop_red_cloth_01", "prop_red_cloth_02", "prop_red_cloth_03"}, 0.5, true, 0.9), -- 318
	fe_vfx_muzzle = feClip({"vfx_muzzle_01", "vfx_muzzle_02", "vfx_muzzle_03"}, 0.5, true, 0.12), -- 319
	fe_vfx_hit_spark = feClip({"vfx_hit_spark_01", "vfx_hit_spark_02", "vfx_hit_spark_03"}, 0.5, true, 0.5), -- 320
	fe_vfx_smoke = feClip({"vfx_smoke_01", "vfx_smoke_02", "vfx_smoke_03", "vfx_smoke_04"}, 0.5, true, 0.5), -- 321
	fe_vfx_steam = feClip({"vfx_steam_01", "vfx_steam_02", "vfx_steam_03"}, 0, true, 0.5), -- 322
	fe_vfx_creek_reflect = feClip({"vfx_creek_reflect_01", "vfx_creek_reflect_02", "vfx_creek_reflect_03"}, 0.5, false, 0.5), -- 323
	fe_glyph_bell = feClip("glyph_bell", 0.5, true, 0.5), -- 324
	fe_glyph_lamp = feClip("glyph_lamp", 0.5, true, 0.5), -- 325
	fe_glyph_push = feClip("glyph_push", 0.5, true, 0.5), -- 326
	fe_ground_brick = feClip("ground_brick_patch", 0, false, 0.5), -- 327
	fe_ground_soft = feClip("ground_soft_patch", 0, false, 0.5), -- 328
	fe_pillar_wood = feClip("pillar_wood", 0, false, 0.5), -- 329
	fe_beam_wood = feClip("beam_wood", 0, false, 0.5), -- 330
	fe_road_stone = feClip("road_stone", 0, false, 0.5), -- 331
	fe_fg_table_top = feClip("fg_table_top", 1, false, 0.5), -- 332
	fe_fg_table_leg = feClip("fg_table_leg", 1, false, 0.5), -- 333
	fe_fg_pine_bough = feClip("fg_pine_bough", 1, false, 1) -- 334
} -- 334
local WHITE = Color(255, 255, 255, 255) -- 337
--- 并行分支动态注册资源槽（与静态 ASSET_SLOTS 隔离，不破坏 verify-integration 全量槽位断言）。
-- 挂在 package.loaded 共享表上，避免不同 Dora 编译版本以 "Script.watch.*" 与 "watch.*" 双路径加载时产生双份表。
local function sharedDynamicSlots() -- 343
	local g = _G -- 344
	local ____temp_0 -- 345
	if g.package ~= nil then -- 345
		____temp_0 = g.package.loaded -- 345
	else -- 345
		____temp_0 = nil -- 345
	end -- 345
	local loaded = ____temp_0 -- 345
	if loaded ~= nil then -- 345
		local existing = loaded["watch.fe.dynamic_slots"] -- 347
		if existing ~= nil and type(existing) == "table" then -- 347
			return existing -- 349
		end -- 349
		local created = {} -- 351
		loaded["watch.fe.dynamic_slots"] = created -- 352
		return created -- 353
	end -- 353
	return FALLBACK_DYNAMIC_SLOTS -- 355
end -- 343
FALLBACK_DYNAMIC_SLOTS = {} -- 358
--- 全局动态注册贴图/图集槽位，供 Wave 1/2 插件零冲突挂载新资源
function ____exports.registerDynamicSlot(key, cfg) -- 361
	sharedDynamicSlots()[key] = cfg -- 362
end -- 361
function ____exports.unregisterDynamicSlot(key) -- 365
	__TS__Delete( -- 366
		sharedDynamicSlots(), -- 366
		key -- 366
	) -- 366
end -- 365
____exports.AssetSlotHost = __TS__Class() -- 369
local AssetSlotHost = ____exports.AssetSlotHost -- 369
AssetSlotHost.name = "AssetSlotHost" -- 369
function AssetSlotHost.prototype.____constructor(self, parent, order, placeInScene) -- 378
	self.placeInScene = placeInScene -- 378
	self.sprites = {} -- 371
	self.unavailable = {} -- 372
	self.lastPlacement = {} -- 373
	self.visibleLastFrame = {} -- 374
	self.visibleThisFrame = {} -- 375
	self.localSlots = {} -- 376
	self.container = Node() -- 379
	self.container.order = order -- 380
	self.container:addTo(parent) -- 381
end -- 378
function AssetSlotHost.prototype.registerDynamicSlot(self, key, cfg) -- 385
	self.localSlots[key] = cfg -- 386
end -- 385
function AssetSlotHost.prototype.currentSprite(self, instanceKey, path) -- 390
	return self.visibleThisFrame[(instanceKey .. ":") .. path] -- 391
end -- 390
function AssetSlotHost.prototype.hideLastPlacement(self, instanceKey) -- 395
	local sprite = self.lastPlacement[instanceKey] -- 396
	if sprite ~= nil then -- 396
		sprite.visible = false -- 398
	end -- 398
end -- 395
function AssetSlotHost.prototype.beginFrame(self) -- 402
	self.visibleThisFrame = {} -- 403
end -- 402
function AssetSlotHost.prototype.tryPlace(self, slotKey, instanceKey, x, y, targetW, targetH, options) -- 406
	if options == nil then -- 406
		options = {} -- 410
	end -- 410
	local staticSlots = ____exports.ASSET_SLOTS -- 412
	local cfg = staticSlots[slotKey] or self.localSlots[slotKey] or sharedDynamicSlots()[slotKey] -- 413
	if cfg == nil or #cfg.paths == 0 or targetW <= 0 or targetH <= 0 then -- 413
		return false -- 415
	end -- 415
	local frame = math.abs(math.floor(options.frame or 0)) % #cfg.paths -- 417
	local path = cfg.paths[frame + 1] -- 418
	local anchorX = type(cfg.anchorX) == "number" and cfg.anchorX or (cfg.anchorX ~= nil and (cfg.anchorX[frame + 1] or 0.5) or 0.5) -- 419
	return self:placeResolvedPath( -- 422
		path, -- 422
		anchorX, -- 422
		cfg.anchorY, -- 422
		cfg.preserveAspect, -- 422
		cfg.smooth == true, -- 422
		instanceKey, -- 422
		x, -- 422
		y, -- 422
		targetW, -- 422
		targetH, -- 422
		options -- 422
	) -- 422
end -- 406
function AssetSlotHost.prototype.tryPlaceRun(self, _actor, _instanceKey, _x, _y, _targetW, _targetH, _cycles, _options, _effort) -- 427
	if _options == nil then -- 427
		_options = {} -- 432
	end -- 432
	if _effort == nil then -- 432
		_effort = 1 -- 433
	end -- 433
	return false -- 437
end -- 427
function AssetSlotHost.prototype.tryPlaceRunTransition(self, actor, instanceKey, x, y, targetW, targetH, cycles, effort, options) -- 441
	if options == nil then -- 441
		options = {} -- 446
	end -- 446
	local phase = math.floor((cycles - math.floor(cycles)) * ____exports.RUN_TRANSITION_PHASES + 0.5) % ____exports.RUN_TRANSITION_PHASES -- 448
	local level = math.max( -- 449
		0, -- 449
		math.min( -- 449
			____exports.RUN_TRANSITION_LEVELS - 1, -- 449
			math.floor(effort * (____exports.RUN_TRANSITION_LEVELS + 1) + 0.5) - 1 -- 449
		) -- 449
	) -- 449
	return self:tryPlaceMotionFrame( -- 450
		RUN_TRANSITIONS[actor], -- 450
		level * ____exports.RUN_TRANSITION_PHASES + phase, -- 450
		instanceKey, -- 451
		x, -- 451
		y, -- 451
		targetW, -- 451
		targetH, -- 451
		options -- 451
	) -- 451
end -- 441
function AssetSlotHost.prototype.tryPlaceSlide(self, _instanceKey, _x, _y, _targetW, _targetH, _progress, _options) -- 454
	if _options == nil then -- 454
		_options = {} -- 458
	end -- 458
	return false -- 461
end -- 454
function AssetSlotHost.prototype.tryPlaceMotionFrame(self, atlas, frame, instanceKey, x, y, targetW, targetH, options) -- 464
	if targetW <= 0 or targetH <= 0 then -- 464
		return false -- 472
	end -- 472
	local ____atlas_1 = atlas -- 474
	local path = ____atlas_1.path -- 474
	local width = ____atlas_1.width -- 474
	local height = ____atlas_1.height -- 474
	local columns = ____atlas_1.columns -- 474
	local col = frame % columns -- 475
	local row = math.floor(frame / columns) -- 476
	local rect = Rect(col * (width + 2 * ATLAS_GUTTER) + ATLAS_GUTTER, row * (height + 2 * ATLAS_GUTTER) + ATLAS_GUTTER, width, height) -- 477
	return self:placeResolvedPath( -- 479
		path, -- 479
		0.5, -- 479
		0, -- 479
		true, -- 479
		false, -- 479
		instanceKey, -- 479
		x, -- 479
		y, -- 479
		targetW, -- 479
		targetH, -- 479
		options, -- 479
		rect -- 479
	) -- 479
end -- 464
function AssetSlotHost.prototype.tryPlaceSheetFrame(self, path, instanceKey, source, x, y, targetW, targetH) -- 483
	if targetW <= 0 or targetH <= 0 then -- 483
		return false -- 488
	end -- 488
	return self:placeResolvedPath( -- 490
		path, -- 490
		0.5, -- 490
		0.5, -- 490
		false, -- 490
		false, -- 490
		instanceKey, -- 490
		x, -- 490
		y, -- 490
		targetW, -- 490
		targetH, -- 490
		{}, -- 490
		source -- 490
	) -- 490
end -- 483
function AssetSlotHost.prototype.tryPlacePath(self, path, instanceKey, x, y, targetW, targetH, options) -- 494
	if options == nil then -- 494
		options = {} -- 498
	end -- 498
	if path == "" or targetW <= 0 or targetH <= 0 then -- 498
		return false -- 501
	end -- 501
	local ____self_placeResolvedPath_4 = self.placeResolvedPath -- 503
	local ____array_3 = __TS__SparseArrayNew(path, options.anchorX or 0.5, options.anchorY or 0.5) -- 503
	local ____options_preserveAspect_2 = options.preserveAspect -- 507
	if ____options_preserveAspect_2 == nil then -- 507
		____options_preserveAspect_2 = false -- 507
	end -- 507
	__TS__SparseArrayPush( -- 507
		____array_3, -- 507
		____options_preserveAspect_2, -- 507
		options.smooth == true, -- 508
		instanceKey, -- 509
		x, -- 510
		y, -- 511
		targetW, -- 512
		targetH, -- 513
		options -- 514
	) -- 514
	return ____self_placeResolvedPath_4( -- 503
		self, -- 503
		__TS__SparseArraySpread(____array_3) -- 503
	) -- 503
end -- 494
function AssetSlotHost.prototype.placeResolvedPath(self, path, anchorX, anchorY, preserveAspect, smooth, instanceKey, x, y, targetW, targetH, options, textureRect) -- 518
	local key = (instanceKey .. ":") .. path -- 529
	local sprite = self.sprites[key] -- 530
	if sprite == nil then -- 530
		if self.unavailable[path] then -- 530
			return false -- 533
		end -- 533
		local divider = (string.find(path, "|", nil, true) or 0) - 1 -- 535
		local file = divider < 0 and path or __TS__StringSlice(path, 0, divider) -- 536
		local ____Content_exist_result_5 -- 537
		if Content:exist(file) then -- 537
			____Content_exist_result_5 = Sprite(path) -- 537
		else -- 537
			____Content_exist_result_5 = nil -- 537
		end -- 537
		local loaded = ____Content_exist_result_5 -- 537
		if loaded == nil then -- 537
			self.unavailable[path] = true -- 539
			return false -- 540
		end -- 540
		if textureRect ~= nil then -- 540
			loaded.size = Size(textureRect.width, textureRect.height) -- 544
		end -- 544
		loaded.filter = smooth and "Anisotropic" or "Point" -- 547
		loaded:addTo(self.container) -- 548
		self.sprites[key] = loaded -- 549
		sprite = loaded -- 550
	end -- 550
	if textureRect ~= nil then -- 550
		sprite.textureRect = textureRect -- 554
	end -- 554
	local scaleY = targetH / math.max(1, textureRect and textureRect.height or sprite.height) -- 556
	local scaleX = preserveAspect and scaleY or targetW / math.max(1, sprite.width) -- 557
	sprite.anchor = Vec2(anchorX, anchorY) -- 558
	sprite.position = textureRect == nil and Vec2( -- 559
		math.floor(x + 0.5), -- 559
		math.floor(y + 0.5) -- 559
	) or Vec2(x, y) -- 559
	sprite.scaleX = (options.facing or 1) < 0 and -scaleX or scaleX -- 560
	sprite.scaleY = options.flipY and -scaleY or scaleY -- 561
	sprite.angle = options.angle or 0 -- 562
	sprite.order = options.layer or 0 -- 563
	local col = options.color or WHITE -- 564
	sprite.color = col -- 565
	local baseA = col.a / 255 -- 566
	local op = options.opacity or 1 -- 567
	sprite.opacity = math.max( -- 568
		0, -- 568
		math.min(1, baseA * op) -- 568
	) -- 568
	sprite.visible = true -- 569
	self.visibleThisFrame[key] = sprite -- 570
	self.lastPlacement[instanceKey] = sprite -- 571
	if self.placeInScene ~= nil then -- 571
		self.placeInScene( -- 573
			sprite, -- 573
			key, -- 573
			instanceKey, -- 573
			x, -- 573
			y -- 573
		) -- 573
	end -- 573
	return true -- 575
end -- 518
function AssetSlotHost.prototype.endFrame(self) -- 578
	for key in pairs(self.visibleLastFrame) do -- 579
		if self.visibleThisFrame[key] == nil then -- 579
			self.visibleLastFrame[key].visible = false -- 581
		end -- 581
	end -- 581
	self.visibleLastFrame = self.visibleThisFrame -- 584
end -- 578
return ____exports -- 578