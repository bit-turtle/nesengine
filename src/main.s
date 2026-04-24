; iNES header
.segment "HEADER"
	.byte	"NES", $1a	; Coding for the NES is like magic
	.byte	$01		; With just one 16kb program bank
	.byte	$02		; And two 8kb character banks
	.byte	$00		; All mirrored vertically
	.dword	$00000000	; Using the iNES header format
	.byte	"BTURT"		; With the bad practice of a ripper

; Import linker symbols
.import __OAM_START__

; Hardware vectors
.segment "VECTORS"
.word	vblank, reset, irq

; Game code
.code

; Interrupt handlers
irq:	rti	; Ignore IRQ

; Initialize NES
reset:
	sei		; Disable interrupts
	cld		; Use binary mode, decimal mode is unsupported
	ldx #$40	; Bit 7 is set
	stx $4017	; Disable APU interrupts
	bit $2002	; Wait one frame
@frame1:
	bit $2002
	bpl @frame1
@frame2:
	bit $2002
	bpl @frame2
	brk	

; VBlank update
vblank:	rti

