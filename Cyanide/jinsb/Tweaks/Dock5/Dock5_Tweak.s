	.build_version ios, 15, 0	sdk_version 26, 5
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL24_logosLocalCtor_d842d4dfiPPcS0_
__ZL24_logosLocalCtor_d842d4dfiPPcS0_:  ; @_ZL24_logosLocalCtor_d842d4dfiPPcS0_
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
Lloh0:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh3:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	adrp	x9, __ZL7d5Shift@PAGE
	ldr	x8, [x9, __ZL7d5Shift@PAGEOFF]
	str	x0, [x9, __ZL7d5Shift@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh4:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh5:
	ldr	x0, [x0, __dispatch_source_type_timer@GOTPAGEOFF]
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, x19
	bl	_dispatch_source_create
	adrp	x21, __ZL7d5Timer@PAGE
	ldr	x8, [x21, __ZL7d5Timer@PAGEOFF]
	str	x0, [x21, __ZL7d5Timer@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldr	x19, [x21, __ZL7d5Timer@PAGEOFF]
	mov	x0, #0                          ; =0x0
	mov	w1, #37888                      ; =0x9400
	movk	w1, #30517, lsl #16
	bl	_dispatch_time
	mov	x1, x0
	mov	x2, #61952                      ; =0xf200
	movk	x2, #10757, lsl #16
	movk	x2, #1, lsl #32
	mov	x0, x19
	mov	w3, #51712                      ; =0xca00
	movk	w3, #15258, lsl #16
	bl	_dispatch_source_set_timer
	ldr	x19, [x21, __ZL7d5Timer@PAGEOFF]
Lloh6:
	adrp	x0, ___block_literal_global@PAGE
Lloh7:
	add	x0, x0, ___block_literal_global@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	_jinsb_timer_handler
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x21, __ZL7d5Timer@PAGEOFF]
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp188
	brk	#0xc471
Ltmp188:
	b	_dispatch_resume
	.loh AdrpAdd	Lloh6, Lloh7
	.loh AdrpLdrGot	Lloh4, Lloh5
	.loh AdrpLdr	Lloh2, Lloh3
	.loh AdrpAdrp	Lloh0, Lloh2
	.loh AdrpLdr	Lloh0, Lloh1
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function ___ZL24_logosLocalCtor_d842d4dfiPPcS0__block_invoke
lCPI1_0:
	.quad	0x4072c00000000000              ; double 300
lCPI1_1:
	.quad	0xc070800000000000              ; double -264
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
____ZL24_logosLocalCtor_d842d4dfiPPcS0__block_invoke: ; @___ZL24_logosLocalCtor_d842d4dfiPPcS0__block_invoke
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception0
; %bb.0:
	pacibsp
	stp	d15, d14, [sp, #-160]!          ; 16-byte Folded Spill
	stp	d13, d12, [sp, #16]             ; 16-byte Folded Spill
	stp	d11, d10, [sp, #32]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #48]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #64]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #80]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #96]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #112]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #128]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #144]            ; 16-byte Folded Spill
	add	x29, sp, #144
	sub	sp, sp, #864
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	.cfi_offset b12, -136
	.cfi_offset b13, -144
	.cfi_offset b14, -152
	.cfi_offset b15, -160
Lloh8:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh9:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh10:
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x23, __ZL7d5Lists@PAGE
	ldr	x0, [x23, __ZL7d5Lists@PAGEOFF]
Lloh11:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh12:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	adrp	x24, __ZL10d5Platters@PAGE
	adrp	x26, __ZL10d5Searched@PAGE
	adrp	x21, _OBJC_SELECTOR_REFERENCES_.4@PAGE
	cbz	x0, LBB1_18
; %bb.1:
	ldr	x0, [x24, __ZL10d5Platters@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	cbz	x0, LBB1_18
; %bb.2:
	bl	_CFAbsoluteTimeGetCurrent
	ldr	d1, [x26, __ZL10d5Searched@PAGEOFF]
	fsub	d0, d0, d1
Lloh13:
	adrp	x8, lCPI1_0@PAGE
Lloh14:
	ldr	d1, [x8, lCPI1_0@PAGEOFF]
	fcmp	d0, d1
	b.gt	LBB1_18
; %bb.3:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #416]
	stp	q0, q0, [sp, #384]
	ldr	x20, [x24, __ZL10d5Platters@PAGEOFF]
	mov	x0, x20
	bl	_objc_retain
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.4@PAGEOFF]
Ltmp0:
	add	x2, sp, #384
	add	x3, sp, #720
	mov	x0, x20
	str	x1, [sp, #40]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1:
; %bb.4:
	mov	x21, x0
	cbz	x0, LBB1_147
; %bb.5:
	ldr	x8, [sp, #400]
	ldr	x27, [x8]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
LBB1_6:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB1_7 Depth 2
	mov	x28, #0                         ; =0x0
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
LBB1_7:                                 ;   Parent Loop BB1_6 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #400]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	LBB1_9
; %bb.8:                                ;   in Loop: Header=BB1_7 Depth=2
Ltmp3:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp4:
LBB1_9:                                 ;   in Loop: Header=BB1_7 Depth=2
	ldr	x8, [sp, #392]
	add	x8, x8, x28, lsl #3
	ldr	x0, [x8]
Ltmp5:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp6:
; %bb.10:                               ;   in Loop: Header=BB1_7 Depth=2
	cmp	x0, #0
	cset	w25, eq
Ltmp8:
	bl	_objc_release
Ltmp9:
; %bb.11:                               ;   in Loop: Header=BB1_7 Depth=2
	cbnz	w25, LBB1_16
; %bb.12:                               ;   in Loop: Header=BB1_7 Depth=2
	add	x28, x28, #1
	cmp	x21, x28
	b.ne	LBB1_7
; %bb.13:                               ;   in Loop: Header=BB1_6 Depth=1
Ltmp10:
	add	x2, sp, #384
	add	x3, sp, #720
	mov	x0, x20
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp11:
; %bb.14:                               ;   in Loop: Header=BB1_6 Depth=1
	mov	x21, x0
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
	cbnz	x0, LBB1_6
; %bb.15:
Ltmp15:
	mov	x0, x20
	bl	_objc_release
Ltmp16:
	b	LBB1_148
LBB1_16:
Ltmp17:
	mov	x0, x20
	bl	_objc_release
Ltmp18:
LBB1_17:
	adrp	x21, _OBJC_SELECTOR_REFERENCES_.4@PAGE
LBB1_18:
Ltmp21:
Lloh15:
	adrp	x0, l_.str.7@PAGE
Lloh16:
	add	x0, x0, l_.str.7@PAGEOFF
	bl	_rl_find_views
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp22:
; %bb.19:
	ldr	x8, [x23, __ZL7d5Lists@PAGEOFF]
	str	x0, [x23, __ZL7d5Lists@PAGEOFF]
Ltmp23:
	mov	x0, x8
	bl	_objc_release
Ltmp24:
; %bb.20:
Ltmp25:
Lloh17:
	adrp	x0, l_.str.8@PAGE
Lloh18:
	add	x0, x0, l_.str.8@PAGEOFF
	bl	_rl_find_views
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp26:
; %bb.21:
	ldr	x8, [x24, __ZL10d5Platters@PAGEOFF]
	str	x0, [x24, __ZL10d5Platters@PAGEOFF]
Ltmp27:
	mov	x0, x8
	bl	_objc_release
Ltmp28:
; %bb.22:
Ltmp29:
	bl	_CFAbsoluteTimeGetCurrent
Ltmp30:
; %bb.23:
	str	d0, [x26, __ZL10d5Searched@PAGEOFF]
Lloh19:
	adrp	x8, __ZL7d5Shift@PAGE
Lloh20:
	ldr	x0, [x8, __ZL7d5Shift@PAGEOFF]
Lloh21:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh22:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
Ltmp31:
	bl	_objc_msgSend
Ltmp32:
; %bb.24:
	ldr	x0, [x23, __ZL7d5Lists@PAGEOFF]
Ltmp33:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp34:
; %bb.25:
	mov	x20, x0
	ldr	x0, [x24, __ZL10d5Platters@PAGEOFF]
Ltmp35:
	mov	x1, x19
	bl	_objc_msgSend
Ltmp36:
; %bb.26:
Ltmp37:
	stp	x20, x0, [sp]
Lloh23:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh24:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	bl	_rl_log
Ltmp38:
; %bb.27:
	ldr	x19, [x21, _OBJC_SELECTOR_REFERENCES_.4@PAGEOFF]
LBB1_28:
	ldr	x20, [x23, __ZL7d5Lists@PAGEOFF]
	mov	x0, x20
	bl	_objc_retain
	ldr	x0, [x24, __ZL10d5Platters@PAGEOFF]
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
	bl	_objc_retain
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #320]
	stp	q0, q0, [sp, #352]
	mov	x0, x20
	bl	_objc_retain
Ltmp39:
	add	x2, sp, #320
	add	x3, sp, #592
	str	x20, [sp, #136]                 ; 8-byte Folded Spill
	mov	x0, x20
	str	x19, [sp, #40]                  ; 8-byte Folded Spill
	mov	x1, x19
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp40:
; %bb.29:
	mov	x22, x0
	cbz	x0, LBB1_99
; %bb.30:
	ldr	x8, [sp, #336]
	ldr	x21, [x8]
LBB1_31:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB1_32 Depth 2
	mov	x19, #0                         ; =0x0
Lloh25:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh26:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Lloh27:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.18@PAGE
Lloh28:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.18@PAGEOFF]
Lloh29:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.20@PAGE
Lloh30:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.20@PAGEOFF]
	str	x8, [sp, #152]                  ; 8-byte Folded Spill
Lloh31:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.22@PAGE
Lloh32:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.22@PAGEOFF]
	str	x8, [sp, #128]                  ; 8-byte Folded Spill
Lloh33:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh34:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
Lloh35:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.26@PAGE
Lloh36:
	ldr	x10, [x8, _OBJC_SELECTOR_REFERENCES_.26@PAGEOFF]
Lloh37:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh38:
	ldr	x11, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
Lloh39:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.30@PAGE
Lloh40:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.30@PAGEOFF]
	stp	x8, x9, [sp, #96]               ; 16-byte Folded Spill
Lloh41:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh42:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	stp	x8, x10, [sp, #64]              ; 16-byte Folded Spill
Lloh43:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.34@PAGE
Lloh44:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
	stp	x8, x11, [sp, #48]              ; 16-byte Folded Spill
Lloh45:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh46:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Lloh47:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.38@PAGE
Lloh48:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.38@PAGEOFF]
	stp	x8, x9, [sp, #112]              ; 16-byte Folded Spill
Lloh49:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh50:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
Lloh51:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.49@PAGE
Lloh52:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.49@PAGEOFF]
	stp	x8, x9, [sp, #80]               ; 16-byte Folded Spill
LBB1_32:                                ;   Parent Loop BB1_31 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #336]
	ldr	x8, [x8]
	cmp	x8, x21
	b.eq	LBB1_34
; %bb.33:                               ;   in Loop: Header=BB1_32 Depth=2
Ltmp42:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp43:
LBB1_34:                                ;   in Loop: Header=BB1_32 Depth=2
	ldr	x8, [sp, #328]
	add	x8, x8, x19, lsl #3
	ldr	x24, [x8]
Ltmp45:
	mov	x0, x24
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp46:
; %bb.35:                               ;   in Loop: Header=BB1_32 Depth=2
Ltmp48:
	mov	x23, x0
	mov	x1, x27
Lloh53:
	adrp	x2, l__unnamed_cfstring_.16@PAGE
Lloh54:
	add	x2, x2, l__unnamed_cfstring_.16@PAGEOFF
	bl	_objc_msgSend
Ltmp49:
; %bb.36:                               ;   in Loop: Header=BB1_32 Depth=2
Ltmp53:
	mov	x25, x0
	mov	x0, x23
	bl	_objc_release
Ltmp54:
; %bb.37:                               ;   in Loop: Header=BB1_32 Depth=2
	tbz	w25, #0, LBB1_76
; %bb.38:                               ;   in Loop: Header=BB1_32 Depth=2
Ltmp55:
	mov	x0, x24
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp56:
; %bb.39:                               ;   in Loop: Header=BB1_32 Depth=2
Ltmp58:
	mov	x23, x0
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp59:
; %bb.40:                               ;   in Loop: Header=BB1_32 Depth=2
Ltmp63:
	mov	x25, x0
	mov	x0, x23
	bl	_objc_release
Ltmp64:
; %bb.41:                               ;   in Loop: Header=BB1_32 Depth=2
	cbz	x25, LBB1_55
; %bb.42:                               ;   in Loop: Header=BB1_32 Depth=2
Ltmp65:
	mov	x0, x25
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp66:
; %bb.43:                               ;   in Loop: Header=BB1_32 Depth=2
	cmp	x0, #1
	b.ne	LBB1_48
; %bb.44:                               ;   in Loop: Header=BB1_32 Depth=2
Ltmp67:
	mov	x0, x25
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp68:
; %bb.45:                               ;   in Loop: Header=BB1_32 Depth=2
	cmp	x0, #4
	b.ne	LBB1_48
; %bb.46:                               ;   in Loop: Header=BB1_32 Depth=2
Ltmp69:
	mov	x0, x25
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
	mov	w2, #5                          ; =0x5
	bl	_objc_msgSend
Ltmp70:
; %bb.47:                               ;   in Loop: Header=BB1_32 Depth=2
	mov	w26, #1                         ; =0x1
	b	LBB1_49
LBB1_48:                                ;   in Loop: Header=BB1_32 Depth=2
	mov	w26, #0                         ; =0x0
LBB1_49:                                ;   in Loop: Header=BB1_32 Depth=2
Ltmp71:
	mov	x0, x25
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp72:
; %bb.50:                               ;   in Loop: Header=BB1_32 Depth=2
	cmp	x0, #1
	b.ne	LBB1_56
; %bb.51:                               ;   in Loop: Header=BB1_32 Depth=2
Ltmp73:
	mov	x0, x25
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp74:
; %bb.52:                               ;   in Loop: Header=BB1_32 Depth=2
	cmp	x0, #4
	b.ne	LBB1_56
; %bb.53:                               ;   in Loop: Header=BB1_32 Depth=2
Ltmp75:
	mov	x0, x25
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	mov	w2, #5                          ; =0x5
	bl	_objc_msgSend
Ltmp76:
; %bb.54:                               ;   in Loop: Header=BB1_32 Depth=2
	mov	w26, #1                         ; =0x1
	b	LBB1_56
LBB1_55:                                ;   in Loop: Header=BB1_32 Depth=2
	mov	w26, #0                         ; =0x0
LBB1_56:                                ;   in Loop: Header=BB1_32 Depth=2
Ltmp78:
	mov	x0, x24
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp79:
; %bb.57:                               ;   in Loop: Header=BB1_32 Depth=2
	mov	x23, x0
	cbz	x0, LBB1_64
; %bb.58:                               ;   in Loop: Header=BB1_32 Depth=2
Ltmp81:
	mov	x0, x23
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp82:
; %bb.59:                               ;   in Loop: Header=BB1_32 Depth=2
	cmp	x0, #4
	b.ne	LBB1_64
; %bb.60:                               ;   in Loop: Header=BB1_32 Depth=2
	str	wzr, [sp, #460]
Ltmp83:
	add	x2, sp, #460
	mov	x0, x23
Lloh55:
	adrp	x1, l_.str.39@PAGE
Lloh56:
	add	x1, x1, l_.str.39@PAGEOFF
	mov	w3, #4                          ; =0x4
	mov	w4, #0                          ; =0x0
	bl	_rl_ivar_bytes
Ltmp84:
; %bb.61:                               ;   in Loop: Header=BB1_32 Depth=2
	ldr	w9, [sp, #460]
	str	w9, [sp, #464]
	and	w8, w9, #0xffff
	lsr	w9, w9, #16
	cmp	w8, #4
	b.ne	LBB1_65
; %bb.62:                               ;   in Loop: Header=BB1_32 Depth=2
	cmp	w9, #1
	b.ne	LBB1_65
; %bb.63:                               ;   in Loop: Header=BB1_32 Depth=2
	mov	w8, #5                          ; =0x5
	strh	w8, [sp, #464]
	b	LBB1_68
LBB1_64:                                ;   in Loop: Header=BB1_32 Depth=2
	cbnz	w26, LBB1_71
	b	LBB1_74
LBB1_65:                                ;   in Loop: Header=BB1_32 Depth=2
	cmp	w8, #1
	b.ne	LBB1_77
; %bb.66:                               ;   in Loop: Header=BB1_32 Depth=2
	cmp	w9, #4
	b.ne	LBB1_77
; %bb.67:                               ;   in Loop: Header=BB1_32 Depth=2
	mov	w8, #5                          ; =0x5
	strh	w8, [sp, #466]
LBB1_68:                                ;   in Loop: Header=BB1_32 Depth=2
Ltmp88:
	add	x2, sp, #464
	mov	x0, x23
Lloh57:
	adrp	x1, l_.str.39@PAGE
Lloh58:
	add	x1, x1, l_.str.39@PAGEOFF
	mov	w3, #4                          ; =0x4
	mov	w4, #1                          ; =0x1
	bl	_rl_ivar_bytes
Ltmp89:
; %bb.69:                               ;   in Loop: Header=BB1_32 Depth=2
	ldrh	w26, [sp, #464]
	ldrh	w20, [sp, #466]
Ltmp91:
	mov	x0, x23
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp92:
; %bb.70:                               ;   in Loop: Header=BB1_32 Depth=2
Ltmp93:
	stp	x20, x0, [sp, #8]
	str	x26, [sp]
Lloh59:
	adrp	x0, l__unnamed_cfstring_.45@PAGE
Lloh60:
	add	x0, x0, l__unnamed_cfstring_.45@PAGEOFF
	bl	_rl_log
Ltmp94:
LBB1_71:                                ;   in Loop: Header=BB1_32 Depth=2
Ltmp96:
	mov	x0, x24
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp97:
; %bb.72:                               ;   in Loop: Header=BB1_32 Depth=2
Ltmp98:
	mov	x0, x24
	ldr	x1, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp99:
; %bb.73:                               ;   in Loop: Header=BB1_32 Depth=2
Ltmp100:
	mov	w8, #5                          ; =0x5
	str	x8, [sp]
Lloh61:
	adrp	x0, l__unnamed_cfstring_.52@PAGE
Lloh62:
	add	x0, x0, l__unnamed_cfstring_.52@PAGEOFF
	bl	_rl_log
Ltmp101:
LBB1_74:                                ;   in Loop: Header=BB1_32 Depth=2
Ltmp114:
	mov	x0, x23
	bl	_objc_release
Ltmp115:
; %bb.75:                               ;   in Loop: Header=BB1_32 Depth=2
Ltmp116:
	mov	x0, x25
	bl	_objc_release
Ltmp117:
LBB1_76:                                ;   in Loop: Header=BB1_32 Depth=2
	add	x19, x19, #1
	cmp	x22, x19
	b.ne	LBB1_32
	b	LBB1_97
LBB1_77:                                ;   in Loop: Header=BB1_32 Depth=2
Ltmp86:
	stp	x8, x9, [sp]
Lloh63:
	adrp	x0, l__unnamed_cfstring_.42@PAGE
Lloh64:
	add	x0, x0, l__unnamed_cfstring_.42@PAGEOFF
	bl	_rl_log
Ltmp87:
	b	LBB1_74
LBB1_78:                                ;   in Loop: Header=BB1_32 Depth=2
Ltmp90:
	b	LBB1_90
LBB1_79:                                ;   in Loop: Header=BB1_32 Depth=2
Ltmp85:
	b	LBB1_90
LBB1_80:                                ;   in Loop: Header=BB1_32 Depth=2
Ltmp95:
	b	LBB1_90
LBB1_81:                                ;   in Loop: Header=BB1_32 Depth=2
Ltmp80:
	b	LBB1_88
LBB1_82:                                ;   in Loop: Header=BB1_32 Depth=2
Ltmp60:
	mov	x24, x1
	mov	x20, x0
Ltmp61:
	mov	x0, x23
	bl	_objc_release
Ltmp62:
	b	LBB1_92
LBB1_83:                                ;   in Loop: Header=BB1_32 Depth=2
Ltmp57:
	b	LBB1_86
LBB1_84:                                ;   in Loop: Header=BB1_32 Depth=2
Ltmp50:
	mov	x24, x1
	mov	x20, x0
Ltmp51:
	mov	x0, x23
	bl	_objc_release
Ltmp52:
	b	LBB1_92
LBB1_85:                                ;   in Loop: Header=BB1_32 Depth=2
Ltmp47:
LBB1_86:                                ;   in Loop: Header=BB1_32 Depth=2
	mov	x24, x1
	b	LBB1_93
LBB1_87:                                ;   in Loop: Header=BB1_32 Depth=2
Ltmp77:
LBB1_88:                                ;   in Loop: Header=BB1_32 Depth=2
	mov	x24, x1
	mov	x20, x0
	b	LBB1_91
LBB1_89:                                ;   in Loop: Header=BB1_32 Depth=2
Ltmp102:
LBB1_90:                                ;   in Loop: Header=BB1_32 Depth=2
	mov	x24, x1
	mov	x20, x0
Ltmp103:
	mov	x0, x23
	bl	_objc_release
Ltmp104:
LBB1_91:                                ;   in Loop: Header=BB1_32 Depth=2
Ltmp105:
	mov	x0, x25
	bl	_objc_release
Ltmp106:
LBB1_92:                                ;   in Loop: Header=BB1_32 Depth=2
	mov	x0, x20
LBB1_93:                                ;   in Loop: Header=BB1_32 Depth=2
	cmp	w24, #1
	b.ne	LBB1_168
; %bb.94:                               ;   in Loop: Header=BB1_32 Depth=2
	bl	_objc_begin_catch
	mov	x23, x0
	bl	_objc_retain
Ltmp107:
	str	x23, [sp]
Lloh65:
	adrp	x0, l__unnamed_cfstring_.55@PAGE
Lloh66:
	add	x0, x0, l__unnamed_cfstring_.55@PAGEOFF
	bl	_rl_log
Ltmp108:
; %bb.95:                               ;   in Loop: Header=BB1_32 Depth=2
Ltmp112:
	mov	x0, x23
	bl	_objc_release
Ltmp113:
; %bb.96:                               ;   in Loop: Header=BB1_32 Depth=2
	bl	_objc_end_catch
	b	LBB1_76
LBB1_97:                                ;   in Loop: Header=BB1_31 Depth=1
Ltmp118:
	add	x2, sp, #320
	add	x3, sp, #592
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp119:
; %bb.98:                               ;   in Loop: Header=BB1_31 Depth=1
	mov	x22, x0
	cbnz	x0, LBB1_31
LBB1_99:
Ltmp121:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp122:
; %bb.100:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #288]
	stp	q0, q0, [sp, #256]
	ldr	x19, [sp, #144]                 ; 8-byte Folded Reload
	mov	x0, x19
	bl	_objc_retain
Ltmp123:
	add	x2, sp, #256
	add	x3, sp, #464
	mov	x0, x19
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp124:
; %bb.101:
	mov	x19, x0
	cbz	x0, LBB1_142
; %bb.102:
	ldr	x8, [sp, #272]
	ldr	x25, [x8]
Lloh67:
	adrp	x8, lCPI1_1@PAGE
Lloh68:
	ldr	d13, [x8, lCPI1_1@PAGEOFF]
	fmov	d15, #0.50000000
	movi.2d	v14, #0000000000000000
LBB1_103:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB1_104 Depth 2
	mov	x24, #0                         ; =0x0
Lloh69:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh70:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
Lloh71:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.57@PAGE
Lloh72:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.57@PAGEOFF]
Lloh73:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.59@PAGE
Lloh74:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.59@PAGEOFF]
	str	x8, [sp, #152]                  ; 8-byte Folded Spill
Lloh75:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.61@PAGE
Lloh76:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.61@PAGEOFF]
Lloh77:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh78:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
	stp	x8, x9, [sp, #120]              ; 16-byte Folded Spill
Lloh79:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh80:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
Lloh81:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.68@PAGE
Lloh82:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.68@PAGEOFF]
	stp	x8, x9, [sp, #104]              ; 16-byte Folded Spill
LBB1_104:                               ;   Parent Loop BB1_103 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #272]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	LBB1_106
; %bb.105:                              ;   in Loop: Header=BB1_104 Depth=2
Ltmp126:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp127:
LBB1_106:                               ;   in Loop: Header=BB1_104 Depth=2
	ldr	x8, [sp, #264]
	add	x8, x8, x24, lsl #3
	ldr	x26, [x8]
Ltmp129:
	mov	x0, x26
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp130:
; %bb.107:                              ;   in Loop: Header=BB1_104 Depth=2
	mov	x21, x0
	cbz	x0, LBB1_124
; %bb.108:                              ;   in Loop: Header=BB1_104 Depth=2
Ltmp132:
	mov	x0, x21
	mov	x1, x23
	bl	_objc_msgSend
Ltmp133:
; %bb.109:                              ;   in Loop: Header=BB1_104 Depth=2
Ltmp135:
	mov.16b	v8, v2
	mov.16b	v9, v3
	mov	x0, x26
	mov	x1, x23
	bl	_objc_msgSend
Ltmp136:
; %bb.110:                              ;   in Loop: Header=BB1_104 Depth=2
	mov.16b	v10, v2
	mov.16b	v11, v3
	fadd	d0, d3, d13
	fmov	d1, #1.00000000
	fcmp	d0, d1
	fccmp	d8, d9, #4, gt
	fccmp	d3, d2, #4, gt
	fmul	d0, d0, d15
	frintm	d0, d0
	fcsel	d12, d0, d14, gt
Lloh83:
	adrp	x8, __ZL7d5Shift@PAGE
Lloh84:
	ldr	x0, [x8, __ZL7d5Shift@PAGEOFF]
Ltmp138:
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp139:
; %bb.111:                              ;   in Loop: Header=BB1_104 Depth=2
	mov	x20, x0
	cbz	x0, LBB1_114
; %bb.112:                              ;   in Loop: Header=BB1_104 Depth=2
Ltmp141:
	mov	x0, x20
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp142:
; %bb.113:                              ;   in Loop: Header=BB1_104 Depth=2
	fabd	d0, d0, d12
	fcmp	d0, d15
	b.pl	LBB1_115
	b	LBB1_123
LBB1_114:                               ;   in Loop: Header=BB1_104 Depth=2
	fcmp	d12, #0.0
	b.eq	LBB1_123
LBB1_115:                               ;   in Loop: Header=BB1_104 Depth=2
	fcmp	d12, #0.0
	b.eq	LBB1_117
; %bb.116:                              ;   in Loop: Header=BB1_104 Depth=2
	add	x8, sp, #208
	movi.2d	v0, #0000000000000000
	mov.16b	v1, v12
	bl	_CGAffineTransformMakeTranslation
	b	LBB1_118
LBB1_117:                               ;   in Loop: Header=BB1_104 Depth=2
Lloh85:
	adrp	x8, _CGAffineTransformIdentity@GOTPAGE
Lloh86:
	ldr	x8, [x8, _CGAffineTransformIdentity@GOTPAGEOFF]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #208]
	ldr	q0, [x8, #32]
	str	q0, [sp, #240]
LBB1_118:                               ;   in Loop: Header=BB1_104 Depth=2
	ldp	q0, q1, [sp, #208]
	stp	q0, q1, [sp, #160]
	ldr	q0, [sp, #240]
	str	q0, [sp, #192]
Ltmp143:
	add	x2, sp, #160
	mov	x0, x26
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp144:
; %bb.119:                              ;   in Loop: Header=BB1_104 Depth=2
Lloh87:
	adrp	x8, __ZL7d5Shift@PAGE
Lloh88:
	ldr	x28, [x8, __ZL7d5Shift@PAGEOFF]
Lloh89:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.64@PAGE
Lloh90:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.64@PAGEOFF]
Ltmp145:
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	mov.16b	v0, v12
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp146:
; %bb.120:                              ;   in Loop: Header=BB1_104 Depth=2
Ltmp147:
	mov	x27, x0
	mov	x0, x28
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	mov	x2, x27
	mov	x3, x26
	bl	_objc_msgSend
Ltmp148:
; %bb.121:                              ;   in Loop: Header=BB1_104 Depth=2
Ltmp152:
	mov	x0, x27
	bl	_objc_release
Ltmp153:
; %bb.122:                              ;   in Loop: Header=BB1_104 Depth=2
Ltmp154:
	stp	d9, d12, [sp, #24]
	stp	d11, d8, [sp, #8]
	str	d10, [sp]
Lloh91:
	adrp	x0, l__unnamed_cfstring_.71@PAGE
Lloh92:
	add	x0, x0, l__unnamed_cfstring_.71@PAGEOFF
	bl	_rl_log
Ltmp155:
LBB1_123:                               ;   in Loop: Header=BB1_104 Depth=2
Ltmp168:
	mov	x0, x20
	bl	_objc_release
Ltmp169:
LBB1_124:                               ;   in Loop: Header=BB1_104 Depth=2
Ltmp170:
	mov	x0, x21
	bl	_objc_release
Ltmp171:
LBB1_125:                               ;   in Loop: Header=BB1_104 Depth=2
	add	x24, x24, #1
	cmp	x19, x24
	b.ne	LBB1_104
	b	LBB1_140
LBB1_126:                               ;   in Loop: Header=BB1_104 Depth=2
Ltmp149:
	mov	x26, x1
	mov	x28, x0
Ltmp150:
	mov	x0, x27
	bl	_objc_release
Ltmp151:
	b	LBB1_133
LBB1_127:                               ;   in Loop: Header=BB1_104 Depth=2
Ltmp140:
	b	LBB1_130
LBB1_128:                               ;   in Loop: Header=BB1_104 Depth=2
Ltmp137:
	b	LBB1_130
LBB1_129:                               ;   in Loop: Header=BB1_104 Depth=2
Ltmp134:
LBB1_130:                               ;   in Loop: Header=BB1_104 Depth=2
	mov	x26, x1
	mov	x28, x0
	b	LBB1_134
LBB1_131:                               ;   in Loop: Header=BB1_104 Depth=2
Ltmp131:
	mov	x26, x1
	b	LBB1_136
LBB1_132:                               ;   in Loop: Header=BB1_104 Depth=2
Ltmp156:
	mov	x26, x1
	mov	x28, x0
LBB1_133:                               ;   in Loop: Header=BB1_104 Depth=2
Ltmp157:
	mov	x0, x20
	bl	_objc_release
Ltmp158:
LBB1_134:                               ;   in Loop: Header=BB1_104 Depth=2
Ltmp159:
	mov	x0, x21
	bl	_objc_release
Ltmp160:
; %bb.135:                              ;   in Loop: Header=BB1_104 Depth=2
	mov	x0, x28
LBB1_136:                               ;   in Loop: Header=BB1_104 Depth=2
	cmp	w26, #1
	b.ne	LBB1_165
; %bb.137:                              ;   in Loop: Header=BB1_104 Depth=2
	bl	_objc_begin_catch
	mov	x20, x0
	bl	_objc_retain
Ltmp161:
	str	x20, [sp]
Lloh93:
	adrp	x0, l__unnamed_cfstring_.74@PAGE
Lloh94:
	add	x0, x0, l__unnamed_cfstring_.74@PAGEOFF
	bl	_rl_log
Ltmp162:
; %bb.138:                              ;   in Loop: Header=BB1_104 Depth=2
Ltmp166:
	mov	x0, x20
	bl	_objc_release
Ltmp167:
; %bb.139:                              ;   in Loop: Header=BB1_104 Depth=2
	bl	_objc_end_catch
	b	LBB1_125
LBB1_140:                               ;   in Loop: Header=BB1_103 Depth=1
Ltmp172:
	add	x2, sp, #256
	add	x3, sp, #464
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp173:
; %bb.141:                              ;   in Loop: Header=BB1_103 Depth=1
	mov	x19, x0
	cbnz	x0, LBB1_103
LBB1_142:
Ltmp181:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp182:
; %bb.143:
Ltmp183:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp184:
; %bb.144:
Ltmp185:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp186:
; %bb.145:
	ldur	x8, [x29, #-160]
Lloh95:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh96:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh97:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB1_149
; %bb.146:
	add	sp, sp, #864
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #32]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #16]             ; 16-byte Folded Reload
	ldp	d15, d14, [sp], #160            ; 16-byte Folded Reload
	retab
LBB1_147:
Ltmp19:
	mov	x0, x20
	bl	_objc_release
Ltmp20:
LBB1_148:
	ldr	x19, [sp, #40]                  ; 8-byte Folded Reload
	b	LBB1_28
LBB1_149:
	bl	___stack_chk_fail
LBB1_150:
Ltmp163:
	mov	x22, x0
Ltmp164:
	mov	x0, x20
	bl	_objc_release
Ltmp165:
; %bb.151:
	bl	_objc_end_catch
	b	LBB1_166
LBB1_152:
Ltmp109:
	mov	x22, x0
Ltmp110:
	mov	x0, x23
	bl	_objc_release
Ltmp111:
; %bb.153:
	bl	_objc_end_catch
	b	LBB1_169
LBB1_154:
Ltmp12:
	b	LBB1_159
LBB1_155:
Ltmp2:
	b	LBB1_159
LBB1_156:
Ltmp125:
	b	LBB1_165
LBB1_157:
Ltmp41:
	b	LBB1_168
LBB1_158:
Ltmp7:
LBB1_159:
	mov	x21, x1
	mov	x22, x0
Ltmp13:
	mov	x0, x20
	bl	_objc_release
Ltmp14:
; %bb.160:
	cmp	w21, #1
	b.ne	LBB1_173
; %bb.161:
	mov	x0, x22
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB1_17
LBB1_162:
Ltmp174:
	b	LBB1_165
LBB1_163:
Ltmp120:
	b	LBB1_168
LBB1_164:
Ltmp128:
LBB1_165:
	mov	x22, x0
LBB1_166:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	b	LBB1_170
LBB1_167:
Ltmp44:
LBB1_168:
	mov	x22, x0
LBB1_169:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
LBB1_170:
Ltmp175:
	bl	_objc_release
Ltmp176:
; %bb.171:
Ltmp177:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp178:
; %bb.172:
Ltmp179:
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp180:
LBB1_173:
	mov	x0, x22
	bl	__Unwind_Resume
LBB1_174:
Ltmp187:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh11, Lloh12
	.loh AdrpLdrGotLdr	Lloh8, Lloh9, Lloh10
	.loh AdrpLdr	Lloh13, Lloh14
	.loh AdrpAdd	Lloh15, Lloh16
	.loh AdrpAdd	Lloh17, Lloh18
	.loh AdrpLdr	Lloh21, Lloh22
	.loh AdrpAdrp	Lloh19, Lloh21
	.loh AdrpLdr	Lloh19, Lloh20
	.loh AdrpAdd	Lloh23, Lloh24
	.loh AdrpLdr	Lloh51, Lloh52
	.loh AdrpAdrp	Lloh49, Lloh51
	.loh AdrpLdr	Lloh49, Lloh50
	.loh AdrpLdr	Lloh47, Lloh48
	.loh AdrpAdrp	Lloh45, Lloh47
	.loh AdrpLdr	Lloh45, Lloh46
	.loh AdrpLdr	Lloh43, Lloh44
	.loh AdrpLdr	Lloh41, Lloh42
	.loh AdrpLdr	Lloh39, Lloh40
	.loh AdrpAdrp	Lloh37, Lloh39
	.loh AdrpLdr	Lloh37, Lloh38
	.loh AdrpAdrp	Lloh35, Lloh37
	.loh AdrpLdr	Lloh35, Lloh36
	.loh AdrpAdrp	Lloh33, Lloh35
	.loh AdrpLdr	Lloh33, Lloh34
	.loh AdrpLdr	Lloh31, Lloh32
	.loh AdrpLdr	Lloh29, Lloh30
	.loh AdrpAdrp	Lloh27, Lloh29
	.loh AdrpLdr	Lloh27, Lloh28
	.loh AdrpAdrp	Lloh25, Lloh27
	.loh AdrpLdr	Lloh25, Lloh26
	.loh AdrpAdd	Lloh53, Lloh54
	.loh AdrpAdd	Lloh55, Lloh56
	.loh AdrpAdd	Lloh57, Lloh58
	.loh AdrpAdd	Lloh59, Lloh60
	.loh AdrpAdd	Lloh61, Lloh62
	.loh AdrpAdd	Lloh63, Lloh64
	.loh AdrpAdd	Lloh65, Lloh66
	.loh AdrpLdr	Lloh67, Lloh68
	.loh AdrpLdr	Lloh81, Lloh82
	.loh AdrpAdrp	Lloh79, Lloh81
	.loh AdrpLdr	Lloh79, Lloh80
	.loh AdrpLdr	Lloh77, Lloh78
	.loh AdrpAdrp	Lloh75, Lloh77
	.loh AdrpLdr	Lloh75, Lloh76
	.loh AdrpLdr	Lloh73, Lloh74
	.loh AdrpAdrp	Lloh71, Lloh73
	.loh AdrpLdr	Lloh71, Lloh72
	.loh AdrpAdrp	Lloh69, Lloh71
	.loh AdrpLdr	Lloh69, Lloh70
	.loh AdrpLdr	Lloh83, Lloh84
	.loh AdrpLdrGot	Lloh85, Lloh86
	.loh AdrpLdr	Lloh89, Lloh90
	.loh AdrpAdrp	Lloh87, Lloh89
	.loh AdrpLdr	Lloh87, Lloh88
	.loh AdrpAdd	Lloh91, Lloh92
	.loh AdrpAdd	Lloh93, Lloh94
	.loh AdrpLdrGotLdr	Lloh95, Lloh96, Lloh97
Lfunc_end0:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table1:
Lexception0:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase0-Lttbaseref0
Lttbaseref0:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end0-Lcst_begin0
Lcst_begin0:
	.uleb128 Lfunc_begin0-Lfunc_begin0      ; >> Call Site 1 <<
	.uleb128 Ltmp0-Lfunc_begin0             ;   Call between Lfunc_begin0 and Ltmp0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp0-Lfunc_begin0             ; >> Call Site 2 <<
	.uleb128 Ltmp1-Ltmp0                    ;   Call between Ltmp0 and Ltmp1
	.uleb128 Ltmp2-Lfunc_begin0             ;     jumps to Ltmp2
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp3-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Ltmp6-Ltmp3                    ;   Call between Ltmp3 and Ltmp6
	.uleb128 Ltmp7-Lfunc_begin0             ;     jumps to Ltmp7
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp8-Lfunc_begin0             ; >> Call Site 4 <<
	.uleb128 Ltmp9-Ltmp8                    ;   Call between Ltmp8 and Ltmp9
	.uleb128 Ltmp187-Lfunc_begin0           ;     jumps to Ltmp187
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp10-Lfunc_begin0            ; >> Call Site 5 <<
	.uleb128 Ltmp11-Ltmp10                  ;   Call between Ltmp10 and Ltmp11
	.uleb128 Ltmp12-Lfunc_begin0            ;     jumps to Ltmp12
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp15-Lfunc_begin0            ; >> Call Site 6 <<
	.uleb128 Ltmp38-Ltmp15                  ;   Call between Ltmp15 and Ltmp38
	.uleb128 Ltmp187-Lfunc_begin0           ;     jumps to Ltmp187
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp38-Lfunc_begin0            ; >> Call Site 7 <<
	.uleb128 Ltmp39-Ltmp38                  ;   Call between Ltmp38 and Ltmp39
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp39-Lfunc_begin0            ; >> Call Site 8 <<
	.uleb128 Ltmp40-Ltmp39                  ;   Call between Ltmp39 and Ltmp40
	.uleb128 Ltmp41-Lfunc_begin0            ;     jumps to Ltmp41
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp42-Lfunc_begin0            ; >> Call Site 9 <<
	.uleb128 Ltmp43-Ltmp42                  ;   Call between Ltmp42 and Ltmp43
	.uleb128 Ltmp44-Lfunc_begin0            ;     jumps to Ltmp44
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp45-Lfunc_begin0            ; >> Call Site 10 <<
	.uleb128 Ltmp46-Ltmp45                  ;   Call between Ltmp45 and Ltmp46
	.uleb128 Ltmp47-Lfunc_begin0            ;     jumps to Ltmp47
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp48-Lfunc_begin0            ; >> Call Site 11 <<
	.uleb128 Ltmp49-Ltmp48                  ;   Call between Ltmp48 and Ltmp49
	.uleb128 Ltmp50-Lfunc_begin0            ;     jumps to Ltmp50
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp53-Lfunc_begin0            ; >> Call Site 12 <<
	.uleb128 Ltmp54-Ltmp53                  ;   Call between Ltmp53 and Ltmp54
	.uleb128 Ltmp187-Lfunc_begin0           ;     jumps to Ltmp187
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp55-Lfunc_begin0            ; >> Call Site 13 <<
	.uleb128 Ltmp56-Ltmp55                  ;   Call between Ltmp55 and Ltmp56
	.uleb128 Ltmp57-Lfunc_begin0            ;     jumps to Ltmp57
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp58-Lfunc_begin0            ; >> Call Site 14 <<
	.uleb128 Ltmp59-Ltmp58                  ;   Call between Ltmp58 and Ltmp59
	.uleb128 Ltmp60-Lfunc_begin0            ;     jumps to Ltmp60
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp63-Lfunc_begin0            ; >> Call Site 15 <<
	.uleb128 Ltmp64-Ltmp63                  ;   Call between Ltmp63 and Ltmp64
	.uleb128 Ltmp187-Lfunc_begin0           ;     jumps to Ltmp187
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp65-Lfunc_begin0            ; >> Call Site 16 <<
	.uleb128 Ltmp76-Ltmp65                  ;   Call between Ltmp65 and Ltmp76
	.uleb128 Ltmp77-Lfunc_begin0            ;     jumps to Ltmp77
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp78-Lfunc_begin0            ; >> Call Site 17 <<
	.uleb128 Ltmp79-Ltmp78                  ;   Call between Ltmp78 and Ltmp79
	.uleb128 Ltmp80-Lfunc_begin0            ;     jumps to Ltmp80
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp81-Lfunc_begin0            ; >> Call Site 18 <<
	.uleb128 Ltmp82-Ltmp81                  ;   Call between Ltmp81 and Ltmp82
	.uleb128 Ltmp102-Lfunc_begin0           ;     jumps to Ltmp102
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp83-Lfunc_begin0            ; >> Call Site 19 <<
	.uleb128 Ltmp84-Ltmp83                  ;   Call between Ltmp83 and Ltmp84
	.uleb128 Ltmp85-Lfunc_begin0            ;     jumps to Ltmp85
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp88-Lfunc_begin0            ; >> Call Site 20 <<
	.uleb128 Ltmp89-Ltmp88                  ;   Call between Ltmp88 and Ltmp89
	.uleb128 Ltmp90-Lfunc_begin0            ;     jumps to Ltmp90
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp91-Lfunc_begin0            ; >> Call Site 21 <<
	.uleb128 Ltmp94-Ltmp91                  ;   Call between Ltmp91 and Ltmp94
	.uleb128 Ltmp95-Lfunc_begin0            ;     jumps to Ltmp95
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp96-Lfunc_begin0            ; >> Call Site 22 <<
	.uleb128 Ltmp101-Ltmp96                 ;   Call between Ltmp96 and Ltmp101
	.uleb128 Ltmp102-Lfunc_begin0           ;     jumps to Ltmp102
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp114-Lfunc_begin0           ; >> Call Site 23 <<
	.uleb128 Ltmp117-Ltmp114                ;   Call between Ltmp114 and Ltmp117
	.uleb128 Ltmp187-Lfunc_begin0           ;     jumps to Ltmp187
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp86-Lfunc_begin0            ; >> Call Site 24 <<
	.uleb128 Ltmp87-Ltmp86                  ;   Call between Ltmp86 and Ltmp87
	.uleb128 Ltmp95-Lfunc_begin0            ;     jumps to Ltmp95
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp61-Lfunc_begin0            ; >> Call Site 25 <<
	.uleb128 Ltmp106-Ltmp61                 ;   Call between Ltmp61 and Ltmp106
	.uleb128 Ltmp187-Lfunc_begin0           ;     jumps to Ltmp187
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp106-Lfunc_begin0           ; >> Call Site 26 <<
	.uleb128 Ltmp107-Ltmp106                ;   Call between Ltmp106 and Ltmp107
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp107-Lfunc_begin0           ; >> Call Site 27 <<
	.uleb128 Ltmp108-Ltmp107                ;   Call between Ltmp107 and Ltmp108
	.uleb128 Ltmp109-Lfunc_begin0           ;     jumps to Ltmp109
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp112-Lfunc_begin0           ; >> Call Site 28 <<
	.uleb128 Ltmp113-Ltmp112                ;   Call between Ltmp112 and Ltmp113
	.uleb128 Ltmp187-Lfunc_begin0           ;     jumps to Ltmp187
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp113-Lfunc_begin0           ; >> Call Site 29 <<
	.uleb128 Ltmp118-Ltmp113                ;   Call between Ltmp113 and Ltmp118
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp118-Lfunc_begin0           ; >> Call Site 30 <<
	.uleb128 Ltmp119-Ltmp118                ;   Call between Ltmp118 and Ltmp119
	.uleb128 Ltmp120-Lfunc_begin0           ;     jumps to Ltmp120
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp121-Lfunc_begin0           ; >> Call Site 31 <<
	.uleb128 Ltmp122-Ltmp121                ;   Call between Ltmp121 and Ltmp122
	.uleb128 Ltmp187-Lfunc_begin0           ;     jumps to Ltmp187
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp122-Lfunc_begin0           ; >> Call Site 32 <<
	.uleb128 Ltmp123-Ltmp122                ;   Call between Ltmp122 and Ltmp123
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp123-Lfunc_begin0           ; >> Call Site 33 <<
	.uleb128 Ltmp124-Ltmp123                ;   Call between Ltmp123 and Ltmp124
	.uleb128 Ltmp125-Lfunc_begin0           ;     jumps to Ltmp125
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp126-Lfunc_begin0           ; >> Call Site 34 <<
	.uleb128 Ltmp127-Ltmp126                ;   Call between Ltmp126 and Ltmp127
	.uleb128 Ltmp128-Lfunc_begin0           ;     jumps to Ltmp128
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp129-Lfunc_begin0           ; >> Call Site 35 <<
	.uleb128 Ltmp130-Ltmp129                ;   Call between Ltmp129 and Ltmp130
	.uleb128 Ltmp131-Lfunc_begin0           ;     jumps to Ltmp131
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp132-Lfunc_begin0           ; >> Call Site 36 <<
	.uleb128 Ltmp133-Ltmp132                ;   Call between Ltmp132 and Ltmp133
	.uleb128 Ltmp134-Lfunc_begin0           ;     jumps to Ltmp134
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp135-Lfunc_begin0           ; >> Call Site 37 <<
	.uleb128 Ltmp136-Ltmp135                ;   Call between Ltmp135 and Ltmp136
	.uleb128 Ltmp137-Lfunc_begin0           ;     jumps to Ltmp137
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp138-Lfunc_begin0           ; >> Call Site 38 <<
	.uleb128 Ltmp139-Ltmp138                ;   Call between Ltmp138 and Ltmp139
	.uleb128 Ltmp140-Lfunc_begin0           ;     jumps to Ltmp140
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp141-Lfunc_begin0           ; >> Call Site 39 <<
	.uleb128 Ltmp146-Ltmp141                ;   Call between Ltmp141 and Ltmp146
	.uleb128 Ltmp156-Lfunc_begin0           ;     jumps to Ltmp156
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp147-Lfunc_begin0           ; >> Call Site 40 <<
	.uleb128 Ltmp148-Ltmp147                ;   Call between Ltmp147 and Ltmp148
	.uleb128 Ltmp149-Lfunc_begin0           ;     jumps to Ltmp149
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp152-Lfunc_begin0           ; >> Call Site 41 <<
	.uleb128 Ltmp153-Ltmp152                ;   Call between Ltmp152 and Ltmp153
	.uleb128 Ltmp187-Lfunc_begin0           ;     jumps to Ltmp187
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp154-Lfunc_begin0           ; >> Call Site 42 <<
	.uleb128 Ltmp155-Ltmp154                ;   Call between Ltmp154 and Ltmp155
	.uleb128 Ltmp156-Lfunc_begin0           ;     jumps to Ltmp156
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp168-Lfunc_begin0           ; >> Call Site 43 <<
	.uleb128 Ltmp160-Ltmp168                ;   Call between Ltmp168 and Ltmp160
	.uleb128 Ltmp187-Lfunc_begin0           ;     jumps to Ltmp187
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp160-Lfunc_begin0           ; >> Call Site 44 <<
	.uleb128 Ltmp161-Ltmp160                ;   Call between Ltmp160 and Ltmp161
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp161-Lfunc_begin0           ; >> Call Site 45 <<
	.uleb128 Ltmp162-Ltmp161                ;   Call between Ltmp161 and Ltmp162
	.uleb128 Ltmp163-Lfunc_begin0           ;     jumps to Ltmp163
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp166-Lfunc_begin0           ; >> Call Site 46 <<
	.uleb128 Ltmp167-Ltmp166                ;   Call between Ltmp166 and Ltmp167
	.uleb128 Ltmp187-Lfunc_begin0           ;     jumps to Ltmp187
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp167-Lfunc_begin0           ; >> Call Site 47 <<
	.uleb128 Ltmp172-Ltmp167                ;   Call between Ltmp167 and Ltmp172
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp172-Lfunc_begin0           ; >> Call Site 48 <<
	.uleb128 Ltmp173-Ltmp172                ;   Call between Ltmp172 and Ltmp173
	.uleb128 Ltmp174-Lfunc_begin0           ;     jumps to Ltmp174
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp181-Lfunc_begin0           ; >> Call Site 49 <<
	.uleb128 Ltmp20-Ltmp181                 ;   Call between Ltmp181 and Ltmp20
	.uleb128 Ltmp187-Lfunc_begin0           ;     jumps to Ltmp187
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp20-Lfunc_begin0            ; >> Call Site 50 <<
	.uleb128 Ltmp164-Ltmp20                 ;   Call between Ltmp20 and Ltmp164
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp164-Lfunc_begin0           ; >> Call Site 51 <<
	.uleb128 Ltmp165-Ltmp164                ;   Call between Ltmp164 and Ltmp165
	.uleb128 Ltmp187-Lfunc_begin0           ;     jumps to Ltmp187
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp165-Lfunc_begin0           ; >> Call Site 52 <<
	.uleb128 Ltmp110-Ltmp165                ;   Call between Ltmp165 and Ltmp110
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp110-Lfunc_begin0           ; >> Call Site 53 <<
	.uleb128 Ltmp111-Ltmp110                ;   Call between Ltmp110 and Ltmp111
	.uleb128 Ltmp187-Lfunc_begin0           ;     jumps to Ltmp187
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp111-Lfunc_begin0           ; >> Call Site 54 <<
	.uleb128 Ltmp13-Ltmp111                 ;   Call between Ltmp111 and Ltmp13
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp13-Lfunc_begin0            ; >> Call Site 55 <<
	.uleb128 Ltmp14-Ltmp13                  ;   Call between Ltmp13 and Ltmp14
	.uleb128 Ltmp187-Lfunc_begin0           ;     jumps to Ltmp187
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp14-Lfunc_begin0            ; >> Call Site 56 <<
	.uleb128 Ltmp175-Ltmp14                 ;   Call between Ltmp14 and Ltmp175
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp175-Lfunc_begin0           ; >> Call Site 57 <<
	.uleb128 Ltmp180-Ltmp175                ;   Call between Ltmp175 and Ltmp180
	.uleb128 Ltmp187-Lfunc_begin0           ;     jumps to Ltmp187
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp180-Lfunc_begin0           ; >> Call Site 58 <<
	.uleb128 Lfunc_end0-Ltmp180             ;   Call between Ltmp180 and Lfunc_end0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end0:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp189:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp189
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
.zerofill __DATA,__bss,__ZL7d5Timer,8,3 ; @_ZL7d5Timer
.zerofill __DATA,__bss,__ZL7d5Shift,8,3 ; @_ZL7d5Shift
.zerofill __DATA,__bss,__ZL7d5Lists,8,3 ; @_ZL7d5Lists
.zerofill __DATA,__bss,__ZL10d5Platters,8,3 ; @_ZL10d5Platters
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_NSMapTable

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_:                  ; @OBJC_METH_VAR_NAME_
	.asciz	"strongToStrongObjectsMapTable"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_32_e5_v8?0l" ; @"__block_descriptor_32_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_32_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	____ZL24_logosLocalCtor_d842d4dfiPPcS0__block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1:                ; @OBJC_METH_VAR_NAME_.1
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.2
_OBJC_SELECTOR_REFERENCES_.2:
	.quad	l_OBJC_METH_VAR_NAME_.1

.zerofill __DATA,__bss,__ZL10d5Searched,8,3 ; @_ZL10d5Searched
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.3:                ; @OBJC_METH_VAR_NAME_.3
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.4
_OBJC_SELECTOR_REFERENCES_.4:
	.quad	l_OBJC_METH_VAR_NAME_.3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.5:                ; @OBJC_METH_VAR_NAME_.5
	.asciz	"window"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.6
_OBJC_SELECTOR_REFERENCES_.6:
	.quad	l_OBJC_METH_VAR_NAME_.5

	.section	__TEXT,__cstring,cstring_literals
l_.str.7:                               ; @.str.7
	.asciz	"SBFloatingDockIconListView"

l_.str.8:                               ; @.str.8
	.asciz	"SBFloatingDockPlatterView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.9:                ; @OBJC_METH_VAR_NAME_.9
	.asciz	"removeAllObjects"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.10
_OBJC_SELECTOR_REFERENCES_.10:
	.quad	l_OBJC_METH_VAR_NAME_.9

	.section	__TEXT,__cstring,cstring_literals
l_.str.11:                              ; @.str.11
	.asciz	"[Dock5] dock views found: %lu lists, %lu platters"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.11
	.quad	49                              ; 0x31

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.12:               ; @OBJC_METH_VAR_NAME_.12
	.asciz	"iconLocation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.13
_OBJC_SELECTOR_REFERENCES_.13:
	.quad	l_OBJC_METH_VAR_NAME_.12

	.section	__TEXT,__cstring,cstring_literals
l_.str.15:                              ; @.str.15
	.asciz	"SBIconLocationFloatingDock"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.16
l__unnamed_cfstring_.16:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.15
	.quad	26                              ; 0x1a

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.17:               ; @OBJC_METH_VAR_NAME_.17
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.18
_OBJC_SELECTOR_REFERENCES_.18:
	.quad	l_OBJC_METH_VAR_NAME_.17

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.19:               ; @OBJC_METH_VAR_NAME_.19
	.asciz	"layout"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.20
_OBJC_SELECTOR_REFERENCES_.20:
	.quad	l_OBJC_METH_VAR_NAME_.19

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.21:               ; @OBJC_METH_VAR_NAME_.21
	.asciz	"layoutConfiguration"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.22
_OBJC_SELECTOR_REFERENCES_.22:
	.quad	l_OBJC_METH_VAR_NAME_.21

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.23:               ; @OBJC_METH_VAR_NAME_.23
	.asciz	"numberOfPortraitRows"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.24
_OBJC_SELECTOR_REFERENCES_.24:
	.quad	l_OBJC_METH_VAR_NAME_.23

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.25:               ; @OBJC_METH_VAR_NAME_.25
	.asciz	"numberOfPortraitColumns"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.26
_OBJC_SELECTOR_REFERENCES_.26:
	.quad	l_OBJC_METH_VAR_NAME_.25

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.27:               ; @OBJC_METH_VAR_NAME_.27
	.asciz	"setNumberOfPortraitColumns:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.28
_OBJC_SELECTOR_REFERENCES_.28:
	.quad	l_OBJC_METH_VAR_NAME_.27

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.29:               ; @OBJC_METH_VAR_NAME_.29
	.asciz	"numberOfLandscapeColumns"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.30
_OBJC_SELECTOR_REFERENCES_.30:
	.quad	l_OBJC_METH_VAR_NAME_.29

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.31:               ; @OBJC_METH_VAR_NAME_.31
	.asciz	"numberOfLandscapeRows"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.32
_OBJC_SELECTOR_REFERENCES_.32:
	.quad	l_OBJC_METH_VAR_NAME_.31

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.33:               ; @OBJC_METH_VAR_NAME_.33
	.asciz	"setNumberOfLandscapeRows:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.34
_OBJC_SELECTOR_REFERENCES_.34:
	.quad	l_OBJC_METH_VAR_NAME_.33

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.35:               ; @OBJC_METH_VAR_NAME_.35
	.asciz	"model"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.36
_OBJC_SELECTOR_REFERENCES_.36:
	.quad	l_OBJC_METH_VAR_NAME_.35

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.37:               ; @OBJC_METH_VAR_NAME_.37
	.asciz	"maxNumberOfIcons"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.38
_OBJC_SELECTOR_REFERENCES_.38:
	.quad	l_OBJC_METH_VAR_NAME_.37

	.section	__TEXT,__cstring,cstring_literals
l_.str.39:                              ; @.str.39
	.asciz	"_gridSize"

l_.str.41:                              ; @.str.41
	.asciz	"[Dock5] unexpected dock grid %u x %u - left alone"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.42
l__unnamed_cfstring_.42:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.41
	.quad	49                              ; 0x31

	.section	__TEXT,__cstring,cstring_literals
l_.str.44:                              ; @.str.44
	.asciz	"[Dock5] dock model: grid %u x %u, room for %lu icons"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.45
l__unnamed_cfstring_.45:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.44
	.quad	52                              ; 0x34

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.46:               ; @OBJC_METH_VAR_NAME_.46
	.asciz	"setIconsNeedLayout"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.47
_OBJC_SELECTOR_REFERENCES_.47:
	.quad	l_OBJC_METH_VAR_NAME_.46

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.48:               ; @OBJC_METH_VAR_NAME_.48
	.asciz	"layoutIconsNow"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.49
_OBJC_SELECTOR_REFERENCES_.49:
	.quad	l_OBJC_METH_VAR_NAME_.48

	.section	__TEXT,__cstring,cstring_literals
l_.str.51:                              ; @.str.51
	.asciz	"[Dock5] dock list set to %d icons"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.52
l__unnamed_cfstring_.52:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.51
	.quad	33                              ; 0x21

	.section	__TEXT,__cstring,cstring_literals
l_.str.54:                              ; @.str.54
	.asciz	"[Dock5] list: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.55
l__unnamed_cfstring_.55:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.54
	.quad	16                              ; 0x10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.56:               ; @OBJC_METH_VAR_NAME_.56
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.57
_OBJC_SELECTOR_REFERENCES_.57:
	.quad	l_OBJC_METH_VAR_NAME_.56

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.58:               ; @OBJC_METH_VAR_NAME_.58
	.asciz	"objectForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.59
_OBJC_SELECTOR_REFERENCES_.59:
	.quad	l_OBJC_METH_VAR_NAME_.58

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.60:               ; @OBJC_METH_VAR_NAME_.60
	.asciz	"doubleValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.61
_OBJC_SELECTOR_REFERENCES_.61:
	.quad	l_OBJC_METH_VAR_NAME_.60

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.62:               ; @OBJC_METH_VAR_NAME_.62
	.asciz	"setTransform:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.63
_OBJC_SELECTOR_REFERENCES_.63:
	.quad	l_OBJC_METH_VAR_NAME_.62

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.64"
_OBJC_CLASSLIST_REFERENCES_$_.64:
	.quad	_OBJC_CLASS_$_NSNumber

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.65:               ; @OBJC_METH_VAR_NAME_.65
	.asciz	"numberWithDouble:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.66
_OBJC_SELECTOR_REFERENCES_.66:
	.quad	l_OBJC_METH_VAR_NAME_.65

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.67:               ; @OBJC_METH_VAR_NAME_.67
	.asciz	"setObject:forKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.68
_OBJC_SELECTOR_REFERENCES_.68:
	.quad	l_OBJC_METH_VAR_NAME_.67

	.section	__TEXT,__cstring,cstring_literals
l_.str.70:                              ; @.str.70
	.asciz	"[Dock5] dock %.0f x %.0f on a %.0f x %.0f screen: moved down by %.0f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.71
l__unnamed_cfstring_.71:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.70
	.quad	68                              ; 0x44

	.section	__TEXT,__cstring,cstring_literals
l_.str.73:                              ; @.str.73
	.asciz	"[Dock5] platter: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.74
l__unnamed_cfstring_.74:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.73
	.quad	19                              ; 0x13

	.section	__DATA,__rl_ctors,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_tweak_name
	.quad	__ZL24_logosLocalCtor_d842d4dfiPPcS0_
	.section	__DATA,__objc_imageinfo,regular,no_dead_strip
L_OBJC_IMAGE_INFO:
	.long	0
	.long	80

	.section	__TEXT,__cstring,cstring_literals
l_rl_tweak_name:
	.asciz	"Dock5"
.subsections_via_symbols
