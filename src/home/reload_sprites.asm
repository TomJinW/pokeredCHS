; Copy the current map's sprites' tile patterns to VRAM again after they have
; been overwritten by other tile patterns.
ReloadMapTilesAndSprites::
	; Chinese party names also overwrite map tiles. Restore both sets during
	; one LCD-off interval instead of briefly restarting the PPU in between.
	call DisableLCD
	call LoadTilesetTilePatternData
	jr ReloadMapSpriteTilePatternsLCDOff

ReloadMapSpriteTilePatterns::
	call DisableLCD
ReloadMapSpriteTilePatternsLCDOff:
	ld hl, wFontLoaded
	ld a, [hl]
	push af
	res 0, [hl]
	push hl
	xor a
	ld [wSpriteSetID], a
	farcall InitMapSprites
	call EnableLCD
	pop hl
	pop af
	ld [hl], a
	call LoadPlayerSpriteGraphics
	call LoadFontTilePatterns
	jp UpdateSprites
