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
