#!/usr/bin/env python3
"""Catch a debug opponent and check the nickname window over the EXP-bar row.
Usage: python tests/color_dialog_border_smoke.py ROM.gbc OUTPUT_DIR
Uses disposable SRAM and one injected Master Ball; catches through normal menus.
"""
from pathlib import Path
from io import BytesIO
from pyboy import PyBoy
import sys,json
rom=Path(sys.argv[1]).resolve();out=Path(sys.argv[2]).resolve();out.mkdir(parents=True,exist_ok=True);sym={}
for line in rom.with_suffix('.sym').read_text().splitlines():
 if line and not line.startswith(';'):
  loc,name=line.split();sym[name]=tuple(int(x,16) for x in loc.split(':'))
g=PyBoy(str(rom),window='null',cgb=True,ram_file=BytesIO(bytes(32768)),sound_emulated=False);g.set_emulation_speed(0)
hits=[]
for name in ['DisplayBattleMenu','DisplayTwoOptionMenu']:
 g.hook_register(*sym[name],lambda name:hits.append(name),name)
def press(key,frames=90,hold=8):g.button(key,hold);g.tick(frames)
def write(name,values):
 a=sym[name][1]
 for i,v in enumerate(values):g.memory[a+i]=v
try:
 g.tick(1800);press('select',150,120);press('a',180);press('down',30);press('a',120)
 for _ in range(30):
  if 'DisplayBattleMenu' in hits:break
  press('a')
 g.tick(90)
 assert 'DisplayBattleMenu' in hits
 # A controlled bag fixture; the catch and nickname prompt use the real game flow.
 write('wNumBagItems',[1]);write('wBagItems',[1,1,255])
 before=hits.count('DisplayTwoOptionMenu')
 press('right',30);press('a',120)
 for _ in range(90):
  if hits.count('DisplayTwoOptionMenu')>before:break
  press('a',90)
 g.tick(90)
 g.screen.image.save(out/'nickname.png')
 assert hits.count('DisplayTwoOptionMenu')>before,hits
 gen2='AnimateEXPBar' in sym
 tm=sym['wTileMap'][1];tiles=g.memory[tm+230:tm+238];attrs=g.memory[2,0xd200+230:0xd200+238]
 if gen2:
  assert bytes(g.memory[0,0x9620:0x9800])==bytes(g.memory[1,0x9620:0x9800]), 'Textbox borders missing from bank 1'
  assert any(0x79<=tile<=0x7e and attr&8 for tile,attr in zip(tiles,attrs)), (tiles,attrs)
 else:
  assert all(not attr&8 for attr in attrs), attrs
 report={'rom':rom.name,'gen_2_graphics':gen2,'nickname_prompt':True,'border_verified':True}
 (out/'report.json').write_text(json.dumps(report,indent=2)+'\n')
 print(json.dumps(report))
finally:g.stop(save=False)
