"""Rebuild the shipped V3 character atlases from the canonical character art."""

from pathlib import Path
import runpy


if __name__ == "__main__":
    generator = Path(__file__).resolve().parents[2] / "tools" / "build_character_motion_v3.py"
    runpy.run_path(str(generator), run_name="__main__")
