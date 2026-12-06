from pathlib import Path
import json
from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parent.parent
INK = (30, 28, 24, 255)
BUTTER = (232, 184, 92, 255)
PAPER = (255, 253, 247, 255)
CRUST = (164, 81, 47, 255)
PROOF = (47, 93, 99, 255)


def draw_mark(size: int, background: tuple | None = INK, transparent=False) -> Image.Image:
    scale = 4
    s = size * scale
    image = Image.new("RGBA", (s, s), (0, 0, 0, 0) if transparent else background)
    d = ImageDraw.Draw(image)
    cx = cy = s // 2
    r = int(s * 0.335)
    d.ellipse((cx - r, cy - r, cx + r, cy + r), fill=BUTTER if not transparent else (232, 184, 92, 255))
    ring = max(2, int(s * 0.014))
    d.ellipse((cx - r, cy - r, cx + r, cy + r), outline=INK, width=ring)

    font_path = ROOT / "assets" / "fonts" / "Newsreader-Variable.ttf"
    font = ImageFont.truetype(str(font_path), int(s * 0.60))
    d.text((cx, cy - int(s * 0.015)), "P", font=font, fill=INK, anchor="mm")

    # a small proof mark under the monogram
    dot = max(2, int(s * 0.018))
    d.ellipse(
        (cx - dot, cy + int(s * 0.29), cx + dot, cy + int(s * 0.29) + dot * 2),
        fill=CRUST,
    )
    return image.resize((size, size), Image.LANCZOS)


def save(image: Image.Image, path: Path):
    path.parent.mkdir(parents=True, exist_ok=True)
    image.save(path)


def main():
    docs = ROOT.parent / "docs" / "assets"
    master = draw_mark(1024)
    save(master, docs / "app-icon.png")
    save(draw_mark(512, transparent=True), docs / "brand-mark.png")

    android = {
        "mipmap-mdpi": 48,
        "mipmap-hdpi": 72,
        "mipmap-xhdpi": 96,
        "mipmap-xxhdpi": 144,
        "mipmap-xxxhdpi": 192,
    }
    for folder, size in android.items():
        save(draw_mark(size), ROOT / "android" / "app" / "src" / "main" / "res" / folder / "ic_launcher.png")

    ios_dir = ROOT / "ios" / "Runner" / "Assets.xcassets" / "AppIcon.appiconset"
    contents = json.loads((ios_dir / "Contents.json").read_text())
    for entry in contents["images"]:
        filename = entry.get("filename")
        if not filename:
            continue
        size = float(entry["size"].split("x")[0])
        scale = int(entry.get("scale", "1x")[:-1])
        px = int(size * scale)
        save(draw_mark(px), ios_dir / filename)

    web_icons = ROOT / "web" / "icons"
    save(draw_mark(192), web_icons / "Icon-192.png")
    save(draw_mark(512), web_icons / "Icon-512.png")
    save(draw_mark(192), web_icons / "Icon-maskable-192.png")
    save(draw_mark(512), web_icons / "Icon-maskable-512.png")
    save(draw_mark(64), ROOT / "web" / "favicon.png")

    print("Generated app icons and brand marks.")


if __name__ == "__main__":
    main()
