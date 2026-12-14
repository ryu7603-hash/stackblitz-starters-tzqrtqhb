"""Build cover.jpg and an EPUB for one book directory.

Usage: python3 ebooks/build.py ebooks/<book>

The book directory holds manuscript.md and cover.json:
  {
    "title_lines": ["AIに仕事を", "任せる技術"],
    "subtitle": "非エンジニアのためのAIエージェント入門",
    "tagline": "指示・確認・習慣化の型がわかる",
    "author": "味くらべ編集部",
    "dark": "#1e3a5f", "light": "#eef3f8",
    "chips": ["指示", "確認", "安全", "習慣"],
    "output": "ai-agent.epub"
  }
"""

import json
import subprocess
import sys
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parent
W, H = 1600, 2560


def font_path():
    return subprocess.run(
        ["fc-match", "-f", "%{file}", "IPAGothic"],
        capture_output=True, text=True, check=True,
    ).stdout


def draw_cover(cfg, out):
    font = font_path()
    img = Image.new("RGB", (W, H), cfg["light"])
    d = ImageDraw.Draw(img)
    d.rectangle([0, 0, W, 900], fill=cfg["dark"])

    def center(text, y, size, fill):
        f = ImageFont.truetype(font, size)
        while d.textlength(text, font=f) > W - 200:
            size -= 4
            f = ImageFont.truetype(font, size)
        d.text(((W - d.textlength(text, font=f)) / 2, y), text, font=f, fill=fill)

    lines = cfg["title_lines"]
    top = 450 - len(lines) * 100
    for i, line in enumerate(lines):
        center(line, top + i * 200, 150, "#ffffff")

    center(cfg["subtitle"], 1040, 82, cfg["dark"])

    chips = cfg["chips"]
    r, gap = 115, 50
    x0 = (W - (len(chips) * 2 * r + (len(chips) - 1) * gap)) / 2
    f = ImageFont.truetype(font, 66)
    for i, label in enumerate(chips):
        cx, cy = x0 + r + i * (2 * r + gap), 1580
        d.ellipse([cx - r, cy - r, cx + r, cy + r], fill="#ffffff", outline=cfg["dark"], width=8)
        d.text((cx - d.textlength(label, font=f) / 2, cy - 38), label, font=f, fill=cfg["dark"])

    center(cfg["tagline"], 1960, 70, "#3a3a3a")
    center(cfg["author"], 2330, 70, cfg["dark"])
    img.save(out, quality=92)


def main():
    book = Path(sys.argv[1]).resolve()
    cfg = json.loads((book / "cover.json").read_text(encoding="utf-8"))
    draw_cover(cfg, book / "cover.jpg")
    subprocess.run(
        [
            "pandoc", "manuscript.md", "-o", cfg["output"],
            "--toc", "--toc-depth=1", "--split-level=1",
            "--epub-cover-image=cover.jpg", f"--css={ROOT / 'style.css'}",
        ],
        cwd=book, check=True, stderr=subprocess.DEVNULL,
    )
    print(f"built {book / cfg['output']}")


if __name__ == "__main__":
    main()
