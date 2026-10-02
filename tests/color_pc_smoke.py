#!/usr/bin/env python3
"""Check Bill's PC stats round trips with disposable SRAM and a debug party.
Usage: python tests/color_pc_smoke.py ROM_debug.gbc OUTPUT_DIR
The fixture enters the real PC routine from an initialized overworld menu.
All list, stats and cancel actions then use ordinary button input.
"""
from io import BytesIO
from pathlib import Path
import json
import sys
from PIL import ImageChops
from pyboy import PyBoy

rom = Path(sys.argv[1]).resolve()
out = Path(sys.argv[2]).resolve()
out.mkdir(parents=True, exist_ok=True)
symbols = {}
for line in rom.with_suffix('.sym').read_text().splitlines():
    if line and not line.startswith(';'):
        location, name = line.split()
        symbols[name] = tuple(int(n, 16) for n in location.split(':'))
game = PyBoy(str(rom), window='null', cgb=True,
             ram_file=BytesIO(bytes(32768)), sound_emulated=False)
game.set_emulation_speed(0)
hits = []
for name in ['EnterMap', 'BillsPCMenu', 'DisplayDepositWithdrawMenu',
             'StatusScreen', 'StatusScreen2', 'ClearBillPCMenuSub_CHS']:
    game.hook_register(*symbols[name], lambda context: hits.append(context), name)

def address(name):
    return symbols[name][1]

def press(key, frames=120):
    game.button(key, 8)
    game.tick(frames)

def copy_data(source, dest, count):
    data = game.memory[address(source):address(source) + count]
    for i, value in enumerate(data):
        game.memory[address(dest) + i] = value

try:
    game.tick(1800)
    game.button('select', 120)
    game.tick(150)
    press('down')
    press('a')
    for _ in range(100):
        if 'EnterMap' in hits:
            break
        press('b')  # Decline the six debug-party nicknames.
    game.tick(120)
    assert 'EnterMap' in hits and game.memory[address('wPartyCount')] == 6
    press('start')  # Initialize the text window and suspend overworld drawing.
    game.memory[address('wFlags_0xcd60')] |= 8
    bank, entry = symbols['BillsPC_']
    game.memory[0x2000] = bank
    game.memory[address('hLoadedROMBank')] = bank
    sp = game.register_file.SP - 2
    game.register_file.SP = sp
    game.memory[sp] = entry & 255
    game.memory[sp + 1] = entry >> 8
    game.register_file.PC = address('SaveScreenTilesToBuffer2')
    game.tick(120)
    default_map = bytes(game.memory[2, 0xd200:0xd300])
    reports = []
    for mode in ['deposit', 'withdraw']:
        if mode == 'deposit':
            press('down')
        else:
            # Build a three-mon box from the original debug party's boxed fields.
            game.memory[address('wPartyCount')] = 3
            game.memory[address('wBoxCount')] = 3
            copy_data('wPartySpecies', 'wBoxSpecies', 3)
            game.memory[address('wBoxSpecies') + 3] = 255
            party_size = address('wPartyMon2') - address('wPartyMon1')
            box_size = address('wBoxMon2') - address('wBoxMon1')
            for i in range(3):
                for j in range(box_size):
                    game.memory[address('wBoxMon1') + i * box_size + j] = game.memory[address('wPartyMon1') + i * party_size + j]
            copy_data('wPartyMon1Nick', 'wBoxMon1Nick', 3 * (address('wPartyMon2Nick') - address('wPartyMon1Nick')))
            press('up')
        press('a')
        press('a')
        press('down')
        before = game.screen.image.copy().crop((48, 24, 112, 72))
        game.screen.image.save(out / f'{mode}-before.png')
        for repetition in range(2):
            returned = hits.count('ClearBillPCMenuSub_CHS')
            press('a')
            for _ in range(12):
                if hits.count('ClearBillPCMenuSub_CHS') > returned:
                    break
                press('a')
            assert hits.count('ClearBillPCMenuSub_CHS') == returned + 1
            game.tick(30)
            game.screen.image.save(out / f'{mode}-after-{repetition}.png')
            after = game.screen.image.copy().crop((48, 24, 112, 72))
            assert ImageChops.difference(before.convert('RGB'), after.convert('RGB')).getbbox() is None, 'PC names changed appearance after stats'
            assert bytes(game.memory[2, 0xd231:0xd261]) == bytes([7] * 48), 'Static names use map colors or VRAM bank 1'
        main_menu = hits.count('BillsPCMenu')
        press('b')
        assert hits.count('BillsPCMenu') > main_menu
        assert bytes(game.memory[2, 0xd200:0xd300]) == default_map, 'Temporary text colors leaked into map palettes'
        reports.append(mode)
    report = {'rom': rom.name, 'modes': reports, 'round_trips_per_mode': 2,
              'names_pixel_identical': True, 'map_palettes_restored': True}
    (out / 'report.json').write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps(report))
finally:
    game.stop(save=False)
