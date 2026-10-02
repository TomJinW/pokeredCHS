#!/usr/bin/env python3
"""Check the Chinese DMG notice and normal CGB boot with disposable SRAM.

Usage: python tests/color_dmg_smoke.py buildRGB/pokered.gbc /tmp/dmg-red
PyBoy's bundled boot ROM sets A=$11 even with cgb=False for this CGB-only ROM.
The entry hook supplies the real DMG post-boot A=$01; no cartridge bytes change.
"""
from io import BytesIO
from pathlib import Path
import json
import sys
from PIL import Image, ImageChops
from pyboy import PyBoy

rom = Path(sys.argv[1]).resolve()
out = Path(sys.argv[2]).resolve()
out.mkdir(parents=True, exist_ok=True)
symbols = {}
for line in rom.with_suffix('.sym').read_text().splitlines():
    if line and not line.startswith(';'):
        location, name = line.split()
        symbols[name] = tuple(int(n, 16) for n in location.split(':'))
expected = Image.open(rom.parent / 'gfx/splash/dmg_notice.png').convert('L')
report = {}
for cgb in [False, True]:
    game = PyBoy(str(rom), window='null', cgb=cgb,
                 ram_file=BytesIO(bytes(32768)), sound_emulated=False)
    game.set_emulation_speed(0)
    entered = []
    if not cgb:
        game.hook_register(*symbols['InitializeColor'],
                           lambda _: setattr(game.register_file, 'A', 1), None)
    for name in ['RunDmgError', '_Start']:
        game.hook_register(*symbols[name], lambda name: entered.append(name), name)
    try:
        game.tick(600)
        if cgb:
            assert entered == ['_Start'], entered
            game.tick(900)
            game.screen.image.save(out / 'cgb-title.png')
        else:
            assert entered == ['RunDmgError'], entered
            # Compare binary pixels, independently of the emulator's DMG tint.
            actual = game.screen.image.convert('L').point(lambda p: 255 if p > 127 else 0)
            reference = Image.new('L', (160, 144), 255)
            reference.paste(expected, (0, 40))
            assert ImageChops.difference(actual, reference).getbbox() is None
            game.screen.image.save(out / 'dmg-notice.png')
            game.button('start', 8)
            game.tick(300)
            assert entered == ['RunDmgError'], entered
            assert game.screen.image.convert('L').point(lambda p: 255 if p > 127 else 0) == actual
        report['cgb' if cgb else 'dmg'] = entered
    finally:
        game.stop(save=False)
(out / 'report.json').write_text(json.dumps(report, indent=2) + '\n')
print(json.dumps(report))
