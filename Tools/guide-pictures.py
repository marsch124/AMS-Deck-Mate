#!/usr/bin/env python3
"""Makes the pictures of Settings > How it works (Mac, and the Mac-drawn ones of the iPhone and iPad app).

The Mac app draws every screen with invented values (--snapshots); this script cuts the parts the guide
shows out of those pictures, by day and by night, and puts them in App/Resources/Guide and Phone/Resources/Guide.
    python3 Tools/guide-pictures.py ["path/to/AMS Deck Mate.app"]
No real data: the picture mode only knows invented values. Marks in Core/.../GuideCourse.swift are in points
of the CUT picture (SCALE pixels a point; GuidePicture.pixelsPerPoint must match).
"""
import os, shutil, subprocess, sys, tempfile
from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.join(HERE, "..")
OUTS = [os.path.join(ROOT, "App", "Resources", "Guide"), os.path.join(ROOT, "Phone", "Resources", "Guide")]
APP = sys.argv[1] if len(sys.argv) > 1 else os.path.join(ROOT, "build", "Build", "Products", "Release", "AMS Deck Mate.app")
SCALE = 2

# name: (snapshot, cut in points: left, top, right, bottom, or None for all)
PARTS = {
    "keys":       ("deck", None),
    "says":       ("deck-says", None),
    "setup":      ("setup", None),
    "kinds":      ("kinds", None),
    "icons":      ("icons", None),
    "setuplong":  ("setup-long", (686, 10, 1014, 740)),
    "ask":        ("deck-mac", None),
    "move":       ("setup", (244, 40, 670, 338)),
    "pages":      ("setup-overview", (0, 10, 1014, 440)),
    "follow":     ("setup", (0, 10, 230, 380)),
    "favourites": ("setup-places", (240, 435, 675, 560)),
    "several":    ("setup-places", (0, 465, 225, 700)),
    "hub":        ("setup", (0, 350, 230, 480)),
    "live":       ("setup-places", (244, 76, 670, 338)),
    "find":       ("deck-find", None),
    "box":        ("settings", None),
    "phone":      ("settings-phone", None),
    "settings":   ("settings", None),
    "restore":    ("restore", None),
}

def main():
    with tempfile.TemporaryDirectory() as folder:
        subprocess.run([os.path.join(APP, "Contents", "MacOS", "AMS Deck Mate"), "--snapshots", folder, "--scale", str(SCALE)], check=True, timeout=400)
        for out in OUTS: os.makedirs(out, exist_ok=True)
        for name, (source, box) in PARTS.items():
            for tag in ("day", "night"):
                image = Image.open(os.path.join(folder, f"{source}-{tag}.png")).convert("RGB")
                if box: image = image.crop(tuple(SCALE * v for v in box))
                image = image.quantize(256, method=Image.Quantize.MEDIANCUT, dither=Image.Dither.NONE).convert("RGB") if False else image
                for out in OUTS:
                    path = os.path.join(out, f"guide-{name}-{tag}.png")
                    image.save(path, optimize=True)
                print(f"guide-{name}-{tag}.png {image.width // SCALE} x {image.height // SCALE} points")

if __name__ == "__main__":
    main()
