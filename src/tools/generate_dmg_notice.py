#!/usr/bin/env python3
"""Render the DMG notice from the project's existing Chinese and Latin glyphs.

Run from any directory with Python + Pillow. The generated PNG is a source asset;
normal ROM builds only need RGBGFX, not this generator or Pillow.
"""
from pathlib import Path
import re
from PIL import Image

root = Path(__file__).resolve().parents[1]
charmap = (root / 'charmap.asm').read_text()
chinese_codes = dict(re.findall(r'charmap "(.)",\s*\$([0-9A-Fa-f]{4}), 2', charmap))
latin_codes = dict(re.findall(r'charmap "(.)",\s*\$([0-9A-Fa-f]{2})(?![0-9A-Fa-f])', charmap))
latin_font = Image.open(root / 'gfx/font/font.png').convert('L')


def glyph(char):
    if char == ' ':
        return Image.new('L', (4, 12), 255)
    if char in chinese_codes:
        code = int(chinese_codes[char], 16)
        page, index = code >> 8, code & 0xff
        half = 'H' if index & 0x80 else 'L'
        data = (root / f'dfs/ChineseFonts_{page:02X}_{half}.bin').read_bytes()
        start = (index & 0x7f) * 18
        data = data[start:start + 18]
        assert len(data) == 18
        # DFS stores a 12x12 glyph as three 4x12 strips, two rows per byte.
        tile = Image.new('L', (12, 12), 255)
        for strip in range(3):
            for y in range(12):
                bits = (data[strip * 6 + y // 2] >> (4 if y % 2 == 0 else 0)) & 15
                for x in range(4):
                    tile.putpixel((strip * 4 + x, y), 0 if bits & (8 >> x) else 255)
        return tile
    index = int(latin_codes[char], 16) - 0x80
    assert 0 <= index < 128
    x, y = (index % 16) * 8, (index // 16) * 8
    tile = Image.new('L', (8, 12), 255)
    tile.paste(latin_font.crop((x, y, x + 8, y + 8)), (0, 3))
    return tile


canvas = Image.new('L', (160, 64), 255)
for text, y in [('本游戏不支持', 4), ('黑白 Game Boy', 24), ('请使用 GBC 或 GBA', 48)]:
    letters = [glyph(c) for c in text]
    width = sum(g.width for g in letters)
    assert width <= 144
    x = (160 - width) // 2
    for letter in letters:
        canvas.paste(letter, (x, y))
        x += letter.width
# Tile zero doubles as the blank tile for the rest of the screen.
assert canvas.crop((0, 0, 8, 8)).getextrema() == (255, 255)
output = root / 'gfx/splash/dmg_notice.png'
canvas.save(output)
print(output)
