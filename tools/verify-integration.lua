-- Integration regression: HD aim mapping, menu input, assets and event queue.
local Dora = require("Dora")
local new = require("lualib_bundle").__TS__New
local rooms = require("Script.watch.rooms")
local play = require("Script.watch.play")
local Input = require("Script.watch.input").Input
local Frontend = require("Script.watch.fe.frontend").WatchFrontend
local Adapter = require("Script.watch.fe.adapter").PlayAdapter
local assets = require("Script.watch.fe.assets")

local pass = 0
local function check(tag, condition)
    assert(condition, "FAIL integration: " .. tag)
    pass = pass + 1
    print("PASS integration: " .. tag)
end
local function eventOf(p, name)
    for _, event in ipairs(p.events) do
        if event.name == name then return event end
    end
end

local root = Dora.Node()
local fe = new(Frontend, root)
local input = new(Input)
input.inside = true
input.mx, input.my, input.mdx, input.mdy = 130, 290, 0, 0

-- A stationary mouse must not steal keyboard selection; clicking still works.
fe.menus:onKeyEvent("Down")
fe:renderMenu(1 / 60, input, 1280, 720)
check("keyboard selection survives stationary mouse", fe.menus.selected == 1)
fe.menus:onKeyEvent("Return")
local action = fe:renderMenu(1 / 60, input, 1280, 720)
check("keyboard confirms selected chapter button", action.type == "openChapters")
fe.menus:resetInput()
input.fire.pressed = true
action = fe:renderMenu(1 / 60, input, 1280, 720)
check("click uses visible title button", action.type == "start")
input.fire.pressed = false

local p = new(play.Play, rooms.CHECKPOINT_ROOM)
p.paused = true
fe.screen = "play"
fe.menus:openPause()
fe.menus:onKeyEvent("Escape")
check("Escape resumes pause menu", fe:renderPlay(1 / 60, p, input, 1280, 720).type == "resume")
fe.menus:openChapters(2)
fe.screen = "chapters"
fe.menus:onKeyEvent("Escape")
check("chapter back returns to paused game", fe:renderMenu(1 / 60, input, 1280, 720).type == "backPause")
fe.menus:openChapters(rooms.roomIndexByKey("tower"), "")
fe.menus:onKeyEvent("Return")
action = fe:renderMenu(1 / 60, input, 1280, 720)
check("tower without a settled route defaults to the child chapter", action.type == "jump" and action.route == "child")
fe.screen = "controls"
check("ink controls page renders", fe:renderMenu(1 / 60, input, 1280, 720).type == "none")

-- The HD camera projection feeds both shooting and bottle aiming.
p = new(play.Play, rooms.STREET_ROOM)
fe:bindPlay(p, 1920, 1080)
p.aimX, p.aimY = fe.cam:sx(580), fe.cam:sy(70)
input.fire.pressed = true
p:update(play.STEP, input)
input.fire.pressed = false
local shot = eventOf(p, "shotResolved")
check("HD shot maps both axes", shot and math.abs(shot.data.aimX - 580) < 0.001 and math.abs(shot.data.aimY - 70) < 0.001)

p = new(play.Play, rooms.VILLAGE_ROOM)
p.hasBottle = true
fe:bindPlay(p, 1920, 1080)
p.aimX, p.aimY = fe.cam:sx(608), fe.cam:sy(0)
input.aim.held = true
for _ = 1, 10 do p:update(play.STEP, input) end
check("HD bottle preview maps target", math.abs(p.bottleAimX - 608) < 0.001)
input.aim.held, input.aim.released = false, true
p:update(play.STEP, input)
input.aim.released = false
local thrown = eventOf(p, "bottleThrown")
check("HD bottle throw shares preview target", thrown and math.abs(thrown.data.targetX - 608) < 0.001)
for _ = 1, 40 do p:update(play.STEP, input) end
check("HD bottle lands at preview", math.abs(p.bottleLandX - 608) < 0.001)

-- Every asset slot and animation frame must load, including new actors and ink UI.
local host = new(assets.AssetSlotHost, root, 0)
local frames = 0
for key, cfg in pairs(assets.ASSET_SLOTS) do
    for frame = 0, #cfg.paths - 1 do
        assert(host:tryPlace(key, key .. frame, 0, 0, 32, 32, {frame = frame}), "Missing asset " .. cfg.paths[frame + 1])
        frames = frames + 1
    end
end
check("all asset frames load (" .. frames .. ")", frames > 80)

-- Sample both complete cycles using the same node from the first to the last cel.
for _, runner in ipairs({
    { kind = "soldier", file = "zhoushu-run.png", w = 180, h = 200 },
    { kind = "child", file = "xiaoman-run.png", w = 144, h = 164 },
}) do
    local key = "runner:assets/art/" .. runner.file
    local original
    local valid = assets.RUN_FRAME_COUNT == 160
    for index = 0, assets.RUN_FRAME_COUNT - 1 do
        host:beginFrame()
        assert(host:tryPlaceRun(runner.kind, "runner", 164.25, 120, 38, 90, (index + 0.5) / assets.RUN_FRAME_COUNT))
        host:endFrame()
        local sprite = host.visibleLastFrame[key]
        original = original or sprite
        local rect = sprite.textureRect
        valid = valid and sprite == original
            and rect.x == 2 + (index % 10) * (runner.w + 4)
            and rect.y == 2 + math.floor(index / 10) * (runner.h + 4)
            and sprite.width == runner.w and sprite.height == runner.h
    end
    check(runner.kind .. " loads all 160 frames without allocating a node per cel", valid)
    host:beginFrame()
    host:tryPlaceRun(runner.kind, "runner", 164.25, 120, 38, 90, 1, {facing = -1})
    host:endFrame()
    check(runner.kind .. " wraps back to the first cel with the same ground anchor",
        original.textureRect.x == 2 and original.textureRect.y == 2
        and original.position.x == 164.25 and original.position.y == 120 and original.scaleX < 0)

    local transitionKey = "runner:assets/art/" .. runner.file:gsub("%.png$", "-transition.png")
    local transitionNode
    local distinct = assets.RUN_TRANSITION_PHASES == 8 and assets.RUN_TRANSITION_LEVELS == 12
    for level = 1, assets.RUN_TRANSITION_LEVELS do
        for phase = 0, assets.RUN_TRANSITION_PHASES - 1 do
            host:beginFrame()
            assert(host:tryPlaceRun(runner.kind, "runner", 164.25, 120, 38, 90,
                phase / assets.RUN_TRANSITION_PHASES, {facing = -1}, level / (assets.RUN_TRANSITION_LEVELS + 1)))
            host:endFrame()
            local sprite = host.visibleLastFrame[transitionKey]
            transitionNode = transitionNode or sprite
            local rect = sprite.textureRect
            distinct = distinct and sprite == transitionNode and sprite.scaleX < 0 and sprite.position.y == 120
                and rect.x == 2 + phase * (runner.w + 4)
                and rect.y == 2 + (level - 1) * (runner.h + 4)
        end
    end
    check(runner.kind .. " loads all 96 start and stop cels on one anchored node", distinct)
end

do
    local node
    local valid = assets.SLIDE_FRAME_COUNT == 64
    for frame = 0, assets.SLIDE_FRAME_COUNT - 1 do
        host:beginFrame()
        assert(host:tryPlaceSlide("slider", 162.5, 120, 34, 90, (frame + 0.5) / assets.SLIDE_FRAME_COUNT))
        host:endFrame()
        local sprite = host.visibleLastFrame["slider:assets/art/zhoushu-slide.png"]
        node = node or sprite
        local rect = sprite.textureRect
        valid = valid and sprite == node and sprite.position.y == 120
            and rect.x == 2 + (frame % 8) * 304 and rect.y == 2 + math.floor(frame / 8) * 202
    end
    check("64 slide cels share the same sprite and ground anchor", valid)
end

do
    local mover = new(play.Play, rooms.STREET_ROOM)
    local i = new(Input)
    mover.player.onGround = true
    fe:bindPlay(mover, 1280, 720)
    fe.screen = "play"
    local function renderTick()
        mover:update(play.STEP, i)
        fe:renderPlay(play.STEP, mover, i, 1280, 720)
    end
    local transitionPath = "actor_soldier:assets/art/zhoushu-run-transition.png"
    i.moveX = 1
    renderTick()
    local start = fe.worldArt.visibleLastFrame[transitionPath]
    check("initial movement renders a short first stride", start ~= nil and start.visible)
    for _ = 1, 7 do renderTick() end
    local running = fe.worldArt.visibleLastFrame["actor_soldier:assets/art/zhoushu-run.png"]
    check("continuous movement reaches the full running cycle", running ~= nil and running.visible and not start.visible)
    local gait = fe.actors.playerStride
    local before = gait.cycle
    local beforeX = mover.player.x
    for _ = 1, 4 do mover:update(play.STEP, i) end
    fe:renderPlay(4 * play.STEP, mover, i, 1280, 720)
    local expected = (before + (mover.player.x - beforeX) / (mover.player.h * 1.32)) % 1
    check("four simulation steps advance the gait by the measured distance", math.abs(gait.cycle - expected) < 1e-8)
    local rect = running.textureRect
    mover.paused = true
    fe:renderPlay(play.STEP, mover, i, 1280, 720)
    check("pause freezes the running pose", running.textureRect.x == rect.x and running.textureRect.y == rect.y)
    mover.paused = false
    local runSpeed = mover.player.vx
    i.moveX = 0
    renderTick()
    check("releasing movement slows the grounded runner", mover.player.vx > 0 and mover.player.vx < runSpeed)
    for _ = 1, 4 do
        if mover.player.vx == 0 then break end
        renderTick()
    end
    local brakePath = "actor_soldier:assets/art/actors_zhoushu_anim.clip|zs_brake_"
    local plant = fe.worldArt.visibleLastFrame[brakePath .. "0"]
    check("stopping switches from running to a planted recovery", mover.player.vx == 0
        and plant ~= nil and plant.visible and not running.visible and not start.visible)
    local plantedCycle = gait.cycle
    local settle
    for _ = 1, 8 do
        renderTick()
        settle = fe.worldArt.visibleLastFrame[brakePath .. "1"]
        if settle then break end
    end
    check("braking settles without advancing the step", settle ~= nil and settle.visible
        and not plant.visible and gait.cycle == plantedCycle)
    for _ = 1, 8 do renderTick() end
    check("recovery ends at the standing pose", not settle.visible and gait.cycle == plantedCycle
        and fe.worldArt.visibleLastFrame["actor_soldier:assets/art/actors-hd.clip|soldier_idle"] ~= nil)

    local slidePath = "actor_soldier:assets/art/zhoushu-slide.png"
    local frames, last = 0, -1
    mover.player.depth = 32
    for frame = 0, 41 do
        if frame % 2 == 0 then
            mover.player.rollT = 0.35 - frame * play.STEP / 2
            mover.ticks = mover.ticks + 1
            mover.player.x = mover.player.x + 4
        end
        fe:renderPlay(play.STEP / 2, mover, i, 1280, 720)
        local sprite = fe.worldArt.visibleLastFrame[slidePath]
        local sample = sprite.textureRect
        local cel = (sample.x - 2) / 304 + 8 * (sample.y - 2) / 202
        if cel > last then frames = frames + 1 end
        last = cel
        if frame == 20 then
            local dust = fe.actors.slideDust[1]
            check("dust keeps ground height and lane depth for camera projection", dust ~= nil
                and dust.y == mover.player.y and dust.depth == mover.player.depth)
            mover.paused = true
            fe:renderPlay(0.12, mover, i, 1280, 720)
            check("pause freezes the interpolated slide pose", sprite.textureRect.x == sample.x
                and sprite.textureRect.y == sample.y)
            mover.paused = false
        end
    end
    check("at 120 Hz the slide advances on all 42 renders across 21 play ticks", frames == 42 and last >= 61)
    mover.player.rollT = 0
    renderTick()
    check("the slide finishes on the original play tick", fe.worldArt.visibleLastFrame[slidePath] == nil)
end

-- Gameplay can change ground contact while hitstop freezes the animation clock.
for _, room in ipairs({rooms.STREET_ROOM, rooms.VILLAGE_ROOM}) do
    local mover = new(play.Play, room)
    mover.player.onGround = true
    fe:bindPlay(mover, 1280, 720)
    local ribbons = fe.actors.ribbons
    local method = mover.childMode and "impulseChild" or "impulseSoldier"
    local original, pulses = ribbons[method], 0
    ribbons[method] = function(self, ...)
        pulses = pulses + 1
        return original(self, ...)
    end
    for _, grounded in ipairs({false, true}) do
        mover.player.onGround = grounded
        mover.player.vy = grounded and 0 or 160
        pulses = 0
        for _ = 1, 4 do fe.actors:update(0, mover, fe.cam, false) end
        local frozenPulses = pulses
        for _ = 1, 2 do fe.actors:update(play.STEP, mover, fe.cam, false) end
        check(room.key .. (grounded and " landing" or " jump") .. " applies one ribbon impulse after hitstop",
            frozenPulses == 0 and pulses == 1)
    end
    ribbons[method] = original
end

-- A lethal gate hit restores HP immediately and waits at the winch for confirmation.
-- Check the rendered cels while that wait is still active.
do
    local gate = new(play.Play, rooms.GATE_ROOM)
    local keys = new(Input)
    gate.phase, gate.gateSpawned, gate.hp = "gate-hold", 4, 1
    gate.player.x = gate.ox + gate.room.story.gate.winchX
    gate.partner.x = gate.room.story.gate.waitX
    local function readyEnemyShot()
        gate.enemies = {{x = 620, y = 0, w = 26, h = 84, alive = true, hitT = 0, warnT = 1, fireCd = 0}}
    end
    readyEnemyShot()
    fe:bindPlay(gate, 1280, 720)
    fe.audio:clearPlayLog()
    local function renderTick()
        gate:update(play.STEP, keys)
        fe:renderPlay(play.STEP, gate, keys, 1280, 720)
    end
    local hit = "actor_soldier:assets/art/actors_zhoushu_anim.clip|zs_hit_"
    renderTick()
    check("gate defeat shows the first hit cel despite restored HP",
        gate.gateNeedConfirm and gate.hp == gate.maxHp and fe.worldArt.visibleLastFrame[hit .. "0"] ~= nil)
    for _ = 1, 8 do renderTick() end
    check("gate defeat advances to the second hit cel while waiting", fe.worldArt.visibleLastFrame[hit .. "1"] ~= nil)
    for _ = 1, 20 do renderTick() end
    check("gate defeat animation ends before the player confirms",
        gate.gateNeedConfirm and fe.worldArt.visibleLastFrame[hit .. "0"] == nil and fe.worldArt.visibleLastFrame[hit .. "1"] == nil)
    local function cueCount(id)
        local count = 0
        for _, entry in ipairs(fe.audio:getPlayLog()) do
            if entry.cueId == id then count = count + 1 end
        end
        return count
    end
    check("one lethal shot plays one impact, one enemy shot and one defeat cue",
        cueCount("actor:hit") == 1 and cueCount("combat:shot_enemy") == 1 and cueCount("combat:gate_failed") == 1)

    keys.interact.pressed = true
    renderTick()
    keys.interact.pressed = false
    gate.gateSpawned = 4
    for _ = 1, gate.invulnT do renderTick() end
    readyEnemyShot()
    renderTick()
    check("after restart a fresh nonlethal shot plays its own impact without repeating the defeat cue",
        gate.phase == "gate-hold" and gate.hp == gate.maxHp - 1 and cueCount("actor:hit") == 2
        and cueCount("combat:shot_enemy") == 2 and cueCount("combat:gate_failed") == 1)
end

-- Issue #1 regression: crouching, crawling and fear poses keep constant anatomical scale.
do
    local keys = new(Input)
    local street = new(play.Play, rooms.STREET_ROOM)
    street.player.onGround = true
    street.player.vx = 0
    fe:bindPlay(street, 1280, 720)
    fe.screen = "play"
    fe:renderPlay(play.STEP, street, keys, 1280, 720)
    local idle = fe.worldArt.visibleLastFrame["actor_soldier:assets/art/actors-hd.clip|soldier_idle"]
    check("soldier standing idle renders before cover crouch", idle ~= nil and idle.visible)
    local idleScaleY = math.abs(idle.scaleY)
    local idleVisualH = idle.height * idleScaleY

    street.coverHug = true
    fe:renderPlay(play.STEP, street, keys, 1280, 720)
    local cover = fe.worldArt.visibleLastFrame["actor_soldier:assets/art/actors_zhoushu_anim.clip|zs_cover_0"]
        or fe.worldArt.visibleLastFrame["actor_soldier:assets/art/actors_zhoushu_anim.clip|zs_cover_1"]
    check("soldier cover crouch renders at standing pixel scale without inflating",
        cover ~= nil and cover.visible
        and math.abs(math.abs(cover.scaleY) - idleScaleY) / idleScaleY < 0.03
        and (cover.height * math.abs(cover.scaleY)) / idleVisualH > 0.68
        and (cover.height * math.abs(cover.scaleY)) / idleVisualH < 0.78)

    street.coverHug = false
    street.escort.fear = 2
    street.escort.state = "frozen"
    fe.actors.animTime = 0.01
    fe:renderPlay(0, street, keys, 1280, 720)
    local fearA = fe.worldArt.visibleLastFrame["actor_child:assets/art/actors-hd.clip|child_fear"]
    fe.actors.animTime = 0.20
    fe:renderPlay(0, street, keys, 1280, 720)
    local fearB = fe.worldArt.visibleLastFrame["actor_child:assets/art/actors_xiaoman_anim.clip|xm_fear_b"]
    check("child fear alternation keeps identical scale and height",
        fearA ~= nil and fearB ~= nil
        and math.abs(math.abs(fearA.scaleY) - math.abs(fearB.scaleY)) / math.abs(fearA.scaleY) < 0.01
        and math.abs(fearA.height * math.abs(fearA.scaleY) - fearB.height * math.abs(fearB.scaleY))
            / (fearA.height * math.abs(fearA.scaleY)) < 0.02)

    local village = new(play.Play, rooms.VILLAGE_ROOM)
    village.player.onGround = true
    village.player.vx = 0
    fe:bindPlay(village, 1280, 720)
    fe.screen = "play"
    fe:renderPlay(play.STEP, village, keys, 1280, 720)
    local childIdle = fe.worldArt.visibleLastFrame["actor_child:assets/art/actors-hd.clip|child_idle"]
    check("child standing idle renders before crawl", childIdle ~= nil and childIdle.visible)
    local childScaleY = math.abs(childIdle.scaleY)
    village.player.crouch = true
    village.player.h = 34
    fe:renderPlay(play.STEP, village, keys, 1280, 720)
    local crawl = fe.worldArt.visibleLastFrame["actor_child:assets/art/actors_xiaoman_anim.clip|xm_crawl_0"]
    check("child crawl keeps standing reference scale instead of double-shrinking with crouch hitbox",
        crawl ~= nil and crawl.visible
        and math.abs(math.abs(crawl.scaleY) - childScaleY) / childScaleY < 0.02)
end

-- Issue #2 regression: spawning later gate waves must not flash, stand up, or flip lying corpses.
do
    local gate = new(play.Play, rooms.GATE_ROOM)
    local keys = new(Input)
    gate.phase, gate.gateTick, gate.gateSpawned = "gate-hold", 0, 0
    gate.enemies = {}
    gate.invulnT = 9999
    gate.player.x = gate.ox + gate.room.story.gate.winchX
    gate.partner.x = gate.room.story.gate.waitX
    fe:bindPlay(gate, 1280, 720)
    fe.screen = "play"

    local function renderTick()
        gate:update(play.STEP, keys)
        fe:renderPlay(play.STEP, gate, keys, 1280, 720)
    end

    renderTick()
    check("gate wave 1 spawns on first hold tick", #gate.enemies == 1)
    gate.enemies[1].alive = false
    for _ = 1, 28 do renderTick() end

    local downKey = "actor_enemy_0:assets/art/actors_enemies_anim.clip|en_gun_down"
    local hitKey = "actor_enemy_0:assets/art/actors_enemies_anim.clip|en_gun_hit"
    local fall0Key = "actor_enemy_0:assets/art/actors_enemies_anim.clip|en_gun_fall_0"
    local fall1Key = "actor_enemy_0:assets/art/actors_enemies_anim.clip|en_gun_fall_1"
    local settledSprite = fe.worldArt.visibleLastFrame[downKey]
    local es0 = fe.actors.anim.enemies[1]
    check("dead gate wave-1 enemy settles flat on ground",
        settledSprite ~= nil and settledSprite.visible
        and es0 ~= nil and es0.deathTime > 0.30 and es0.corpseLanded
        and math.abs(settledSprite.opacity - 0.78) < 0.02)
    local prevDeathTime = es0.deathTime
    local prevSlideX = es0.deathSlideX
    local prevFacingSign = settledSprite.scaleX >= 0 and 1 or -1

    -- Jump right up to wave-2 spawn mark (gateTick 540 -> 541 pushes enemy #2).
    gate.gateTick = 540
    local flashed = false
    for _ = 1, 5 do
        renderTick()
        local vis = fe.worldArt.visibleLastFrame
        local s = vis[downKey]
        local cur = fe.actors.anim.enemies[1]
        if s == nil or not s.visible or vis[hitKey] ~= nil or vis[fall0Key] ~= nil or vis[fall1Key] ~= nil
            or math.abs(s.opacity - 0.78) >= 0.02
            or cur ~= es0 or cur.deathTime < prevDeathTime or math.abs(cur.deathSlideX - prevSlideX) > 0.01 then
            flashed = true
        end
        prevDeathTime = cur.deathTime
    end
    check("spawning gate wave 2 preserves wave-1 corpse without flashing or replaying death",
        #gate.enemies == 2 and not flashed)

    -- Crossing past the corpse must keep its death-time facing locked.
    gate.player.x = gate.enemies[1].x + 120
    fe:renderPlay(play.STEP, gate, keys, 1280, 720)
    local afterCross = fe.worldArt.visibleLastFrame[downKey]
    check("crossing over a corpse does not flip its horizontal facing",
        afterCross ~= nil and ((afterCross.scaleX >= 0 and 1 or -1) == prevFacingSign))

    -- Binding a freshly restored play containing an already-dead enemy renders it settled immediately.
    local restored = new(play.Play, rooms.GATE_ROOM)
    restored.phase, restored.gateTick, restored.gateSpawned = "gate-hold", 600, 2
    restored.enemies = {
        {x = restored.ox + 620, y = 0, w = 26, h = 84, alive = false, hitT = 0, warnT = 0, fireCd = 90},
        {x = restored.ox + 682, y = 0, w = 26, h = 84, alive = true, hitT = 0, warnT = 0, fireCd = 135},
    }
    fe:bindPlay(restored, 1280, 720)
    fe:renderPlay(play.STEP, restored, keys, 1280, 720)
    local restoredCorpse = fe.worldArt.visibleLastFrame[downKey]
    check("restored dead enemy renders flat immediately without replaying hit or fall",
        restoredCorpse ~= nil and restoredCorpse.visible
        and fe.worldArt.visibleLastFrame[hitKey] == nil
        and fe.actors.anim.enemies[1].deathTime >= 1)
end

-- The presentation adapter consumes queued events once and sees migrated room changes.
local adapter = new(Adapter)
p = new(play.Play, rooms.TOWER_ROOM)
p.player.x = 445
p.player.y = 0
p:drainEvents()
adapter:reset(p)
input.interact.pressed = true
p:update(play.STEP, input)
input.interact.pressed = false
check("adapter consumes knock queue once", adapter:sample(p).knockPulse and #p.events == 0)
check("empty frame does not repeat knock", not adapter:sample(p).knockPulse)
p:adoptEvents({{name = "roomChange", seq = 0, tick = 1, data = {from = "prologue", to = "street"}}})
check("adapter sees migrated room event", adapter:sample(p).roomChanged)

for index, room in ipairs(rooms.ROOMS) do
    p = new(play.Play, room)
    fe:bindPlay(p, 1280, 720)
    fe.screen = "play"
    fe:renderPlay(1 / 60, p, input, 1280, 720)
    p.paused = true
    fe:renderPlay(1 / 60, p, input, 1280, 720)
    check("room and ink pause render " .. index .. ": " .. room.key, true)
end

root:cleanup()
print("INTEGRATION PASS " .. pass .. " / FAIL 0")
