#!/usr/bin/env python3
"""Exercise the existing debug FIGHT menu, party stats and experience award.
Requires pyboy and Pillow. Uses buttons and disposable SRAM. Selects Surf in the debug move slot for a deterministic win.
Usage: python tests/color_battle_smoke.py buildRGB/pokered_debug.gbc /tmp/battle-red
"""
from pathlib import Path
from io import BytesIO
import json
import sys
from pyboy import PyBoy
rom = Path(sys.argv[1]).resolve()
out = Path(sys.argv[2]).resolve()
out.mkdir(parents=True, exist_ok=True)
sym = {}
for line in rom.with_suffix('.sym').read_text().splitlines():
    if line and not line.startswith(';'):
        address, name = line.split()
        sym[name] = tuple(int(x, 16) for x in address.split(':'))
game = PyBoy(str(rom), window='null', cgb=True, ram_file=BytesIO(bytes(32768)), sound_emulated=False)
game.set_emulation_speed(0)
hits = []
gen2 = 'AnimateEXPBar' in sym
hook_names = ['DisplayBattleMenu', 'StatusScreen', 'GainExperience']
if gen2:
    hook_names.append('AnimateEXPBar')
for name in hook_names:
    game.hook_register(*sym[name], lambda name: hits.append(name), name)
def press(key, frames=90, hold=8):
    game.button(key, hold)
    game.tick(frames)
def shot(name):
    game.screen.image.save(out / f'{name}.png')
try:
    game.tick(1800)
    press('select', 150, 120)
    press('a', 180)
    press('down', 30)
    press('a', 120)
    for i in range(30):
        game.tick(90)
        if 'DisplayBattleMenu' in hits:
            break
        press('a')
    assert 'DisplayBattleMenu' in hits, 'Battle menu did not open'
    game.tick(90)
    shot('battle-menu')
    if gen2:
        assert bytes(game.memory[0, 0x9620:0x9800]) == bytes(game.memory[1, 0x9620:0x9800]), 'Battle HUD overrides were not mirrored'
    if gen2:
        exp_graphics = (rom.parent / 'gfx/gs/exp_bar.2bpp').read_bytes()
        assert bytes(game.memory[1, 0x9500:0x9500 + len(exp_graphics)]) == exp_graphics, 'EXP graphics missing from VRAM bank 1'
        tilemap = sym['wTileMap'][1]
        assert all(0x50 <= tile <= 0x58 for tile in game.memory[tilemap + 230:tilemap + 238]), 'EXP tiles overlap the CHS cache'
        assert all(attr == 12 for attr in game.memory[2, 0xd200 + 230:0xd200 + 238]), 'EXP attributes select the wrong VRAM bank'

    press('down', 30)
    press('a', 120)
    shot('party')
    press('a', 120)
    shot('party-actions')
    press('down', 30)
    press('a', 120)
    shot('stats')
    if gen2:
        assert bytes(game.memory[0, 0x9620:0x9800]) == bytes(game.memory[1, 0x9620:0x9800]), 'Stats HUD/PP overrides were not mirrored'
    assert 'StatusScreen' in hits, 'Party stats did not open'
    press('a', 120)
    shot('stats-page-2')
    for _ in range(4):
        press('b', 60)
    press('up', 30)
    # The CHS debug battle defaults to Pound regardless of the displayed move.
    # Select Surf in its debug-only move slot to exercise experience reliably.
    game.memory[sym["wTestBattlePlayerSelectedMove"][1]] = 57
    for i in range(240):
        press('a', 90)
        if ('AnimateEXPBar' if gen2 else 'GainExperience') in hits:
            game.tick(90)
            break
    shot('end')
    assert 'GainExperience' in hits, 'No experience awarded'
    if gen2:
        assert 'AnimateEXPBar' in hits, 'EXP bar did not animate'
    shot('experience')
    report = {'rom': rom.name, 'gen_2_graphics': gen2, 'battle_menus': hits.count('DisplayBattleMenu'),
              'stats': hits.count('StatusScreen'), 'experience': hits.count('GainExperience'), 'exp_bar': hits.count('AnimateEXPBar')}
    (out / 'report.json').write_text(json.dumps(report, indent=2))
    print(json.dumps(report))
finally:
    game.stop(save=False)
