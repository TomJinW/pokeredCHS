; CHS: put the US ROM's addresses of the current map in the save, so that the
; US game can continue from it: it uses the saved addresses as they are. Here
; Continue replaces them with this ROM's (RefreshSavedMapPointers).

DEF sUSSave EQUS "sMainData - wMainDataStart + "

WriteUSMapPointers::
; Called by SaveSAVtoSRAM0 after the main data is copied and before its checksum
; is calculated, with the save's SRAM bank enabled. WRAM is not changed.
	ld a, [wCurMap]
	cp NUM_MAPS
	ret nc
	ld hl, USMapPointers
	ld bc, 3 * 2
	call AddNTimes
	inc hl
	ld a, [hld]
	and a
	ret z ; unused map
	ld de, sUSSave wMapDataPtr
	ASSERT wMapDataPtr + 2 == wMapTextPtr && wMapTextPtr + 2 == wMapScriptPtr
	call CopyData

; the connected maps, if there are any
	ld hl, USMapConnections
	ld de, 4 * 2
.findMap
	ld a, [hli]
	cp -1
	jr z, .tileset
	ld b, a
	ld a, [wCurMap]
	cp b
	jr z, .connections
	add hl, de
	jr .findMap
.connections
	ld de, sUSSave wNorthConnectionStripSrc
	ld b, 4
.connection
	ld a, [hli]
	ld c, a
	ld a, [hli]
	and a
	jr z, .next ; no connection in this direction
	inc de
	ld [de], a
	dec de
	ld a, c
	ld [de], a
.next
	ld a, e
	add wSouthConnectionHeader - wNorthConnectionHeader
	ld e, a
	jr nc, .noCarry
	inc d
.noCarry
	dec b
	jr nz, .connection

.tileset
	ld a, [wCurMapTileset]
	res 7, a
	cp NUM_TILESETS
	ret nc
	ld hl, USTilesetPointers
	ld bc, 1 + 3 * 2
	call AddNTimes
	ld de, sUSSave wTilesetBank
	ASSERT wTilesetBank + 7 == wTilesetTalkingOverTiles
	jp CopyData

IF DEF(_RED)
INCLUDE "data/maps/us_save_pointers_red.asm"
ELSE ; there is no US Green: it stores Blue's
INCLUDE "data/maps/us_save_pointers_blue.asm"
ENDC
