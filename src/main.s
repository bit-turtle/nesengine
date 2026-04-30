;
; main.s
;

.export main

; Includes
.include "../prg/famitone.s"
.include "../prg/gamepad.s"
.include "../prg/ppu.s"

.segment "CODE"
main:
	lda #0
	jsr FamiToneMusicPlay
	lda #0
	jsr FamiToneSfxPlay
@gameloop:
	jsr gamepad_poll
	jsr ppu_update
	jmp @gameloop

