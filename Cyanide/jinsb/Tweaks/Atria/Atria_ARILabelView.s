	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[ARILabelView init]
"-[ARILabelView init]":                 ; @"\01-[ARILabelView init]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #272
	stp	x28, x27, [sp, #176]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #192]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #208]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #224]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #240]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #256]            ; 16-byte Folded Spill
	add	x29, sp, #256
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
Lloh0:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh3:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGE
Lloh4:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGEOFF]
	stp	x0, x8, [sp, #88]
Lloh5:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh6:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	add	x0, sp, #88
	bl	_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, LBB0_2
; %bb.1:
Lloh7:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh8:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_alloc_init
Lloh9:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh10:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	mov	x22, x0
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.3@PAGE
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.3@PAGEOFF]
	bl	_objc_alloc
Lloh11:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.5@PAGE
Lloh12:
	ldr	x4, [x8, _OBJC_SELECTOR_REFERENCES_.5@PAGEOFF]
Lloh13:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.7@PAGE
Lloh14:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.7@PAGEOFF]
	mov	x1, x20
	mov	w2, #1                          ; =0x1
	mov	x3, x19
	bl	_objc_msgSend
	mov	x23, x0
	str	x0, [sp, #80]                   ; 8-byte Folded Spill
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.3@PAGEOFF]
	bl	_objc_alloc
	mov	x1, x20
	mov	w2, #5                          ; =0x5
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x24, x0
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.3@PAGEOFF]
	bl	_objc_alloc
Lloh15:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.9@PAGE
Lloh16:
	ldr	x4, [x8, _OBJC_SELECTOR_REFERENCES_.9@PAGEOFF]
	mov	x1, x20
	mov	x2, #0                          ; =0x0
	mov	x3, x19
	bl	_objc_msgSend
	str	x0, [sp, #64]                   ; 8-byte Folded Spill
	stp	x23, x24, [x29, #-120]
	stur	x0, [x29, #-104]
Lloh17:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.10@PAGE
Lloh18:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.10@PAGEOFF]
Lloh19:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.12@PAGE
Lloh20:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.12@PAGEOFF]
	sub	x2, x29, #120
	mov	x1, x28
	mov	w3, #3                          ; =0x3
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh21:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.14@PAGE
Lloh22:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.14@PAGEOFF]
	mov	x0, x22
	mov	x2, x20
	mov	w3, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
Lloh23:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.16@PAGE
Lloh24:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.16@PAGEOFF]
	mov	x0, x22
	mov	x20, x22
	str	x22, [sp, #56]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
Lloh25:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.17@PAGE
Lloh26:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.17@PAGEOFF]
	bl	_objc_opt_new
Lloh27:
	adrp	x8, _OBJC_IVAR_$_ARILabelView._textField@PAGE
Lloh28:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARILabelView._textField@PAGEOFF]
	add	x22, x19, x8
	ldr	x8, [x22]
	str	x0, [x22]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x22]
Lloh29:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.19@PAGE
Lloh30:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.19@PAGEOFF]
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	ldr	x0, [x22]
Lloh31:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh32:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	ldr	x0, [x22]
Lloh33:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.23@PAGE
Lloh34:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.23@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	ldr	x0, [x22]
Lloh35:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.25@PAGE
Lloh36:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.25@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
	ldr	x0, [x22]
Lloh37:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.27@PAGE
Lloh38:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.27@PAGEOFF]
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	ldr	x2, [x22]
Lloh39:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.29@PAGE
Lloh40:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.29@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
Lloh41:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.30@PAGE
Lloh42:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_.30@PAGEOFF]
	str	x8, [sp, #24]                   ; 8-byte Folded Spill
	ldr	x0, [x22]
Lloh43:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh44:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
Lloh45:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.34@PAGE
Lloh46:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
	str	x0, [sp, #104]
	ldr	x0, [x22]
Lloh47:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh48:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	mov	x0, x23
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #112]
	ldr	x0, [x22]
Lloh49:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.38@PAGE
Lloh50:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.38@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x24
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #120]
	ldr	x0, [x22]
Lloh51:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.40@PAGE
Lloh52:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.40@PAGEOFF]
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x19
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x27
	mov	x1, x20
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #128]
Lloh53:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.10@PAGE
Lloh54:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.10@PAGEOFF]
	add	x2, sp, #104
	mov	x1, x28
	mov	w3, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
Lloh55:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh56:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	mov	x2, x28
	bl	_objc_msgSend
	mov	x0, x28
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x2, [x22]
Lloh57:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.44@PAGE
Lloh58:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.44@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
LBB0_2:
	ldur	x8, [x29, #-96]
Lloh59:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh60:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh61:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB0_4
; %bb.3:
	mov	x0, x19
	ldp	x29, x30, [sp, #256]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #240]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #224]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #208]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #192]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #176]            ; 16-byte Folded Reload
	add	sp, sp, #272
	retab
LBB0_4:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh5, Lloh6
	.loh AdrpLdr	Lloh3, Lloh4
	.loh AdrpLdrGotLdr	Lloh0, Lloh1, Lloh2
	.loh AdrpLdr	Lloh57, Lloh58
	.loh AdrpLdr	Lloh55, Lloh56
	.loh AdrpLdr	Lloh53, Lloh54
	.loh AdrpLdr	Lloh51, Lloh52
	.loh AdrpLdr	Lloh49, Lloh50
	.loh AdrpLdr	Lloh47, Lloh48
	.loh AdrpLdr	Lloh45, Lloh46
	.loh AdrpLdr	Lloh43, Lloh44
	.loh AdrpLdr	Lloh41, Lloh42
	.loh AdrpLdr	Lloh39, Lloh40
	.loh AdrpLdr	Lloh37, Lloh38
	.loh AdrpLdr	Lloh35, Lloh36
	.loh AdrpLdr	Lloh33, Lloh34
	.loh AdrpLdr	Lloh31, Lloh32
	.loh AdrpLdr	Lloh29, Lloh30
	.loh AdrpLdr	Lloh27, Lloh28
	.loh AdrpLdr	Lloh25, Lloh26
	.loh AdrpLdr	Lloh23, Lloh24
	.loh AdrpLdr	Lloh21, Lloh22
	.loh AdrpLdr	Lloh19, Lloh20
	.loh AdrpAdrp	Lloh17, Lloh19
	.loh AdrpLdr	Lloh17, Lloh18
	.loh AdrpLdr	Lloh15, Lloh16
	.loh AdrpLdr	Lloh13, Lloh14
	.loh AdrpAdrp	Lloh11, Lloh13
	.loh AdrpLdr	Lloh11, Lloh12
	.loh AdrpLdr	Lloh9, Lloh10
	.loh AdrpLdr	Lloh7, Lloh8
	.loh AdrpLdrGotLdr	Lloh59, Lloh60, Lloh61
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARILabelView updateText:]
"-[ARILabelView updateText:]":          ; @"\01-[ARILabelView updateText:]"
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
	mov	x20, x2
	mov	x19, x0
Lloh62:
	adrp	x8, _OBJC_IVAR_$_ARILabelView._textField@PAGE
Lloh63:
	ldrsw	x21, [x8, _OBJC_IVAR_$_ARILabelView._textField@PAGEOFF]
	add	x8, x0, x21
	ldr	x0, [x8]
Lloh64:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.46@PAGE
Lloh65:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.46@PAGEOFF]
	bl	_objc_msgSend
	tbz	w0, #0, LBB1_2
; %bb.1:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB1_2:
	cbz	x20, LBB1_4
; %bb.3:
Lloh66:
	adrp	x8, _OBJC_IVAR_$_ARILabelView._rawText@PAGE
Lloh67:
	ldrsw	x22, [x8, _OBJC_IVAR_$_ARILabelView._rawText@PAGEOFF]
	b	LBB1_5
LBB1_4:
Lloh68:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.48@PAGE
Lloh69:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.48@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh70:
	adrp	x8, _OBJC_IVAR_$_ARILabelView._rawText@PAGE
Lloh71:
	ldrsw	x22, [x8, _OBJC_IVAR_$_ARILabelView._rawText@PAGEOFF]
	add	x9, x19, x22
	ldr	x8, [x9]
	str	x0, [x9]
	mov	x0, x8
	bl	_objc_release
LBB1_5:
	cmp	x20, #0
	cset	w3, ne
	ldr	x2, [x19, x22]
Lloh72:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh73:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, x21]
Lloh74:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh75:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp0
	brk	#0xc471
Ltmp0:
	b	_objc_release
	.loh AdrpLdr	Lloh64, Lloh65
	.loh AdrpLdr	Lloh62, Lloh63
	.loh AdrpLdr	Lloh66, Lloh67
	.loh AdrpLdr	Lloh70, Lloh71
	.loh AdrpLdr	Lloh68, Lloh69
	.loh AdrpLdr	Lloh74, Lloh75
	.loh AdrpLdr	Lloh72, Lloh73
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARILabelView setupTextField:]
"-[ARILabelView setupTextField:]":      ; @"\01-[ARILabelView setupTextField:]"
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARILabelView loadRawText]
"-[ARILabelView loadRawText]":          ; @"\01-[ARILabelView loadRawText]"
	.cfi_startproc
; %bb.0:
	mov	x0, #0                          ; =0x0
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARILabelView processRawText:isScheduledUpdate:]
"-[ARILabelView processRawText:isScheduledUpdate:]": ; @"\01-[ARILabelView processRawText:isScheduledUpdate:]"
	.cfi_startproc
; %bb.0:
	mov	x0, #0                          ; =0x0
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[ARILabelView updateLabelVisibility:]
lCPI5_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[ARILabelView updateLabelVisibility:]": ; @"\01-[ARILabelView updateLabelVisibility:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #128
	stp	d9, d8, [sp, #48]               ; 16-byte Folded Spill
	stp	x24, x23, [sp, #64]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
	add	x29, sp, #112
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset b8, -72
	.cfi_offset b9, -80
	mov	x20, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh76:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.54@PAGE
Lloh77:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.54@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	_objc_release
	cbz	x22, LBB5_2
; %bb.1:
Lloh78:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.55@PAGE
Lloh79:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.55@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh80:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.60@PAGE
Lloh81:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.60@PAGEOFF]
Lloh82:
	adrp	x2, l__unnamed_cfstring_.58@PAGE
Lloh83:
	add	x2, x2, l__unnamed_cfstring_.58@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh84:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.62@PAGE
Lloh85:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.62@PAGEOFF]
	bl	_objc_msgSend
	fcvt	d8, s0
	mov	x8, sp
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp]
Lloh86:
	adrp	x9, lCPI5_0@PAGE
Lloh87:
	ldr	d0, [x9, lCPI5_0@PAGEOFF]
	str	d0, [sp, #8]
	add	x8, x8, #16
	adrp	x16, "___38-[ARILabelView updateLabelVisibility:]_block_invoke"@PAGE
	add	x16, x16, "___38-[ARILabelView updateLabelVisibility:]_block_invoke"@PAGEOFF
	pacia	x16, x8
Lloh88:
	adrp	x8, "___block_descriptor_48_e8_32s40s_e5_v8?0l"@PAGE
Lloh89:
	add	x8, x8, "___block_descriptor_48_e8_32s40s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #16]
	str	x20, [sp, #32]
	mov	x0, x19
	bl	_objc_retain
	str	x0, [sp, #40]
Lloh90:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.70@PAGE
Lloh91:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.70@PAGEOFF]
	mov	x2, sp
	mov	x0, x22
	mov.16b	v0, v8
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [sp, #40]
	bl	_objc_release
LBB5_2:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	add	sp, sp, #128
	retab
	.loh AdrpLdr	Lloh76, Lloh77
	.loh AdrpLdr	Lloh90, Lloh91
	.loh AdrpAdd	Lloh88, Lloh89
	.loh AdrpLdr	Lloh86, Lloh87
	.loh AdrpLdr	Lloh84, Lloh85
	.loh AdrpAdd	Lloh82, Lloh83
	.loh AdrpLdr	Lloh80, Lloh81
	.loh AdrpLdr	Lloh78, Lloh79
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __38-[ARILabelView updateLabelVisibility:]_block_invoke
"___38-[ARILabelView updateLabelVisibility:]_block_invoke": ; @"__38-[ARILabelView updateLabelVisibility:]_block_invoke"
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
	mov	x19, x0
	ldr	x0, [x0, #40]
Lloh92:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.54@PAGE
Lloh93:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.54@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh94:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.60@PAGE
Lloh95:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.60@PAGEOFF]
Lloh96:
	adrp	x2, l__unnamed_cfstring_.65@PAGE
Lloh97:
	add	x2, x2, l__unnamed_cfstring_.65@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh98:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.62@PAGE
Lloh99:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.62@PAGEOFF]
	bl	_objc_msgSend
	fcvt	d0, s0
	ldr	x0, [x19, #32]
Lloh100:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.67@PAGE
Lloh101:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.67@PAGEOFF]
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1
	brk	#0xc471
Ltmp1:
	b	_objc_release
	.loh AdrpLdr	Lloh100, Lloh101
	.loh AdrpLdr	Lloh98, Lloh99
	.loh AdrpAdd	Lloh96, Lloh97
	.loh AdrpLdr	Lloh94, Lloh95
	.loh AdrpLdr	Lloh92, Lloh93
	.cfi_endproc
                                        ; -- End function
	.private_extern	___copy_helper_block_e8_32s40s ; -- Begin function __copy_helper_block_e8_32s40s
	.globl	___copy_helper_block_e8_32s40s
	.weak_def_can_be_hidden	___copy_helper_block_e8_32s40s
	.p2align	2
___copy_helper_block_e8_32s40s:         ; @__copy_helper_block_e8_32s40s
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x1
	ldr	x0, [x1, #32]
	bl	_objc_retain
	ldr	x0, [x19, #40]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2
	brk	#0xc471
Ltmp2:
	b	_objc_retain
	.cfi_endproc
                                        ; -- End function
	.private_extern	___destroy_helper_block_e8_32s40s ; -- Begin function __destroy_helper_block_e8_32s40s
	.globl	___destroy_helper_block_e8_32s40s
	.weak_def_can_be_hidden	___destroy_helper_block_e8_32s40s
	.p2align	2
___destroy_helper_block_e8_32s40s:      ; @__destroy_helper_block_e8_32s40s
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
	ldr	x0, [x0, #40]
	bl	_objc_release
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp3
	brk	#0xc471
Ltmp3:
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARILabelView updateView]
"-[ARILabelView updateView]":           ; @"\01-[ARILabelView updateView]"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d9, d8, [sp, #-96]!             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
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
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	mov	x19, x0
Lloh102:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.72@PAGE
Lloh103:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.72@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	_objc_release
	cbz	x20, LBB9_3
; %bb.1:
Lloh104:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.73@PAGE
Lloh105:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.73@PAGEOFF]
Lloh106:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.75@PAGE
Lloh107:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.75@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh108:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh109:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
	mov	x0, x19
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh110:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh111:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
Lloh112:
	adrp	x2, l__unnamed_cfstring_.80@PAGE
Lloh113:
	add	x2, x2, l__unnamed_cfstring_.80@PAGEOFF
	mov	x0, x20
	mov	x3, x21
	bl	_objc_msgSend
	fcvt	d8, s0
	mov	x0, x19
	bl	_objc_opt_class
Lloh114:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh115:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
	bl	_objc_msgSend
	cbz	x0, LBB9_4
; %bb.2:
	mov.16b	v0, v8
	mov	x1, #0                          ; =0x0
	bl	_CTFontCreateWithFontDescriptor
	b	LBB9_5
LBB9_3:
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #96               ; 16-byte Folded Reload
	retab
LBB9_4:
Lloh116:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.87@PAGE
Lloh117:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.87@PAGEOFF]
Lloh118:
	adrp	x8, _UIFontWeightSemibold@GOTPAGE
Lloh119:
	ldr	x8, [x8, _UIFontWeightSemibold@GOTPAGEOFF]
Lloh120:
	ldr	d1, [x8]
Lloh121:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.89@PAGE
Lloh122:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.89@PAGEOFF]
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
LBB9_5:
	mov	x22, x0
Lloh123:
	adrp	x8, _OBJC_IVAR_$_ARILabelView._textField@PAGE
Lloh124:
	ldrsw	x26, [x8, _OBJC_IVAR_$_ARILabelView._textField@PAGEOFF]
	add	x24, x19, x26
	ldr	x0, [x24]
Lloh125:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.86@PAGE
Lloh126:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.86@PAGEOFF]
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	mov	x0, x19
	bl	_objc_opt_class
	mov	x22, x0
Lloh127:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.94@PAGE
Lloh128:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.94@PAGEOFF]
Lloh129:
	adrp	x2, l__unnamed_cfstring_.92@PAGE
Lloh130:
	add	x2, x2, l__unnamed_cfstring_.92@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh131:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.96@PAGE
Lloh132:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.96@PAGEOFF]
	fmov	d0, #1.00000000
	mov	x0, x22
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x24]
Lloh133:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.98@PAGE
Lloh134:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.98@PAGEOFF]
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
Lloh135:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh136:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
Lloh137:
	adrp	x2, l__unnamed_cfstring_.101@PAGE
Lloh138:
	add	x2, x2, l__unnamed_cfstring_.101@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	cbz	w0, LBB9_8
; %bb.6:
	ldr	x0, [x19, x26]
Lloh139:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.105@PAGE
Lloh140:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.105@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh141:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.107@PAGE
Lloh142:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.107@PAGEOFF]
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov	x0, x24
	bl	_objc_release
	fcmp	s8, #0.0
	b.ne	LBB9_8
; %bb.7:
	ldr	x0, [x19, x26]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh143:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh144:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
	fmov	s0, #0.50000000
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x19, x26]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh145:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.111@PAGE
Lloh146:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.111@PAGEOFF]
	fmov	d0, #5.00000000
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
Lloh147:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGE
Lloh148:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGEOFF]
Lloh149:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.114@PAGE
Lloh150:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.114@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	_objc_retainAutorelease
Lloh151:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.116@PAGE
Lloh152:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.116@PAGEOFF]
	bl	_objc_msgSend
	mov	x24, x0
	ldr	x0, [x19, x26]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Lloh153:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.118@PAGE
Lloh154:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.118@PAGEOFF]
	mov	x2, x24
	bl	_objc_msgSend
	mov	x0, x25
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
Lloh155:
	adrp	x8, _CGSizeZero@GOTPAGE
Lloh156:
	ldr	x8, [x8, _CGSizeZero@GOTPAGEOFF]
	ldp	d8, d9, [x8]
	ldr	x0, [x19, x26]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh157:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.120@PAGE
Lloh158:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.120@PAGEOFF]
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x19, x26]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh159:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.122@PAGE
Lloh160:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.122@PAGEOFF]
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
Lloh161:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.123@PAGE
Lloh162:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.123@PAGEOFF]
Lloh163:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.125@PAGE
Lloh164:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.125@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh165:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.127@PAGE
Lloh166:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.127@PAGEOFF]
	bl	_objc_msgSend
	mov.16b	v8, v0
	ldr	x0, [x19, x26]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh167:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.129@PAGE
Lloh168:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.129@PAGEOFF]
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	b	LBB9_11
LBB9_8:
Lloh169:
	adrp	x2, l__unnamed_cfstring_.101@PAGE
Lloh170:
	add	x2, x2, l__unnamed_cfstring_.101@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	tbnz	w0, #0, LBB9_12
; %bb.9:
	ldr	x0, [x19, x26]
Lloh171:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.105@PAGE
Lloh172:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.105@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh173:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.107@PAGE
Lloh174:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.107@PAGEOFF]
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov	x0, x23
	bl	_objc_release
	fcmp	s8, #0.0
	b.le	LBB9_12
; %bb.10:
	ldr	x0, [x19, x26]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh175:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh176:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
	movi.2d	v0, #0000000000000000
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x19, x26]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh177:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.111@PAGE
Lloh178:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.111@PAGEOFF]
	movi.2d	v0, #0000000000000000
	bl	_objc_msgSend
LBB9_11:
	mov	x0, x23
	bl	_objc_release
LBB9_12:
Lloh179:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.131@PAGE
Lloh180:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.131@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #96               ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp4
	brk	#0xc471
Ltmp4:
	b	_objc_release
	.loh AdrpLdr	Lloh102, Lloh103
	.loh AdrpLdr	Lloh114, Lloh115
	.loh AdrpAdd	Lloh112, Lloh113
	.loh AdrpLdr	Lloh110, Lloh111
	.loh AdrpLdr	Lloh108, Lloh109
	.loh AdrpLdr	Lloh106, Lloh107
	.loh AdrpAdrp	Lloh104, Lloh106
	.loh AdrpLdr	Lloh104, Lloh105
	.loh AdrpLdr	Lloh121, Lloh122
	.loh AdrpLdrGotLdr	Lloh118, Lloh119, Lloh120
	.loh AdrpAdrp	Lloh116, Lloh118
	.loh AdrpLdr	Lloh116, Lloh117
	.loh AdrpAdd	Lloh137, Lloh138
	.loh AdrpLdr	Lloh135, Lloh136
	.loh AdrpLdr	Lloh133, Lloh134
	.loh AdrpLdr	Lloh131, Lloh132
	.loh AdrpAdd	Lloh129, Lloh130
	.loh AdrpLdr	Lloh127, Lloh128
	.loh AdrpLdr	Lloh125, Lloh126
	.loh AdrpAdrp	Lloh123, Lloh125
	.loh AdrpLdr	Lloh123, Lloh124
	.loh AdrpLdr	Lloh141, Lloh142
	.loh AdrpLdr	Lloh139, Lloh140
	.loh AdrpLdr	Lloh167, Lloh168
	.loh AdrpLdr	Lloh165, Lloh166
	.loh AdrpLdr	Lloh163, Lloh164
	.loh AdrpAdrp	Lloh161, Lloh163
	.loh AdrpLdr	Lloh161, Lloh162
	.loh AdrpLdr	Lloh159, Lloh160
	.loh AdrpLdr	Lloh157, Lloh158
	.loh AdrpLdrGot	Lloh155, Lloh156
	.loh AdrpLdr	Lloh153, Lloh154
	.loh AdrpLdr	Lloh151, Lloh152
	.loh AdrpLdr	Lloh149, Lloh150
	.loh AdrpAdrp	Lloh147, Lloh149
	.loh AdrpLdr	Lloh147, Lloh148
	.loh AdrpLdr	Lloh145, Lloh146
	.loh AdrpLdr	Lloh143, Lloh144
	.loh AdrpAdd	Lloh169, Lloh170
	.loh AdrpLdr	Lloh173, Lloh174
	.loh AdrpLdr	Lloh171, Lloh172
	.loh AdrpLdr	Lloh177, Lloh178
	.loh AdrpLdr	Lloh175, Lloh176
	.loh AdrpLdr	Lloh179, Lloh180
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARILabelView updateAnchors]
"-[ARILabelView updateAnchors]":        ; @"\01-[ARILabelView updateAnchors]"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d11, d10, [sp, #-96]!           ; 16-byte Folded Spill
	stp	d9, d8, [sp, #16]               ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset b8, -72
	.cfi_offset b9, -80
	.cfi_offset b10, -88
	.cfi_offset b11, -96
	mov	x20, x0
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.73@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.73@PAGEOFF]
Lloh181:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.75@PAGE
Lloh182:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.75@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh183:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.72@PAGE
Lloh184:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.72@PAGEOFF]
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh185:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh186:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
Lloh187:
	adrp	x2, l__unnamed_cfstring_.134@PAGE
Lloh188:
	add	x2, x2, l__unnamed_cfstring_.134@PAGEOFF
	mov	x0, x19
	mov	x1, x23
	mov	x3, x21
	bl	_objc_msgSend
	mov.16b	v8, v0
Lloh189:
	adrp	x2, l__unnamed_cfstring_.137@PAGE
Lloh190:
	add	x2, x2, l__unnamed_cfstring_.137@PAGEOFF
	mov	x0, x19
	mov	x1, x23
	mov	x3, x21
	bl	_objc_msgSend
	mov.16b	v9, v0
	ldr	x23, [x24, _OBJC_CLASSLIST_REFERENCES_$_.73@PAGEOFF]
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh191:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.139@PAGE
Lloh192:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.139@PAGEOFF]
	mov	x0, x23
	mov	x2, x22
	bl	_objc_msgSend
Lloh193:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.141@PAGE
Lloh194:
	add	x8, x8, _OBJC_SELECTOR_REFERENCES_.141@PAGEOFF
	sub	x9, x0, #1
Lloh195:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.143@PAGE
Lloh196:
	add	x10, x10, _OBJC_SELECTOR_REFERENCES_.143@PAGEOFF
	cmp	x9, #2
	csel	x8, x8, x10, lo
	ldr	x1, [x8]
	mov	x0, x20
	bl	_objc_msgSend
	mov.16b	v10, v0
	mov.16b	v11, v1
	mov	x0, x22
	bl	_objc_release
Lloh197:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.145@PAGE
Lloh198:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.145@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x8, #-4592545720011063296       ; =0xc044000000000000
	fmov	d0, x8
	fadd	d0, d10, d0
	mov	x8, #-4591138345127510016       ; =0xc049000000000000
	fmov	d1, x8
	fadd	d1, d11, d1
	cmp	w0, #0
	fcsel	d11, d1, d11, ne
	fcsel	d0, d0, d10, ne
	fcvt	d9, s9
	fcvt	d8, s8
	fadd	d0, d0, d8
Lloh199:
	adrp	x8, _OBJC_IVAR_$_ARILabelView._labelLeadingAnchor@PAGE
Lloh200:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARILabelView._labelLeadingAnchor@PAGEOFF]
	add	x8, x20, x8
	ldr	x0, [x8]
Lloh201:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.147@PAGE
Lloh202:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.147@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
Lloh203:
	adrp	x8, _OBJC_IVAR_$_ARILabelView._labelTrailingAnchor@PAGE
Lloh204:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARILabelView._labelTrailingAnchor@PAGEOFF]
	add	x8, x20, x8
	ldr	x0, [x8]
	mov	x1, x22
	mov.16b	v0, v8
	bl	_objc_msgSend
	fadd	d0, d11, d9
Lloh205:
	adrp	x8, _OBJC_IVAR_$_ARILabelView._labelTopAnchor@PAGE
Lloh206:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARILabelView._labelTopAnchor@PAGEOFF]
	add	x8, x20, x8
	ldr	x0, [x8]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp], #96             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp5
	brk	#0xc471
Ltmp5:
	b	_objc_release
	.loh AdrpLdr	Lloh205, Lloh206
	.loh AdrpLdr	Lloh203, Lloh204
	.loh AdrpLdr	Lloh201, Lloh202
	.loh AdrpLdr	Lloh199, Lloh200
	.loh AdrpLdr	Lloh197, Lloh198
	.loh AdrpAdd	Lloh195, Lloh196
	.loh AdrpAdd	Lloh193, Lloh194
	.loh AdrpLdr	Lloh191, Lloh192
	.loh AdrpAdd	Lloh189, Lloh190
	.loh AdrpAdd	Lloh187, Lloh188
	.loh AdrpLdr	Lloh185, Lloh186
	.loh AdrpLdr	Lloh183, Lloh184
	.loh AdrpLdr	Lloh181, Lloh182
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARILabelView textFieldShouldBeginEditing:]
"-[ARILabelView textFieldShouldBeginEditing:]": ; @"\01-[ARILabelView textFieldShouldBeginEditing:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
Lloh207:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.73@PAGE
Lloh208:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.73@PAGEOFF]
Lloh209:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.149@PAGE
Lloh210:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.149@PAGEOFF]
	bl	_objc_msgSend
Lloh211:
	adrp	x8, _OBJC_IVAR_$_ARILabelView._rawText@PAGE
Lloh212:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARILabelView._rawText@PAGEOFF]
	add	x8, x19, x8
	ldr	x2, [x8]
Lloh213:
	adrp	x8, _OBJC_IVAR_$_ARILabelView._textField@PAGE
Lloh214:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARILabelView._textField@PAGEOFF]
	add	x8, x19, x8
	ldr	x0, [x8]
Lloh215:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh216:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
	bl	_objc_msgSend
	mov	w0, #1                          ; =0x1
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh215, Lloh216
	.loh AdrpLdr	Lloh213, Lloh214
	.loh AdrpLdr	Lloh211, Lloh212
	.loh AdrpLdr	Lloh209, Lloh210
	.loh AdrpAdrp	Lloh207, Lloh209
	.loh AdrpLdr	Lloh207, Lloh208
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARILabelView textFieldShouldReturn:]
"-[ARILabelView textFieldShouldReturn:]": ; @"\01-[ARILabelView textFieldShouldReturn:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
Lloh217:
	adrp	x8, _OBJC_IVAR_$_ARILabelView._textField@PAGE
Lloh218:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARILabelView._textField@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
Lloh219:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.151@PAGE
Lloh220:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.151@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh221:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.153@PAGE
Lloh222:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.153@PAGEOFF]
	mov	x0, x19
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
Lloh223:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.5@PAGE
Lloh224:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.5@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	w0, #1                          ; =0x1
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh223, Lloh224
	.loh AdrpLdr	Lloh221, Lloh222
	.loh AdrpLdr	Lloh219, Lloh220
	.loh AdrpLdr	Lloh217, Lloh218
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARILabelView saveTextValue:]
"-[ARILabelView saveTextValue:]":       ; @"\01-[ARILabelView saveTextValue:]"
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARILabelView endTextEntry]
"-[ARILabelView endTextEntry]":         ; @"\01-[ARILabelView endTextEntry]"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
Lloh225:
	adrp	x8, _OBJC_IVAR_$_ARILabelView._textField@PAGE
Lloh226:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARILabelView._textField@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
Lloh227:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.155@PAGE
Lloh228:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.155@PAGEOFF]
	bl	_objc_msgSend
Lloh229:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.73@PAGE
Lloh230:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.73@PAGEOFF]
Lloh231:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.157@PAGE
Lloh232:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.157@PAGEOFF]
	bl	_objc_msgSend
Lloh233:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh234:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
	mov	x0, x19
	mov	x2, #0                          ; =0x0
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp6
	brk	#0xc471
Ltmp6:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh233, Lloh234
	.loh AdrpLdr	Lloh231, Lloh232
	.loh AdrpAdrp	Lloh229, Lloh231
	.loh AdrpLdr	Lloh229, Lloh230
	.loh AdrpLdr	Lloh227, Lloh228
	.loh AdrpLdr	Lloh225, Lloh226
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARILabelView didMoveToSuperview]
"-[ARILabelView didMoveToSuperview]":   ; @"\01-[ARILabelView didMoveToSuperview]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #144
	stp	x26, x25, [sp, #64]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #80]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #128]            ; 16-byte Folded Spill
	add	x29, sp, #128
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
	mov	x19, x0
Lloh235:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh236:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh237:
	ldr	x8, [x8]
	str	x8, [sp, #56]
Lloh238:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGE
Lloh239:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGEOFF]
	stp	x0, x8, [sp, #8]
Lloh240:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.159@PAGE
Lloh241:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.159@PAGEOFF]
	add	x0, sp, #8
	bl	_objc_msgSendSuper2
Lloh242:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.72@PAGE
Lloh243:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.72@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_objc_release
	cbz	x21, LBB15_2
; %bb.1:
Lloh244:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh245:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
	mov	x0, x19
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh246:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.161@PAGE
Lloh247:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.161@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh248:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.34@PAGE
Lloh249:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh250:
	adrp	x8, _OBJC_IVAR_$_ARILabelView._labelTopAnchor@PAGE
Lloh251:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARILabelView._labelTopAnchor@PAGEOFF]
	add	x25, x19, x8
	ldr	x8, [x25]
	str	x0, [x25]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
Lloh252:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.163@PAGE
Lloh253:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.163@PAGEOFF]
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	mov	x1, x21
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh254:
	adrp	x8, _OBJC_IVAR_$_ARILabelView._labelLeadingAnchor@PAGE
Lloh255:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARILabelView._labelLeadingAnchor@PAGEOFF]
	add	x26, x19, x8
	ldr	x8, [x26]
	str	x0, [x26]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
Lloh256:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.165@PAGE
Lloh257:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.165@PAGEOFF]
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	mov	x1, x21
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh258:
	adrp	x8, _OBJC_IVAR_$_ARILabelView._labelTrailingAnchor@PAGE
Lloh259:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARILabelView._labelTrailingAnchor@PAGEOFF]
	add	x24, x19, x8
	ldr	x8, [x24]
	str	x0, [x24]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
Lloh260:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.30@PAGE
Lloh261:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_.30@PAGEOFF]
	ldr	x8, [x25]
	ldr	x9, [x26]
	stp	x8, x9, [sp, #24]
Lloh262:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh263:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh264:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.167@PAGE
Lloh265:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.167@PAGEOFF]
	mov	x8, #4632233691727265792        ; =0x4049000000000000
	fmov	d0, x8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x8, [x24]
	stp	x0, x8, [sp, #40]
Lloh266:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.10@PAGE
Lloh267:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.10@PAGEOFF]
Lloh268:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.12@PAGE
Lloh269:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.12@PAGEOFF]
	add	x2, sp, #24
	mov	w3, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh270:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh271:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
	mov	x0, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
LBB15_2:
	ldr	x8, [sp, #56]
Lloh272:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh273:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh274:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB15_4
; %bb.3:
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #144
	retab
LBB15_4:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh242, Lloh243
	.loh AdrpLdr	Lloh240, Lloh241
	.loh AdrpLdr	Lloh238, Lloh239
	.loh AdrpLdrGotLdr	Lloh235, Lloh236, Lloh237
	.loh AdrpLdr	Lloh270, Lloh271
	.loh AdrpLdr	Lloh268, Lloh269
	.loh AdrpAdrp	Lloh266, Lloh268
	.loh AdrpLdr	Lloh266, Lloh267
	.loh AdrpLdr	Lloh264, Lloh265
	.loh AdrpLdr	Lloh262, Lloh263
	.loh AdrpLdr	Lloh260, Lloh261
	.loh AdrpLdr	Lloh258, Lloh259
	.loh AdrpLdr	Lloh256, Lloh257
	.loh AdrpLdr	Lloh254, Lloh255
	.loh AdrpLdr	Lloh252, Lloh253
	.loh AdrpLdr	Lloh250, Lloh251
	.loh AdrpLdr	Lloh248, Lloh249
	.loh AdrpLdr	Lloh246, Lloh247
	.loh AdrpLdr	Lloh244, Lloh245
	.loh AdrpLdrGotLdr	Lloh272, Lloh273, Lloh274
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARILabelView removeFromSuperview]
"-[ARILabelView removeFromSuperview]":  ; @"\01-[ARILabelView removeFromSuperview]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
Lloh275:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.5@PAGE
Lloh276:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.5@PAGEOFF]
	bl	_objc_msgSend
Lloh277:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGE
Lloh278:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGEOFF]
	stp	x19, x8, [sp]
Lloh279:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.169@PAGE
Lloh280:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.169@PAGEOFF]
	mov	x0, sp
	bl	_objc_msgSendSuper2
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
	.loh AdrpLdr	Lloh279, Lloh280
	.loh AdrpLdr	Lloh277, Lloh278
	.loh AdrpLdr	Lloh275, Lloh276
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function +[ARILabelView getCustomFontDescriptorOrNull]
"+[ARILabelView getCustomFontDescriptorOrNull]": ; @"\01+[ARILabelView getCustomFontDescriptorOrNull]"
	.cfi_startproc
; %bb.0:
Lloh281:
	adrp	x8, _getCustomFontDescriptorOrNull.token@PAGE
Lloh282:
	ldr	x8, [x8, _getCustomFontDescriptorOrNull.token@PAGEOFF]
	cmn	x8, #1
	b.ne	LBB17_3
; %bb.1:
	; InlineAsm Start
	; InlineAsm End
LBB17_2:
Lloh283:
	adrp	x8, _getCustomFontDescriptorOrNull.cfdesc@PAGE
Lloh284:
	ldr	x0, [x8, _getCustomFontDescriptorOrNull.cfdesc@PAGEOFF]
	ret
LBB17_3:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	"+[ARILabelView getCustomFontDescriptorOrNull].cold.1"
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	b	LBB17_2
	.loh AdrpLdr	Lloh281, Lloh282
	.loh AdrpLdr	Lloh283, Lloh284
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __45+[ARILabelView getCustomFontDescriptorOrNull]_block_invoke
"___45+[ARILabelView getCustomFontDescriptorOrNull]_block_invoke": ; @"__45+[ARILabelView getCustomFontDescriptorOrNull]_block_invoke"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
Lloh285:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.170@PAGE
Lloh286:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.170@PAGEOFF]
Lloh287:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.175@PAGE
Lloh288:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.175@PAGEOFF]
Lloh289:
	adrp	x2, l__unnamed_cfstring_.173@PAGE
Lloh290:
	add	x2, x2, l__unnamed_cfstring_.173@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, LBB18_2
; %bb.1:
	mov	x0, x19
	bl	_CTFontManagerCreateFontDescriptorFromData
	adrp	x8, _getCustomFontDescriptorOrNull.cfdesc@PAGE
	str	x0, [x8, _getCustomFontDescriptorOrNull.cfdesc@PAGEOFF]
LBB18_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp7
	brk	#0xc471
Ltmp7:
	b	_objc_release
	.loh AdrpAdd	Lloh289, Lloh290
	.loh AdrpLdr	Lloh287, Lloh288
	.loh AdrpAdrp	Lloh285, Lloh287
	.loh AdrpLdr	Lloh285, Lloh286
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARILabelView textField]
"-[ARILabelView textField]":            ; @"\01-[ARILabelView textField]"
	.cfi_startproc
; %bb.0:
Lloh291:
	adrp	x8, _OBJC_IVAR_$_ARILabelView._textField@PAGE
Lloh292:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARILabelView._textField@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh291, Lloh292
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARILabelView setTextField:]
"-[ARILabelView setTextField:]":        ; @"\01-[ARILabelView setTextField:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh293:
	adrp	x8, _OBJC_IVAR_$_ARILabelView._textField@PAGE
Lloh294:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARILabelView._textField@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh293, Lloh294
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARILabelView portraitOrigin]
"-[ARILabelView portraitOrigin]":       ; @"\01-[ARILabelView portraitOrigin]"
	.cfi_startproc
; %bb.0:
Lloh295:
	adrp	x8, _OBJC_IVAR_$_ARILabelView._portraitOrigin@PAGE
Lloh296:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARILabelView._portraitOrigin@PAGEOFF]
	add	x8, x0, x8
	ldp	d0, d1, [x8]
	ret
	.loh AdrpLdr	Lloh295, Lloh296
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARILabelView setPortraitOrigin:]
"-[ARILabelView setPortraitOrigin:]":   ; @"\01-[ARILabelView setPortraitOrigin:]"
	.cfi_startproc
; %bb.0:
Lloh297:
	adrp	x8, _OBJC_IVAR_$_ARILabelView._portraitOrigin@PAGE
Lloh298:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARILabelView._portraitOrigin@PAGEOFF]
	add	x8, x0, x8
	stp	d0, d1, [x8]
	ret
	.loh AdrpLdr	Lloh297, Lloh298
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARILabelView landscapeOrigin]
"-[ARILabelView landscapeOrigin]":      ; @"\01-[ARILabelView landscapeOrigin]"
	.cfi_startproc
; %bb.0:
Lloh299:
	adrp	x8, _OBJC_IVAR_$_ARILabelView._landscapeOrigin@PAGE
Lloh300:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARILabelView._landscapeOrigin@PAGEOFF]
	add	x8, x0, x8
	ldp	d0, d1, [x8]
	ret
	.loh AdrpLdr	Lloh299, Lloh300
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARILabelView setLandscapeOrigin:]
"-[ARILabelView setLandscapeOrigin:]":  ; @"\01-[ARILabelView setLandscapeOrigin:]"
	.cfi_startproc
; %bb.0:
Lloh301:
	adrp	x8, _OBJC_IVAR_$_ARILabelView._landscapeOrigin@PAGE
Lloh302:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARILabelView._landscapeOrigin@PAGEOFF]
	add	x8, x0, x8
	stp	d0, d1, [x8]
	ret
	.loh AdrpLdr	Lloh301, Lloh302
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARILabelView .cxx_destruct]
"-[ARILabelView .cxx_destruct]":        ; @"\01-[ARILabelView .cxx_destruct]"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
Lloh303:
	adrp	x8, _OBJC_IVAR_$_ARILabelView._textField@PAGE
Lloh304:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARILabelView._textField@PAGEOFF]
	add	x0, x0, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh305:
	adrp	x8, _OBJC_IVAR_$_ARILabelView._labelTrailingAnchor@PAGE
Lloh306:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARILabelView._labelTrailingAnchor@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh307:
	adrp	x8, _OBJC_IVAR_$_ARILabelView._labelLeadingAnchor@PAGE
Lloh308:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARILabelView._labelLeadingAnchor@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh309:
	adrp	x8, _OBJC_IVAR_$_ARILabelView._labelTopAnchor@PAGE
Lloh310:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARILabelView._labelTopAnchor@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh311:
	adrp	x8, _OBJC_IVAR_$_ARILabelView._rawText@PAGE
Lloh312:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARILabelView._rawText@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp8
	brk	#0xc471
Ltmp8:
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh311, Lloh312
	.loh AdrpLdr	Lloh309, Lloh310
	.loh AdrpLdr	Lloh307, Lloh308
	.loh AdrpLdr	Lloh305, Lloh306
	.loh AdrpLdr	Lloh303, Lloh304
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function +[ARILabelView getCustomFontDescriptorOrNull].cold.1
"+[ARILabelView getCustomFontDescriptorOrNull].cold.1": ; @"\01+[ARILabelView getCustomFontDescriptorOrNull].cold.1"
	.cfi_startproc
; %bb.0:
Lloh313:
	adrp	x0, _getCustomFontDescriptorOrNull.token@PAGE
Lloh314:
	add	x0, x0, _getCustomFontDescriptorOrNull.token@PAGEOFF
Lloh315:
	adrp	x1, ___block_literal_global@PAGE
Lloh316:
	add	x1, x1, ___block_literal_global@PAGEOFF
	b	_dispatch_once
	.loh AdrpAdd	Lloh315, Lloh316
	.loh AdrpAdd	Lloh313, Lloh314
	.cfi_endproc
                                        ; -- End function
	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_ARILabelView      ; @"OBJC_CLASS_$_ARILabelView"
	.p2align	3, 0x0
_OBJC_CLASS_$_ARILabelView:
	.quad	_OBJC_METACLASS_$_ARILabelView@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_ARIDynamicView@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_ARILabelView@AUTH(da,25080,addr)

	.section	__DATA,__objc_superrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_SUP_REFS_$_"
l_OBJC_CLASSLIST_SUP_REFS_$_:
	.quad	_OBJC_CLASS_$_ARILabelView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_:                  ; @OBJC_METH_VAR_NAME_
	.asciz	"init"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_UIToolbar

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1:                ; @OBJC_METH_VAR_NAME_.1
	.asciz	"setTranslucent:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.2
_OBJC_SELECTOR_REFERENCES_.2:
	.quad	l_OBJC_METH_VAR_NAME_.1

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.3"
_OBJC_CLASSLIST_REFERENCES_$_.3:
	.quad	_OBJC_CLASS_$_UIBarButtonItem

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.4:                ; @OBJC_METH_VAR_NAME_.4
	.asciz	"endTextEntry"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.5
_OBJC_SELECTOR_REFERENCES_.5:
	.quad	l_OBJC_METH_VAR_NAME_.4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.6:                ; @OBJC_METH_VAR_NAME_.6
	.asciz	"initWithBarButtonSystemItem:target:action:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.7
_OBJC_SELECTOR_REFERENCES_.7:
	.quad	l_OBJC_METH_VAR_NAME_.6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.8:                ; @OBJC_METH_VAR_NAME_.8
	.asciz	"textFieldShouldReturn:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.9
_OBJC_SELECTOR_REFERENCES_.9:
	.quad	l_OBJC_METH_VAR_NAME_.8

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.10"
_OBJC_CLASSLIST_REFERENCES_$_.10:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.11:               ; @OBJC_METH_VAR_NAME_.11
	.asciz	"arrayWithObjects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.12
_OBJC_SELECTOR_REFERENCES_.12:
	.quad	l_OBJC_METH_VAR_NAME_.11

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.13:               ; @OBJC_METH_VAR_NAME_.13
	.asciz	"setItems:animated:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.14
_OBJC_SELECTOR_REFERENCES_.14:
	.quad	l_OBJC_METH_VAR_NAME_.13

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.15:               ; @OBJC_METH_VAR_NAME_.15
	.asciz	"sizeToFit"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.16
_OBJC_SELECTOR_REFERENCES_.16:
	.quad	l_OBJC_METH_VAR_NAME_.15

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.17"
_OBJC_CLASSLIST_REFERENCES_$_.17:
	.quad	_OBJC_CLASS_$_UITextField

	.private_extern	_OBJC_IVAR_$_ARILabelView._textField ; @"OBJC_IVAR_$_ARILabelView._textField"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARILabelView._textField
	.p2align	2, 0x0
_OBJC_IVAR_$_ARILabelView._textField:
	.long	40                              ; 0x28

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.18:               ; @OBJC_METH_VAR_NAME_.18
	.asciz	"setAdjustsFontSizeToFitWidth:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.19
_OBJC_SELECTOR_REFERENCES_.19:
	.quad	l_OBJC_METH_VAR_NAME_.18

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.20:               ; @OBJC_METH_VAR_NAME_.20
	.asciz	"setTranslatesAutoresizingMaskIntoConstraints:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.21
_OBJC_SELECTOR_REFERENCES_.21:
	.quad	l_OBJC_METH_VAR_NAME_.20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.22:               ; @OBJC_METH_VAR_NAME_.22
	.asciz	"setDelegate:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.23
_OBJC_SELECTOR_REFERENCES_.23:
	.quad	l_OBJC_METH_VAR_NAME_.22

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.24:               ; @OBJC_METH_VAR_NAME_.24
	.asciz	"setInputAccessoryView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.25
_OBJC_SELECTOR_REFERENCES_.25:
	.quad	l_OBJC_METH_VAR_NAME_.24

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.26:               ; @OBJC_METH_VAR_NAME_.26
	.asciz	"setContentVerticalAlignment:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.27
_OBJC_SELECTOR_REFERENCES_.27:
	.quad	l_OBJC_METH_VAR_NAME_.26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.28:               ; @OBJC_METH_VAR_NAME_.28
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.29
_OBJC_SELECTOR_REFERENCES_.29:
	.quad	l_OBJC_METH_VAR_NAME_.28

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.30"
_OBJC_CLASSLIST_REFERENCES_$_.30:
	.quad	_OBJC_CLASS_$_NSLayoutConstraint

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.31:               ; @OBJC_METH_VAR_NAME_.31
	.asciz	"widthAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.32
_OBJC_SELECTOR_REFERENCES_.32:
	.quad	l_OBJC_METH_VAR_NAME_.31

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.33:               ; @OBJC_METH_VAR_NAME_.33
	.asciz	"constraintEqualToAnchor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.34
_OBJC_SELECTOR_REFERENCES_.34:
	.quad	l_OBJC_METH_VAR_NAME_.33

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.35:               ; @OBJC_METH_VAR_NAME_.35
	.asciz	"heightAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.36
_OBJC_SELECTOR_REFERENCES_.36:
	.quad	l_OBJC_METH_VAR_NAME_.35

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.37:               ; @OBJC_METH_VAR_NAME_.37
	.asciz	"centerXAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.38
_OBJC_SELECTOR_REFERENCES_.38:
	.quad	l_OBJC_METH_VAR_NAME_.37

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.39:               ; @OBJC_METH_VAR_NAME_.39
	.asciz	"centerYAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.40
_OBJC_SELECTOR_REFERENCES_.40:
	.quad	l_OBJC_METH_VAR_NAME_.39

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.41:               ; @OBJC_METH_VAR_NAME_.41
	.asciz	"activateConstraints:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.42
_OBJC_SELECTOR_REFERENCES_.42:
	.quad	l_OBJC_METH_VAR_NAME_.41

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.43:               ; @OBJC_METH_VAR_NAME_.43
	.asciz	"setupTextField:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.44
_OBJC_SELECTOR_REFERENCES_.44:
	.quad	l_OBJC_METH_VAR_NAME_.43

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.45:               ; @OBJC_METH_VAR_NAME_.45
	.asciz	"isEditing"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.46
_OBJC_SELECTOR_REFERENCES_.46:
	.quad	l_OBJC_METH_VAR_NAME_.45

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.47:               ; @OBJC_METH_VAR_NAME_.47
	.asciz	"loadRawText"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.48
_OBJC_SELECTOR_REFERENCES_.48:
	.quad	l_OBJC_METH_VAR_NAME_.47

	.private_extern	_OBJC_IVAR_$_ARILabelView._rawText ; @"OBJC_IVAR_$_ARILabelView._rawText"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARILabelView._rawText
	.p2align	2, 0x0
_OBJC_IVAR_$_ARILabelView._rawText:
	.long	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.49:               ; @OBJC_METH_VAR_NAME_.49
	.asciz	"processRawText:isScheduledUpdate:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.50
_OBJC_SELECTOR_REFERENCES_.50:
	.quad	l_OBJC_METH_VAR_NAME_.49

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.51:               ; @OBJC_METH_VAR_NAME_.51
	.asciz	"setText:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.52
_OBJC_SELECTOR_REFERENCES_.52:
	.quad	l_OBJC_METH_VAR_NAME_.51

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.53:               ; @OBJC_METH_VAR_NAME_.53
	.asciz	"userInfo"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.54
_OBJC_SELECTOR_REFERENCES_.54:
	.quad	l_OBJC_METH_VAR_NAME_.53

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.55"
_OBJC_CLASSLIST_REFERENCES_$_.55:
	.quad	_OBJC_CLASS_$_UIView

	.section	__TEXT,__cstring,cstring_literals
l_.str.57:                              ; @.str.57
	.asciz	"animationDuration"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.58
l__unnamed_cfstring_.58:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.57
	.quad	17                              ; 0x11

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.59:               ; @OBJC_METH_VAR_NAME_.59
	.asciz	"objectForKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.60
_OBJC_SELECTOR_REFERENCES_.60:
	.quad	l_OBJC_METH_VAR_NAME_.59

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.61:               ; @OBJC_METH_VAR_NAME_.61
	.asciz	"floatValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.62
_OBJC_SELECTOR_REFERENCES_.62:
	.quad	l_OBJC_METH_VAR_NAME_.61

	.section	__TEXT,__cstring,cstring_literals
l_.str.64:                              ; @.str.64
	.asciz	"alpha"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.65
l__unnamed_cfstring_.65:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.64
	.quad	5                               ; 0x5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.66:               ; @OBJC_METH_VAR_NAME_.66
	.asciz	"setAlpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.67
_OBJC_SELECTOR_REFERENCES_.67:
	.quad	l_OBJC_METH_VAR_NAME_.66

	.section	__TEXT,__cstring,cstring_literals
l_.str.68:                              ; @.str.68
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_48_e8_32s40s_e5_v8?0l" ; @"__block_descriptor_48_e8_32s40s_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_48_e8_32s40s_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_48_e8_32s40s_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_48_e8_32s40s_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	48                              ; 0x30
	.quad	___copy_helper_block_e8_32s40s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s40s@AUTH(ia,0,addr)
	.quad	l_.str.68
	.quad	512                             ; 0x200

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.69:               ; @OBJC_METH_VAR_NAME_.69
	.asciz	"animateWithDuration:animations:completion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.70
_OBJC_SELECTOR_REFERENCES_.70:
	.quad	l_OBJC_METH_VAR_NAME_.69

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.71:               ; @OBJC_METH_VAR_NAME_.71
	.asciz	"superview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.72
_OBJC_SELECTOR_REFERENCES_.72:
	.quad	l_OBJC_METH_VAR_NAME_.71

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.73"
_OBJC_CLASSLIST_REFERENCES_$_.73:
	.quad	_OBJC_CLASS_$_ARITweakManager

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.74:               ; @OBJC_METH_VAR_NAME_.74
	.asciz	"sharedInstance"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.75
_OBJC_SELECTOR_REFERENCES_.75:
	.quad	l_OBJC_METH_VAR_NAME_.74

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.76:               ; @OBJC_METH_VAR_NAME_.76
	.asciz	"updateText:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.77
_OBJC_SELECTOR_REFERENCES_.77:
	.quad	l_OBJC_METH_VAR_NAME_.76

	.section	__TEXT,__cstring,cstring_literals
l_.str.79:                              ; @.str.79
	.asciz	"label_textSize"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.80
l__unnamed_cfstring_.80:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.79
	.quad	14                              ; 0xe

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.81:               ; @OBJC_METH_VAR_NAME_.81
	.asciz	"floatValueForKey:forListView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.82
_OBJC_SELECTOR_REFERENCES_.82:
	.quad	l_OBJC_METH_VAR_NAME_.81

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.83:               ; @OBJC_METH_VAR_NAME_.83
	.asciz	"getCustomFontDescriptorOrNull"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.84
_OBJC_SELECTOR_REFERENCES_.84:
	.quad	l_OBJC_METH_VAR_NAME_.83

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.85:               ; @OBJC_METH_VAR_NAME_.85
	.asciz	"setFont:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.86
_OBJC_SELECTOR_REFERENCES_.86:
	.quad	l_OBJC_METH_VAR_NAME_.85

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.87"
_OBJC_CLASSLIST_REFERENCES_$_.87:
	.quad	_OBJC_CLASS_$_UIFont

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.88:               ; @OBJC_METH_VAR_NAME_.88
	.asciz	"systemFontOfSize:weight:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.89
_OBJC_SELECTOR_REFERENCES_.89:
	.quad	l_OBJC_METH_VAR_NAME_.88

	.section	__TEXT,__cstring,cstring_literals
l_.str.91:                              ; @.str.91
	.asciz	"labelTextColor"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.92
l__unnamed_cfstring_.92:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.91
	.quad	14                              ; 0xe

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.93:               ; @OBJC_METH_VAR_NAME_.93
	.asciz	"rawValueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.94
_OBJC_SELECTOR_REFERENCES_.94:
	.quad	l_OBJC_METH_VAR_NAME_.93

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.95:               ; @OBJC_METH_VAR_NAME_.95
	.asciz	"colorFromHexString:withAlpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.96
_OBJC_SELECTOR_REFERENCES_.96:
	.quad	l_OBJC_METH_VAR_NAME_.95

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.97:               ; @OBJC_METH_VAR_NAME_.97
	.asciz	"setTextColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.98
_OBJC_SELECTOR_REFERENCES_.98:
	.quad	l_OBJC_METH_VAR_NAME_.97

	.section	__TEXT,__cstring,cstring_literals
l_.str.100:                             ; @.str.100
	.asciz	"pageLabelShadow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.101
l__unnamed_cfstring_.101:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.100
	.quad	15                              ; 0xf

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.102:              ; @OBJC_METH_VAR_NAME_.102
	.asciz	"boolValueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.103
_OBJC_SELECTOR_REFERENCES_.103:
	.quad	l_OBJC_METH_VAR_NAME_.102

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.104:              ; @OBJC_METH_VAR_NAME_.104
	.asciz	"layer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.105
_OBJC_SELECTOR_REFERENCES_.105:
	.quad	l_OBJC_METH_VAR_NAME_.104

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.106:              ; @OBJC_METH_VAR_NAME_.106
	.asciz	"shadowOpacity"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.107
_OBJC_SELECTOR_REFERENCES_.107:
	.quad	l_OBJC_METH_VAR_NAME_.106

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.108:              ; @OBJC_METH_VAR_NAME_.108
	.asciz	"setShadowOpacity:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.109
_OBJC_SELECTOR_REFERENCES_.109:
	.quad	l_OBJC_METH_VAR_NAME_.108

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.110:              ; @OBJC_METH_VAR_NAME_.110
	.asciz	"setShadowRadius:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.111
_OBJC_SELECTOR_REFERENCES_.111:
	.quad	l_OBJC_METH_VAR_NAME_.110

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.112"
_OBJC_CLASSLIST_REFERENCES_$_.112:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.113:              ; @OBJC_METH_VAR_NAME_.113
	.asciz	"blackColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.114
_OBJC_SELECTOR_REFERENCES_.114:
	.quad	l_OBJC_METH_VAR_NAME_.113

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.115:              ; @OBJC_METH_VAR_NAME_.115
	.asciz	"CGColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.116
_OBJC_SELECTOR_REFERENCES_.116:
	.quad	l_OBJC_METH_VAR_NAME_.115

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.117:              ; @OBJC_METH_VAR_NAME_.117
	.asciz	"setShadowColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.118
_OBJC_SELECTOR_REFERENCES_.118:
	.quad	l_OBJC_METH_VAR_NAME_.117

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.119:              ; @OBJC_METH_VAR_NAME_.119
	.asciz	"setShadowOffset:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.120
_OBJC_SELECTOR_REFERENCES_.120:
	.quad	l_OBJC_METH_VAR_NAME_.119

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.121:              ; @OBJC_METH_VAR_NAME_.121
	.asciz	"setShouldRasterize:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.122
_OBJC_SELECTOR_REFERENCES_.122:
	.quad	l_OBJC_METH_VAR_NAME_.121

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.123"
_OBJC_CLASSLIST_REFERENCES_$_.123:
	.quad	_OBJC_CLASS_$_UIScreen

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.124:              ; @OBJC_METH_VAR_NAME_.124
	.asciz	"mainScreen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.125
_OBJC_SELECTOR_REFERENCES_.125:
	.quad	l_OBJC_METH_VAR_NAME_.124

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.126:              ; @OBJC_METH_VAR_NAME_.126
	.asciz	"scale"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.127
_OBJC_SELECTOR_REFERENCES_.127:
	.quad	l_OBJC_METH_VAR_NAME_.126

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.128:              ; @OBJC_METH_VAR_NAME_.128
	.asciz	"setRasterizationScale:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.129
_OBJC_SELECTOR_REFERENCES_.129:
	.quad	l_OBJC_METH_VAR_NAME_.128

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.130:              ; @OBJC_METH_VAR_NAME_.130
	.asciz	"updateAnchors"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.131
_OBJC_SELECTOR_REFERENCES_.131:
	.quad	l_OBJC_METH_VAR_NAME_.130

	.section	__TEXT,__cstring,cstring_literals
l_.str.133:                             ; @.str.133
	.asciz	"label_inset_left"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.134
l__unnamed_cfstring_.134:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.133
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.136:                             ; @.str.136
	.asciz	"label_inset_top"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.137
l__unnamed_cfstring_.137:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.136
	.quad	15                              ; 0xf

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.138:              ; @OBJC_METH_VAR_NAME_.138
	.asciz	"orientationForView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.139
_OBJC_SELECTOR_REFERENCES_.139:
	.quad	l_OBJC_METH_VAR_NAME_.138

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.140:              ; @OBJC_METH_VAR_NAME_.140
	.asciz	"portraitOrigin"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.141
_OBJC_SELECTOR_REFERENCES_.141:
	.quad	l_OBJC_METH_VAR_NAME_.140

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.142:              ; @OBJC_METH_VAR_NAME_.142
	.asciz	"landscapeOrigin"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.143
_OBJC_SELECTOR_REFERENCES_.143:
	.quad	l_OBJC_METH_VAR_NAME_.142

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.144:              ; @OBJC_METH_VAR_NAME_.144
	.asciz	"isDeviceIPad"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.145
_OBJC_SELECTOR_REFERENCES_.145:
	.quad	l_OBJC_METH_VAR_NAME_.144

	.private_extern	_OBJC_IVAR_$_ARILabelView._labelLeadingAnchor ; @"OBJC_IVAR_$_ARILabelView._labelLeadingAnchor"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARILabelView._labelLeadingAnchor
	.p2align	2, 0x0
_OBJC_IVAR_$_ARILabelView._labelLeadingAnchor:
	.long	24                              ; 0x18

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.146:              ; @OBJC_METH_VAR_NAME_.146
	.asciz	"setConstant:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.147
_OBJC_SELECTOR_REFERENCES_.147:
	.quad	l_OBJC_METH_VAR_NAME_.146

	.private_extern	_OBJC_IVAR_$_ARILabelView._labelTrailingAnchor ; @"OBJC_IVAR_$_ARILabelView._labelTrailingAnchor"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARILabelView._labelTrailingAnchor
	.p2align	2, 0x0
_OBJC_IVAR_$_ARILabelView._labelTrailingAnchor:
	.long	32                              ; 0x20

	.private_extern	_OBJC_IVAR_$_ARILabelView._labelTopAnchor ; @"OBJC_IVAR_$_ARILabelView._labelTopAnchor"
	.globl	_OBJC_IVAR_$_ARILabelView._labelTopAnchor
	.p2align	2, 0x0
_OBJC_IVAR_$_ARILabelView._labelTopAnchor:
	.long	16                              ; 0x10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.148:              ; @OBJC_METH_VAR_NAME_.148
	.asciz	"dismissFloatingDockIfPossible"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.149
_OBJC_SELECTOR_REFERENCES_.149:
	.quad	l_OBJC_METH_VAR_NAME_.148

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.150:              ; @OBJC_METH_VAR_NAME_.150
	.asciz	"text"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.151
_OBJC_SELECTOR_REFERENCES_.151:
	.quad	l_OBJC_METH_VAR_NAME_.150

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.152:              ; @OBJC_METH_VAR_NAME_.152
	.asciz	"saveTextValue:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.153
_OBJC_SELECTOR_REFERENCES_.153:
	.quad	l_OBJC_METH_VAR_NAME_.152

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.154:              ; @OBJC_METH_VAR_NAME_.154
	.asciz	"resignFirstResponder"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.155
_OBJC_SELECTOR_REFERENCES_.155:
	.quad	l_OBJC_METH_VAR_NAME_.154

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.156:              ; @OBJC_METH_VAR_NAME_.156
	.asciz	"presentFloatingDockIfPossible"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.157
_OBJC_SELECTOR_REFERENCES_.157:
	.quad	l_OBJC_METH_VAR_NAME_.156

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.158:              ; @OBJC_METH_VAR_NAME_.158
	.asciz	"didMoveToSuperview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.159
_OBJC_SELECTOR_REFERENCES_.159:
	.quad	l_OBJC_METH_VAR_NAME_.158

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.160:              ; @OBJC_METH_VAR_NAME_.160
	.asciz	"topAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.161
_OBJC_SELECTOR_REFERENCES_.161:
	.quad	l_OBJC_METH_VAR_NAME_.160

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.162:              ; @OBJC_METH_VAR_NAME_.162
	.asciz	"leadingAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.163
_OBJC_SELECTOR_REFERENCES_.163:
	.quad	l_OBJC_METH_VAR_NAME_.162

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.164:              ; @OBJC_METH_VAR_NAME_.164
	.asciz	"trailingAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.165
_OBJC_SELECTOR_REFERENCES_.165:
	.quad	l_OBJC_METH_VAR_NAME_.164

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.166:              ; @OBJC_METH_VAR_NAME_.166
	.asciz	"constraintEqualToConstant:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.167
_OBJC_SELECTOR_REFERENCES_.167:
	.quad	l_OBJC_METH_VAR_NAME_.166

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.168:              ; @OBJC_METH_VAR_NAME_.168
	.asciz	"removeFromSuperview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.169
_OBJC_SELECTOR_REFERENCES_.169:
	.quad	l_OBJC_METH_VAR_NAME_.168

.zerofill __DATA,__bss,_getCustomFontDescriptorOrNull.cfdesc,8,3 ; @getCustomFontDescriptorOrNull.cfdesc
.zerofill __DATA,__bss,_getCustomFontDescriptorOrNull.token,8,3 ; @getCustomFontDescriptorOrNull.token
	.private_extern	"___block_descriptor_32_e5_v8?0l" ; @"__block_descriptor_32_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_32_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.68
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	"___45+[ARILabelView getCustomFontDescriptorOrNull]_block_invoke"@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.170"
_OBJC_CLASSLIST_REFERENCES_$_.170:
	.quad	_OBJC_CLASS_$_NSData

	.section	__TEXT,__cstring,cstring_literals
l_.str.172:                             ; @.str.172
	.asciz	"/var/jb/Library/PreferenceBundles/AtriaPrefs.bundle/Custom.ttf"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.173
l__unnamed_cfstring_.173:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.172
	.quad	62                              ; 0x3e

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.174:              ; @OBJC_METH_VAR_NAME_.174
	.asciz	"dataWithContentsOfFile:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.175
_OBJC_SELECTOR_REFERENCES_.175:
	.quad	l_OBJC_METH_VAR_NAME_.174

	.private_extern	_OBJC_IVAR_$_ARILabelView._portraitOrigin ; @"OBJC_IVAR_$_ARILabelView._portraitOrigin"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARILabelView._portraitOrigin
	.p2align	2, 0x0
_OBJC_IVAR_$_ARILabelView._portraitOrigin:
	.long	48                              ; 0x30

	.private_extern	_OBJC_IVAR_$_ARILabelView._landscapeOrigin ; @"OBJC_IVAR_$_ARILabelView._landscapeOrigin"
	.globl	_OBJC_IVAR_$_ARILabelView._landscapeOrigin
	.p2align	2, 0x0
_OBJC_IVAR_$_ARILabelView._landscapeOrigin:
	.long	64                              ; 0x40

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_:                     ; @OBJC_CLASS_NAME_
	.asciz	"ARILabelView"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_:                  ; @OBJC_METH_VAR_TYPE_
	.asciz	"^{__CTFontDescriptor=}16@0:8"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_CLASS_METHODS_ARILabelView"
__OBJC_$_CLASS_METHODS_ARILabelView:
	.long	24                              ; 0x18
	.long	1                               ; 0x1
	.quad	l_OBJC_METH_VAR_NAME_.83
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"+[ARILabelView getCustomFontDescriptorOrNull]"@AUTH(ia,0,addr)

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_.176:                 ; @OBJC_CLASS_NAME_.176
	.asciz	"UITextFieldDelegate"

l_OBJC_CLASS_NAME_.177:                 ; @OBJC_CLASS_NAME_.177
	.asciz	"NSObject"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.178:              ; @OBJC_METH_VAR_NAME_.178
	.asciz	"isEqual:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.179:              ; @OBJC_METH_VAR_TYPE_.179
	.asciz	"B24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.180:              ; @OBJC_METH_VAR_NAME_.180
	.asciz	"class"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.181:              ; @OBJC_METH_VAR_TYPE_.181
	.asciz	"#16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.182:              ; @OBJC_METH_VAR_NAME_.182
	.asciz	"self"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.183:              ; @OBJC_METH_VAR_TYPE_.183
	.asciz	"@16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.184:              ; @OBJC_METH_VAR_NAME_.184
	.asciz	"performSelector:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.185:              ; @OBJC_METH_VAR_TYPE_.185
	.asciz	"@24@0:8:16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.186:              ; @OBJC_METH_VAR_NAME_.186
	.asciz	"performSelector:withObject:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.187:              ; @OBJC_METH_VAR_TYPE_.187
	.asciz	"@32@0:8:16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.188:              ; @OBJC_METH_VAR_NAME_.188
	.asciz	"performSelector:withObject:withObject:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.189:              ; @OBJC_METH_VAR_TYPE_.189
	.asciz	"@40@0:8:16@24@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.190:              ; @OBJC_METH_VAR_NAME_.190
	.asciz	"isProxy"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.191:              ; @OBJC_METH_VAR_TYPE_.191
	.asciz	"B16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.192:              ; @OBJC_METH_VAR_NAME_.192
	.asciz	"isKindOfClass:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.193:              ; @OBJC_METH_VAR_TYPE_.193
	.asciz	"B24@0:8#16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.194:              ; @OBJC_METH_VAR_NAME_.194
	.asciz	"isMemberOfClass:"

l_OBJC_METH_VAR_NAME_.195:              ; @OBJC_METH_VAR_NAME_.195
	.asciz	"conformsToProtocol:"

l_OBJC_METH_VAR_NAME_.196:              ; @OBJC_METH_VAR_NAME_.196
	.asciz	"respondsToSelector:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.197:              ; @OBJC_METH_VAR_TYPE_.197
	.asciz	"B24@0:8:16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.198:              ; @OBJC_METH_VAR_NAME_.198
	.asciz	"retain"

l_OBJC_METH_VAR_NAME_.199:              ; @OBJC_METH_VAR_NAME_.199
	.asciz	"release"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.200:              ; @OBJC_METH_VAR_TYPE_.200
	.asciz	"Vv16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.201:              ; @OBJC_METH_VAR_NAME_.201
	.asciz	"autorelease"

l_OBJC_METH_VAR_NAME_.202:              ; @OBJC_METH_VAR_NAME_.202
	.asciz	"retainCount"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.203:              ; @OBJC_METH_VAR_TYPE_.203
	.asciz	"Q16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.204:              ; @OBJC_METH_VAR_NAME_.204
	.asciz	"zone"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.205:              ; @OBJC_METH_VAR_TYPE_.205
	.asciz	"^{_NSZone=}16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.206:              ; @OBJC_METH_VAR_NAME_.206
	.asciz	"hash"

l_OBJC_METH_VAR_NAME_.207:              ; @OBJC_METH_VAR_NAME_.207
	.asciz	"superclass"

l_OBJC_METH_VAR_NAME_.208:              ; @OBJC_METH_VAR_NAME_.208
	.asciz	"description"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_NSObject"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_NSObject:
	.long	24                              ; 0x18
	.long	19                              ; 0x13
	.quad	l_OBJC_METH_VAR_NAME_.178
	.quad	l_OBJC_METH_VAR_TYPE_.179
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.180
	.quad	l_OBJC_METH_VAR_TYPE_.181
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.182
	.quad	l_OBJC_METH_VAR_TYPE_.183
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.184
	.quad	l_OBJC_METH_VAR_TYPE_.185
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.186
	.quad	l_OBJC_METH_VAR_TYPE_.187
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.188
	.quad	l_OBJC_METH_VAR_TYPE_.189
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.190
	.quad	l_OBJC_METH_VAR_TYPE_.191
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.192
	.quad	l_OBJC_METH_VAR_TYPE_.193
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.194
	.quad	l_OBJC_METH_VAR_TYPE_.193
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.195
	.quad	l_OBJC_METH_VAR_TYPE_.179
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.196
	.quad	l_OBJC_METH_VAR_TYPE_.197
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.198
	.quad	l_OBJC_METH_VAR_TYPE_.183
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.199
	.quad	l_OBJC_METH_VAR_TYPE_.200
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.201
	.quad	l_OBJC_METH_VAR_TYPE_.183
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.202
	.quad	l_OBJC_METH_VAR_TYPE_.203
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.204
	.quad	l_OBJC_METH_VAR_TYPE_.205
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.206
	.quad	l_OBJC_METH_VAR_TYPE_.203
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.207
	.quad	l_OBJC_METH_VAR_TYPE_.181
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.208
	.quad	l_OBJC_METH_VAR_TYPE_.183
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.209:              ; @OBJC_METH_VAR_NAME_.209
	.asciz	"debugDescription"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_NSObject"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_NSObject:
	.long	24                              ; 0x18
	.long	1                               ; 0x1
	.quad	l_OBJC_METH_VAR_NAME_.209
	.quad	l_OBJC_METH_VAR_TYPE_.183
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_PROP_NAME_ATTR_:                 ; @OBJC_PROP_NAME_ATTR_
	.asciz	"hash"

l_OBJC_PROP_NAME_ATTR_.210:             ; @OBJC_PROP_NAME_ATTR_.210
	.asciz	"TQ,R"

l_OBJC_PROP_NAME_ATTR_.211:             ; @OBJC_PROP_NAME_ATTR_.211
	.asciz	"superclass"

l_OBJC_PROP_NAME_ATTR_.212:             ; @OBJC_PROP_NAME_ATTR_.212
	.asciz	"T#,R"

l_OBJC_PROP_NAME_ATTR_.213:             ; @OBJC_PROP_NAME_ATTR_.213
	.asciz	"description"

l_OBJC_PROP_NAME_ATTR_.214:             ; @OBJC_PROP_NAME_ATTR_.214
	.asciz	"T@\"NSString\",R,C"

l_OBJC_PROP_NAME_ATTR_.215:             ; @OBJC_PROP_NAME_ATTR_.215
	.asciz	"debugDescription"

l_OBJC_PROP_NAME_ATTR_.216:             ; @OBJC_PROP_NAME_ATTR_.216
	.asciz	"T@\"NSString\",?,R,C"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROP_LIST_NSObject"
__OBJC_$_PROP_LIST_NSObject:
	.long	16                              ; 0x10
	.long	4                               ; 0x4
	.quad	l_OBJC_PROP_NAME_ATTR_
	.quad	l_OBJC_PROP_NAME_ATTR_.210
	.quad	l_OBJC_PROP_NAME_ATTR_.211
	.quad	l_OBJC_PROP_NAME_ATTR_.212
	.quad	l_OBJC_PROP_NAME_ATTR_.213
	.quad	l_OBJC_PROP_NAME_ATTR_.214
	.quad	l_OBJC_PROP_NAME_ATTR_.215
	.quad	l_OBJC_PROP_NAME_ATTR_.216

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.217:              ; @OBJC_METH_VAR_TYPE_.217
	.asciz	"B24@0:8@\"Protocol\"16"

l_OBJC_METH_VAR_TYPE_.218:              ; @OBJC_METH_VAR_TYPE_.218
	.asciz	"@\"NSString\"16@0:8"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_METHOD_TYPES_NSObject"
__OBJC_$_PROTOCOL_METHOD_TYPES_NSObject:
	.quad	l_OBJC_METH_VAR_TYPE_.179
	.quad	l_OBJC_METH_VAR_TYPE_.181
	.quad	l_OBJC_METH_VAR_TYPE_.183
	.quad	l_OBJC_METH_VAR_TYPE_.185
	.quad	l_OBJC_METH_VAR_TYPE_.187
	.quad	l_OBJC_METH_VAR_TYPE_.189
	.quad	l_OBJC_METH_VAR_TYPE_.191
	.quad	l_OBJC_METH_VAR_TYPE_.193
	.quad	l_OBJC_METH_VAR_TYPE_.193
	.quad	l_OBJC_METH_VAR_TYPE_.217
	.quad	l_OBJC_METH_VAR_TYPE_.197
	.quad	l_OBJC_METH_VAR_TYPE_.183
	.quad	l_OBJC_METH_VAR_TYPE_.200
	.quad	l_OBJC_METH_VAR_TYPE_.183
	.quad	l_OBJC_METH_VAR_TYPE_.203
	.quad	l_OBJC_METH_VAR_TYPE_.205
	.quad	l_OBJC_METH_VAR_TYPE_.203
	.quad	l_OBJC_METH_VAR_TYPE_.181
	.quad	l_OBJC_METH_VAR_TYPE_.218
	.quad	l_OBJC_METH_VAR_TYPE_.218

	.private_extern	__OBJC_PROTOCOL_$_NSObject ; @"_OBJC_PROTOCOL_$_NSObject"
	.section	__DATA,__data
	.globl	__OBJC_PROTOCOL_$_NSObject
	.weak_definition	__OBJC_PROTOCOL_$_NSObject
	.p2align	3, 0x0
__OBJC_PROTOCOL_$_NSObject:
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.177
	.quad	0
	.quad	__OBJC_$_PROTOCOL_INSTANCE_METHODS_NSObject
	.quad	0
	.quad	__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_NSObject
	.quad	0
	.quad	__OBJC_$_PROP_LIST_NSObject
	.long	96                              ; 0x60
	.long	0                               ; 0x0
	.quad	__OBJC_$_PROTOCOL_METHOD_TYPES_NSObject
	.quad	0
	.quad	0

	.private_extern	__OBJC_LABEL_PROTOCOL_$_NSObject ; @"_OBJC_LABEL_PROTOCOL_$_NSObject"
	.section	__DATA,__objc_protolist,coalesced,no_dead_strip
	.globl	__OBJC_LABEL_PROTOCOL_$_NSObject
	.weak_definition	__OBJC_LABEL_PROTOCOL_$_NSObject
	.p2align	3, 0x0
__OBJC_LABEL_PROTOCOL_$_NSObject:
	.quad	__OBJC_PROTOCOL_$_NSObject

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_REFS_UITextFieldDelegate"
__OBJC_$_PROTOCOL_REFS_UITextFieldDelegate:
	.quad	1                               ; 0x1
	.quad	__OBJC_PROTOCOL_$_NSObject
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.219:              ; @OBJC_METH_VAR_NAME_.219
	.asciz	"textFieldShouldBeginEditing:"

l_OBJC_METH_VAR_NAME_.220:              ; @OBJC_METH_VAR_NAME_.220
	.asciz	"textFieldDidBeginEditing:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.221:              ; @OBJC_METH_VAR_TYPE_.221
	.asciz	"v24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.222:              ; @OBJC_METH_VAR_NAME_.222
	.asciz	"textFieldShouldEndEditing:"

l_OBJC_METH_VAR_NAME_.223:              ; @OBJC_METH_VAR_NAME_.223
	.asciz	"textFieldDidEndEditing:"

l_OBJC_METH_VAR_NAME_.224:              ; @OBJC_METH_VAR_NAME_.224
	.asciz	"textFieldDidEndEditing:reason:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.225:              ; @OBJC_METH_VAR_TYPE_.225
	.asciz	"v32@0:8@16q24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.226:              ; @OBJC_METH_VAR_NAME_.226
	.asciz	"textField:shouldChangeCharactersInRange:replacementString:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.227:              ; @OBJC_METH_VAR_TYPE_.227
	.asciz	"B48@0:8@16{_NSRange=QQ}24@40"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.228:              ; @OBJC_METH_VAR_NAME_.228
	.asciz	"textField:shouldChangeCharactersInRanges:replacementString:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.229:              ; @OBJC_METH_VAR_TYPE_.229
	.asciz	"B40@0:8@16@24@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.230:              ; @OBJC_METH_VAR_NAME_.230
	.asciz	"textFieldDidChangeSelection:"

l_OBJC_METH_VAR_NAME_.231:              ; @OBJC_METH_VAR_NAME_.231
	.asciz	"textFieldShouldClear:"

l_OBJC_METH_VAR_NAME_.232:              ; @OBJC_METH_VAR_NAME_.232
	.asciz	"textField:editMenuForCharactersInRange:suggestedActions:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.233:              ; @OBJC_METH_VAR_TYPE_.233
	.asciz	"@48@0:8@16{_NSRange=QQ}24@40"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.234:              ; @OBJC_METH_VAR_NAME_.234
	.asciz	"textField:editMenuForCharactersInRanges:suggestedActions:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.235:              ; @OBJC_METH_VAR_TYPE_.235
	.asciz	"@40@0:8@16@24@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.236:              ; @OBJC_METH_VAR_NAME_.236
	.asciz	"textField:willPresentEditMenuWithAnimator:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.237:              ; @OBJC_METH_VAR_TYPE_.237
	.asciz	"v32@0:8@16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.238:              ; @OBJC_METH_VAR_NAME_.238
	.asciz	"textField:willDismissEditMenuWithAnimator:"

l_OBJC_METH_VAR_NAME_.239:              ; @OBJC_METH_VAR_NAME_.239
	.asciz	"textField:insertInputSuggestion:"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UITextFieldDelegate"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UITextFieldDelegate:
	.long	24                              ; 0x18
	.long	15                              ; 0xf
	.quad	l_OBJC_METH_VAR_NAME_.219
	.quad	l_OBJC_METH_VAR_TYPE_.179
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.220
	.quad	l_OBJC_METH_VAR_TYPE_.221
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.222
	.quad	l_OBJC_METH_VAR_TYPE_.179
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.223
	.quad	l_OBJC_METH_VAR_TYPE_.221
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.224
	.quad	l_OBJC_METH_VAR_TYPE_.225
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.226
	.quad	l_OBJC_METH_VAR_TYPE_.227
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.228
	.quad	l_OBJC_METH_VAR_TYPE_.229
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.230
	.quad	l_OBJC_METH_VAR_TYPE_.221
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.231
	.quad	l_OBJC_METH_VAR_TYPE_.179
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.8
	.quad	l_OBJC_METH_VAR_TYPE_.179
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.232
	.quad	l_OBJC_METH_VAR_TYPE_.233
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.234
	.quad	l_OBJC_METH_VAR_TYPE_.235
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.236
	.quad	l_OBJC_METH_VAR_TYPE_.237
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.238
	.quad	l_OBJC_METH_VAR_TYPE_.237
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.239
	.quad	l_OBJC_METH_VAR_TYPE_.237
	.quad	0

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.240:              ; @OBJC_METH_VAR_TYPE_.240
	.asciz	"B24@0:8@\"UITextField\"16"

l_OBJC_METH_VAR_TYPE_.241:              ; @OBJC_METH_VAR_TYPE_.241
	.asciz	"v24@0:8@\"UITextField\"16"

l_OBJC_METH_VAR_TYPE_.242:              ; @OBJC_METH_VAR_TYPE_.242
	.asciz	"v32@0:8@\"UITextField\"16q24"

l_OBJC_METH_VAR_TYPE_.243:              ; @OBJC_METH_VAR_TYPE_.243
	.asciz	"B48@0:8@\"UITextField\"16{_NSRange=QQ}24@\"NSString\"40"

l_OBJC_METH_VAR_TYPE_.244:              ; @OBJC_METH_VAR_TYPE_.244
	.asciz	"B40@0:8@\"UITextField\"16@\"NSArray\"24@\"NSString\"32"

l_OBJC_METH_VAR_TYPE_.245:              ; @OBJC_METH_VAR_TYPE_.245
	.asciz	"@\"UIMenu\"48@0:8@\"UITextField\"16{_NSRange=QQ}24@\"NSArray\"40"

l_OBJC_METH_VAR_TYPE_.246:              ; @OBJC_METH_VAR_TYPE_.246
	.asciz	"@\"UIMenu\"40@0:8@\"UITextField\"16@\"NSArray\"24@\"NSArray\"32"

l_OBJC_METH_VAR_TYPE_.247:              ; @OBJC_METH_VAR_TYPE_.247
	.asciz	"v32@0:8@\"UITextField\"16@\"<UIEditMenuInteractionAnimating>\"24"

l_OBJC_METH_VAR_TYPE_.248:              ; @OBJC_METH_VAR_TYPE_.248
	.asciz	"v32@0:8@\"UITextField\"16@\"UIInputSuggestion\"24"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_METHOD_TYPES_UITextFieldDelegate"
__OBJC_$_PROTOCOL_METHOD_TYPES_UITextFieldDelegate:
	.quad	l_OBJC_METH_VAR_TYPE_.240
	.quad	l_OBJC_METH_VAR_TYPE_.241
	.quad	l_OBJC_METH_VAR_TYPE_.240
	.quad	l_OBJC_METH_VAR_TYPE_.241
	.quad	l_OBJC_METH_VAR_TYPE_.242
	.quad	l_OBJC_METH_VAR_TYPE_.243
	.quad	l_OBJC_METH_VAR_TYPE_.244
	.quad	l_OBJC_METH_VAR_TYPE_.241
	.quad	l_OBJC_METH_VAR_TYPE_.240
	.quad	l_OBJC_METH_VAR_TYPE_.240
	.quad	l_OBJC_METH_VAR_TYPE_.245
	.quad	l_OBJC_METH_VAR_TYPE_.246
	.quad	l_OBJC_METH_VAR_TYPE_.247
	.quad	l_OBJC_METH_VAR_TYPE_.247
	.quad	l_OBJC_METH_VAR_TYPE_.248

	.private_extern	__OBJC_PROTOCOL_$_UITextFieldDelegate ; @"_OBJC_PROTOCOL_$_UITextFieldDelegate"
	.section	__DATA,__data
	.globl	__OBJC_PROTOCOL_$_UITextFieldDelegate
	.weak_definition	__OBJC_PROTOCOL_$_UITextFieldDelegate
	.p2align	3, 0x0
__OBJC_PROTOCOL_$_UITextFieldDelegate:
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.176
	.quad	__OBJC_$_PROTOCOL_REFS_UITextFieldDelegate
	.quad	0
	.quad	0
	.quad	__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UITextFieldDelegate
	.quad	0
	.quad	0
	.long	96                              ; 0x60
	.long	0                               ; 0x0
	.quad	__OBJC_$_PROTOCOL_METHOD_TYPES_UITextFieldDelegate
	.quad	0
	.quad	0

	.private_extern	__OBJC_LABEL_PROTOCOL_$_UITextFieldDelegate ; @"_OBJC_LABEL_PROTOCOL_$_UITextFieldDelegate"
	.section	__DATA,__objc_protolist,coalesced,no_dead_strip
	.globl	__OBJC_LABEL_PROTOCOL_$_UITextFieldDelegate
	.weak_definition	__OBJC_LABEL_PROTOCOL_$_UITextFieldDelegate
	.p2align	3, 0x0
__OBJC_LABEL_PROTOCOL_$_UITextFieldDelegate:
	.quad	__OBJC_PROTOCOL_$_UITextFieldDelegate

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_CLASS_PROTOCOLS_$_ARILabelView"
__OBJC_CLASS_PROTOCOLS_$_ARILabelView:
	.quad	1                               ; 0x1
	.quad	__OBJC_PROTOCOL_$_UITextFieldDelegate
	.quad	0

	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_ARILabelView"
__OBJC_METACLASS_RO_$_ARILabelView:
	.long	389                             ; 0x185
	.long	40                              ; 0x28
	.long	40                              ; 0x28
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_
	.quad	__OBJC_$_CLASS_METHODS_ARILabelView@AUTH(da,49936,addr)
	.quad	__OBJC_CLASS_PROTOCOLS_$_ARILabelView
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_METACLASS_$_ARILabelView  ; @"OBJC_METACLASS_$_ARILabelView"
	.p2align	3, 0x0
_OBJC_METACLASS_$_ARILabelView:
	.quad	_OBJC_METACLASS_$_NSProxy@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_ARIDynamicView@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_ARILabelView@AUTH(da,25080,addr)

	.section	__TEXT,__cstring,cstring_literals
l_OBJC_LAYOUT_BITMAP_:                  ; @OBJC_LAYOUT_BITMAP_
	.asciz	"\005"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.249:              ; @OBJC_METH_VAR_TYPE_.249
	.asciz	"@28@0:8@16B24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.250:              ; @OBJC_METH_VAR_NAME_.250
	.asciz	"updateLabelVisibility:"

l_OBJC_METH_VAR_NAME_.251:              ; @OBJC_METH_VAR_NAME_.251
	.asciz	"updateView"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.252:              ; @OBJC_METH_VAR_TYPE_.252
	.asciz	"v16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.253:              ; @OBJC_METH_VAR_NAME_.253
	.asciz	"textField"

l_OBJC_METH_VAR_NAME_.254:              ; @OBJC_METH_VAR_NAME_.254
	.asciz	"setTextField:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.255:              ; @OBJC_METH_VAR_TYPE_.255
	.asciz	"{CGPoint=dd}16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.256:              ; @OBJC_METH_VAR_NAME_.256
	.asciz	"setPortraitOrigin:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.257:              ; @OBJC_METH_VAR_TYPE_.257
	.asciz	"v32@0:8{CGPoint=dd}16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.258:              ; @OBJC_METH_VAR_NAME_.258
	.asciz	"setLandscapeOrigin:"

l_OBJC_METH_VAR_NAME_.259:              ; @OBJC_METH_VAR_NAME_.259
	.asciz	".cxx_destruct"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_ARILabelView"
__OBJC_$_INSTANCE_METHODS_ARILabelView:
	.long	24                              ; 0x18
	.long	21                              ; 0x15
	.quad	l_OBJC_METH_VAR_NAME_
	.quad	l_OBJC_METH_VAR_TYPE_.183
	.quad	"-[ARILabelView init]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.76
	.quad	l_OBJC_METH_VAR_TYPE_.221
	.quad	"-[ARILabelView updateText:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.43
	.quad	l_OBJC_METH_VAR_TYPE_.221
	.quad	"-[ARILabelView setupTextField:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.47
	.quad	l_OBJC_METH_VAR_TYPE_.183
	.quad	"-[ARILabelView loadRawText]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.49
	.quad	l_OBJC_METH_VAR_TYPE_.249
	.quad	"-[ARILabelView processRawText:isScheduledUpdate:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.250
	.quad	l_OBJC_METH_VAR_TYPE_.221
	.quad	"-[ARILabelView updateLabelVisibility:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.251
	.quad	l_OBJC_METH_VAR_TYPE_.252
	.quad	"-[ARILabelView updateView]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.130
	.quad	l_OBJC_METH_VAR_TYPE_.252
	.quad	"-[ARILabelView updateAnchors]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.219
	.quad	l_OBJC_METH_VAR_TYPE_.179
	.quad	"-[ARILabelView textFieldShouldBeginEditing:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.8
	.quad	l_OBJC_METH_VAR_TYPE_.179
	.quad	"-[ARILabelView textFieldShouldReturn:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.152
	.quad	l_OBJC_METH_VAR_TYPE_.221
	.quad	"-[ARILabelView saveTextValue:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.4
	.quad	l_OBJC_METH_VAR_TYPE_.252
	.quad	"-[ARILabelView endTextEntry]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.158
	.quad	l_OBJC_METH_VAR_TYPE_.252
	.quad	"-[ARILabelView didMoveToSuperview]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.168
	.quad	l_OBJC_METH_VAR_TYPE_.252
	.quad	"-[ARILabelView removeFromSuperview]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.253
	.quad	l_OBJC_METH_VAR_TYPE_.183
	.quad	"-[ARILabelView textField]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.254
	.quad	l_OBJC_METH_VAR_TYPE_.221
	.quad	"-[ARILabelView setTextField:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.140
	.quad	l_OBJC_METH_VAR_TYPE_.255
	.quad	"-[ARILabelView portraitOrigin]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.256
	.quad	l_OBJC_METH_VAR_TYPE_.257
	.quad	"-[ARILabelView setPortraitOrigin:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.142
	.quad	l_OBJC_METH_VAR_TYPE_.255
	.quad	"-[ARILabelView landscapeOrigin]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.258
	.quad	l_OBJC_METH_VAR_TYPE_.257
	.quad	"-[ARILabelView setLandscapeOrigin:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.259
	.quad	l_OBJC_METH_VAR_TYPE_.252
	.quad	"-[ARILabelView .cxx_destruct]"@AUTH(ia,0,addr)

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.260:              ; @OBJC_METH_VAR_NAME_.260
	.asciz	"_rawText"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.261:              ; @OBJC_METH_VAR_TYPE_.261
	.asciz	"@\"NSString\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.262:              ; @OBJC_METH_VAR_NAME_.262
	.asciz	"_labelTopAnchor"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.263:              ; @OBJC_METH_VAR_TYPE_.263
	.asciz	"@\"NSLayoutConstraint\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.264:              ; @OBJC_METH_VAR_NAME_.264
	.asciz	"_labelLeadingAnchor"

l_OBJC_METH_VAR_NAME_.265:              ; @OBJC_METH_VAR_NAME_.265
	.asciz	"_labelTrailingAnchor"

l_OBJC_METH_VAR_NAME_.266:              ; @OBJC_METH_VAR_NAME_.266
	.asciz	"_textField"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.267:              ; @OBJC_METH_VAR_TYPE_.267
	.asciz	"@\"UITextField\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.268:              ; @OBJC_METH_VAR_NAME_.268
	.asciz	"_portraitOrigin"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.269:              ; @OBJC_METH_VAR_TYPE_.269
	.asciz	"{CGPoint=\"x\"d\"y\"d}"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.270:              ; @OBJC_METH_VAR_NAME_.270
	.asciz	"_landscapeOrigin"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_VARIABLES_ARILabelView"
__OBJC_$_INSTANCE_VARIABLES_ARILabelView:
	.long	32                              ; 0x20
	.long	7                               ; 0x7
	.quad	_OBJC_IVAR_$_ARILabelView._rawText
	.quad	l_OBJC_METH_VAR_NAME_.260
	.quad	l_OBJC_METH_VAR_TYPE_.261
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARILabelView._labelTopAnchor
	.quad	l_OBJC_METH_VAR_NAME_.262
	.quad	l_OBJC_METH_VAR_TYPE_.263
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARILabelView._labelLeadingAnchor
	.quad	l_OBJC_METH_VAR_NAME_.264
	.quad	l_OBJC_METH_VAR_TYPE_.263
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARILabelView._labelTrailingAnchor
	.quad	l_OBJC_METH_VAR_NAME_.265
	.quad	l_OBJC_METH_VAR_TYPE_.263
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARILabelView._textField
	.quad	l_OBJC_METH_VAR_NAME_.266
	.quad	l_OBJC_METH_VAR_TYPE_.267
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARILabelView._portraitOrigin
	.quad	l_OBJC_METH_VAR_NAME_.268
	.quad	l_OBJC_METH_VAR_TYPE_.269
	.long	3                               ; 0x3
	.long	16                              ; 0x10
	.quad	_OBJC_IVAR_$_ARILabelView._landscapeOrigin
	.quad	l_OBJC_METH_VAR_NAME_.270
	.quad	l_OBJC_METH_VAR_TYPE_.269
	.long	3                               ; 0x3
	.long	16                              ; 0x10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_PROP_NAME_ATTR_.271:             ; @OBJC_PROP_NAME_ATTR_.271
	.asciz	"textField"

l_OBJC_PROP_NAME_ATTR_.272:             ; @OBJC_PROP_NAME_ATTR_.272
	.asciz	"T@\"UITextField\",&,N,V_textField"

l_OBJC_PROP_NAME_ATTR_.273:             ; @OBJC_PROP_NAME_ATTR_.273
	.asciz	"portraitOrigin"

l_OBJC_PROP_NAME_ATTR_.274:             ; @OBJC_PROP_NAME_ATTR_.274
	.asciz	"T{CGPoint=dd},N,V_portraitOrigin"

l_OBJC_PROP_NAME_ATTR_.275:             ; @OBJC_PROP_NAME_ATTR_.275
	.asciz	"landscapeOrigin"

l_OBJC_PROP_NAME_ATTR_.276:             ; @OBJC_PROP_NAME_ATTR_.276
	.asciz	"T{CGPoint=dd},N,V_landscapeOrigin"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROP_LIST_ARILabelView"
__OBJC_$_PROP_LIST_ARILabelView:
	.long	16                              ; 0x10
	.long	7                               ; 0x7
	.quad	l_OBJC_PROP_NAME_ATTR_.271
	.quad	l_OBJC_PROP_NAME_ATTR_.272
	.quad	l_OBJC_PROP_NAME_ATTR_.273
	.quad	l_OBJC_PROP_NAME_ATTR_.274
	.quad	l_OBJC_PROP_NAME_ATTR_.275
	.quad	l_OBJC_PROP_NAME_ATTR_.276
	.quad	l_OBJC_PROP_NAME_ATTR_
	.quad	l_OBJC_PROP_NAME_ATTR_.210
	.quad	l_OBJC_PROP_NAME_ATTR_.211
	.quad	l_OBJC_PROP_NAME_ATTR_.212
	.quad	l_OBJC_PROP_NAME_ATTR_.213
	.quad	l_OBJC_PROP_NAME_ATTR_.214
	.quad	l_OBJC_PROP_NAME_ATTR_.215
	.quad	l_OBJC_PROP_NAME_ATTR_.216

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_ARILabelView"
__OBJC_CLASS_RO_$_ARILabelView:
	.long	388                             ; 0x184
	.long	8                               ; 0x8
	.long	80                              ; 0x50
	.space	4
	.quad	l_OBJC_LAYOUT_BITMAP_
	.quad	l_OBJC_CLASS_NAME_
	.quad	__OBJC_$_INSTANCE_METHODS_ARILabelView@AUTH(da,49936,addr)
	.quad	__OBJC_CLASS_PROTOCOLS_$_ARILabelView
	.quad	__OBJC_$_INSTANCE_VARIABLES_ARILabelView
	.quad	0
	.quad	__OBJC_$_PROP_LIST_ARILabelView

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_ARILabelView

	.no_dead_strip	__OBJC_LABEL_PROTOCOL_$_NSObject
	.no_dead_strip	__OBJC_LABEL_PROTOCOL_$_UITextFieldDelegate
	.no_dead_strip	__OBJC_PROTOCOL_$_NSObject
	.no_dead_strip	__OBJC_PROTOCOL_$_UITextFieldDelegate
	.linker_option "-framework", "UIKit"
	.linker_option "-framework", "FileProvider"
	.linker_option "-framework", "UserNotifications"
	.linker_option "-framework", "Symbols"
	.linker_option "-framework", "CoreImage"
	.linker_option "-framework", "ImageIO"
	.linker_option "-framework", "QuartzCore"
	.linker_option "-framework", "CoreVideo"
	.linker_option "-framework", "OpenGLES"
	.linker_option "-framework", "Metal"
	.linker_option "-framework", "IOSurface"
	.linker_option "-framework", "CoreMotion"
	.linker_option "-framework", "CoreLocation"
	.linker_option "-framework", "Foundation"
	.linker_option "-framework", "CFNetwork"
	.linker_option "-framework", "Security"
	.linker_option "-framework", "UIUtilities"
	.linker_option "-framework", "CoreText"
	.linker_option "-framework", "CoreGraphics"
	.linker_option "-framework", "CoreFoundation"
	.section	__DATA,__objc_imageinfo,regular,no_dead_strip
L_OBJC_IMAGE_INFO:
	.long	0
	.long	80

	.section	__TEXT,__cstring,cstring_literals
l_rl_cn_0:
	.asciz	"ARILabelView"
l_rl_sn_0:
	.asciz	"ARIDynamicView"
	.section	__DATA,__rl_classes,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_cn_0
	.quad	l_rl_sn_0
	.quad	_OBJC_CLASS_$_ARILabelView
.subsections_via_symbols
