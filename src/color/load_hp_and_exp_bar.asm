; This file only included if GEN_2_GRAPHICS is set

LoadHPBarAndEXPBar::
	ld de, HpBarAndStatusGraphics
	ld hl, vChars2 tile $62
	lb bc, BANK(HpBarAndStatusGraphics), (HpBarAndStatusGraphicsEnd - HpBarAndStatusGraphics) / $10
	call GoodCopyVideoData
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
