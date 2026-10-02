; Hooks for engine/battle/draw_hud_pokeball_gfx.asm


; Called whenever the pokeball graphics for listing your party are loaded.
; Also need to load the palettes for them.
; Note: this uses overworld palette 0, but palette 2 of the attack palettes would also be
; suitable.
LoadPartyPokeballGfx:
	CALL_INDIRECT LoadOverworldSpritePalettes

	ld a, 2
	ldh [rSVBK], a

	; Set the palette the pokeball sprite uses
	ld hl, W2_SpritePaletteMap + $31
	xor a ; SPR_PAL_ORANGE
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hli], a

	xor a
	ldh [rSVBK], a

	jp LoadPartyPokeballGfx_orig


IF GEN_2_GRAPHICS

PlayerHUDHAX:
	ld hl, PlayerHUDTileMap
	jp PlayerHUDUpdateDone

PlayerHUDTileMap:
	db $73, $75, $6F

EnemyHUDHAX:
	; Bank 1 contains a blank tile here until the caught marker is drawn.
	ld [hl], $7f
	ld a, [wIsInBattle]
	dec a
	jr  nz, .notWildBattle
	push hl
	ld a, [wEnemyMonSpecies2]
	ld [wPokedexNum], a
	callfar IndexToPokedex
	ld a, [wPokedexNum]
	dec a
	ld c, a
	ld b, $2
	ld hl, wPokedexOwned
	predef FlagActionPredef
	ld a, c
	and a
	jr z, .notOwned
	hlcoord 1, 2
	ld [hl], $59
.notOwned
	pop hl
.notWildBattle
	ld de, $0001
	jp EnemyHUDUpdateDone

ENDC
