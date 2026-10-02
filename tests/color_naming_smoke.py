#!/usr/bin/env python3
"""Check Chinese IME palettes after entering from the overworld and battle.
Usage: python tests/color_naming_smoke.py ROM_debug.gbc OUTPUT_DIR
Uses disposable SRAM, a debug party and a one-Master-Ball bag fixture.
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

def address(name):
    return symbols[name][1]

def press(key, frames=120, hold=8):
    game.button(key, hold)
    game.tick(frames)

def verify_candidates(context):
    assert 'DisplayNamingScreen' in hits
    game.tick(120)
    press('a')  # Type pinyin A; its Chinese candidates are staticized to low tiles.
    assert hits.count('DFSStaticize') >= 12, 'Candidate glyphs were not drawn'
    assert game.memory[2, 0xd701] == 0, 'Naming inherited tile-based map colors'
    assert bytes(game.memory[2, 0xd200:0xd368]) == bytes(360), 'Naming inherited non-text palettes or VRAM bank 1'
    game.screen.image.save(out / f'{context}-candidates.png')
    candidate_pixels = set(map(tuple, game.screen.ndarray[80:112, 8:152].reshape(-1, 4)))
    assert len(candidate_pixels) == 2, f'Expected black/white candidates, got {candidate_pixels}'

results = []
for context in ['overworld', 'battle']:
    game = PyBoy(str(rom), window='null', cgb=True,
                 ram_file=BytesIO(bytes(32768)), sound_emulated=False)
    game.set_emulation_speed(0)
    hits = []
    for name in ['EnterMap', 'DisplayBattleMenu', 'DisplayTwoOptionMenu',
                 'DisplayNamingScreen', 'DFSStaticize']:
        game.hook_register(*symbols[name], lambda context: hits.append(context), name)
    try:
        game.tick(1800)
        press('select', 150, 120)
        if context == 'overworld':
            press('down')
            press('a')
            for _ in range(100):
                if 'EnterMap' in hits:
                    break
                press('b')
            game.tick(120)
            assert 'EnterMap' in hits
            press('start')
            assert game.memory[2, 0xd701] == 1
            # Enter the real name-rater routine from the initialized menu fixture.
            bank, entry = symbols['DisplayNameRaterScreen']
            game.memory[0x2000] = bank
            game.memory[address('hLoadedROMBank')] = bank
            game.memory[address('wWhichPokemon')] = 0
            game.register_file.PC = entry
            game.tick(180)
        else:
            press('a', 180)
            press('down', 30)
            press('a')
            for _ in range(30):
                if 'DisplayBattleMenu' in hits:
                    break
                press('a')
            game.tick(90)
            assert 'DisplayBattleMenu' in hits
            game.memory[address('wNumBagItems')] = 1
            for i, value in enumerate([1, 1, 255]):
                game.memory[address('wBagItems') + i] = value
            before = hits.count('DisplayTwoOptionMenu')
            press('right', 30)
            press('a')
            for _ in range(90):
                if hits.count('DisplayTwoOptionMenu') > before:
                    break
                press('a', 90)
            game.tick(90)
            assert hits.count('DisplayTwoOptionMenu') > before
            if 'AnimateEXPBar' in symbols:
                assert any(a & 8 for a in game.memory[2, 0xd200:0xd368])
            press('a')  # Yes: nickname the captured Pokemon through the real menu.
        verify_candidates(context)
        press('start')
        game.tick(120)
        if context == 'overworld':
            assert game.memory[2, 0xd701] == 1, 'Map palette mode was not restored'
        elif 'AnimateEXPBar' in symbols:
            assert any(a & 8 for a in game.memory[2, 0xd200:0xd368]), 'Battle attributes were not restored'
        results.append(context)
    finally:
        game.stop(save=False)
report = {'rom': rom.name, 'contexts': results, 'chinese_candidates_black_and_white': True,
          'background_uses_vram_bank_0': True}
(out / 'report.json').write_text(json.dumps(report, indent=2) + '\n')
print(json.dumps(report))
