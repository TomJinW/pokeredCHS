; Hooks for drawing exp bars in status_screen.asm

StatusScreenHook:
	; b = SET_PAL_STATUS_SCREEN
	call RunPaletteCommand
IF GEN_2_GRAPHICS
	decoord 18, 5
	ld a, [wBattleMonLevel]
	push af
	ld a, [wLoadedMonLevel]
	ld [wBattleMonLevel], a
	farcall PrintEXPBar
	pop af
	ld [wBattleMonLevel], a
ENDC
	ret

; Only called when GEN_2_GRAPHICS is set
StatusScreen2Hook:
	hlcoord 19, 1
	lb bc, 6, 10
	jp DrawLineBox ; Draws the box around name, HP and status

SetBillsPCNamePalettes::
	; DFSStaticize preserves the first three names in tiles $31-$60.
	; These now contain text, not the map graphics used by the default palette map.
	ldh a, [rSVBK]
	push af
	ld a, 2
	ldh [rSVBK], a
	ld hl, W2_TilesetPaletteMap + $31
	ld b, 6 * 8
	ld a, 7 ; text palette, VRAM bank 0
.loop
	ld [hli], a
	dec b
	jr nz, .loop
	pop af
	ldh [rSVBK], a
	ret

; Kept with the GBC return helpers to leave room in the original PC ROM bank.
ClearBillPCMenuSub_CHS:: ;CHS_Fix 24 for refreshing the screen after looking at stat from bill's pc
	hlcoord 6, $0A ;
	ld b, 1 ;
	ld c, 3 ;
	call ClearScreenArea ;
	hlcoord 6, $9 ;
	ld b, 1 ;
	ld c, 9 ;
	call ClearScreenArea ;
	ret ;
