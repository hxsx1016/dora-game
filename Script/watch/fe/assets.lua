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
	bgFar_escort_ridge = backdrop("bg_escort_ridge", true), -- 164
	bgFar_museum = backdrop("bg_museum_hall", true), -- 165
	title_backdrop = backdrop("title"), -- 166
	soldier_idle = character("soldier_idle"), -- 167
	soldier_run = character({"soldier_run", "soldier_step"}), -- 168
	soldier_roll = character("soldier_roll"), -- 169
	soldier_slide = character({"soldier_slide_0", "soldier_slide_1", "soldier_slide_2", "soldier_slide_3"}), -- 170
	soldier_cover = character("soldier_cover"), -- 171
	soldier_push = character({"soldier_push", "soldier_push_step"}), -- 172
	soldier_hold = character("soldier_hold"), -- 173
	soldier_offer = character("soldier_offer"), -- 174
	soldier_knock = character({"soldier_cover", "soldier_knock"}), -- 175
	soldier_hit = character("soldier_hit"), -- 176
	soldier_fire = character("soldier_fire"), -- 177
	soldier_fire_move = character({"soldier_fire_run", "soldier_fire", "soldier_fire_run_step", "soldier_fire"}), -- 178
	child_idle = character("child_idle"), -- 179
	child_run = character({"child_run", "child_step"}), -- 180
	child_crouch = character({"child_crouch", "child_crouch_step"}), -- 181
	child_fear = character("child_fear"), -- 182
	child_peek = character("child_peek"), -- 183
	child_pull = character({"child_pull", "child_pull_step"}), -- 184
	child_aim = character("child_aim"), -- 185
	child_throw = character("child_throw"), -- 186
	child_knock = character("child_knock"), -- 187
	child_offer = character("child_offer"), -- 188
	enemy_idle = actor("enemy_idle", 0.5), -- 189
	enemy_aim = actor("enemy_aim", 0.51), -- 190
	enemy_down = actor("enemy_down"), -- 191
	enemy_hit = actor("enemy_hit", 0.48), -- 192
	enemy_hd_idle = enemyCharacter("enemy_hd_idle"), -- 193
	enemy_hd_run = enemyCharacter({"enemy_hd_run", "enemy_hd_step"}), -- 194
	enemy_hd_cover = enemyCharacter("enemy_hd_cover"), -- 195
	enemy_hd_hold = enemyCharacter("enemy_hd_hold"), -- 196
	enemy_hd_hit = enemyCharacter("enemy_hd_hit"), -- 197
	enemy_hd_fire = enemyCharacter("enemy_hd_fire"), -- 198
	enemy_hd_fire_move = enemyCharacter({"enemy_hd_fire_run", "enemy_hd_fire", "enemy_hd_fire_run_step", "enemy_hd_fire"}), -- 199
	enemy_hd_fall = {paths = {"assets/art/actors-enemy-fall.clip|knees", "assets/art/actors-enemy-fall.clip|brace", "assets/art/actors-enemy-fall.clip|shoulder", "assets/art/actors-enemy-fall.clip|rest"}, anchorY = 0, preserveAspect = true}, -- 200
	enemy_hd_down = {paths = {"assets/art/enemy_down_hd.png"}, anchorY = 0.28, preserveAspect = false}, -- 210
	scavenger = actor({"scavenger_idle", "scavenger_walk", "scavenger_turn", "scavenger_run"}, {0.52, 0.52, 0.48, 0.52}), -- 211
	dog = actor({"dog_idle", "dog_alert", "dog_run", "dog_sniff"}, {0.5, 0.5, 0.54, 0.58}), -- 212
	prop_cart = clip("cart", 0, false, 0.44), -- 213
	prop_bottle = clip("bottle", 0.5, true), -- 214
	prop_tower_door = clip("door"), -- 215
	prop_lantern = clip("lantern", 0.5, true), -- 216
	prop_table = clip("table"), -- 217
	prop_compass = clip("compass", 0.5, true), -- 218
	prop_winch = clip("winch", 0.5, true), -- 219
	wall = clip("wall"), -- 220
	cover_wood = clip("cover_wood"), -- 221
	cover_stone = clip("cover_stone"), -- 222
	fence = clip("fence"), -- 223
	slab = clip("slab"), -- 224
	eaves = clip("eaves"), -- 225
	pine = clip("pine"), -- 226
	grass = clip("grass"), -- 227
	grass_low = clip("grass_low"), -- 228
	stone_chips = clip("stone_chips", 0.5, true), -- 229
	ui_corner = clip("ui_corner"), -- 230
	ui_corner_c = clip("ui_corner", 0.5, false), -- 231
	ui_paper = clip("paper", 0.5), -- 232
	ink_ribbon_sweep = inkClip("ink_ribbon_sweep"), -- 233
	ink_mist_curve = inkClip("ink_mist_curve"), -- 234
	ink_veil_strip = inkClip("ink_veil_strip"), -- 235
	ink_hairline = inkClip("ink_hairline"), -- 236
	ink_bamboo_slip = inkClip("ink_bamboo_slip"), -- 237
	ink_bamboo_slot = inkClip("ink_bamboo_slot"), -- 238
	ink_frame_mask = inkClip("ink_frame_mask"), -- 239
	ink_vstream = inkClip("ink_vstream"), -- 240
	ink_knot_ornament = inkClip("ink_knot_ornament"), -- 241
	ink_corner_fine = inkClip("ink_corner_fine"), -- 242
	ink_seal_slender = inkClip("ink_seal_slender"), -- 243
	ink_blossom_dot = inkClip("ink_blossom_dot"), -- 244
	ink_enso_fine = inkClip("ink_enso_fine"), -- 245
	ink_petal_mist = inkClip("ink_petal_mist"), -- 246
	ink_song_paper = inkClip("ink_song_paper"), -- 247
	brand_game_logo_h = {paths = {"assets/art/brand/game_logo_h.png"}, anchorY = 0.5, preserveAspect = true, smooth = true}, -- 248
	brand_game_logo_v = {paths = {"assets/art/brand/game_logo_v.png"}, anchorY = 0.5, preserveAspect = true, smooth = true}, -- 249
	brand_team_logo = {paths = {"assets/art/brand/team_logo_dark.png"}, anchorY = 0.5, preserveAspect = true, smooth = true}, -- 250
	brand_team_badge = {paths = {"assets/art/brand/team_badge.png"}, anchorY = 0.5, preserveAspect = true, smooth = true}, -- 251
	slide_p01_01 = slide("p01_01_curtain"), -- 253
	slide_p01_02 = slide("p01_02_hand"), -- 254
	slide_p01_03 = slide("p01_03_door"), -- 255
	slide_p02_01 = slide("p02_01_shadows"), -- 256
	slide_p02_02 = slide("p02_02_cut"), -- 257
	slide_p02_03 = slide("p02_03_bowl_roll"), -- 258
	slide_p02_04 = slide("p02_04_bowl_stop"), -- 259
	slide_p02_05 = slide("p02_05_cabinet"), -- 260
	slide_cuff_p03_01 = slide("cuff_p03_01"), -- 261
	slide_cuff_p03_02 = slide("cuff_p03_02"), -- 262
	slide_cuff_p03_03 = slide("cuff_p03_03"), -- 263
	slide_cuff_p03_04 = slide("cuff_p03_04"), -- 264
	slide_cuff_p05_01 = slide("cuff_p05_01"), -- 265
	slide_cuff_p05_02 = slide("cuff_p05_02"), -- 266
	slide_cuff_p05_03 = slide("cuff_p05_03"), -- 267
	slide_cuff_p05_04 = slide("cuff_p05_04"), -- 268
	slide_cuff_g05_01 = slide("cuff_g05_01"), -- 269
	slide_cuff_g05_02 = slide("cuff_g05_02"), -- 270
	slide_cuff_g05_03 = slide("cuff_g05_03"), -- 271
	slide_cuff_g05_04 = slide("cuff_g05_04"), -- 272
	slide_gate_01 = {paths = {"assets/art/slides/gate_stage_01.png"}, anchorY = 0, preserveAspect = false}, -- 273
	slide_gate_02 = {paths = {"assets/art/slides/gate_stage_02.png"}, anchorY = 0, preserveAspect = false}, -- 274
	slide_gate_03 = {paths = {"assets/art/slides/gate_stage_03.png"}, anchorY = 0, preserveAspect = false}, -- 275
	slide_gate_04 = {paths = {"assets/art/slides/gate_stage_04.png"}, anchorY = 0, preserveAspect = false}, -- 276
	slide_tower_porch_f03_closed = slide("tower_porch_f03_closed"), -- 277
	slide_tower_porch_f03_open = slide("tower_porch_f03_open"), -- 278
	slide_tower_porch_m03_closed = slide("tower_porch_m03_closed"), -- 279
	slide_tower_porch_m03_open = slide("tower_porch_m03_open"), -- 280
	slide_tower_room_f03_cold = slide("tower_room_f03_cold"), -- 281
	slide_tower_room_f03_lit = slide("tower_room_f03_lit"), -- 282
	slide_tower_room_m03_warm = slide("tower_room_m03_warm"), -- 283
	slide_tower_interior_live = {paths = {"assets/art/slides/tower_interior_live.png"}, anchorY = 0, preserveAspect = false}, -- 284
	slide_e01_well = slide("e01_01_well"), -- 285
	slide_e01_compass = slide("e01_02_compass"), -- 286
	slide_e01_vitrine = slide("e01_03_vitrine"), -- 287
	slide_e02_museum_hall = {paths = {"assets/art/slides/e02_museum_hall.png"}, anchorY = 0, preserveAspect = false}, -- 288
	slide_e02_window_dawn = slide("e02_window_dawn"), -- 289
	slide_e02_return_cabinet = slide("e02_return_cabinet"), -- 290
	slide_f01_sewing = slide("f01_sewing_memory"), -- 291
	slide_m02_lantern_gun = slide("m02_handover_lantern"), -- 292
	slide_m02_echo_gun = slide("m02_handover_echo"), -- 293
	fe_carry_idle = feClip("carry_idle", 0, true, 0.5), -- 295
	fe_carry_walk = feClip({"carry_walk_a", "carry_idle", "carry_walk_b", "carry_idle"}, 0, true, {0.5, 0.5, 0.5, 0.5}), -- 296
	fe_carry_reload = feClip("carry_reload", 0, true, 0.48), -- 297
	fe_soldier_kneel_mount = feClip("soldier_kneel_mount", 0, true, 0.5), -- 298
	fe_child_listen_door = feClip("child_listen_door", 0, true, 0.5), -- 299
	fe_soldier_hand_hold = feClip("soldier_hand_hold", 0, true, 0.5), -- 300
	fe_tower_guard_lantern = feClip("tower_guard_lantern", 0, true, 0.5), -- 301
	fe_tower_brush_hand = feClip("tower_brush_hand", 0.08, true, 0.06), -- 302
	fe_reload_hand_tap = feClip("reload_hand_tap", 0.9, true, 0.14), -- 303
	fe_reload_hand_trace = feClip("reload_hand_trace", 0.58, true, 0.92), -- 304
	fe_tower_cuff_rest = feClip("tower_cuff_rest", 0.5, true, 0.05), -- 305
	fe_tower_bowl_solo = feClip("tower_bowl_solo", 0.25, true, 0.5), -- 306
	fe_tower_bowl_hands = feClip("tower_bowl_hands", 0.4, true, 0.5), -- 307
	fe_tower_pouch_note = feClip("tower_pouch_note", 0.42, true, 0.5), -- 308
	fe_tower_lantern_detail = feClip("tower_lantern_detail", 0.14, true, 0.5), -- 309
	fe_basin_flat = feClip("prop_basin_flat", 0, true, 0.5), -- 310
	fe_basin_tilt = feClip("prop_basin_tilt", 0, true, 0.5), -- 311
	fe_well_rim = feClip("prop_well_rim", 0, true, 0.5), -- 312
	fe_outside_arch = feClip("prop_outside_arch", 0, false, 0.5), -- 313
	fe_straw_target = feClip("prop_straw_target", 0, true, 0.5), -- 314
	fe_workbench = feClip("prop_workbench", 0, false, 0.5), -- 315
	fe_bottle_rack = feClip("prop_bottle_rack", 0, true, 0.5), -- 316
	fe_braced_shield = feClip("prop_braced_shield", 0, true, 0.5), -- 317
	fe_weapon_lantern_gun = feClip("weapon_lantern_gun", 0.5, true, 0.5), -- 318
	fe_weapon_echo_gun = feClip("weapon_echo_gun", 0.5, true, 0.5), -- 319
	fe_lamp_bracket = feClip("prop_lamp_bracket", 0, true, 0.5), -- 320
	fe_icon_wood_tally = feClip("icon_wood_tally", 0.5, true, 0.5), -- 321
	fe_icon_bell_tally = feClip("icon_bell_tally", 0.5, true, 0.5), -- 322
	fe_gear_rattan_shield = feClip("gear_rattan_shield", 0.5, true, 0.5), -- 323
	fe_root_arch = feClip("prop_root_arch", 0, false, 0.5), -- 324
	fe_culvert_grate = feClip("prop_culvert_grate", 0, false, 0.5), -- 325
	fe_red_cloth = feClip({"prop_red_cloth_01", "prop_red_cloth_02", "prop_red_cloth_03"}, 0.5, true, 0.9), -- 326
	fe_vfx_muzzle = feClip({"vfx_muzzle_01", "vfx_muzzle_02", "vfx_muzzle_03"}, 0.5, true, 0.12), -- 327
	fe_vfx_hit_spark = feClip({"vfx_hit_spark_01", "vfx_hit_spark_02", "vfx_hit_spark_03"}, 0.5, true, 0.5), -- 328
	fe_vfx_smoke = feClip({"vfx_smoke_01", "vfx_smoke_02", "vfx_smoke_03", "vfx_smoke_04"}, 0.5, true, 0.5), -- 329
	fe_vfx_steam = feClip({"vfx_steam_01", "vfx_steam_02", "vfx_steam_03"}, 0, true, 0.5), -- 330
	fe_vfx_creek_reflect = feClip({"vfx_creek_reflect_01", "vfx_creek_reflect_02", "vfx_creek_reflect_03"}, 0.5, false, 0.5), -- 331
	fe_glyph_bell = feClip("glyph_bell", 0.5, true, 0.5), -- 332
	fe_glyph_lamp = feClip("glyph_lamp", 0.5, true, 0.5), -- 333
	fe_glyph_push = feClip("glyph_push", 0.5, true, 0.5), -- 334
	fe_ground_brick = feClip("ground_brick_patch", 0, false, 0.5), -- 335
	fe_ground_soft = feClip("ground_soft_patch", 0, false, 0.5), -- 336
	fe_pillar_wood = feClip("pillar_wood", 0, false, 0.5), -- 337
	fe_beam_wood = feClip("beam_wood", 0, false, 0.5), -- 338
	fe_road_stone = feClip("road_stone", 0, false, 0.5), -- 339
	fe_fg_table_top = feClip("fg_table_top", 1, false, 0.5), -- 340
	fe_fg_table_leg = feClip("fg_table_leg", 1, false, 0.5), -- 341
	fe_fg_pine_bough = feClip("fg_pine_bough", 1, false, 1) -- 342
} -- 342
local WHITE = Color(255, 255, 255, 255) -- 345
--- 并行分支动态注册资源槽（与静态 ASSET_SLOTS 隔离，不破坏 verify-integration 全量槽位断言）。
-- 挂在 package.loaded 共享表上，避免不同 Dora 编译版本以 "Script.watch.*" 与 "watch.*" 双路径加载时产生双份表。
local function sharedDynamicSlots() -- 351
	local g = _G -- 352
	local ____temp_0 -- 353
	if g.package ~= nil then -- 353
		____temp_0 = g.package.loaded -- 353
	else -- 353
		____temp_0 = nil -- 353
	end -- 353
	local loaded = ____temp_0 -- 353
	if loaded ~= nil then -- 353
		local existing = loaded["watch.fe.dynamic_slots"] -- 355
		if existing ~= nil and type(existing) == "table" then -- 355
			return existing -- 357
		end -- 357
		local created = {} -- 359
		loaded["watch.fe.dynamic_slots"] = created -- 360
		return created -- 361
	end -- 361
	return FALLBACK_DYNAMIC_SLOTS -- 363
end -- 351
FALLBACK_DYNAMIC_SLOTS = {} -- 366
--- 全局动态注册贴图/图集槽位，供 Wave 1/2 插件零冲突挂载新资源
function ____exports.registerDynamicSlot(key, cfg) -- 369
	sharedDynamicSlots()[key] = cfg -- 370
end -- 369
function ____exports.unregisterDynamicSlot(key) -- 373
	__TS__Delete( -- 374
		sharedDynamicSlots(), -- 374
		key -- 374
	) -- 374
end -- 373
____exports.AssetSlotHost = __TS__Class() -- 377
local AssetSlotHost = ____exports.AssetSlotHost -- 377
AssetSlotHost.name = "AssetSlotHost" -- 377
function AssetSlotHost.prototype.____constructor(self, parent, order, placeInScene) -- 386
	self.placeInScene = placeInScene -- 386
	self.sprites = {} -- 379
	self.unavailable = {} -- 380
	self.lastPlacement = {} -- 381
	self.visibleLastFrame = {} -- 382
	self.visibleThisFrame = {} -- 383
	self.localSlots = {} -- 384
	self.container = Node() -- 387
	self.container.order = order -- 388
	self.container:addTo(parent) -- 389
end -- 386
function AssetSlotHost.prototype.registerDynamicSlot(self, key, cfg) -- 393
	self.localSlots[key] = cfg -- 394
end -- 393
function AssetSlotHost.prototype.currentSprite(self, instanceKey, path) -- 398
	return self.visibleThisFrame[(instanceKey .. ":") .. path] -- 399
end -- 398
function AssetSlotHost.prototype.hideLastPlacement(self, instanceKey) -- 403
	local sprite = self.lastPlacement[instanceKey] -- 404
	if sprite ~= nil then -- 404
		sprite.visible = false -- 406
	end -- 406
end -- 403
function AssetSlotHost.prototype.beginFrame(self) -- 410
	self.visibleThisFrame = {} -- 411
end -- 410
function AssetSlotHost.prototype.tryPlace(self, slotKey, instanceKey, x, y, targetW, targetH, options) -- 414
	if options == nil then -- 414
		options = {} -- 418
	end -- 418
	local staticSlots = ____exports.ASSET_SLOTS -- 420
	local cfg = staticSlots[slotKey] or self.localSlots[slotKey] or sharedDynamicSlots()[slotKey] -- 421
	if cfg == nil or #cfg.paths == 0 or targetW <= 0 or targetH <= 0 then -- 421
		return false -- 423
	end -- 423
	local frame = math.abs(math.floor(options.frame or 0)) % #cfg.paths -- 425
	local path = cfg.paths[frame + 1] -- 426
	local anchorX = type(cfg.anchorX) == "number" and cfg.anchorX or (cfg.anchorX ~= nil and (cfg.anchorX[frame + 1] or 0.5) or 0.5) -- 427
	return self:placeResolvedPath( -- 430
		path, -- 430
		anchorX, -- 430
		cfg.anchorY, -- 430
		cfg.preserveAspect, -- 430
		cfg.smooth == true, -- 430
		instanceKey, -- 430
		x, -- 430
		y, -- 430
		targetW, -- 430
		targetH, -- 430
		options -- 430
	) -- 430
end -- 414
function AssetSlotHost.prototype.tryPlaceRun(self, actor, instanceKey, x, y, targetW, targetH, cycles, options, effort) -- 435
	if options == nil then -- 435
		options = {} -- 440
	end -- 440
	if effort == nil then -- 440
		effort = 1 -- 441
	end -- 441
	if effort < 1 and self:tryPlaceRunTransition( -- 441
		actor, -- 443
		instanceKey, -- 443
		x, -- 443
		y, -- 443
		targetW, -- 443
		targetH, -- 443
		cycles, -- 443
		effort, -- 443
		options -- 443
	) then -- 443
		return true -- 444
	end -- 444
	local frame = math.floor((cycles - math.floor(cycles)) * ____exports.RUN_FRAME_COUNT) -- 446
	return self:tryPlaceMotionFrame( -- 447
		RUN_ATLASES[actor], -- 447
		frame, -- 447
		instanceKey, -- 447
		x, -- 447
		y, -- 447
		targetW, -- 447
		targetH, -- 447
		options -- 447
	) -- 447
end -- 435
function AssetSlotHost.prototype.tryPlaceRunTransition(self, actor, instanceKey, x, y, targetW, targetH, cycles, effort, options) -- 451
	if options == nil then -- 451
		options = {} -- 456
	end -- 456
	local phase = math.floor((cycles - math.floor(cycles)) * ____exports.RUN_TRANSITION_PHASES + 0.5) % ____exports.RUN_TRANSITION_PHASES -- 458
	local level = math.max( -- 459
		0, -- 459
		math.min( -- 459
			____exports.RUN_TRANSITION_LEVELS - 1, -- 459
			math.floor(effort * (____exports.RUN_TRANSITION_LEVELS + 1) + 0.5) - 1 -- 459
		) -- 459
	) -- 459
	return self:tryPlaceMotionFrame( -- 460
		RUN_TRANSITIONS[actor], -- 460
		level * ____exports.RUN_TRANSITION_PHASES + phase, -- 460
		instanceKey, -- 461
		x, -- 461
		y, -- 461
		targetW, -- 461
		targetH, -- 461
		options -- 461
	) -- 461
end -- 451
function AssetSlotHost.prototype.tryPlaceSlide(self, instanceKey, x, y, targetW, targetH, progress, options) -- 464
	if options == nil then -- 464
		options = {} -- 468
	end -- 468
	local frame = math.max( -- 470
		0, -- 470
		math.min( -- 470
			____exports.SLIDE_FRAME_COUNT - 1, -- 470
			math.floor(progress * ____exports.SLIDE_FRAME_COUNT) -- 470
		) -- 470
	) -- 470
	return self:tryPlaceMotionFrame( -- 471
		SLIDE_ATLAS, -- 471
		frame, -- 471
		instanceKey, -- 471
		x, -- 471
		y, -- 471
		targetW, -- 471
		targetH, -- 471
		options -- 471
	) -- 471
end -- 464
function AssetSlotHost.prototype.tryPlaceMotionFrame(self, atlas, frame, instanceKey, x, y, targetW, targetH, options) -- 474
	if targetW <= 0 or targetH <= 0 then -- 474
		return false -- 482
	end -- 482
	local ____atlas_1 = atlas -- 484
	local path = ____atlas_1.path -- 484
	local width = ____atlas_1.width -- 484
	local height = ____atlas_1.height -- 484
	local columns = ____atlas_1.columns -- 484
	local col = frame % columns -- 485
	local row = math.floor(frame / columns) -- 486
	local rect = Rect(col * (width + 2 * ATLAS_GUTTER) + ATLAS_GUTTER, row * (height + 2 * ATLAS_GUTTER) + ATLAS_GUTTER, width, height) -- 487
	return self:placeResolvedPath( -- 489
		path, -- 489
		0.5, -- 489
		0, -- 489
		true, -- 489
		false, -- 489
		instanceKey, -- 489
		x, -- 489
		y, -- 489
		targetW, -- 489
		targetH, -- 489
		options, -- 489
		rect -- 489
	) -- 489
end -- 474
function AssetSlotHost.prototype.tryPlaceSheetFrame(self, path, instanceKey, source, x, y, targetW, targetH) -- 493
	if targetW <= 0 or targetH <= 0 then -- 493
		return false -- 498
	end -- 498
	return self:placeResolvedPath( -- 500
		path, -- 500
		0.5, -- 500
		0.5, -- 500
		false, -- 500
		false, -- 500
		instanceKey, -- 500
		x, -- 500
		y, -- 500
		targetW, -- 500
		targetH, -- 500
		{}, -- 500
		source -- 500
	) -- 500
end -- 493
function AssetSlotHost.prototype.tryPlacePath(self, path, instanceKey, x, y, targetW, targetH, options) -- 504
	if options == nil then -- 504
		options = {} -- 508
	end -- 508
	if path == "" or targetW <= 0 or targetH <= 0 then -- 508
		return false -- 511
	end -- 511
	local ____self_placeResolvedPath_4 = self.placeResolvedPath -- 513
	local ____array_3 = __TS__SparseArrayNew(path, options.anchorX or 0.5, options.anchorY or 0.5) -- 513
	local ____options_preserveAspect_2 = options.preserveAspect -- 517
	if ____options_preserveAspect_2 == nil then -- 517
		____options_preserveAspect_2 = false -- 517
	end -- 517
	__TS__SparseArrayPush( -- 517
		____array_3, -- 517
		____options_preserveAspect_2, -- 517
		options.smooth == true, -- 518
		instanceKey, -- 519
		x, -- 520
		y, -- 521
		targetW, -- 522
		targetH, -- 523
		options -- 524
	) -- 524
	return ____self_placeResolvedPath_4( -- 513
		self, -- 513
		__TS__SparseArraySpread(____array_3) -- 513
	) -- 513
end -- 504
function AssetSlotHost.prototype.placeResolvedPath(self, path, anchorX, anchorY, preserveAspect, smooth, instanceKey, x, y, targetW, targetH, options, textureRect) -- 528
	local key = (instanceKey .. ":") .. path -- 539
	local sprite = self.sprites[key] -- 540
	if sprite == nil then -- 540
		if self.unavailable[path] then -- 540
			return false -- 543
		end -- 543
		local divider = (string.find(path, "|", nil, true) or 0) - 1 -- 545
		local file = divider < 0 and path or __TS__StringSlice(path, 0, divider) -- 546
		local ____Content_exist_result_5 -- 547
		if Content:exist(file) then -- 547
			____Content_exist_result_5 = Sprite(path) -- 547
		else -- 547
			____Content_exist_result_5 = nil -- 547
		end -- 547
		local loaded = ____Content_exist_result_5 -- 547
		if loaded == nil then -- 547
			self.unavailable[path] = true -- 549
			return false -- 550
		end -- 550
		if textureRect ~= nil then -- 550
			loaded.size = Size(textureRect.width, textureRect.height) -- 554
		end -- 554
		loaded.filter = smooth and "Anisotropic" or "Point" -- 557
		loaded:addTo(self.container) -- 558
		self.sprites[key] = loaded -- 559
		sprite = loaded -- 560
	end -- 560
	if textureRect ~= nil then -- 560
		sprite.textureRect = textureRect -- 564
	end -- 564
	local scaleY = targetH / math.max(1, textureRect and textureRect.height or sprite.height) -- 566
	local scaleX = preserveAspect and scaleY or targetW / math.max(1, sprite.width) -- 567
	sprite.anchor = Vec2(anchorX, anchorY) -- 568
	sprite.position = textureRect == nil and Vec2( -- 569
		math.floor(x + 0.5), -- 569
		math.floor(y + 0.5) -- 569
	) or Vec2(x, y) -- 569
	sprite.scaleX = (options.facing or 1) < 0 and -scaleX or scaleX -- 570
	sprite.scaleY = options.flipY and -scaleY or scaleY -- 571
	sprite.angle = options.angle or 0 -- 572
	sprite.order = options.layer or 0 -- 573
	local col = options.color or WHITE -- 574
	sprite.color = col -- 575
	local baseA = col.a / 255 -- 576
	local op = options.opacity or 1 -- 577
	sprite.opacity = math.max( -- 578
		0, -- 578
		math.min(1, baseA * op) -- 578
	) -- 578
	sprite.visible = true -- 579
	self.visibleThisFrame[key] = sprite -- 580
	self.lastPlacement[instanceKey] = sprite -- 581
	if self.placeInScene ~= nil then -- 581
		self.placeInScene( -- 583
			sprite, -- 583
			key, -- 583
			instanceKey, -- 583
			x, -- 583
			y -- 583
		) -- 583
	end -- 583
	return true -- 585
end -- 528
function AssetSlotHost.prototype.endFrame(self) -- 588
	for key in pairs(self.visibleLastFrame) do -- 589
		if self.visibleThisFrame[key] == nil then -- 589
			self.visibleLastFrame[key].visible = false -- 591
		end -- 591
	end -- 591
	self.visibleLastFrame = self.visibleThisFrame -- 594
end -- 588
return ____exports -- 588