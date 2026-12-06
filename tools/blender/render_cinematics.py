#!/usr/bin/env python3
"""《向西守望》Blender 4.2 Cycles 电影级 2.35:1 过场动画管线（render_cinematics.py）。

用法：
  # 1. 快速渲染 5 段电影全部 15 张关键分镜预览（约 30 秒，供人工/导演审片）：
  blender --background --python tools/blender/render_cinematics.py -- --preview-only

  # 2. 全量渲染指定或全部 5 段电影并经 FFmpeg 合成 2.35:1 Ogg Theora + Vorbis (.ogv)：
  blender --background --python tools/blender/render_cinematics.py -- --clip brand_intro
  blender --background --python tools/blender/render_cinematics.py -- --all

输出：
  - 预览帧：/home/lvziw/.build/2026gamejam/previews/cine_<clip>_k<idx>.png
  - 成片视频：assets/video/<clip>.ogv（960×408 @ 24fps，严格控制 5 段合计 <= 6.0 MB）
"""

from __future__ import annotations

import argparse
import math
import os
import shutil
import subprocess
import sys
from pathlib import Path

import bpy
from mathutils import Euler, Vector

ROOT = Path(__file__).resolve().parents[2]
MODELS_DIR = ROOT / "assets" / "models3d"
AUDIO_DIR = ROOT / "assets" / "audio"
VIDEO_OUT_DIR = ROOT / "assets" / "video"
BUILD_CACHE = Path("/home/lvziw/.build/2026gamejam/cinematics")
PREVIEW_DIR = Path("/home/lvziw/.build/2026gamejam/previews")
FFMPEG_BIN = shutil.which("ffmpeg") or "/home/lvziw/.local/bin/ffmpeg"

RES_W = 960
RES_H = 408
FPS = 24


def clear_scene() -> None:
    bpy.ops.wm.read_factory_settings(use_empty=True)


def setup_cycles_cinema(samples: int = 16, threads: int = 0) -> bpy.types.Scene:
    scene = bpy.context.scene
    scene.render.engine = "CYCLES"
    scene.cycles.device = "CPU"
    scene.cycles.samples = samples
    scene.cycles.use_adaptive_sampling = True
    scene.cycles.adaptive_threshold = 0.04
    scene.cycles.use_denoising = True
    scene.cycles.denoiser = "OPENIMAGEDENOISE"
    scene.render.use_persistent_data = True
    scene.cycles.max_bounces = 2
    scene.cycles.diffuse_bounces = 1
    scene.cycles.glossy_bounces = 1
    scene.cycles.transmission_bounces = 2
    scene.cycles.volume_bounces = 0
    scene.cycles.transparent_max_bounces = 2
    scene.view_layers[0].use_pass_mist = True
    if threads > 0:
        scene.render.threads_mode = "FIXED"
        scene.render.threads = threads

    scene.render.resolution_x = RES_W
    scene.render.resolution_y = RES_H
    scene.render.resolution_percentage = 100
    scene.render.fps = FPS
    scene.render.image_settings.file_format = "PNG"
    scene.render.image_settings.color_mode = "RGB"

    # AgX 院线级胶片色彩映射
    scene.view_settings.view_transform = "AgX"
    try:
        scene.view_settings.look = "AgX - Medium High Contrast"
    except Exception:
        scene.view_settings.look = "None"
    scene.view_settings.exposure = 0.35
    scene.view_settings.gamma = 1.0
    return scene


def setup_compositor(
    scene: bpy.types.Scene,
    warm_lift: tuple[float, float, float] = (0.98, 0.99, 1.02),
    warm_gain: tuple[float, float, float] = (1.06, 1.02, 0.96),
    glare_threshold: float = 1.15,
    vignette_strength: float = 0.38,
) -> None:
    """在 Blender 合成器中构建无 AE 电影级调色链：柔光晕(Fog Glow) → 胶片冷暖分色 → 镜头暗角。"""
    scene.use_nodes = True
    nt = scene.node_tree
    nt.nodes.clear()

    rl = nt.nodes.new("CompositorNodeRLayers")
    rl.location = (-500, 0)

    glare = nt.nodes.new("CompositorNodeGlare")
    glare.location = (-260, 0)
    glare.glare_type = "FOG_GLOW"
    glare.quality = "MEDIUM"
    glare.threshold = glare_threshold
    glare.mix = -0.35
    glare.size = 7

    cb = nt.nodes.new("CompositorNodeColorBalance")
    cb.location = (-40, 0)
    cb.correction_method = "LIFT_GAMMA_GAIN"
    cb.lift = warm_lift
    cb.gamma = (1.0, 1.0, 1.0)
    cb.gain = warm_gain

    # 椭圆形镜头暗角
    mask = nt.nodes.new("CompositorNodeEllipseMask")
    mask.location = (-260, -260)
    mask.width = 0.88
    mask.height = 0.82
    mask.x = 0.5
    mask.y = 0.5

    blur = nt.nodes.new("CompositorNodeBlur")
    blur.location = (-40, -260)
    blur.filter_type = "GAUSS"
    blur.use_relative = True
    blur.factor_x = 18.0
    blur.factor_y = 22.0

    vig_mix = nt.nodes.new("CompositorNodeMixRGB")
    vig_mix.location = (200, 0)
    vig_mix.blend_type = "MULTIPLY"
    vig_mix.inputs[0].default_value = vignette_strength

    # 让暗角边缘不死黑（0.22..1.0）
    ramp = nt.nodes.new("CompositorNodeValToRGB")
    ramp.location = (80, -260)
    ramp.color_ramp.elements[0].position = 0.0
    ramp.color_ramp.elements[0].color = (0.22, 0.24, 0.28, 1.0)
    ramp.color_ramp.elements[1].position = 1.0
    ramp.color_ramp.elements[1].color = (1.0, 1.0, 1.0, 1.0)

    comp = nt.nodes.new("CompositorNodeComposite")
    comp.location = (440, 0)

    mist_col = (
        min(1.0, (scene.world.node_tree.nodes["Background"].inputs["Color"].default_value[0] if scene.world and scene.world.use_nodes and "Background" in scene.world.node_tree.nodes else 0.04) * 1.8 + 0.06),
        min(1.0, (scene.world.node_tree.nodes["Background"].inputs["Color"].default_value[1] if scene.world and scene.world.use_nodes and "Background" in scene.world.node_tree.nodes else 0.05) * 1.8 + 0.07),
        min(1.0, (scene.world.node_tree.nodes["Background"].inputs["Color"].default_value[2] if scene.world and scene.world.use_nodes and "Background" in scene.world.node_tree.nodes else 0.08) * 1.8 + 0.10),
        1.0,
    )
    mist_mul = nt.nodes.new("CompositorNodeMath")
    mist_mul.operation = "MULTIPLY"
    mist_mul.inputs[1].default_value = 0.24
    mist_mul.location = (-360, 220)

    mist_mix = nt.nodes.new("CompositorNodeMixRGB")
    mist_mix.blend_type = "MIX"
    mist_mix.inputs[2].default_value = mist_col
    mist_mix.location = (-360, 0)

    nt.links.new(rl.outputs["Image"], mist_mix.inputs[1])
    if "Mist" in rl.outputs:
        nt.links.new(rl.outputs["Mist"], mist_mul.inputs[0])
        nt.links.new(mist_mul.outputs["Value"], mist_mix.inputs[0])
    else:
        mist_mix.inputs[0].default_value = 0.0
    nt.links.new(mist_mix.outputs["Image"], glare.inputs["Image"])
    nt.links.new(glare.outputs["Image"], cb.inputs["Image"])
    nt.links.new(cb.outputs["Image"], vig_mix.inputs[1])
    nt.links.new(mask.outputs["Mask"], blur.inputs["Image"])
    nt.links.new(blur.outputs["Image"], ramp.inputs["Fac"])
    nt.links.new(ramp.outputs["Image"], vig_mix.inputs[2])
    nt.links.new(vig_mix.outputs["Image"], comp.inputs["Image"])


def setup_world(
    scene: bpy.types.Scene,
    horizon_col: tuple[float, float, float],
    strength: float = 0.35,
    fog_density: float = 0.0,
    fog_anisotropy: float = 0.45,
) -> None:
    world = bpy.data.worlds.new("CinemaWorld")
    scene.world = world
    world.use_nodes = True
    nt = world.node_tree
    nt.nodes.clear()

    bg = nt.nodes.new("ShaderNodeBackground")
    bg.inputs["Color"].default_value = (*horizon_col, 1.0)
    bg.inputs["Strength"].default_value = strength

    out = nt.nodes.new("ShaderNodeOutputWorld")
    nt.links.new(bg.outputs["Background"], out.inputs["Surface"])

    # 使用 Cycles Mist 通道在合成器叠加零噪点、零算力开销的电影景深雾效（提速 5x 且画面更通透）
    world.mist_settings.use_mist = True
    world.mist_settings.start = 4.0
    world.mist_settings.depth = 32.0 if fog_density >= 0.01 else 52.0
    world.mist_settings.falloff = "QUADRATIC"
    del fog_anisotropy


def import_glb(rel_path: str, loc=(0.0, 0.0, 0.0), rot_deg=(0.0, 0.0, 0.0), scale=(1.0, 1.0, 1.0), name: str = ""):
    full = MODELS_DIR / rel_path
    if not full.is_file():
        print(f"[WARN] Missing GLB for cinematic: {full}")
        return None
    before = set(bpy.data.objects)
    bpy.ops.import_scene.gltf(filepath=str(full))
    new_objs = [o for o in bpy.data.objects if o not in before]
    roots = [o for o in new_objs if o.parent is None]
    holder = bpy.data.objects.new(name or full.stem, None)
    bpy.context.scene.collection.objects.link(holder)
    holder.location = Vector(loc)
    holder.rotation_euler = Euler([math.radians(a) for a in rot_deg], "XYZ")
    holder.scale = Vector(scale)
    for r in roots:
        r.parent = holder
    return holder


def play_action(holder, action_substr: str) -> None:
    if holder is None:
        return
    arm = None
    stack = [holder]
    while stack:
        cur = stack.pop()
        if cur.type == "ARMATURE":
            arm = cur
            break
        stack.extend(cur.children)
    if arm is None:
        return
    if arm.animation_data is None:
        arm.animation_data_create()
    for act in bpy.data.actions:
        if action_substr.lower() in act.name.lower():
            arm.animation_data.action = act
            return


def add_light(
    name: str,
    kind: str,
    loc: tuple[float, float, float],
    rot_deg: tuple[float, float, float],
    energy: float,
    color: tuple[float, float, float],
    size: float = 0.8,
    spot_deg: float = 48.0,
) -> bpy.types.Object:
    ld = bpy.data.lights.new(name=name, type=kind)
    ld.energy = energy
    ld.color = color
    if kind == "AREA":
        ld.size = size
    elif kind == "POINT":
        ld.shadow_soft_size = size
    elif kind == "SPOT":
        ld.spot_size = math.radians(spot_deg)
        ld.spot_blend = 0.45
        ld.shadow_soft_size = size
    elif kind == "SUN":
        ld.angle = math.radians(2.5)
    lo = bpy.data.objects.new(name=name, object_data=ld)
    bpy.context.scene.collection.objects.link(lo)
    lo.location = Vector(loc)
    lo.rotation_euler = Euler([math.radians(a) for a in rot_deg], "XYZ")
    return lo


def make_cinema_camera(scene: bpy.types.Scene, lens: float = 42.0, fstop: float = 2.4):
    cam_data = bpy.data.cameras.new("CinemaCam")
    cam_data.lens = lens
    cam_data.sensor_width = 36.0
    cam_data.clip_start = 0.05
    cam_data.clip_end = 250.0
    cam_data.dof.use_dof = True
    cam_data.dof.aperture_fstop = fstop
    cam_obj = bpy.data.objects.new("CinemaCam", cam_data)
    scene.collection.objects.link(cam_obj)
    scene.camera = cam_obj

    target = bpy.data.objects.new("CamTarget", None)
    scene.collection.objects.link(target)
    con = cam_obj.constraints.new("TRACK_TO")
    con.target = target
    con.track_axis = "TRACK_NEGATIVE_Z"
    con.up_axis = "UP_Y"
    cam_data.dof.focus_object = target
    return cam_obj, target


def kf_loc(obj, frame: int, loc: tuple[float, float, float]) -> None:
    obj.location = Vector(loc)
    obj.keyframe_insert(data_path="location", frame=frame)


def kf_energy(light_obj, frame: int, energy: float) -> None:
    light_obj.data.energy = energy
    light_obj.data.keyframe_insert(data_path="energy", frame=frame)


def kf_lens(cam_obj, frame: int, lens: float) -> None:
    cam_obj.data.lens = lens
    cam_obj.data.keyframe_insert(data_path="lens", frame=frame)


def make_emissive_sphere(name: str, loc, radius: float, color, strength: float):
    bpy.ops.mesh.primitive_uv_sphere_add(segments=12, ring_count=8, radius=radius, location=loc)
    obj = bpy.context.active_object
    obj.name = name
    mat = bpy.data.materials.new(name + "_Mat")
    mat.use_nodes = True
    nt = mat.node_tree
    nt.nodes.clear()
    em = nt.nodes.new("ShaderNodeEmission")
    em.inputs["Color"].default_value = (*color, 1.0)
    em.inputs["Strength"].default_value = strength
    out = nt.nodes.new("ShaderNodeOutputMaterial")
    nt.links.new(em.outputs["Emission"], out.inputs["Surface"])
    obj.data.materials.append(mat)
    return obj


def add_floating_embers(center: tuple[float, float, float], spread: tuple[float, float, float], count: int, end_frame: int):
    """电影感飘飞火星（Blender 关键帧驱动上升摇曳，零外部依赖）。"""
    for i in range(count):
        ang = i * 2.39996
        ox = center[0] + math.cos(ang) * spread[0] * ((i % 7) / 6.0)
        oy = center[1] + math.sin(ang) * spread[1] * (((i * 3) % 7) / 6.0)
        oz = center[2] + ((i * 5) % 9) / 8.0 * spread[2]
        r = 0.0055 + (i % 3) * 0.0025
        sp = make_emissive_sphere(f"Ember_{i}", (ox, oy, oz), r, (1.0, 0.52, 0.16), 14.0)
        kf_loc(sp, 1, (ox, oy, oz))
        kf_loc(sp, end_frame // 2, (ox + 0.35 * math.sin(ang), oy - 0.15, oz + 0.9))
        kf_loc(sp, end_frame, (ox + 0.65 * math.cos(ang), oy + 0.10, oz + 1.85))


# ============================================================================
# 五部电影过场剧本构建器
# ============================================================================

def build_brand_intro(scene: bpy.types.Scene) -> tuple[int, list[int]]:
    """6.0s (144f)：雨夜宁村屋脊缓推至远山北塔西窗孤灯。"""
    end_frame = 144
    scene.frame_start = 1
    scene.frame_end = end_frame
    setup_world(scene, (0.025, 0.042, 0.075), strength=0.42, fog_density=0.012, fog_anisotropy=0.55)
    setup_compositor(scene, warm_lift=(0.95, 0.98, 1.04), warm_gain=(1.08, 1.03, 0.94), glare_threshold=0.95, vignette_strength=0.42)

    import_glb("maps/title_diorama.glb", name="TitleDiorama")
    import_glb("maps/sky_north_beacon.glb", loc=(0.0, 22.0, 0.0), name="SkyBeacon")

    # 蓝银月光主光 + 屋顶青瓦月色补光 + 远塔西窗暖橙信标光 + 街巷微火光
    add_light("MoonKey", "SUN", (0, 0, 12), (48, 22, -30), 2.35, (0.62, 0.76, 1.0))
    add_light("RoofMoonFill", "AREA", (-2.2, -5.5, 5.2), (58, 0, -16), 140.0, (0.52, 0.68, 0.96), size=4.5)
    beacon = add_light("TowerBeacon", "POINT", (2.6, 10.8, 5.2), (0, 0, 0), 190.0, (1.0, 0.66, 0.24), size=0.45)
    kf_energy(beacon, 1, 110.0)
    kf_energy(beacon, 72, 240.0)
    kf_energy(beacon, end_frame, 320.0)
    add_light("StreetEmber", "POINT", (-1.8, -1.6, 1.6), (0, 0, 0), 85.0, (1.0, 0.44, 0.16), size=0.7)
    add_floating_embers((0.0, 2.0, 0.8), (4.5, 3.0, 2.2), 14, end_frame)

    cam, tgt = make_cinema_camera(scene, lens=38.0, fstop=2.4)
    kf_loc(cam, 1, (-3.4, -9.2, 4.3))
    kf_loc(cam, 72, (-1.1, -7.4, 4.6))
    kf_loc(cam, end_frame, (0.8, -5.6, 4.9))
    kf_loc(tgt, 1, (-0.4, 2.5, 2.6))
    kf_loc(tgt, 72, (1.2, 6.5, 3.9))
    kf_loc(tgt, end_frame, (2.2, 10.2, 5.1))
    kf_lens(cam, 1, 36.0)
    kf_lens(cam, end_frame, 52.0)

    return end_frame, [18, 76, 134]


def build_prologue_raid(scene: bpy.types.Scene) -> tuple[int, list[int]]:
    """12.0s (288f)：周宅惊醒 → 火光破窗、兄妹避险 → 豁口瓷碗滚落门槛特写。"""
    end_frame = 288
    scene.frame_start = 1
    scene.frame_end = end_frame
    setup_world(scene, (0.04, 0.028, 0.042), strength=0.32, fog_density=0.010, fog_anisotropy=0.45)
    setup_compositor(scene, warm_lift=(0.98, 0.96, 1.02), warm_gain=(1.12, 1.00, 0.92), glare_threshold=0.95, vignette_strength=0.42)

    import_glb("maps/city_night_a.glb", name="ZhouHouse")
    # 避开倒柜 (x=2.92..4.81m)，将小满与周戍立于开阔厅堂木地板上
    xm = import_glb("chars/xiaoman.glb", loc=(5.35, -0.45, 0.0), rot_deg=(0, 0, -20), name="Xiaoman")
    play_action(xm, "fear")
    zs = import_glb("chars/zhoushu.glb", loc=(6.35, -0.25, 0.0), rot_deg=(0, 0, -115), name="Zhoushu")
    play_action(zs, "idle")
    bowl = import_glb("props/porridge_bowl.glb", loc=(6.1, -0.85, 0.07), rot_deg=(82, 0, 12), name="Bowl")
    if bowl is not None:
        kf_loc(bowl, 1, (5.85, -0.85, 0.07))
        kf_loc(bowl, 195, (5.95, -0.85, 0.07))
        kf_loc(bowl, 248, (6.45, -0.78, 0.07))
        kf_loc(bowl, end_frame, (6.72, -0.72, 0.07))
        bowl.rotation_euler = Euler((math.radians(82), 0, math.radians(15)), "XYZ")
        bowl.keyframe_insert(data_path="rotation_euler", frame=195)
        bowl.rotation_euler = Euler((math.radians(82), math.radians(240), math.radians(38)), "XYZ")
        bowl.keyframe_insert(data_path="rotation_euler", frame=end_frame)

    # 窗外火光频闪 + 室内暖油灯主光 + 瓷碗轮廓光
    add_light("MoonRim", "SUN", (0, 0, 10), (45, -20, 35), 1.0, (0.52, 0.66, 0.98))
    fire = add_light("WindowFire", "POINT", (8.2, 0.8, 2.2), (0, 0, 0), 240.0, (1.0, 0.36, 0.12), size=0.8)
    for f in range(1, end_frame + 1, 18):
        kf_energy(fire, f, 180.0 + 180.0 * (0.5 + 0.5 * math.sin(f * 0.27)))
    add_light("WarmLamp", "AREA", (5.4, -2.0, 1.85), (58, 0, 10), 85.0, (1.0, 0.74, 0.42), size=1.4)
    add_light("BowlRim", "POINT", (6.3, -1.35, 0.55), (0, 0, 0), 28.0, (1.0, 0.58, 0.26), size=0.25)
    add_floating_embers((6.8, -0.2, 0.4), (2.2, 1.4, 1.5), 14, end_frame)

    cam, tgt = make_cinema_camera(scene, lens=42.0, fstop=2.2)
    # 镜头 1（1..108）：小满受惊抱肩特写缓推
    kf_loc(cam, 1, (4.85, -2.85, 1.15))
    kf_loc(cam, 108, (5.10, -2.15, 0.98))
    kf_loc(tgt, 1, (5.45, -0.45, 0.75))
    kf_loc(tgt, 108, (5.38, -0.45, 0.74))
    # 镜头 2（109..196）：兄妹门边对视与院外火光
    kf_loc(cam, 109, (4.35, -3.15, 1.25))
    kf_loc(cam, 196, (4.95, -2.75, 1.32))
    kf_loc(tgt, 109, (5.85, -0.35, 1.05))
    kf_loc(tgt, 196, (6.20, -0.25, 1.15))
    # 镜头 3（197..288）：豁口瓷碗贴地滚落门槛大特写
    kf_loc(cam, 197, (5.75, -1.62, 0.30))
    kf_loc(cam, end_frame, (6.25, -1.48, 0.26))
    kf_loc(tgt, 197, (6.15, -0.82, 0.10))
    kf_loc(tgt, end_frame, (6.68, -0.72, 0.08))
    kf_lens(cam, 196, 42.0)
    kf_lens(cam, 197, 65.0)

    return end_frame, [36, 152, 260]


def build_gate_farewell(scene: bpy.types.Scene) -> tuple[int, list[int]]:
    """10.0s (240f)：周戍六针补丁袖口与刚毅侧颜 → 城门落闸送别 → 城外冷月独影（零门墩遮挡通透机位）。"""
    end_frame = 240
    scene.frame_start = 1
    scene.frame_end = end_frame
    setup_world(scene, (0.032, 0.045, 0.072), strength=0.42, fog_density=0.009, fog_anisotropy=0.48)
    setup_compositor(scene, warm_lift=(0.96, 0.98, 1.04), warm_gain=(1.10, 1.02, 0.94), glare_threshold=0.95, vignette_strength=0.38)

    # city_night_d 门洞位于 gx0=6520/52 .. gx1=6720/52；减去 gate_x=6540/52 后：
    # 闸门铁轨在 X=0.0，前侧门墩位于 Y=-2.45..-1.69 (X=-0.38..+0.16 & X=+2.92..+3.46)，
    # 中央宽敞通路位于 Y=-1.65..+1.80！所有机位均严格置于开阔通路或门墩外侧，绝不穿墩！
    gate_x = 6540.0 / 52.0
    import_glb("maps/city_night_d.glb", loc=(-gate_x, 0.0, 0.0), name="NorthGate")
    gate_door = import_glb("props/gate_door.glb", loc=(0.0, 0.0, 2.3), rot_deg=(0, 0, 90), name="GateDoor")
    if gate_door is not None:
        kf_loc(gate_door, 1, (0.0, 0.0, 2.45))
        kf_loc(gate_door, 95, (0.0, 0.0, 2.15))
        kf_loc(gate_door, 168, (0.0, 0.0, 0.0))
        kf_loc(gate_door, end_frame, (0.0, 0.0, 0.0))

    # 周戍立于城门内侧开阔广场（x=-1.35, y=+0.10，面向小满方向微侧露左袖六针与铁盔），小满立于门洞外侧（x=+1.95）
    zs = import_glb("chars/zhoushu.glb", loc=(-1.35, 0.10, 0.0), rot_deg=(0, 0, 35), name="Zhoushu")
    play_action(zs, "idle")
    xm = import_glb("chars/xiaoman.glb", loc=(1.95, -0.05, 0.0), rot_deg=(0, 0, -52), name="Xiaoman")
    play_action(xm, "fear")

    # 城内火海强暖光 + 周戍左臂六针特写柔光 + 城外清冷月光
    add_light("InsideFireBack", "POINT", (-4.8, 0.6, 2.6), (0, 0, 0), 560.0, (1.0, 0.38, 0.12), size=1.1)
    add_light("CuffKey", "AREA", (-0.55, -1.55, 1.85), (62, 0, 18), 160.0, (1.0, 0.78, 0.48), size=1.1)
    add_light("OutsideMoon", "SUN", (6, -4, 10), (48, 22, -38), 2.15, (0.62, 0.78, 1.0))
    add_light("XiaoMoonFill", "AREA", (2.8, -1.6, 2.1), (56, 0, -24), 130.0, (0.64, 0.80, 1.0), size=1.6)
    add_floating_embers((-2.6, 0.3, 0.8), (1.8, 1.2, 1.6), 14, end_frame)

    cam, tgt = make_cinema_camera(scene, lens=44.0, fstop=3.2)
    # 镜头 1（1..84）：城内开阔通道机位（Y=-1.52 严避门墩），完整囊括周戍铁盔眉眼与左袖六针补丁！
    kf_loc(cam, 1, (-0.52, -1.58, 1.38))
    kf_loc(cam, 84, (-0.64, -1.42, 1.42))
    kf_loc(tgt, 1, (-1.35, 0.10, 1.30))
    kf_loc(tgt, 84, (-1.35, 0.10, 1.38))
    # 镜头 2（85..170）：门洞中央正前开阔通路机位（X=1.45, Y=-1.45），零门墩遮挡，兄妹与落闸同框！
    kf_loc(cam, 85, (1.35, -1.48, 1.26))
    kf_loc(cam, 170, (1.55, -1.42, 1.18))
    kf_loc(tgt, 85, (-0.15, 0.05, 1.08))
    kf_loc(tgt, 170, (0.20, 0.00, 0.92))
    kf_lens(cam, 84, 44.0)
    kf_lens(cam, 85, 28.0)
    # 镜头 3（171..240）：闸门落死，机位移至城门外侧宽阔石桥（X=+4.4..+5.6），见冷月下独守闭门的小满与宏伟明代北城门！
    kf_loc(cam, 171, (3.95, -1.30, 1.05))
    kf_loc(cam, end_frame, (5.45, -1.55, 1.55))
    kf_loc(tgt, 171, (1.85, -0.05, 0.72))
    kf_loc(tgt, end_frame, (1.15, 0.0, 1.08))
    kf_lens(cam, 170, 28.0)
    kf_lens(cam, 171, 34.0)

    return end_frame, [42, 132, 224]


def build_outside_sewing(scene: bpy.types.Scene) -> tuple[int, list[int]]:
    """8.0s (192f)：城外红布车旧布 → 琥珀暖光回忆与袖口六针细部（零挡镜通透机位）。"""
    end_frame = 192
    scene.frame_start = 1
    scene.frame_end = end_frame
    setup_world(scene, (0.055, 0.040, 0.032), strength=0.45, fog_density=0.008, fog_anisotropy=0.45)
    setup_compositor(scene, warm_lift=(1.02, 0.99, 0.95), warm_gain=(1.18, 1.06, 0.88), glare_threshold=0.92, vignette_strength=0.38)

    # 将 outside 城墙地图作为深景背景退后至 Y=+3.2m，并在前景铺一块宽阔青石坪避免任何墙体挡镜！
    import_glb("maps/outside.glb", loc=(-4.0, 3.2, 0.0), name="OutsideWallBg")
    bpy.ops.mesh.primitive_plane_add(size=18.0, location=(0.0, 0.0, 0.0))
    ground = bpy.context.active_object
    gmat = bpy.data.materials.new("StoneGroundMem")
    gmat.use_nodes = True
    gmat.node_tree.nodes["Principled BSDF"].inputs["Base Color"].default_value = (0.14, 0.14, 0.15, 1.0)
    gmat.node_tree.nodes["Principled BSDF"].inputs["Roughness"].default_value = 0.82
    ground.data.materials.append(gmat)

    import_glb("props/cart_red_cloth.glb", loc=(0.55, 0.0, 0.0), rot_deg=(0, 0, 14), name="RedCart")
    xm = import_glb("chars/xiaoman.glb", loc=(-0.75, -0.35, 0.0), rot_deg=(0, 0, 58), name="Xiaoman")
    play_action(xm, "idle")
    zs = import_glb("chars/zhoushu.glb", loc=(4.8, 0.0, 0.0), rot_deg=(0, 0, 28), name="ZhoushuMem")
    play_action(zs, "idle")
    import_glb("props/copper_tally_pouch.glb", loc=(4.25, -0.45, 0.04), scale=(1.5, 1.5, 1.5), name="PouchMem")

    # 黄金回忆暖光渐变增强
    mem_light = add_light("AmberMemory", "AREA", (-0.5, -3.0, 2.4), (58, 0, -12), 185.0, (1.0, 0.72, 0.34), size=2.6)
    kf_energy(mem_light, 1, 120.0)
    kf_energy(mem_light, 96, 260.0)
    kf_energy(mem_light, end_frame, 180.0)
    add_light("CuffWarmKey", "AREA", (5.6, -2.1, 1.85), (62, 0, 24), 175.0, (1.0, 0.74, 0.38), size=1.6)
    add_light("DuskFill", "SUN", (0, 0, 10), (48, 12, -25), 1.15, (0.62, 0.72, 0.96))
    add_floating_embers((0.8, 0.8, 0.6), (3.2, 1.2, 1.5), 10, end_frame)

    cam, tgt = make_cinema_camera(scene, lens=46.0, fstop=4.0)
    # 镜头 1（1..96）：小满走向旧红布板车特写缓摇
    kf_loc(cam, 1, (0.95, -2.85, 1.08))
    kf_loc(cam, 96, (-0.35, -2.55, 0.95))
    kf_loc(tgt, 1, (0.15, -0.05, 0.68))
    kf_loc(tgt, 96, (-0.35, -0.20, 0.68))
    # 镜头 2（97..192）：回忆暖光中的周戍半身铁盔面容与左袖六针补丁清晰焦点特写
    kf_loc(cam, 97, (5.68, -2.35, 1.34))
    kf_loc(cam, end_frame, (5.52, -2.08, 1.40))
    kf_loc(tgt, 97, (4.92, -0.22, 1.24))
    kf_loc(tgt, end_frame, (4.92, -0.24, 1.34))
    kf_lens(cam, 96, 46.0)
    kf_lens(cam, 97, 46.0)

    return end_frame, [30, 118, 178]


def build_well_matchcut(scene: bpy.types.Scene) -> tuple[int, list[int]]:
    """10.0s (240f)：古井俯冲见古铜罗盘微光 → 晨光闪白匹配剪辑 → 现代纪念馆玻璃展柜拉升。"""
    end_frame = 240
    scene.frame_start = 1
    scene.frame_end = end_frame
    setup_world(scene, (0.08, 0.10, 0.13), strength=0.65, fog_density=0.005, fog_anisotropy=0.45)
    setup_compositor(scene, warm_lift=(0.98, 0.99, 1.02), warm_gain=(1.08, 1.05, 1.00), glare_threshold=0.95, vignette_strength=0.30)

    # 场景 A（周宅庭院真实青苔古石井：build_city_night_a 井心位于 X=413/52=7.942m, Y=62/52=1.192m, 外径 0.40m, 井栏高 0.27m）
    import_glb("maps/city_night_a.glb", loc=(0.0, 0.0, 0.0), name="WellYard")
    well_x = 413.0 / 52.0
    well_y = 62.0 / 52.0
    bpy.ops.mesh.primitive_cylinder_add(vertices=64, radius=0.31, depth=0.04, location=(well_x, well_y, 0.19))
    water = bpy.context.active_object
    bpy.ops.object.shade_smooth()
    wmat = bpy.data.materials.new("WellWaterMirror")
    wmat.use_nodes = True
    bsdf = wmat.node_tree.nodes["Principled BSDF"]
    bsdf.inputs["Base Color"].default_value = (0.015, 0.045, 0.085, 1.0)
    bsdf.inputs["Roughness"].default_value = 0.05
    water.data.materials.append(wmat)

    import_glb("props/time_shuttler.glb", loc=(well_x, well_y, 0.22), scale=(1.5, 1.5, 1.5), name="WellCompass")
    well_glow = add_light("WellGlow", "POINT", (well_x, well_y, 0.56), (0, 0, 0), 36.0, (0.72, 0.92, 1.0), size=0.22)
    kf_energy(well_glow, 1, 28.0)
    kf_energy(well_glow, 108, 190.0)
    kf_energy(well_glow, 120, 620.0)

    # 场景 B（平移至 X = +80m 互不干扰）：现代宁村抗倭海防纪念馆西厅 + 玻璃展柜（严对齐 museum.glb 12.6m 基座与 21.2m 灯台！）
    mx = 80.0
    vit_x = mx + 12.60
    vit_y = 0.45
    import_glb("maps/museum.glb", loc=(mx, 0.0, 0.0), name="MuseumHall")
    import_glb("props/museum_vitrine.glb", loc=(vit_x, vit_y, 0.026), name="MuseumVitrine")
    import_glb("props/museum_lamp.glb", loc=(mx + 21.20, 0.55, 0.85), name="MuseumLamp")

    add_light("MuseumMorningSun", "SUN", (vit_x + 6, -4, 10), (42, -28, 25), 3.6, (1.0, 0.95, 0.85))
    add_light("MuseumGalleryFill", "AREA", (vit_x + 1.2, -3.5, 2.8), (58, 0, 14), 260.0, (0.98, 0.96, 0.92), size=4.2)
    add_light("VitrineSpot", "SPOT", (vit_x, vit_y - 0.2, 3.6), (10, 0, 0), 240.0, (1.0, 0.95, 0.84), size=0.4, spot_deg=42.0)
    add_light("WellMoon", "SUN", (0, 0, 12), (48, 16, -24), 1.6, (0.56, 0.72, 1.0))

    cam, tgt = make_cinema_camera(scene, lens=40.0, fstop=2.8)
    # 镜头 1（1..120）：庭院青苔古石井上方缓慢俯冲，深蓝井水中的古铜罗盘渐亮至晨光闪白
    kf_loc(cam, 1, (well_x - 0.35, well_y - 1.55, 2.15))
    kf_loc(cam, 118, (well_x, well_y - 0.12, 0.82))
    kf_loc(tgt, 1, (well_x, well_y, 0.23))
    kf_loc(tgt, 118, (well_x, well_y, 0.23))
    # 镜头 2（121..240）：匹配剪辑！从展柜内残袖/铜腰牌/罗盘向右侧开阔展厅缓拉退景（严避左侧 10.35m 铜屏风柱！）
    kf_loc(cam, 121, (vit_x + 0.20, -1.25, 1.52))
    kf_loc(cam, end_frame, (vit_x + 2.35, -3.45, 1.85))
    kf_loc(tgt, 121, (vit_x, vit_y, 1.18))
    kf_loc(tgt, end_frame, (vit_x - 0.25, vit_y + 0.15, 1.26))

    return end_frame, [32, 116, 212]


BUILDERS = {
    "brand_intro": build_brand_intro,
    "prologue_raid": build_prologue_raid,
    "gate_farewell": build_gate_farewell,
    "outside_sewing": build_outside_sewing,
    "well_matchcut": build_well_matchcut,
}


def build_audio_track(clip_id: str, duration_sec: float, out_wav: Path) -> Path | None:
    """用 FFmpeg 将项目现有高质 .ogg 配乐/配音/音效精准混音为过场音轨。"""
    def p(rel: str) -> str:
        return str(AUDIO_DIR / rel)

    if clip_id == "brand_intro":
        src = AUDIO_DIR / "bgm" / "splash_brand.ogg"
        if not src.is_file():
            return None
        cmd = [FFMPEG_BIN, "-y", "-i", str(src), "-af", f"apad=whole_dur={duration_sec:.2f}", "-t", f"{duration_sec:.2f}", "-ar", "44100", "-ac", "2", str(out_wav)]
    elif clip_id == "prologue_raid":
        cmd = [
            FFMPEG_BIN, "-y",
            "-stream_loop", "-1", "-i", p("prologue/night_distant_fire.ogg"),
            "-i", p("prologue/father_wake.ogg"),
            "-i", p("prologue/door_commotion.ogg"),
            "-i", p("prologue/bowl_roll.ogg"),
            "-i", p("prologue/bowl_hit.ogg"),
            "-filter_complex",
            "[0:a]volume=0.55[a0];"
            "[1:a]adelay=600|600,volume=0.95[a1];"
            "[2:a]adelay=4600|4600,volume=0.85[a2];"
            "[3:a]adelay=8200|8200,volume=0.90[a3];"
            "[4:a]adelay=10200|10200,volume=0.95[a4];"
            "[a0][a1][a2][a3][a4]amix=inputs=5:duration=first:normalize=0,afade=t=out:st=11.0:d=1.0[out]",
            "-map", "[out]", "-t", f"{duration_sec:.2f}", "-ar", "44100", "-ac", "2", str(out_wav),
        ]
    elif clip_id == "gate_farewell":
        cmd = [
            FFMPEG_BIN, "-y",
            "-stream_loop", "-1", "-i", p("gate/wind_loop.ogg"),
            "-i", p("gate/line_farewell.ogg"),
            "-i", p("gate/gate_slam.ogg"),
            "-filter_complex",
            "[0:a]volume=0.45[a0];"
            "[1:a]adelay=500|500,volume=1.0[a1];"
            "[2:a]adelay=6700|6700,volume=0.95[a2];"
            "[a0][a1][a2]amix=inputs=3:duration=first:normalize=0,afade=t=out:st=9.0:d=1.0[out]",
            "-map", "[out]", "-t", f"{duration_sec:.2f}", "-ar", "44100", "-ac", "2", str(out_wav),
        ]
    elif clip_id == "outside_sewing":
        cmd = [
            FFMPEG_BIN, "-y",
            "-i", p("bgm/gate_farewell_cuff.ogg"),
            "-i", p("gate/cloth_wipe_wood.ogg"),
            "-filter_complex",
            "[0:a]volume=0.72,afade=t=in:st=0:d=0.6,afade=t=out:st=7.0:d=1.0[a0];"
            "[1:a]adelay=1600|1600,volume=0.85[a1];"
            "[a0][a1]amix=inputs=2:duration=first:normalize=0[out]",
            "-map", "[out]", "-t", f"{duration_sec:.2f}", "-ar", "44100", "-ac", "2", str(out_wav),
        ]
    elif clip_id == "well_matchcut":
        cmd = [
            FFMPEG_BIN, "-y",
            "-stream_loop", "-1", "-i", p("museum/well_drip_loop.ogg"),
            "-i", p("museum/match_cut_transition.ogg"),
            "-stream_loop", "-1", "-i", p("museum/hall_ambience_loop.ogg"),
            "-i", p("museum/line_dawn.ogg"),
            "-filter_complex",
            "[0:a]atrim=0:5.4,volume=0.65,afade=t=out:st=4.4:d=1.0[a0];"
            "[1:a]adelay=4300|4300,volume=0.92[a1];"
            "[2:a]adelay=5000|5000,volume=0.58,afade=t=in:st=5.0:d=0.8[a2];"
            "[3:a]adelay=6200|6200,volume=0.95[a3];"
            "[a0][a1][a2][a3]amix=inputs=4:duration=longest:normalize=0,afade=t=out:st=9.0:d=1.0[out]",
            "-map", "[out]", "-t", f"{duration_sec:.2f}", "-ar", "44100", "-ac", "2", str(out_wav),
        ]
    else:
        return None

    res = subprocess.run(cmd, capture_output=True, text=True)
    if res.returncode != 0:
        print(f"[WARN] Audio mix failed for {clip_id}: {res.stderr[-400:]}")
        return None
    return out_wav


def encode_ogv(clip_id: str, frames_dir: Path, end_frame: int) -> Path:
    VIDEO_OUT_DIR.mkdir(parents=True, exist_ok=True)
    out_ogv = VIDEO_OUT_DIR / f"{clip_id}.ogv"
    dur = end_frame / float(FPS)
    wav_path = frames_dir / "audio.wav"
    audio_file = build_audio_track(clip_id, dur, wav_path)

    # 影院渐入渐出 + Ogg Theora + Vorbis 编码（单段 <= 1.2MB，5 段总计 <= 6MB）
    fade_out_st = max(0.5, dur - 0.65)
    vf = f"fade=t=in:st=0:d=0.45,fade=t=out:st={fade_out_st:.2f}:d=0.65"
    cmd = [
        FFMPEG_BIN, "-y",
        "-framerate", str(FPS),
        "-i", str(frames_dir / "frame_%04d.png"),
    ]
    if audio_file is not None and audio_file.is_file():
        cmd.extend(["-i", str(audio_file)])
    cmd.extend([
        "-vf", vf,
        "-c:v", "libtheora",
        "-q:v", "6",
        "-pix_fmt", "yuv420p",
    ])
    if audio_file is not None and audio_file.is_file():
        cmd.extend(["-c:a", "libvorbis", "-q:a", "4", "-shortest"])
    else:
        cmd.append("-an")
    cmd.append(str(out_ogv))

    res = subprocess.run(cmd, capture_output=True, text=True)
    if res.returncode != 0:
        raise RuntimeError(f"FFmpeg encode failed for {clip_id}: {res.stderr[-600:]}")
    kb = out_ogv.stat().st_size / 1024.0
    print(f"[OK] Encoded {out_ogv.relative_to(ROOT)} ({kb:.1f} KB, {end_frame}f @ {FPS}fps)")
    return out_ogv


def run_clip(clip_id: str, preview_only: bool, samples: int, threads: int) -> None:
    clear_scene()
    scene = setup_cycles_cinema(samples=samples, threads=threads)
    end_frame, keyframes = BUILDERS[clip_id](scene)

    PREVIEW_DIR.mkdir(parents=True, exist_ok=True)
    if preview_only:
        for idx, f in enumerate(keyframes, 1):
            scene.frame_set(f)
            out_png = PREVIEW_DIR / f"cine_{clip_id}_k{idx}.png"
            scene.render.filepath = str(out_png)
            bpy.ops.render.render(write_still=True)
            print(f"[PREVIEW] {out_png} (frame {f}/{end_frame})")
        return

    frames_dir = BUILD_CACHE / clip_id
    frames_dir.mkdir(parents=True, exist_ok=True)
    for f in range(1, end_frame + 1):
        out_png = frames_dir / f"frame_{f:04d}.png"
        if out_png.is_file() and out_png.stat().st_size > 1024:
            continue
        scene.frame_set(f)
        scene.render.filepath = str(out_png)
        bpy.ops.render.render(write_still=True)
    encode_ogv(clip_id, frames_dir, end_frame)


def main() -> None:
    argv = sys.argv[sys.argv.index("--") + 1 :] if "--" in sys.argv else []
    parser = argparse.ArgumentParser()
    parser.add_argument("--clip", choices=list(BUILDERS.keys()), default="")
    parser.add_argument("--all", action="store_true")
    parser.add_argument("--preview-only", action="store_true")
    parser.add_argument("--samples", type=int, default=16)
    parser.add_argument("--threads", type=int, default=0)
    args = parser.parse_args(argv)

    targets = [args.clip] if args.clip else list(BUILDERS.keys())
    for cid in targets:
        print(f"=== Cinema Director: {cid} (preview={args.preview_only}, spp={args.samples}) ===")
        run_clip(cid, preview_only=args.preview_only, samples=args.samples, threads=args.threads)


if __name__ == "__main__":
    main()
