#!/usr/bin/env python3
"""Sinh bang do rong ky tu (don vi 1/1000 em) cua Liberation Sans (tuong thich so lieu voi Arial) de build_pptx.js uoc luong
chu co vua o khong. Dung: python3 -I slides/font_widths.py <out.json>   (can Pillow, font Liberation)."""
import json, sys
from PIL import ImageFont
D = "/usr/share/fonts/liberation/"
out = {}
for key, f in (("r", "LiberationSans-Regular.ttf"), ("b", "LiberationSans-Bold.ttf")):
    font = ImageFont.truetype(D + f, 1000)
    cps = list(range(0x20, 0x250)) + list(range(0x1E00, 0x1F00)) + list(range(0x2010, 0x2030)) + list(range(0x2190, 0x21A0)) + list(range(0x2200, 0x2210)) + list(range(0x2240, 0x2270)) + [0x03A3, 0x03B1, 0x00D7, 0x2248, 0x2264, 0x2265, 0x2460, 0x2461, 0x2462, 0x2463, 0x2074, 0x2212]
    out[key] = {chr(c): round(font.getlength(chr(c))) for c in cps}
json.dump(out, open(sys.argv[1], "w", encoding="utf-8"), ensure_ascii=False)
print("ok", len(out["r"]), "glyph")
