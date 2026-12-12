; CHS: put the addresses of the current map that the English, French, German,
; Spanish or Italian game would have in the save (the player picks which one in
; the language menu: Left+Select+B on the title screen), so that game can
; continue from it: it uses the saved addresses as they are. Here Continue
; replaces them with this ROM's (RefreshSavedMapPointers).

DEF sUSSave EQUS "sMainData - wMainDataStart + "

; sUSSaveLanguage values
	const_def
	const US_SAVE_EN ; 0, also when sUSSaveLanguage is not valid
	const US_SAVE_FR ; 1
	const US_SAVE_DE ; 2
	const US_SAVE_ES ; 3
	const US_SAVE_IT ; 4
DEF NUM_US_SAVE_LANGUAGES EQU const_value

GetUSSaveLanguage:
; a = the language the save is written for. SRAM bank 1 must be enabled.
	ld a, [sUSSaveLanguage + 1]
	cpl
	ld b, a
	ld a, [sUSSaveLanguage]
	cp b
	jr nz, .english
	cp NUM_US_SAVE_LANGUAGES
	ret c
.english
	xor a ; US_SAVE_EN
	ret

EnableUSSaveSRAM:
	ld a, SRAM_ENABLE
	ld [MBC1SRamEnable], a
	ld a, $1
	ld [MBC1SRamBankingMode], a
	ld [MBC1SRamBank], a
	ret

DisableUSSaveSRAM:
	xor a
	ld [MBC1SRamBankingMode], a
	ld [MBC1SRamEnable], a
	ret

WriteUSMapPointers::
; Called by SaveSAVtoSRAM0 after the main data is copied and before its checksum
; is calculated, with the save's SRAM bank enabled. WRAM is not changed.
	call GetUSSaveLanguage
	ld hl, USSaveLanguageTables
	ld bc, 3 * 2
	call AddNTimes
	ld a, [wCurMap]
	cp NUM_MAPS
	ret nc
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	push hl ; the connections and tilesets of this language
	ld h, d
	ld l, e
	ld a, [wCurMap]
	ld bc, 3 * 2
	call AddNTimes
	inc hl
	ld a, [hld]
	and a
	jr z, .unusedMap
	ld de, sUSSave wMapDataPtr
	ASSERT wMapDataPtr + 2 == wMapTextPtr && wMapTextPtr + 2 == wMapScriptPtr
	call CopyData
	pop hl
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hli]
	ld h, [hl]
	ld l, a
	push hl ; the tilesets

; the connected maps, if there are any
	ld h, d
	ld l, e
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
	pop hl
	ld a, [wCurMapTileset]
	res 7, a
	cp NUM_TILESETS
	ret nc
	ld bc, 1 + 3 * 2
	call AddNTimes
	ld de, sUSSave wTilesetBank
	ASSERT wTilesetBank + 7 == wTilesetTalkingOverTiles
	jp CopyData

.unusedMap
	pop hl
	ret

TitleScreenSaveMenus::
; Select+B is held when the title screen is left: Up+Select+B is the original
; clear-save dialogue, Left+Select+B the language menu below.
	ldh a, [hJoyHeld]
	bit BIT_D_UP, a
	jr z, .notUp
	farjp DoClearSaveDialogue
.notUp
	bit BIT_D_LEFT, a
	jr nz, USSaveLanguageMenu
IF DEF(_DEBUG)
	farjp DebugMenu
ELSE
	farjp MainMenu
ENDC

USSaveLanguageMenu:
; Left+Select+B on the title screen: pick the language of the game the saves
; are for. The setting is kept in SRAM bank 1, apart from the save.
	call ClearScreen
	call RunDefaultPaletteCommand
	call LoadFontTilePatterns
	call LoadTextBoxTilePatterns
	call EnableUSSaveSRAM
	call GetUSSaveLanguage
	push af
	call DisableUSSaveSRAM
	hlcoord 0, 0
	lb bc, 2 * NUM_US_SAVE_LANGUAGES, 11
	call TextBoxBorder
	ld de, USSaveLanguageNames
	hlcoord 2, 2
	ld b, NUM_US_SAVE_LANGUAGES
.names
	push bc
	push hl
	call PlaceString
	pop hl
	ld bc, 2 * SCREEN_WIDTH
	add hl, bc
	pop bc
	inc de
	dec b
	jr nz, .names
	pop af
	push af
	call CopyUSSaveLanguageName
	ld hl, USSaveLanguageText
	call PrintText
	pop af
	ld [wCurrentMenuItem], a
	ld [wLastMenuItem], a
	xor a
	ld [wMenuJoypadPollCount], a
	inc a
	ld [wTopMenuItemX], a
	inc a
	ld [wTopMenuItemY], a
	ld a, NUM_US_SAVE_LANGUAGES - 1
	ld [wMaxMenuItem], a
	ld a, A_BUTTON | B_BUTTON
	ld [wMenuWatchedKeys], a
	call HandleMenuInput
	bit BIT_B_BUTTON, a
	jp nz, Init
	call EnableUSSaveSRAM
	ld a, [wCurrentMenuItem]
	ld [sUSSaveLanguage], a
	cpl
	ld [sUSSaveLanguage + 1], a
	call DisableUSSaveSRAM
	ld a, [wCurrentMenuItem]
	call CopyUSSaveLanguageName
	ld hl, USSaveLanguageChangedText
	call PrintText
	jp Init

CopyUSSaveLanguageName:
; copy the name of language a to wStringBuffer
	ld hl, USSaveLanguageNames
	and a
	jr z, .copy
	ld b, a
.next
	ld a, [hli]
	cp "@"
	jr nz, .next
	dec b
	jr nz, .next
.copy
	ld de, wStringBuffer
	ld bc, 11
	jp CopyData

USSaveLanguageNames:
; US_SAVE_* order
	db $13,$60,$11,$70,$05,$0C, "@" ; 英文版
	db $07,$B6,$11,$70,$05,$0C, "@" ; 法文版
	db $06,$F6,$11,$70,$05,$0C, "@" ; 德文版
	db $11,$A3,$05,$06,$12,$A4,$11,$70,$05,$0C, "@" ; 西班牙文版
	db $13,$2C,$06,$C9,$0B,$CF,$11,$70,$05,$0C, "@" ; 意大利文版

USSaveLanguageText:
	text $06,$E5,$0E,$70,$07,$84,$13,$64, "@" ; 当前对应
	text_ram wStringBuffer
	text_start
	line $06,$BC,$06,$E9,$09,$7D,$06,$2B,$0D,$36,$08,$80,$05,$0C,$05,$47,$01,$F5 ; 存档换成哪个版本？
	done

USSaveLanguageChangedText:
	text $06,$BC,$06,$E9,$07,$84,$13,$64,$13,$1A,$08,$38,$11,$41 ; 存档对应已改为
	line "@"
	text_ram wStringBuffer
	text $01,$03 ; 。
	prompt

IF DEF(_RED)
INCLUDE "data/maps/us_save_pointers_red.asm"
ELSE ; there is no US Green: it stores Blue's
INCLUDE "data/maps/us_save_pointers_blue.asm"
ENDC
