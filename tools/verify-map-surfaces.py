"""在交互位置向上采样发行 GLB 的实际三角面，使用与 Play 一致的坐标。"""

from importlib import import_module
from pathlib import Path

maps = import_module("texture-xiaoman-maps")
asset_dir = Path(__file__).resolve().parents[1] / "assets" / "xiaoman3d"


def triangles(room):
    model, data = maps.read_glb(asset_dir / f"{room}.glb")
    for mesh in model["meshes"]:
        for primitive in mesh["primitives"]:
            points = maps.read_accessor(model, data, primitive["attributes"]["POSITION"])
            indices = maps.read_accessor(model, data, primitive["indices"])
            for start in range(0, len(indices), 3):
                yield tuple(points[i] for i in indices[start:start + 3])


def surface_heights(faces, x, depth):
    # 模型以米为单位，游戏的正纵深指向模型的负 Z。
    x, z = x / 100, -depth / 100
    hits = set()
    for (ax, ay, az), (bx, by, bz), (cx, cy, cz) in faces:
        det = (bx - ax) * (cz - az) - (cx - ax) * (bz - az)
        if abs(det) < 1e-9:
            continue
        u = ((x - ax) * (cz - az) - (cx - ax) * (z - az)) / det
        v = ((bx - ax) * (z - az) - (x - ax) * (bz - az)) / det
        if min(u, v, 1 - u - v) >= -1e-6:
            hits.add(round(100 * (ay + u * (by - ay) + v * (cy - ay)), 2))
    return hits


def main():
    # 每个测点只约束关心的净空区间，保留上层步道、地基及水底几何。
    probes = {
        "outside": [(320, d, 0, 60, {0, 44, 56}) for d in (-32, 0, 32)]
                   + [(200, -110, 0, 60, {0}), (320, -100, -10, 10, {-6})],
        "village": [(x, d, 49, 80, {52}) for x in (108, 112, 117) for d in (-5, 0, 5)]
                   + [(360, -80, 0, 60, {0}), (360, 0, 0, 60, {0, 44, 50})]
                   + [(600, -40, 0, 60, {0}), (600, 36, 0, 60, {0, 44, 56})],
        "forest": [(340, 0, 0, 60, {0, 44, 54}), (340, -100, 0, 60, {0}),
                   (580, 0, 0, 60, {0, 22}), (580, -70, 0, 60, {0, 22}),
                   (1040, 0, 0, 60, {0, 22}), (745, 0, 0, 60, {0}), (1200, 0, 0, 60, {0})],
        "tower": [(605, 0, 1, 60, {27, 32}), (605, -80, 0, 60, {0})],
        # 无缝合体 3D 大世界 5 段 Chunk（xm_world_0..4）全核心锚点与接缝采样校验
        "xm_world_0": [(70, 0, -5, 60, {0}), (435, 0, -5, 60, {0})]
                      + [(740, d, 0, 60, {0, 44, 56}) for d in (-32, 0, 32)]
                      + [(620, -110, 0, 60, {0}), (740, -100, -10, 10, {-6}),
                         (724, 0, 80, 100, {84, 96}), (1300, 0, 50, 70, {64}),
                         (1840, 0, -5, 20, {0})],
        "xm_world_1": [(1860, 0, -5, 20, {0}), (1915, 0, 0, 60, {0, 1.6})]
                      + [(x, d, 49, 80, {52}) for x in (2108, 2112, 2117) for d in (-5, 0, 5)]
                      + [(2360, -80, 0, 60, {0}), (2360, 0, 0, 60, {0, 44, 50}),
                         (2810, 0, 0, 60, {0, 44, 56}), (2810, 30, 0, 60, {0, 44, 56}),
                         (2810, -90, -12, 10, {-8}), (2950, 0, -5, 20, {0})],
        "xm_world_2": [(2970, 0, -5, 20, {0}), (3420, 0, 0, 60, {0, 44, 54}),
                       (3420, -100, 0, 60, {0}), (3660, 0, 0, 60, {0, 22}),
                       (3660, -70, 0, 60, {0, 22}), (3825, 0, 0, 60, {0}), (3890, 0, -5, 20, {0})],
        "xm_world_3": [(3902, 0, -5, 20, {0}), (4120, 0, 0, 60, {0, 22}),
                       (4280, 0, 0, 60, {0}), (4790, 0, -5, 20, {0}), (4910, 0, -5, 20, {0})],
        "xm_world_4": [(4930, 0, -5, 20, {0}), (5250, 0, -5, 60, {0}),
                       (5565, 0, 1, 60, {27, 32}), (5565, -80, 0, 60, {0})],
    }
    for room, samples in probes.items():
        faces = list(triangles(room))
        for x, depth, bottom, top, expected in samples:
            heights = {h for h in surface_heights(faces, x, depth) if bottom <= h <= top}
            if heights != expected:
                raise ValueError(f"{room} ({x}, {depth}) 实测 {sorted(heights)}，预期 {sorted(expected)}")
        print(f"{room} 模型表面通过 {len(samples)} 处采样")


if __name__ == "__main__":
    main()
