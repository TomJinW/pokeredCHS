; This file only included if GEN_2_GRAPHICS is set

LoadHPBarAndEXPBar::
	ld de, HpBarAndStatusGraphics
	ld hl, vChars2 tile $62
	lb bc, BANK(HpBarAndStatusGraphics), (HpBarAndStatusGraphicsEnd - HpBarAndStatusGraphics) / $10
	call GoodCopyVideoData
	; Keep shared HUD tiles available where attributes still select bank 1.
	call MirrorHudTilesToBank1
	ld de, EXPBarGraphics
	ld hl, vChars2 tile $50
	lb bc, BANK(EXPBarGraphics), (EXPBarGraphicsEnd - EXPBarGraphics) / $10
	call CopyColorTilesToBank1
	ld de, ColorCaughtIcon
	ld hl, vChars2 tile $59
	lb bc, BANK(ColorCaughtIcon), 1
	call CopyColorTilesToBank1
	ld de, ColorBlankTile
	ld hl, vChars2 tile $7f
	lb bc, BANK(ColorBlankTile), 1
	jp CopyColorTilesToBank1

GoodCopyVideoData:
	ldh a, [rLCDC]
	bit 7, a ; is the LCD enabled?
	jp nz, CopyVideoData ; if LCD is on, transfer during V-blank
	ld a, b
	push hl
	push de
	ld h, 0
	ld l, c
	add hl, hl
	add hl, hl
	add hl, hl
	add hl, hl
	ld b, h
	ld c, l
	pop hl
	pop de
	jp FarCopyData2 ; if LCD is off, transfer all at once

ColorCaughtIcon:
; Two bitplanes, one tile: the party Poké Ball used as the caught marker.
INCBIN "gfx/battle/balls.2bpp", 0, 16

ColorBlankTile: ds 16, 0

MirrorTextBoxTiles::
MirrorHudTilesToBank1::
; Copy the current VRAM tiles, including later HUD/PP overrides, not the ROM
; defaults. Wait for safe VRAM reads and writes independently across VBK changes.
; Keep interrupts off so DFS/VBlank cannot upload glyphs into the wrong bank.
	ld hl, vChars2 tile $62
	ld bc, ($80 - $62) * TILE_SIZE
	di
.loop
	xor a
	ldh [rVBK], a
.waitRead
	ldh a, [rSTAT]
	and 2
	jr nz, .waitRead
	ld a, [hl]
	ld e, a
	ld a, 1
	ldh [rVBK], a
.waitWrite
	ldh a, [rSTAT]
	and 2
	jr nz, .waitWrite
	ld a, e
	ld [hli], a
	dec bc
	ld a, b
	or c
	jr nz, .loop
	xor a
	ldh [rVBK], a
	ei
	ret
