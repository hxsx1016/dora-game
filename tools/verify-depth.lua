-- Native Dora regression for ground-depth movement, interaction and occlusion.
local Dora = require("Dora")
local new = require("Script.Lib.lualib_bundle").__TS__New
local rooms = require("Script.watch.rooms")
local gameplay = require("Script.watch.play")
local Input = require("Script.watch.input").Input
local depth = require("Script.watch.depth")
local lanes = depth.LANE_DEPTH
local Frontend = require("Script.watch.fe.frontend").WatchFrontend
local derivePrompt = require("Script.watch.fe.adapter").deriveWorldPrompt
local occlusionModule = require("Script.watch.fe.occlusion")
local obscuredOpacity = occlusionModule.OCCLUDED_OPACITY

local passed = 0
local function check(label, ok)
    assert(ok, "DEPTH FAIL: " .. label)
    passed = passed + 1
    print("DEPTH PASS: " .. label)
end

local function advance(play, input, frames)
    for _ = 1, frames do play:update(gameplay.STEP, input) end
end

local function near(a, b)
    return math.abs(a - b) < 0.001
end

do
    local checked = 0
    for _, room in ipairs(rooms.ROOMS) do
        if room.depth then
            local p = new(gameplay.Play, room)
            local road = p.room.depth
            local maxWidth = (road.max - road.min) / 3
            for _, b in ipairs(p.boxes) do
                local solid
                for _, s in ipairs(p.room.solids) do
                    if not s.decorative and s.label == b.label and s.x == b.x0 and s.y == b.y0 then
                        solid = s
                        break
                    end
                end
                if solid and not solid.sealsRoad then
                    assert(b.depth and b.depth.max <= road.max and b.depth.min >= road.min
                        and b.depth.max - b.depth.min <= maxWidth + 0.001,
                        "oversized solid footprint: " .. room.key .. ": " .. b.label)
                    assert(math.max(b.depth.min - road.min, road.max - b.depth.max) > depth.ACTOR_DEPTH_HALF * 2,
                        "no bypass: " .. room.key .. ": " .. b.label)
                    checked = checked + 1
                end
            end
        end
    end
    check("ordinary props across depth-enabled rooms use at most one third of the road (" .. checked .. " boxes)", checked > 0)
end

for _, room in ipairs({rooms.PROLOGUE_ROOM, rooms.STREET_ROOM, rooms.CHECKPOINT_ROOM, rooms.GATE_ROOM}) do
    local play = new(gameplay.Play, room)
    local input = new(Input)
    local birthX = play.player.x
    input.moveY = -1
    advance(play, input, 4)
    local partialDepth = play.player.depth
    check(room.key .. " moves through intermediate depths on the ground",
        partialDepth > lanes.middle and partialDepth < lanes.upper and near(play.player.x, birthX) and near(play.player.y, 0))
    input.moveY = 0
    advance(play, input, 20)
    check(room.key .. " releasing movement stops at the current depth",
        near(play.player.depth, partialDepth) and near(play.player.depthSpeed, 0))
    input.moveY = 1
    advance(play, input, 1)
    check(room.key .. " reverses immediately from an intermediate depth",
        play.player.depth < partialDepth and play.player.depth > lanes.middle)
    input.moveY = -1
    advance(play, input, 60)
    check(room.key .. " holding up continues all the way to the back edge", near(play.player.depth, room.depth.max))
    input.moveY = 1
    advance(play, input, 60)
    check(room.key .. " one hold moves across the entire road", near(play.player.depth, room.depth.min))
end

do
    local room = rooms.PROLOGUE_ROOM
    local play = new(gameplay.Play, room)
    local input = new(Input)
    input.moveX = 1
    advance(play, input, 40)
    -- 序章中道先遇到倒柜，原来堵在井庭入口的孤立石柱已撤下。
    local cabinetEdge = 152 - play.player.w / 2
    check("cabinet is solid on the middle lane", near(play.player.x, cabinetEdge))

    input.moveY = -1
    advance(play, input, 5)
    check("a solid only blocks the movement component into its face",
        near(play.player.x, cabinetEdge) and play.player.depth > lanes.middle and play.player.depth < lanes.upper)
    advance(play, input, 15)
    check("holding diagonal walks around the corner as soon as it clears", play.player.x > cabinetEdge + 16)
    input.moveY = 0
    advance(play, input, 37)
    check("cabinet can be walked around without jumping", play.player.x > 280 and near(play.player.y, 0))
    check("prologue prompt respects depth", derivePrompt(play) == nil)
    input.moveX, input.interact.pressed = 0, true
    advance(play, input, 1)
    check("interact cannot reach across the road", play.phase == "prologue-wait")
    input.interact.pressed, input.moveY = false, 1
    advance(play, input, 10)
    check("prompt reappears at an off-center depth beside the child",
        play.player.depth > lanes.middle and derivePrompt(play).keyTag == "E")
    input.moveY = 0
    input.interact.pressed = true
    advance(play, input, 1)
    check("interact works within depth reach", play.phase == "prologue-give")

    play = new(gameplay.Play, room)
    play.player.x, play.player.depth = 310, lanes.middle
    input.moveX, input.moveY, input.interact.pressed = 1, 0, false
    advance(play, input, 40)
    check("the cleared courtyard center can be traversed without jumping",
        play.player.x > 460 and near(play.player.y, 0))

    for _, side in ipairs({"upper", "lower"}) do
        local bypass = new(gameplay.Play, room)
        bypass.player.x, bypass.player.depth = 110, lanes[side]
        advance(bypass, input, 56)
        check("walk past the cabinet without jumping on the " .. side .. " side",
            bypass.player.x > 320 and near(bypass.player.y, 0))
    end

    play.player.x, play.player.depth = 199, lanes.upper
    input.moveX, input.moveY = 0, 1
    advance(play, input, 40)
    local depthEdge = play.room.solids[1].depth.max + depth.ACTOR_DEPTH_HALF
    check("depth movement stops at the actual cabinet edge", near(play.player.depth, depthEdge))
    input.moveX = 1
    advance(play, input, 24)
    check("depth movement resumes beyond the footprint without a new press",
        play.player.x > 265 and play.player.depth < depthEdge and near(play.player.y, 0))

    play.player.x = 195
    local cabinet = room.solids[1]
    play.player.y, play.player.depth, play.player.onGround = cabinet.h, lanes.middle, true
    input.moveX, input.moveY = 0, -1
    advance(play, input, 40)
    check("step off the cabinet in depth and fall", near(play.player.depth, room.depth.max) and near(play.player.y, 0))
end

do
    for _, side in ipairs({"middle", "upper", "lower"}) do
        local p = new(gameplay.Play, rooms.S1_CROSSROAD)
        local input = new(Input)
        p.enemies = {}
        p.player.x, p.player.depth = 876, lanes[side]
        input.moveX = 1
        local tread, highest, lastY = true, 0, 0
        while p.player.x < 1138 and p.ticks < 100 do
            advance(p, input, 1)
            highest = math.max(highest, p.player.y)
            tread = tread and p.player.y - lastY <= 14
            lastY = p.player.y
        end
        -- The lower lane has a separate window frame beyond the stone platform.
        check("S1 stone platform is optional and walkable without jumping on the " .. side .. " lane",
            tread and p.player.x > 1110 and (side == "middle" and near(highest, 40) or side ~= "middle" and near(highest, 0)))
        if side == "middle" then
            -- The back of the actor's footprint can still contact the last tread here.
            advance(p, input, 12)
            check("S1 platform returns the player to street level", p.player.x > 1150 and near(p.player.y, 0))
        end
    end
end

do
    for _, side in ipairs({"upper", "lower"}) do
        local play = new(gameplay.Play, rooms.PROLOGUE_ROOM)
        local input = new(Input)
        play.phase = "prologue-follow"
        play.player.x, play.player.depth, play.partner.x = 610, lanes[side], 650
        input.moveX = 1
        advance(play, input, 26)
        check(side .. " door post blocks movement and scene transition",
            near(play.player.x, 648 - play.player.w / 2) and play.wantRoom == "")
        input.moveY = side == "upper" and 1 or -1
        advance(play, input, 14)
        local doorDepth = play.player.depth
        input.moveY = 0
        advance(play, input, 15)
        check("the doorway is traversable off center from the " .. side .. " side",
            math.abs(doorDepth) > 3 and near(play.player.depth, doorDepth) and play.wantRoom == "street")
    end
end

do
    local play = new(gameplay.Play, rooms.STREET_ROOM)
    local input = new(Input)
    input.moveY = -1
    advance(play, input, 5)
    input.moveY = 0
    advance(play, input, 45)
    check("companion follows the actor to an intermediate depth",
        play.player.depth > lanes.middle and play.player.depth < lanes.upper and near(play.partner.depth, play.player.depth))
end

do
    -- 十字街柜台占下/中两档：跟随的小满应换到上档绕过，而不是跳上台面。
    local play = new(gameplay.Play, rooms.S1_CROSSROAD)
    local input = new(Input)
    play.enemies = {}
    play.player.x, play.player.depth = play.ox + 760, lanes.middle
    play.partner.x, play.partner.depth = play.ox + 300, lanes.lower
    local maxY = 0
    for _ = 1, 300 do
        play:update(gameplay.STEP, input)
        maxY = math.max(maxY, play.partner.y)
    end
    check("companion walks around the counter without climbing it",
        play.partner.x > play.ox + 600 and maxY < 0.5 and near(play.partner.y, 0),
        string.format("x=%.1f maxY=%.2f depth=%.1f", play.partner.x - play.ox, maxY, play.partner.depth))
end

do
    local play = new(gameplay.Play, rooms.GATE_ROOM)
    local input = new(Input)
    local gate = play.room.story.gate
    play.player.x, play.player.depth, play.partner.x = gate.winchX, lanes.upper, gate.waitX
    advance(play, input, 1)
    check("winch cannot start from the back lane", play.phase == "gate-idle")
    play.player.depth = 0
    advance(play, input, 2)
    check("winch starts when the guard is near its depth", play.phase == "gate-hold")

    play.player.x, play.player.depth = 505, lanes.lower
    input.cover.held = true
    advance(play, input, 1)
    check("a street barrier in a different lane cannot be used as cover", not play.coverHug)
    play.player.depth = 0
    advance(play, input, 1)
    check("the same street barrier guards the correct lane and side", play.coverHug and play.coverBlocking)
end

do
    local play = new(gameplay.Play, rooms.CHECKPOINT_ROOM)
    local input = new(Input)
    local cart = play.room.cart
    play.player.x, play.player.depth = play.cartAxle + cart.handleOffset, lanes.upper
    input.interact.pressed, input.interact.held = true, true
    advance(play, input, 1)
    check("distant cart handle cannot be grabbed or prompted", not play.gripping and derivePrompt(play) == nil)
    play.player.depth = 0
    advance(play, input, 1)
    check("cart grip seats the actor on its own track", play.gripping and near(play.player.depth, cart.depth))
    input.moveX, input.moveY, input.interact.pressed = 1, -1, false
    advance(play, input, 30)
    check("cart travels while grip locks depth", play.cartAxle > cart.startX and near(play.player.depth, cart.depth))
end

do
    local play = new(gameplay.Play, rooms.OUTSIDE_ROOM)
    local input = new(Input)
    input.moveY = -1
    advance(play, input, 20)
    local wentDeep = play.player.depth > 10
    input.moveY, input.crouch.held = 1, true
    advance(play, input, 55)
    check("child chapter moves in 3D depth and uses crouch input",
        wentDeep and play.player.crouch and play.player.depth < 0)
end

local root = Dora.Node()
local frontend = new(Frontend, root)
do
    local play = new(gameplay.Play, rooms.STREET_ROOM)
    local input = new(Input)
    play.player.x, play.player.depth = 200, 38
    play.enemies = {{x=440, y=0, depth=0, w=26, h=84, alive=true, hitT=0, warnT=0, fireCd=0}}
    play.boxes = {{x0=295, x1=345, y0=0, y1=95, depth={min=-7, max=10}}}
    frontend:bindPlay(play, 1440, 900)
    play.aimX, play.aimY = frontend.cam:sx(440), frontend.cam:sy(45)
    input.fire.pressed = true
    advance(play, input, 1)
    check("aim hits across depths past a solid's footprint",
        play.trace.hit and not play.enemies[1].alive and near(play.trace.y0, 38 * depth.DEPTH_Y_SCALE + play.player.h * .72))
    play.boxes[1].depth.max = 40
    play.enemies[1].alive = true
    advance(play, input, 1)
    check("same aim is blocked when the ray crosses the footprint",
        not play.trace.hit and play.enemies[1].alive and play.trace.x1 < 345)
end

do
    local play = new(gameplay.Play, rooms.PROLOGUE_ROOM)
    local cabinetSpec = play.room.solids[1]
    local blocker = {x0=cabinetSpec.x, x1=cabinetSpec.x + cabinetSpec.w, y0=0, y1=cabinetSpec.h, depth=cabinetSpec.depth}
    local occlusion = new(occlusionModule.DepthOcclusion)
    local input = new(Input)
    play.player.x, play.player.depth = 200, 28.5
    local alpha = occlusion:update("prop", blocker, play, 1 / 60)
    check("occluder fades gradually", alpha < 1 and alpha > obscuredOpacity)
    check("occluder retains a darker silhouette", near(occlusion:update("prop", blocker, play, .2), obscuredOpacity) and obscuredOpacity > .24)
    check("paused fade holds", near(occlusion:update("prop", blocker, play, 0), obscuredOpacity))
    play.player.x = 320
    check("occluder recovers opacity when overlap ends", near(occlusion:update("prop", blocker, play, .3), 1))

    play.player.x = 200
    frontend:bindPlay(play, 1280, 720)
    frontend.screen = "play"
    for _ = 1, 14 do frontend:renderPlay(1 / 60, play, input, 1280, 720) end
    local cabinet
    for key, sprite in pairs(frontend.worldArt.visibleLastFrame) do
        if key:match("^depth_solid_152_[^:]+:assets/art/sprites%.clip|cover_wood$") then cabinet = sprite end
    end
    local actor = frontend.worldArt.visibleLastFrame["actor_soldier:assets/art/actors-hd.clip|soldier_idle"]
    check("actual cabinet sprite is sorted, darkened and faded",
        cabinet and actor and cabinet.order > actor.order and near(cabinet.opacity, obscuredOpacity) and cabinet.color.r < 190)
    play.player.x = 320
    for _ = 1, 20 do frontend:renderPlay(1 / 60, play, input, 1280, 720) end
    check("cabinet sprite recovers opacity and tint after the actor leaves", near(cabinet.opacity, 1) and cabinet.color.r > 240)

    play.player.x, play.player.depth = 660, lanes.middle
    frontend:bindPlay(play, 1280, 720)
    for _ = 1, 14 do frontend:renderPlay(1 / 60, play, input, 1280, 720) end
    local nearPost = frontend.worldArt.visibleLastFrame["depth_solid_648_-44:assets/art/sprites.clip|wall"]
    local farPost = frontend.worldArt.visibleLastFrame["depth_solid_648_20:assets/art/sprites.clip|wall"]
    local sill = frontend.worldArt.visibleLastFrame["gate_sill_648:assets/art/sprites.clip|slab"]
    actor = frontend.worldArt.visibleLastFrame["actor_soldier:assets/art/actors-hd.clip|soldier_idle"]
    check("door passage draws the actor between the posts",
        nearPost and farPost and actor and sill and nearPost.order > actor.order and actor.order > farPost.order and
        near(nearPost.opacity, obscuredOpacity) and near(farPost.opacity, 1))
end

root:cleanup()
print("DEPTH PASS " .. passed .. " / FAIL 0")
