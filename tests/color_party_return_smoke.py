#!/usr/bin/env python3
"""Trace party-menu return with an existing save, without modifying the save.
Usage: python tests/color_party_return_smoke.py ROM.gbc SAVE.sav OUTPUT_DIR
The fixture must have Pokemon and the Pokedex (Pokemon is the second menu item).
"""
from io import BytesIO
from pathlib import Path
import json
import sys
from pyboy import PyBoy

rom, save, out = [Path(p).resolve() for p in sys.argv[1:4]]
out.mkdir(parents=True, exist_ok=True)
symbols = {}
for line in rom.with_suffix('.sym').read_text().splitlines():
    if line and not line.startswith(';'):
        location, name = line.split()
        symbols[name] = tuple(int(n, 16) for n in location.split(':'))
saved = save.read_bytes()
game = PyBoy(str(rom), window='null', cgb=True,
             ram_file=BytesIO(saved), sound_emulated=False)
game.set_emulation_speed(0)
trace = []
recording = False

def hook(name):
    global recording
    if name == 'StartMenu_Pokemon.exitMenu':
        recording = True
    if recording:
        trace.append({'name': name, 'frame': game.frame_count,
                      'lcd_enabled': bool(game.memory[0xff40] & 128)})
    if name == 'RedisplayStartMenu':
        recording = False

for name in ['StartMenu_Pokemon.exitMenu', 'DisableLCD', 'EnableLCD',
             'LoadTilesetTilePatternData', 'InitMapSprites', 'RedisplayStartMenu']:
    game.hook_register(*symbols[name], hook, name)

def press(key, frames=120):
    game.button(key, 8)
    game.tick(frames)

try:
    game.tick(1500)
    press('start', 150)
    for _ in range(3):
        press('a', 240)
    press('start')
    press('down', 30)
    for iteration in range(3):
        trace.clear()
        press('a')
        game.screen.image.save(out / f'party-{iteration}.png')
        press('b')
        game.screen.image.save(out / f'returned-{iteration}.png')
        names = [event['name'] for event in trace]
        assert names.count('DisableLCD') == names.count('EnableLCD') == 1, trace
        assert names.index('DisableLCD') < names.index('LoadTilesetTilePatternData') < names.index('InitMapSprites') < names.index('EnableLCD'), trace
        assert names[-1] == 'RedisplayStartMenu', trace
        for event in trace:
            if event['name'] in ['LoadTilesetTilePatternData', 'InitMapSprites']:
                assert not event['lcd_enabled'], trace
        (out / f'trace-{iteration}.json').write_text(json.dumps(trace, indent=2) + '\n')
    assert save.read_bytes() == saved, 'Input save changed'
    print(json.dumps({'rom': rom.name, 'round_trips': 3, 'lcd_off_intervals_per_return': 1,
                      'input_save_unchanged': True}))
finally:
    game.stop(save=False)
