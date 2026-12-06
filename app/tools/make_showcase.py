from pathlib import Path
import math
import random
from PIL import Image, ImageDraw, ImageFilter, ImageFont

ROOT = Path(__file__).resolve().parent.parent
SCREENS = ROOT / "qa" / "screens"
OUT = ROOT.parent / "docs" / "screenshots"
OUT.mkdir(parents=True, exist_ok=True)

W, H = 1800, 1180
FLOUR = (242, 235, 221)
INK = (30, 28, 24)
MUTED = (123, 113, 98)
CRUST = (164, 81, 47)
PAPER = (255, 253, 247)

canvas = Image.new("RGB", (W, H), FLOUR)
draw = ImageDraw.Draw(canvas)

random.seed(11)
for _ in range(2600):
    x = random.randrange(W)
    y = random.randrange(H)
    c = (30, 28, 24)
    draw.point((x, y), fill=(235, 226, 210))

newsreader = ImageFont.truetype(str(ROOT / "assets" / "fonts" / "Newsreader-Variable.ttf"), 82)
newsreader_small = ImageFont.truetype(str(ROOT / "assets" / "fonts" / "Newsreader-Variable.ttf"), 34)
mono = ImageFont.truetype(str(ROOT / "assets" / "fonts" / "DMMono-Regular.ttf"), 18)

draw.text((74, 56), "PROOF", font=mono, fill=CRUST)
draw.text((74, 92), "Good bread, remembered.", font=newsreader, fill=INK)
draw.text(
    (78, 196),
    "A sourdough journal for the starter, the formula, and every loaf that taught you something.",
    font=newsreader_small,
    fill=MUTED,
)

files = ["today.png", "starter.png", "formula.png", "journal.png"]
labels = ["TODAY", "STARTER", "FORMULA", "JOURNAL"]

phone_w, phone_h = 350, 760
gap = 34
start_x = (W - (phone_w * 4 + gap * 3)) // 2
y = 288

for index, (name, label) in enumerate(zip(files, labels)):
    image = Image.open(SCREENS / name).convert("RGB")
    image = image.resize((phone_w, phone_h), Image.LANCZOS)

    mask = Image.new("L", (phone_w, phone_h), 0)
    mask_draw = ImageDraw.Draw(mask)
    mask_draw.rounded_rectangle((0, 0, phone_w, phone_h), radius=34, fill=255)

    shadow = Image.new("RGBA", (phone_w + 80, phone_h + 80), (0, 0, 0, 0))
    shadow_draw = ImageDraw.Draw(shadow)
    shadow_draw.rounded_rectangle(
        (40, 44, phone_w + 40, phone_h + 44),
        radius=38,
        fill=(30, 28, 24, 70),
    )
    shadow = shadow.filter(ImageFilter.GaussianBlur(18))

    x = start_x + index * (phone_w + gap)
    canvas.paste(shadow, (x - 40, y - 40), shadow)
    canvas.paste(image, (x, y), mask)

    draw.rounded_rectangle(
        (x, y, x + phone_w, y + phone_h),
        radius=34,
        outline=(200, 184, 159),
        width=2,
    )
    draw.text((x + 14, y + phone_h + 22), label, font=mono, fill=CRUST)

draw.text(
    (W - 640, H - 46),
    "FLUTTER PROTOTYPE  ·  PRD  ·  DESIGN SYSTEM",
    font=mono,
    fill=MUTED,
)

canvas.save(OUT / "showcase.png", quality=95)
print("Wrote", OUT / "showcase.png")
