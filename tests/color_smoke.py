#!/usr/bin/env python3
"""Headless GBC integration checks. Requires pyboy and Pillow; uses disposable SRAM.

Usage: python tests/color_smoke.py buildRGB/pokered.gbc /tmp/color-red
"""
from io import BytesIO
from pathlib import Path
import json
import sys
from pyboy import PyBoy

rom = Path(sys.argv[1]).resolve()
out = Path(sys.argv[2]).resolve()
out.mkdir(parents=True, exist_ok=True)
symbols = {}
for line in rom.with_suffix('.sym').read_text().splitlines():
    if line and not line.startswith(';'):
        location, name = line.split()
        symbols[name] = tuple(int(n, 16) for n in location.split(':'))
ram = BytesIO(bytes(32768))
game = PyBoy(str(rom), window='null', cgb=True, ram_file=ram, sound_emulated=False)
game.set_emulation_speed(0)
entered = []
for name in ['DisplayNamingScreen', 'EnterMap', 'SaveSAV', 'SaveSAVtoSRAM', 'LoadSAV']:
    bank, address = symbols[name]
    game.hook_register(bank, address, lambda context: entered.append(context), name)

def value(name):
    return game.memory[symbols[name][1]]

def press(key, frames=90, hold=8):
    game.button(key, hold)
    game.tick(frames)

def shot(name):
    game.screen.image.save(out / (name + '.png'))

try:
    game.tick(1500)
    shot('title')
    press('start', 120)
    press('a', 120)
    names = 0
    for step in range(100):
        if 'EnterMap' in entered:
            break
        if entered.count('DisplayNamingScreen') > names:
            names += 1
            game.tick(120)
            shot(f'naming-{names}')
            # Symbol mode accepts a Latin A directly; no ROM/RAM edits are used.
            press('select')
            press('a')
            press('start', 120)
        else:
            press('a', 120)
            if step == 5:
                shot('oak-dialogue')
    assert 'EnterMap' in entered, 'New game did not reach the overworld'
    game.tick(120)
    shot('bedroom')
    assert value('wCurMap') == 0x26, 'Expected RedsHouse2F'
    assert value('wPlayerName') == 0x80, 'Name entry did not persist A'
    # Walk around the desk to the stairs; release between steps.
    for key in ['right', 'right'] + ['up'] * 5 + ['right'] * 2:
        press(key, 35, 12)
    game.tick(120)
    shot('stairs')
    assert value('wCurMap') == 0x25, 'Stair warp failed'
    for key in ['down'] * 5 + ['left'] * 4 + ['down'] * 2:
        press(key, 35, 12)
    game.tick(120)
    shot('pallet-town')
    assert value('wCurMap') == 0, 'House exit did not reach Pallet Town'
    press('start')
    shot('start-menu')
    for _ in range(3):
        press('down', 30)
    press('a')
    shot('save-prompt')
    for _ in range(5):
        press('a', 120)
    assert 'SaveSAVtoSRAM' in entered, 'Save was not written'
    shot('saved')
    with (out / 'overworld.state').open('wb') as stream:
        game.save_state(stream)
    saved = b''.join(bytes(game.memory[bank, 0xa000:0xbfff] + [game.memory[bank, 0xbfff]]) for bank in range(4))
    assert saved != bytes(32768), 'SRAM is empty'
    (out / 'test.sav').write_bytes(saved)
    game.stop(save=False)
    game = PyBoy(str(rom), window='null', cgb=True, ram_file=BytesIO(saved), sound_emulated=False)
    game.set_emulation_speed(0)
    loaded = []
    game.hook_register(*symbols['LoadSAV'], lambda _: loaded.append(True), None)
    game.tick(1500)
    press('start', 150)
    shot('continue-menu')
    for _ in range(4):
        press('a', 120)
    shot('loaded')
    assert loaded, 'Continue did not load the save'
    assert value('wPlayerName') == 0x80 and value('wCurMap') == 0, 'Saved player/map changed'
    report = {'rom': rom.name, 'names_entered': names, 'map': value('wCurMap'),
              'colors': len(set(map(tuple, game.screen.ndarray.reshape(-1, 4)))),
              'hooks': entered, 'save_reload': True}
    (out / 'report.json').write_text(json.dumps(report, indent=2))
    print(json.dumps(report))
finally:
    game.stop(save=False)
