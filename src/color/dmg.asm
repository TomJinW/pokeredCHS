; This gets run when you try to play it on a DMG. Shows an error message, plays a jingle.
; There's a copy of the audio engine in bank $31 that's used for this, hasn't been
; disassembled for now...

RunDmgError::
	ld hl, Code_d000
	ld de, $d000
	ld b, Code_d000_end - Code_d000

.codeCopyLoop
	ld a, [hli]
	ld [de], a
	inc de
	dec b
	jr nz, .codeCopyLoop

	xor a
	ld [wAudioFadeOutCounterReloadValue], a
	ld [wAudioFadeOutCounter], a

	; Use sound engine copy in bank $31
	ld a, $31
	ld [wAudioSavedROMBank], a
	ld [wAudioROMBank], a

	ld a, $c3
	ld [wAudioFadeOutControl], a

	di
	call DisableLCD

	; The Chinese notice is a pre-rendered bitmap: DFS is not initialized here.
	ld de, DmgNoticeGraphics
	ld bc, DmgNoticeGraphicsEnd - DmgNoticeGraphics
	ld hl, vChars0
.nextByte
	ld a, [de]
	ld [hli], a
	ld [hli], a
	inc de
	dec bc
	ld a, c
	or b
	jr nz, .nextByte

	; Tile zero is blank. Clear boot-ROM graphics outside the notice.
	xor a
	ld hl, vBGMap0
	ld bc, $400
	call FillMemory

	; Place the 20x8-tile bitmap in the center of the screen.
	lb bc, 8, 20
	hlbgcoord 0, 5
	xor a
.nextTile
	ld [hli], a
	inc a
	dec c
	jr nz, .nextTile
	ld de, 32 - 20
	add hl, de
	ld c, 20
	dec b
	jr nz, .nextTile

	xor a
	ldh [rSCX], a
	ldh [rSCY], a
	ld a, %11100100
	ldh [rBGP], a
	; BG at $9800, unsigned tiles at $8000, no window or sprites.
	ld a, %10010001
	ldh [rLCDC], a
	ei
	jp $d000


; Copied to RAM at $d000
Code_d000:
	push af
	push bc
	push de
	push hl
	farcall FadeOutAudio
	ld a, [wAudioROMBank]
	ldh [hLoadedROMBank], a
	ld [MBC1RomBank], a
	call $5177 ; Audio4_UpdateMusic
	pop hl
	pop de
	pop bc
	pop af
	ld hl, rSTAT
.frameWait
	bit 2, [hl]
	jr z, .frameWait
	jr Code_d000
Code_d000_end:



DmgNoticeGraphics:
	INCBIN "gfx/splash/dmg_notice.1bpp"
DmgNoticeGraphicsEnd:
	ASSERT DmgNoticeGraphicsEnd - DmgNoticeGraphics == 20 * 8 * 8
