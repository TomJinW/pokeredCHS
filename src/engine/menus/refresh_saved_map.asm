; CHS: a save holds ROM addresses of the map it was made on, which Continue uses
; as they are (LoadMapHeader returns early for bit 7 of wCurMapTileset). They
; differ in every version, so take them from this ROM: a save from the US game
; or from an older build can then continue where it is. Nothing else is touched
; (no objects, warps or position); a save made by this very ROM does not change.

RefreshSavedMapPointers::
	ld a, [wCurMap]
	ld c, a
	ld b, 0
	ld hl, MapHeaderBanks
	add hl, bc
	ld de, hMapROMBank
	ld bc, 1
	ld a, BANK(MapHeaderBanks)
	call FarCopyData

; the blocks, text and script pointers
	ld a, [wCurMap]
	ld e, a
	ld d, 0
	ld hl, MapHeaderPointers
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld de, wMapDataPtr - wCurMapTileset
	add hl, de
	ld de, wMapDataPtr
	ld bc, wMapConnections - wMapDataPtr
	call .Copy

; the connected maps' blocks
	inc hl
	ld a, [wMapConnections]
	bit 3, a
	ld de, wNorthConnectionStripSrc
	call nz, .CopyConnection
	ld a, [wMapConnections]
	bit 2, a
	ld de, wSouthConnectionStripSrc
	call nz, .CopyConnection
	ld a, [wMapConnections]
	bit 1, a
	ld de, wWestConnectionStripSrc
	call nz, .CopyConnection
	ld a, [wMapConnections]
	bit 0, a
	ld de, wEastConnectionStripSrc
	call nz, .CopyConnection

; the tileset's bank and pointers
	ld a, [wCurMapTileset]
	res 7, a
	ld hl, Tilesets
	ld bc, 12 ; size of a tileset header
	call AddNTimes
	ld de, wTilesetBank
	ld bc, wTilesetTalkingOverTiles - wTilesetBank
	ld a, BANK(Tilesets)
	jp FarCopyData

.CopyConnection:
; Copy the strip pointer of the connection at hl to de. Return with hl at the next one.
	inc hl ; connected map
	ld bc, wNorthConnectionStripDest - wNorthConnectionStripSrc
	call .Copy
	ld bc, wSouthConnectionHeader - wNorthConnectionStripDest
	add hl, bc
	ret

.Copy:
	ldh a, [hMapROMBank]
	jp FarCopyData
