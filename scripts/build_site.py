#!/usr/bin/env python3
"""Stage only website files and catalog media for GitHub Pages."""
import json
from pathlib import Path
import shutil
import subprocess

REPO = Path(__file__).resolve().parents[1]
WEB_VIDEO_SECONDS = 12


def web_video(source, target):
    """Encode a bounded, silent preview while retaining the source for installs."""
    target.parent.mkdir(parents=True, exist_ok=True)
    subprocess.run([
        "ffmpeg", "-nostdin", "-y", "-v", "error", "-threads", "2", "-i", str(source),
        "-t", str(WEB_VIDEO_SECONDS), "-an", "-vf", "fps=12,scale=w='min(960,iw)':h=-2:flags=lanczos",
        "-c:v", "libx264", "-preset", "fast", "-crf", "30", "-pix_fmt", "yuv420p",
        "-movflags", "+faststart", str(target),
    ], check=True)
    if not target.is_file() or target.stat().st_size == 0:
        raise RuntimeError(f"Empty web preview: {source}")


def main():
    destination = REPO / "build/site"
    if destination.exists():
        shutil.rmtree(destination)
    destination.mkdir(parents=True)
    shutil.copy2(REPO / "index.html", destination / "index.html")
    shutil.copytree(REPO / "website", destination / "website")
    for theme in json.loads((REPO / "theme-catalog.json").read_text())["themes"]:
        for asset in {theme["wallpaper"], theme["thumbnail"]}:
            target = destination / "themes" / theme["id"] / asset
            target.parent.mkdir(parents=True, exist_ok=True)
            source = REPO / "themes" / theme["id"] / asset
            if source.suffix.lower() == ".mp4":
                web_video(source, target)
            else:
                shutil.copy2(source, target)
    print(destination)


if __name__ == "__main__":
    main()
