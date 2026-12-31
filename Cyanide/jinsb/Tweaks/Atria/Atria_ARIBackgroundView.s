	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[ARIBackgroundView init]
"-[ARIBackgroundView init]":            ; @"\01-[ARIBackgroundView init]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #192
	stp	x28, x27, [sp, #96]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #112]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #128]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #144]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #160]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #176]            ; 16-byte Folded Spill
	add	x29, sp, #176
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
	str	x8, [sp, #88]
Lloh3:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGE
Lloh4:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGEOFF]
	stp	x0, x8, [sp, #40]
Lloh5:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh6:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	add	x0, sp, #40
	bl	_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, LBB0_2
; %bb.1:
Lloh7:
	adrp	x8, _kCACornerCurveContinuous@GOTPAGE
Lloh8:
	ldr	x8, [x8, _kCACornerCurveContinuous@GOTPAGEOFF]
Lloh9:
	ldr	x20, [x8]
Lloh10:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh11:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh12:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.4@PAGE
Lloh13:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.4@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh14:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh15:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
Lloh16:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh17:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_alloc
	mov	x20, x0
Lloh18:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.7@PAGE
Lloh19:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.7@PAGEOFF]
Lloh20:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.9@PAGE
Lloh21:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.9@PAGEOFF]
	mov	w2, #6                          ; =0x6
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh22:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.11@PAGE
Lloh23:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.11@PAGEOFF]
	mov	x0, x20
	mov	x2, x21
	bl	_objc_msgSend
Lloh24:
	adrp	x8, _OBJC_IVAR_$_ARIBackgroundView._effectView@PAGE
Lloh25:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIBackgroundView._effectView@PAGEOFF]
	add	x22, x19, x8
	ldr	x8, [x22]
	str	x0, [x22]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	ldr	x2, [x22]
Lloh26:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh27:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	ldr	x0, [x22]
Lloh28:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.15@PAGE
Lloh29:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.15@PAGEOFF]
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh30:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.16@PAGE
Lloh31:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_.16@PAGEOFF]
	str	x8, [sp, #8]                    ; 8-byte Folded Spill
	ldr	x0, [x22]
Lloh32:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.18@PAGE
Lloh33:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.18@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Lloh34:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.20@PAGE
Lloh35:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.20@PAGEOFF]
	mov	x0, x21
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
	str	x0, [sp, #56]
	ldr	x0, [x22]
Lloh36:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.22@PAGE
Lloh37:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.22@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp]                        ; 8-byte Folded Spill
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x21
	mov	x1, x24
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #64]
	ldr	x0, [x22]
Lloh38:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh39:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x27
	mov	x1, x24
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #72]
	ldr	x0, [x22]
Lloh40:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.26@PAGE
Lloh41:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.26@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	mov	x1, x24
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #80]
Lloh42:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.27@PAGE
Lloh43:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.27@PAGEOFF]
Lloh44:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.29@PAGE
Lloh45:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.29@PAGEOFF]
	add	x2, sp, #56
	mov	w3, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh46:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.31@PAGE
Lloh47:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.31@PAGEOFF]
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	ldr	x0, [sp]                        ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
LBB0_2:
	ldr	x8, [sp, #88]
Lloh48:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh49:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh50:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB0_4
; %bb.3:
	mov	x0, x19
	ldp	x29, x30, [sp, #176]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #160]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #144]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #128]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #112]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #96]             ; 16-byte Folded Reload
	add	sp, sp, #192
	retab
LBB0_4:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh5, Lloh6
	.loh AdrpLdr	Lloh3, Lloh4
	.loh AdrpLdrGotLdr	Lloh0, Lloh1, Lloh2
	.loh AdrpLdr	Lloh46, Lloh47
	.loh AdrpLdr	Lloh44, Lloh45
	.loh AdrpAdrp	Lloh42, Lloh44
	.loh AdrpLdr	Lloh42, Lloh43
	.loh AdrpLdr	Lloh40, Lloh41
	.loh AdrpLdr	Lloh38, Lloh39
	.loh AdrpLdr	Lloh36, Lloh37
	.loh AdrpLdr	Lloh34, Lloh35
	.loh AdrpLdr	Lloh32, Lloh33
	.loh AdrpLdr	Lloh30, Lloh31
	.loh AdrpLdr	Lloh28, Lloh29
	.loh AdrpLdr	Lloh26, Lloh27
	.loh AdrpLdr	Lloh24, Lloh25
	.loh AdrpLdr	Lloh22, Lloh23
	.loh AdrpLdr	Lloh20, Lloh21
	.loh AdrpAdrp	Lloh18, Lloh20
	.loh AdrpLdr	Lloh18, Lloh19
	.loh AdrpLdr	Lloh16, Lloh17
	.loh AdrpLdr	Lloh14, Lloh15
	.loh AdrpLdr	Lloh12, Lloh13
	.loh AdrpLdr	Lloh10, Lloh11
	.loh AdrpLdrGotLdr	Lloh7, Lloh8, Lloh9
	.loh AdrpLdrGotLdr	Lloh48, Lloh49, Lloh50
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIBackgroundView updateView]
"-[ARIBackgroundView updateView]":      ; @"\01-[ARIBackgroundView updateView]"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d9, d8, [sp, #-80]!             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #16]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #32]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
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
	mov	x19, x0
Lloh51:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.33@PAGE
Lloh52:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.33@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	_objc_release
	cbz	x20, LBB1_3
; %bb.1:
Lloh53:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.34@PAGE
Lloh54:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.34@PAGEOFF]
Lloh55:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh56:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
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
Lloh57:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.38@PAGE
Lloh58:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.38@PAGEOFF]
Lloh59:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh60:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
	mov	x0, x20
	mov	x1, x22
	mov	x3, x21
	bl	_objc_msgSend
	fcvt	d8, s0
Lloh61:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh62:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh63:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.40@PAGE
Lloh64:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.40@PAGEOFF]
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
Lloh65:
	adrp	x2, l__unnamed_cfstring_.43@PAGE
Lloh66:
	add	x2, x2, l__unnamed_cfstring_.43@PAGEOFF
	mov	x0, x20
	mov	x1, x22
	mov	x3, x21
	bl	_objc_msgSend
	fcvt	d0, s0
Lloh67:
	adrp	x8, _OBJC_IVAR_$_ARIBackgroundView._effectView@PAGE
Lloh68:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIBackgroundView._effectView@PAGEOFF]
	add	x8, x19, x8
	ldr	x0, [x8]
Lloh69:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.45@PAGE
Lloh70:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.45@PAGEOFF]
	bl	_objc_msgSend
Lloh71:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh72:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
Lloh73:
	adrp	x2, l__unnamed_cfstring_.48@PAGE
Lloh74:
	add	x2, x2, l__unnamed_cfstring_.48@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
	cbz	w0, LBB1_4
; %bb.2:
	mov	x0, x19
	bl	_objc_opt_class
	mov	x22, x0
Lloh75:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.55@PAGE
Lloh76:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.55@PAGEOFF]
Lloh77:
	adrp	x2, l__unnamed_cfstring_.53@PAGE
Lloh78:
	add	x2, x2, l__unnamed_cfstring_.53@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh79:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.60@PAGE
Lloh80:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.60@PAGEOFF]
Lloh81:
	adrp	x2, l__unnamed_cfstring_.58@PAGE
Lloh82:
	add	x2, x2, l__unnamed_cfstring_.58@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
	fcvt	d0, s0
Lloh83:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.62@PAGE
Lloh84:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.62@PAGEOFF]
	mov	x0, x22
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh85:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh86:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
	mov	x0, x19
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	b	LBB1_5
LBB1_3:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #80               ; 16-byte Folded Reload
	retab
LBB1_4:
Lloh87:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh88:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
	mov	x0, x19
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
LBB1_5:
Lloh89:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh90:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #80               ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp0
	brk	#0xc471
Ltmp0:
	b	_objc_release
	.loh AdrpLdr	Lloh51, Lloh52
	.loh AdrpAdd	Lloh73, Lloh74
	.loh AdrpLdr	Lloh71, Lloh72
	.loh AdrpLdr	Lloh69, Lloh70
	.loh AdrpLdr	Lloh67, Lloh68
	.loh AdrpAdd	Lloh65, Lloh66
	.loh AdrpLdr	Lloh63, Lloh64
	.loh AdrpLdr	Lloh61, Lloh62
	.loh AdrpAdd	Lloh59, Lloh60
	.loh AdrpLdr	Lloh57, Lloh58
	.loh AdrpLdr	Lloh55, Lloh56
	.loh AdrpAdrp	Lloh53, Lloh55
	.loh AdrpLdr	Lloh53, Lloh54
	.loh AdrpLdr	Lloh85, Lloh86
	.loh AdrpLdr	Lloh83, Lloh84
	.loh AdrpAdd	Lloh81, Lloh82
	.loh AdrpLdr	Lloh79, Lloh80
	.loh AdrpAdd	Lloh77, Lloh78
	.loh AdrpLdr	Lloh75, Lloh76
	.loh AdrpLdr	Lloh87, Lloh88
	.loh AdrpLdr	Lloh89, Lloh90
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIBackgroundView updateAnchors]
"-[ARIBackgroundView updateAnchors]":   ; @"\01-[ARIBackgroundView updateAnchors]"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d15, d14, [sp, #-128]!          ; 16-byte Folded Spill
	stp	d13, d12, [sp, #16]             ; 16-byte Folded Spill
	stp	d11, d10, [sp, #32]             ; 16-byte Folded Spill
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
	.cfi_offset b10, -88
	.cfi_offset b11, -96
	.cfi_offset b12, -104
	.cfi_offset b13, -112
	.cfi_offset b14, -120
	.cfi_offset b15, -128
	mov	x20, x0
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.34@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.34@PAGEOFF]
Lloh91:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh92:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh93:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.33@PAGE
Lloh94:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.33@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh95:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.38@PAGE
Lloh96:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.38@PAGEOFF]
Lloh97:
	adrp	x2, l__unnamed_cfstring_.69@PAGE
Lloh98:
	add	x2, x2, l__unnamed_cfstring_.69@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	mov	x3, x21
	bl	_objc_msgSend
	mov.16b	v8, v0
Lloh99:
	adrp	x2, l__unnamed_cfstring_.72@PAGE
Lloh100:
	add	x2, x2, l__unnamed_cfstring_.72@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	mov	x3, x21
	bl	_objc_msgSend
	mov.16b	v9, v0
Lloh101:
	adrp	x2, l__unnamed_cfstring_.75@PAGE
Lloh102:
	add	x2, x2, l__unnamed_cfstring_.75@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	mov	x3, x21
	bl	_objc_msgSend
	mov.16b	v10, v0
Lloh103:
	adrp	x2, l__unnamed_cfstring_.78@PAGE
Lloh104:
	add	x2, x2, l__unnamed_cfstring_.78@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	mov	x3, x21
	bl	_objc_msgSend
	mov.16b	v11, v0
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.34@PAGEOFF]
Lloh105:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.80@PAGE
Lloh106:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.80@PAGEOFF]
	mov	x2, x21
	bl	_objc_msgSend
Lloh107:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh108:
	add	x8, x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF
	sub	x9, x0, #1
Lloh109:
	adrp	x10, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh110:
	add	x10, x10, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF
	cmp	x9, #2
	csel	x8, x8, x10, lo
	ldr	x1, [x8]
	mov	x0, x20
	bl	_objc_msgSend
	mov.16b	v12, v1
	mov.16b	v13, v2
	mov.16b	v14, v3
	fcvt	d11, s11
	fcvt	d10, s10
	fcvt	d9, s9
	fcvt	d1, s8
	fmov	d8, #-10.00000000
	fadd	d0, d0, d8
	fadd	d0, d0, d1
Lloh111:
	adrp	x8, _OBJC_IVAR_$_ARIBackgroundView._viewTopAnchor@PAGE
Lloh112:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIBackgroundView._viewTopAnchor@PAGEOFF]
	add	x8, x20, x8
	ldr	x0, [x8]
Lloh113:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.86@PAGE
Lloh114:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.86@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	fmov	d15, #10.00000000
	fsub	d0, d15, d13
	fadd	d0, d0, d9
Lloh115:
	adrp	x8, _OBJC_IVAR_$_ARIBackgroundView._viewBottomAnchor@PAGE
Lloh116:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIBackgroundView._viewBottomAnchor@PAGEOFF]
	add	x8, x20, x8
	ldr	x0, [x8]
	mov	x1, x22
	bl	_objc_msgSend
	fadd	d0, d12, d8
	fadd	d0, d0, d10
Lloh117:
	adrp	x8, _OBJC_IVAR_$_ARIBackgroundView._viewLeadingAnchor@PAGE
Lloh118:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIBackgroundView._viewLeadingAnchor@PAGEOFF]
	add	x8, x20, x8
	ldr	x0, [x8]
	mov	x1, x22
	bl	_objc_msgSend
	fsub	d0, d15, d14
	fadd	d0, d0, d11
Lloh119:
	adrp	x8, _OBJC_IVAR_$_ARIBackgroundView._viewTrailingAnchor@PAGE
Lloh120:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIBackgroundView._viewTrailingAnchor@PAGEOFF]
	add	x8, x20, x8
	ldr	x0, [x8]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #48]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #32]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #16]             ; 16-byte Folded Reload
	ldp	d15, d14, [sp], #128            ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1
	brk	#0xc471
Ltmp1:
	b	_objc_release
	.loh AdrpLdr	Lloh119, Lloh120
	.loh AdrpLdr	Lloh117, Lloh118
	.loh AdrpLdr	Lloh115, Lloh116
	.loh AdrpLdr	Lloh113, Lloh114
	.loh AdrpLdr	Lloh111, Lloh112
	.loh AdrpAdd	Lloh109, Lloh110
	.loh AdrpAdd	Lloh107, Lloh108
	.loh AdrpLdr	Lloh105, Lloh106
	.loh AdrpAdd	Lloh103, Lloh104
	.loh AdrpAdd	Lloh101, Lloh102
	.loh AdrpAdd	Lloh99, Lloh100
	.loh AdrpAdd	Lloh97, Lloh98
	.loh AdrpLdr	Lloh95, Lloh96
	.loh AdrpLdr	Lloh93, Lloh94
	.loh AdrpLdr	Lloh91, Lloh92
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIBackgroundView didMoveToSuperview]
"-[ARIBackgroundView didMoveToSuperview]": ; @"\01-[ARIBackgroundView didMoveToSuperview]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #160
	stp	x28, x27, [sp, #64]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #80]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #96]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #112]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #128]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #144]            ; 16-byte Folded Spill
	add	x29, sp, #144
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
	mov	x19, x0
Lloh121:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh122:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh123:
	ldr	x8, [x8]
	str	x8, [sp, #56]
Lloh124:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGE
Lloh125:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGEOFF]
	stp	x0, x8, [sp, #8]
Lloh126:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.88@PAGE
Lloh127:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.88@PAGEOFF]
	add	x0, sp, #8
	bl	_objc_msgSendSuper2
Lloh128:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.33@PAGE
Lloh129:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.33@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_objc_release
	cbz	x21, LBB3_2
; %bb.1:
Lloh130:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.90@PAGE
Lloh131:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.90@PAGEOFF]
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
Lloh132:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.20@PAGE
Lloh133:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.20@PAGEOFF]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh134:
	adrp	x8, _OBJC_IVAR_$_ARIBackgroundView._viewTopAnchor@PAGE
Lloh135:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIBackgroundView._viewTopAnchor@PAGEOFF]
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
Lloh136:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.92@PAGE
Lloh137:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.92@PAGEOFF]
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
Lloh138:
	adrp	x8, _OBJC_IVAR_$_ARIBackgroundView._viewLeadingAnchor@PAGE
Lloh139:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIBackgroundView._viewLeadingAnchor@PAGEOFF]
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
Lloh140:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.94@PAGE
Lloh141:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.94@PAGEOFF]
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
Lloh142:
	adrp	x8, _OBJC_IVAR_$_ARIBackgroundView._viewTrailingAnchor@PAGE
Lloh143:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIBackgroundView._viewTrailingAnchor@PAGEOFF]
	add	x27, x19, x8
	ldr	x8, [x27]
	str	x0, [x27]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
Lloh144:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.96@PAGE
Lloh145:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.96@PAGEOFF]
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
Lloh146:
	adrp	x8, _OBJC_IVAR_$_ARIBackgroundView._viewBottomAnchor@PAGE
Lloh147:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIBackgroundView._viewBottomAnchor@PAGEOFF]
	add	x21, x19, x8
	ldr	x8, [x21]
	str	x0, [x21]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
Lloh148:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.16@PAGE
Lloh149:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.16@PAGEOFF]
	ldr	x8, [x25]
	ldr	x9, [x26]
	stp	x8, x9, [sp, #24]
	ldr	x8, [x21]
	ldr	x9, [x27]
	stp	x8, x9, [sp, #40]
Lloh150:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.27@PAGE
Lloh151:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.27@PAGEOFF]
Lloh152:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.29@PAGE
Lloh153:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.29@PAGEOFF]
	add	x2, sp, #24
	mov	w3, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh154:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.31@PAGE
Lloh155:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.31@PAGEOFF]
	mov	x0, x19
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
LBB3_2:
	ldr	x8, [sp, #56]
Lloh156:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh157:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh158:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB3_4
; %bb.3:
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #160
	retab
LBB3_4:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh128, Lloh129
	.loh AdrpLdr	Lloh126, Lloh127
	.loh AdrpLdr	Lloh124, Lloh125
	.loh AdrpLdrGotLdr	Lloh121, Lloh122, Lloh123
	.loh AdrpLdr	Lloh154, Lloh155
	.loh AdrpLdr	Lloh152, Lloh153
	.loh AdrpAdrp	Lloh150, Lloh152
	.loh AdrpLdr	Lloh150, Lloh151
	.loh AdrpLdr	Lloh148, Lloh149
	.loh AdrpLdr	Lloh146, Lloh147
	.loh AdrpLdr	Lloh144, Lloh145
	.loh AdrpLdr	Lloh142, Lloh143
	.loh AdrpLdr	Lloh140, Lloh141
	.loh AdrpLdr	Lloh138, Lloh139
	.loh AdrpLdr	Lloh136, Lloh137
	.loh AdrpLdr	Lloh134, Lloh135
	.loh AdrpLdr	Lloh132, Lloh133
	.loh AdrpLdr	Lloh130, Lloh131
	.loh AdrpLdrGotLdr	Lloh156, Lloh157, Lloh158
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIBackgroundView portraitLayoutGuide]
"-[ARIBackgroundView portraitLayoutGuide]": ; @"\01-[ARIBackgroundView portraitLayoutGuide]"
	.cfi_startproc
; %bb.0:
Lloh159:
	adrp	x8, _OBJC_IVAR_$_ARIBackgroundView._portraitLayoutGuide@PAGE
Lloh160:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIBackgroundView._portraitLayoutGuide@PAGEOFF]
	add	x8, x0, x8
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	ret
	.loh AdrpLdr	Lloh159, Lloh160
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIBackgroundView setPortraitLayoutGuide:]
"-[ARIBackgroundView setPortraitLayoutGuide:]": ; @"\01-[ARIBackgroundView setPortraitLayoutGuide:]"
	.cfi_startproc
; %bb.0:
Lloh161:
	adrp	x8, _OBJC_IVAR_$_ARIBackgroundView._portraitLayoutGuide@PAGE
Lloh162:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIBackgroundView._portraitLayoutGuide@PAGEOFF]
	add	x8, x0, x8
	stp	d0, d1, [x8]
	stp	d2, d3, [x8, #16]
	ret
	.loh AdrpLdr	Lloh161, Lloh162
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIBackgroundView landscapeLayoutGuide]
"-[ARIBackgroundView landscapeLayoutGuide]": ; @"\01-[ARIBackgroundView landscapeLayoutGuide]"
	.cfi_startproc
; %bb.0:
Lloh163:
	adrp	x8, _OBJC_IVAR_$_ARIBackgroundView._landscapeLayoutGuide@PAGE
Lloh164:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIBackgroundView._landscapeLayoutGuide@PAGEOFF]
	add	x8, x0, x8
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	ret
	.loh AdrpLdr	Lloh163, Lloh164
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIBackgroundView setLandscapeLayoutGuide:]
"-[ARIBackgroundView setLandscapeLayoutGuide:]": ; @"\01-[ARIBackgroundView setLandscapeLayoutGuide:]"
	.cfi_startproc
; %bb.0:
Lloh165:
	adrp	x8, _OBJC_IVAR_$_ARIBackgroundView._landscapeLayoutGuide@PAGE
Lloh166:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIBackgroundView._landscapeLayoutGuide@PAGEOFF]
	add	x8, x0, x8
	stp	d0, d1, [x8]
	stp	d2, d3, [x8, #16]
	ret
	.loh AdrpLdr	Lloh165, Lloh166
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIBackgroundView .cxx_destruct]
"-[ARIBackgroundView .cxx_destruct]":   ; @"\01-[ARIBackgroundView .cxx_destruct]"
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
Lloh167:
	adrp	x8, _OBJC_IVAR_$_ARIBackgroundView._effectView@PAGE
Lloh168:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIBackgroundView._effectView@PAGEOFF]
	add	x0, x0, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh169:
	adrp	x8, _OBJC_IVAR_$_ARIBackgroundView._viewTrailingAnchor@PAGE
Lloh170:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIBackgroundView._viewTrailingAnchor@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh171:
	adrp	x8, _OBJC_IVAR_$_ARIBackgroundView._viewLeadingAnchor@PAGE
Lloh172:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIBackgroundView._viewLeadingAnchor@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh173:
	adrp	x8, _OBJC_IVAR_$_ARIBackgroundView._viewBottomAnchor@PAGE
Lloh174:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIBackgroundView._viewBottomAnchor@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh175:
	adrp	x8, _OBJC_IVAR_$_ARIBackgroundView._viewTopAnchor@PAGE
Lloh176:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIBackgroundView._viewTopAnchor@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2
	brk	#0xc471
Ltmp2:
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh175, Lloh176
	.loh AdrpLdr	Lloh173, Lloh174
	.loh AdrpLdr	Lloh171, Lloh172
	.loh AdrpLdr	Lloh169, Lloh170
	.loh AdrpLdr	Lloh167, Lloh168
	.cfi_endproc
                                        ; -- End function
	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_ARIBackgroundView ; @"OBJC_CLASS_$_ARIBackgroundView"
	.p2align	3, 0x0
_OBJC_CLASS_$_ARIBackgroundView:
	.quad	_OBJC_METACLASS_$_ARIBackgroundView@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_ARIDynamicView@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_ARIBackgroundView@AUTH(da,25080,addr)

	.section	__DATA,__objc_superrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_SUP_REFS_$_"
l_OBJC_CLASSLIST_SUP_REFS_$_:
	.quad	_OBJC_CLASS_$_ARIBackgroundView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_:                  ; @OBJC_METH_VAR_NAME_
	.asciz	"init"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1:                ; @OBJC_METH_VAR_NAME_.1
	.asciz	"layer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.2
_OBJC_SELECTOR_REFERENCES_.2:
	.quad	l_OBJC_METH_VAR_NAME_.1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.3:                ; @OBJC_METH_VAR_NAME_.3
	.asciz	"setCornerCurve:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.4
_OBJC_SELECTOR_REFERENCES_.4:
	.quad	l_OBJC_METH_VAR_NAME_.3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.5:                ; @OBJC_METH_VAR_NAME_.5
	.asciz	"setMasksToBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.6
_OBJC_SELECTOR_REFERENCES_.6:
	.quad	l_OBJC_METH_VAR_NAME_.5

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_UIVisualEffectView

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.7"
_OBJC_CLASSLIST_REFERENCES_$_.7:
	.quad	_OBJC_CLASS_$_UIBlurEffect

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.8:                ; @OBJC_METH_VAR_NAME_.8
	.asciz	"effectWithStyle:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.9
_OBJC_SELECTOR_REFERENCES_.9:
	.quad	l_OBJC_METH_VAR_NAME_.8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.10:               ; @OBJC_METH_VAR_NAME_.10
	.asciz	"initWithEffect:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.11
_OBJC_SELECTOR_REFERENCES_.11:
	.quad	l_OBJC_METH_VAR_NAME_.10

	.private_extern	_OBJC_IVAR_$_ARIBackgroundView._effectView ; @"OBJC_IVAR_$_ARIBackgroundView._effectView"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIBackgroundView._effectView
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIBackgroundView._effectView:
	.long	40                              ; 0x28

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.12:               ; @OBJC_METH_VAR_NAME_.12
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.13
_OBJC_SELECTOR_REFERENCES_.13:
	.quad	l_OBJC_METH_VAR_NAME_.12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.14:               ; @OBJC_METH_VAR_NAME_.14
	.asciz	"setTranslatesAutoresizingMaskIntoConstraints:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.15
_OBJC_SELECTOR_REFERENCES_.15:
	.quad	l_OBJC_METH_VAR_NAME_.14

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.16"
_OBJC_CLASSLIST_REFERENCES_$_.16:
	.quad	_OBJC_CLASS_$_NSLayoutConstraint

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.17:               ; @OBJC_METH_VAR_NAME_.17
	.asciz	"widthAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.18
_OBJC_SELECTOR_REFERENCES_.18:
	.quad	l_OBJC_METH_VAR_NAME_.17

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.19:               ; @OBJC_METH_VAR_NAME_.19
	.asciz	"constraintEqualToAnchor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.20
_OBJC_SELECTOR_REFERENCES_.20:
	.quad	l_OBJC_METH_VAR_NAME_.19

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.21:               ; @OBJC_METH_VAR_NAME_.21
	.asciz	"heightAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.22
_OBJC_SELECTOR_REFERENCES_.22:
	.quad	l_OBJC_METH_VAR_NAME_.21

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.23:               ; @OBJC_METH_VAR_NAME_.23
	.asciz	"centerXAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.24
_OBJC_SELECTOR_REFERENCES_.24:
	.quad	l_OBJC_METH_VAR_NAME_.23

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.25:               ; @OBJC_METH_VAR_NAME_.25
	.asciz	"centerYAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.26
_OBJC_SELECTOR_REFERENCES_.26:
	.quad	l_OBJC_METH_VAR_NAME_.25

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.27"
_OBJC_CLASSLIST_REFERENCES_$_.27:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.28:               ; @OBJC_METH_VAR_NAME_.28
	.asciz	"arrayWithObjects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.29
_OBJC_SELECTOR_REFERENCES_.29:
	.quad	l_OBJC_METH_VAR_NAME_.28

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.30:               ; @OBJC_METH_VAR_NAME_.30
	.asciz	"activateConstraints:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.31
_OBJC_SELECTOR_REFERENCES_.31:
	.quad	l_OBJC_METH_VAR_NAME_.30

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.32:               ; @OBJC_METH_VAR_NAME_.32
	.asciz	"superview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.33
_OBJC_SELECTOR_REFERENCES_.33:
	.quad	l_OBJC_METH_VAR_NAME_.32

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.34"
_OBJC_CLASSLIST_REFERENCES_$_.34:
	.quad	_OBJC_CLASS_$_ARITweakManager

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.35:               ; @OBJC_METH_VAR_NAME_.35
	.asciz	"sharedInstance"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.36
_OBJC_SELECTOR_REFERENCES_.36:
	.quad	l_OBJC_METH_VAR_NAME_.35

	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"blur_corner_radius"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.37:               ; @OBJC_METH_VAR_NAME_.37
	.asciz	"floatValueForKey:forListView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.38
_OBJC_SELECTOR_REFERENCES_.38:
	.quad	l_OBJC_METH_VAR_NAME_.37

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.39:               ; @OBJC_METH_VAR_NAME_.39
	.asciz	"setCornerRadius:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.40
_OBJC_SELECTOR_REFERENCES_.40:
	.quad	l_OBJC_METH_VAR_NAME_.39

	.section	__TEXT,__cstring,cstring_literals
l_.str.42:                              ; @.str.42
	.asciz	"blur_alpha"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.43
l__unnamed_cfstring_.43:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.42
	.quad	10                              ; 0xa

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.44:               ; @OBJC_METH_VAR_NAME_.44
	.asciz	"setAlpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.45
_OBJC_SELECTOR_REFERENCES_.45:
	.quad	l_OBJC_METH_VAR_NAME_.44

	.section	__TEXT,__cstring,cstring_literals
l_.str.47:                              ; @.str.47
	.asciz	"blurTintEnabled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.48
l__unnamed_cfstring_.48:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.47
	.quad	15                              ; 0xf

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.49:               ; @OBJC_METH_VAR_NAME_.49
	.asciz	"boolValueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.50
_OBJC_SELECTOR_REFERENCES_.50:
	.quad	l_OBJC_METH_VAR_NAME_.49

	.section	__TEXT,__cstring,cstring_literals
l_.str.52:                              ; @.str.52
	.asciz	"blurTintColor"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.53
l__unnamed_cfstring_.53:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.52
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.54:               ; @OBJC_METH_VAR_NAME_.54
	.asciz	"rawValueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.55
_OBJC_SELECTOR_REFERENCES_.55:
	.quad	l_OBJC_METH_VAR_NAME_.54

	.section	__TEXT,__cstring,cstring_literals
l_.str.57:                              ; @.str.57
	.asciz	"blur_intensity"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.58
l__unnamed_cfstring_.58:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.57
	.quad	14                              ; 0xe

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.59:               ; @OBJC_METH_VAR_NAME_.59
	.asciz	"floatValueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.60
_OBJC_SELECTOR_REFERENCES_.60:
	.quad	l_OBJC_METH_VAR_NAME_.59

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.61:               ; @OBJC_METH_VAR_NAME_.61
	.asciz	"colorFromHexString:withAlpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.62
_OBJC_SELECTOR_REFERENCES_.62:
	.quad	l_OBJC_METH_VAR_NAME_.61

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.63:               ; @OBJC_METH_VAR_NAME_.63
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.64
_OBJC_SELECTOR_REFERENCES_.64:
	.quad	l_OBJC_METH_VAR_NAME_.63

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.65:               ; @OBJC_METH_VAR_NAME_.65
	.asciz	"updateAnchors"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.66
_OBJC_SELECTOR_REFERENCES_.66:
	.quad	l_OBJC_METH_VAR_NAME_.65

	.section	__TEXT,__cstring,cstring_literals
l_.str.68:                              ; @.str.68
	.asciz	"blur_inset_top"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.69
l__unnamed_cfstring_.69:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.68
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.71:                              ; @.str.71
	.asciz	"blur_inset_bottom"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.72
l__unnamed_cfstring_.72:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.71
	.quad	17                              ; 0x11

	.section	__TEXT,__cstring,cstring_literals
l_.str.74:                              ; @.str.74
	.asciz	"blur_inset_left"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.75
l__unnamed_cfstring_.75:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.74
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.77:                              ; @.str.77
	.asciz	"blur_inset_right"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.78
l__unnamed_cfstring_.78:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.77
	.quad	16                              ; 0x10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.79:               ; @OBJC_METH_VAR_NAME_.79
	.asciz	"orientationForView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.80
_OBJC_SELECTOR_REFERENCES_.80:
	.quad	l_OBJC_METH_VAR_NAME_.79

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.81:               ; @OBJC_METH_VAR_NAME_.81
	.asciz	"portraitLayoutGuide"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.82
_OBJC_SELECTOR_REFERENCES_.82:
	.quad	l_OBJC_METH_VAR_NAME_.81

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.83:               ; @OBJC_METH_VAR_NAME_.83
	.asciz	"landscapeLayoutGuide"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.84
_OBJC_SELECTOR_REFERENCES_.84:
	.quad	l_OBJC_METH_VAR_NAME_.83

	.private_extern	_OBJC_IVAR_$_ARIBackgroundView._viewTopAnchor ; @"OBJC_IVAR_$_ARIBackgroundView._viewTopAnchor"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIBackgroundView._viewTopAnchor
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIBackgroundView._viewTopAnchor:
	.long	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.85:               ; @OBJC_METH_VAR_NAME_.85
	.asciz	"setConstant:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.86
_OBJC_SELECTOR_REFERENCES_.86:
	.quad	l_OBJC_METH_VAR_NAME_.85

	.private_extern	_OBJC_IVAR_$_ARIBackgroundView._viewBottomAnchor ; @"OBJC_IVAR_$_ARIBackgroundView._viewBottomAnchor"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIBackgroundView._viewBottomAnchor
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIBackgroundView._viewBottomAnchor:
	.long	16                              ; 0x10

	.private_extern	_OBJC_IVAR_$_ARIBackgroundView._viewLeadingAnchor ; @"OBJC_IVAR_$_ARIBackgroundView._viewLeadingAnchor"
	.globl	_OBJC_IVAR_$_ARIBackgroundView._viewLeadingAnchor
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIBackgroundView._viewLeadingAnchor:
	.long	24                              ; 0x18

	.private_extern	_OBJC_IVAR_$_ARIBackgroundView._viewTrailingAnchor ; @"OBJC_IVAR_$_ARIBackgroundView._viewTrailingAnchor"
	.globl	_OBJC_IVAR_$_ARIBackgroundView._viewTrailingAnchor
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIBackgroundView._viewTrailingAnchor:
	.long	32                              ; 0x20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.87:               ; @OBJC_METH_VAR_NAME_.87
	.asciz	"didMoveToSuperview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.88
_OBJC_SELECTOR_REFERENCES_.88:
	.quad	l_OBJC_METH_VAR_NAME_.87

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.89:               ; @OBJC_METH_VAR_NAME_.89
	.asciz	"topAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.90
_OBJC_SELECTOR_REFERENCES_.90:
	.quad	l_OBJC_METH_VAR_NAME_.89

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.91:               ; @OBJC_METH_VAR_NAME_.91
	.asciz	"leadingAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.92
_OBJC_SELECTOR_REFERENCES_.92:
	.quad	l_OBJC_METH_VAR_NAME_.91

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.93:               ; @OBJC_METH_VAR_NAME_.93
	.asciz	"trailingAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.94
_OBJC_SELECTOR_REFERENCES_.94:
	.quad	l_OBJC_METH_VAR_NAME_.93

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.95:               ; @OBJC_METH_VAR_NAME_.95
	.asciz	"bottomAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.96
_OBJC_SELECTOR_REFERENCES_.96:
	.quad	l_OBJC_METH_VAR_NAME_.95

	.private_extern	_OBJC_IVAR_$_ARIBackgroundView._portraitLayoutGuide ; @"OBJC_IVAR_$_ARIBackgroundView._portraitLayoutGuide"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIBackgroundView._portraitLayoutGuide
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIBackgroundView._portraitLayoutGuide:
	.long	48                              ; 0x30

	.private_extern	_OBJC_IVAR_$_ARIBackgroundView._landscapeLayoutGuide ; @"OBJC_IVAR_$_ARIBackgroundView._landscapeLayoutGuide"
	.globl	_OBJC_IVAR_$_ARIBackgroundView._landscapeLayoutGuide
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIBackgroundView._landscapeLayoutGuide:
	.long	80                              ; 0x50

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_:                     ; @OBJC_CLASS_NAME_
	.asciz	"ARIBackgroundView"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_ARIBackgroundView"
__OBJC_METACLASS_RO_$_ARIBackgroundView:
	.long	389                             ; 0x185
	.long	40                              ; 0x28
	.long	40                              ; 0x28
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_METACLASS_$_ARIBackgroundView ; @"OBJC_METACLASS_$_ARIBackgroundView"
	.p2align	3, 0x0
_OBJC_METACLASS_$_ARIBackgroundView:
	.quad	_OBJC_METACLASS_$_NSProxy@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_ARIDynamicView@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_ARIBackgroundView@AUTH(da,25080,addr)

	.section	__TEXT,__cstring,cstring_literals
l_OBJC_LAYOUT_BITMAP_:                  ; @OBJC_LAYOUT_BITMAP_
	.asciz	"\005"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_:                  ; @OBJC_METH_VAR_TYPE_
	.asciz	"@16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.97:               ; @OBJC_METH_VAR_NAME_.97
	.asciz	"updateView"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.98:               ; @OBJC_METH_VAR_TYPE_.98
	.asciz	"v16@0:8"

l_OBJC_METH_VAR_TYPE_.99:               ; @OBJC_METH_VAR_TYPE_.99
	.asciz	"{UIEdgeInsets=dddd}16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.100:              ; @OBJC_METH_VAR_NAME_.100
	.asciz	"setPortraitLayoutGuide:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.101:              ; @OBJC_METH_VAR_TYPE_.101
	.asciz	"v48@0:8{UIEdgeInsets=dddd}16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.102:              ; @OBJC_METH_VAR_NAME_.102
	.asciz	"setLandscapeLayoutGuide:"

l_OBJC_METH_VAR_NAME_.103:              ; @OBJC_METH_VAR_NAME_.103
	.asciz	".cxx_destruct"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_ARIBackgroundView"
__OBJC_$_INSTANCE_METHODS_ARIBackgroundView:
	.long	24                              ; 0x18
	.long	9                               ; 0x9
	.quad	l_OBJC_METH_VAR_NAME_
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[ARIBackgroundView init]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.97
	.quad	l_OBJC_METH_VAR_TYPE_.98
	.quad	"-[ARIBackgroundView updateView]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.65
	.quad	l_OBJC_METH_VAR_TYPE_.98
	.quad	"-[ARIBackgroundView updateAnchors]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.87
	.quad	l_OBJC_METH_VAR_TYPE_.98
	.quad	"-[ARIBackgroundView didMoveToSuperview]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.81
	.quad	l_OBJC_METH_VAR_TYPE_.99
	.quad	"-[ARIBackgroundView portraitLayoutGuide]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.100
	.quad	l_OBJC_METH_VAR_TYPE_.101
	.quad	"-[ARIBackgroundView setPortraitLayoutGuide:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.83
	.quad	l_OBJC_METH_VAR_TYPE_.99
	.quad	"-[ARIBackgroundView landscapeLayoutGuide]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.102
	.quad	l_OBJC_METH_VAR_TYPE_.101
	.quad	"-[ARIBackgroundView setLandscapeLayoutGuide:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.103
	.quad	l_OBJC_METH_VAR_TYPE_.98
	.quad	"-[ARIBackgroundView .cxx_destruct]"@AUTH(ia,0,addr)

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.104:              ; @OBJC_METH_VAR_NAME_.104
	.asciz	"_viewTopAnchor"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.105:              ; @OBJC_METH_VAR_TYPE_.105
	.asciz	"@\"NSLayoutConstraint\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.106:              ; @OBJC_METH_VAR_NAME_.106
	.asciz	"_viewBottomAnchor"

l_OBJC_METH_VAR_NAME_.107:              ; @OBJC_METH_VAR_NAME_.107
	.asciz	"_viewLeadingAnchor"

l_OBJC_METH_VAR_NAME_.108:              ; @OBJC_METH_VAR_NAME_.108
	.asciz	"_viewTrailingAnchor"

l_OBJC_METH_VAR_NAME_.109:              ; @OBJC_METH_VAR_NAME_.109
	.asciz	"_effectView"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.110:              ; @OBJC_METH_VAR_TYPE_.110
	.asciz	"@\"UIVisualEffectView\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.111:              ; @OBJC_METH_VAR_NAME_.111
	.asciz	"_portraitLayoutGuide"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.112:              ; @OBJC_METH_VAR_TYPE_.112
	.asciz	"{UIEdgeInsets=\"top\"d\"left\"d\"bottom\"d\"right\"d}"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.113:              ; @OBJC_METH_VAR_NAME_.113
	.asciz	"_landscapeLayoutGuide"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_VARIABLES_ARIBackgroundView"
__OBJC_$_INSTANCE_VARIABLES_ARIBackgroundView:
	.long	32                              ; 0x20
	.long	7                               ; 0x7
	.quad	_OBJC_IVAR_$_ARIBackgroundView._viewTopAnchor
	.quad	l_OBJC_METH_VAR_NAME_.104
	.quad	l_OBJC_METH_VAR_TYPE_.105
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIBackgroundView._viewBottomAnchor
	.quad	l_OBJC_METH_VAR_NAME_.106
	.quad	l_OBJC_METH_VAR_TYPE_.105
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIBackgroundView._viewLeadingAnchor
	.quad	l_OBJC_METH_VAR_NAME_.107
	.quad	l_OBJC_METH_VAR_TYPE_.105
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIBackgroundView._viewTrailingAnchor
	.quad	l_OBJC_METH_VAR_NAME_.108
	.quad	l_OBJC_METH_VAR_TYPE_.105
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIBackgroundView._effectView
	.quad	l_OBJC_METH_VAR_NAME_.109
	.quad	l_OBJC_METH_VAR_TYPE_.110
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIBackgroundView._portraitLayoutGuide
	.quad	l_OBJC_METH_VAR_NAME_.111
	.quad	l_OBJC_METH_VAR_TYPE_.112
	.long	3                               ; 0x3
	.long	32                              ; 0x20
	.quad	_OBJC_IVAR_$_ARIBackgroundView._landscapeLayoutGuide
	.quad	l_OBJC_METH_VAR_NAME_.113
	.quad	l_OBJC_METH_VAR_TYPE_.112
	.long	3                               ; 0x3
	.long	32                              ; 0x20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_PROP_NAME_ATTR_:                 ; @OBJC_PROP_NAME_ATTR_
	.asciz	"portraitLayoutGuide"

l_OBJC_PROP_NAME_ATTR_.114:             ; @OBJC_PROP_NAME_ATTR_.114
	.asciz	"T{UIEdgeInsets=dddd},N,V_portraitLayoutGuide"

l_OBJC_PROP_NAME_ATTR_.115:             ; @OBJC_PROP_NAME_ATTR_.115
	.asciz	"landscapeLayoutGuide"

l_OBJC_PROP_NAME_ATTR_.116:             ; @OBJC_PROP_NAME_ATTR_.116
	.asciz	"T{UIEdgeInsets=dddd},N,V_landscapeLayoutGuide"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROP_LIST_ARIBackgroundView"
__OBJC_$_PROP_LIST_ARIBackgroundView:
	.long	16                              ; 0x10
	.long	2                               ; 0x2
	.quad	l_OBJC_PROP_NAME_ATTR_
	.quad	l_OBJC_PROP_NAME_ATTR_.114
	.quad	l_OBJC_PROP_NAME_ATTR_.115
	.quad	l_OBJC_PROP_NAME_ATTR_.116

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_ARIBackgroundView"
__OBJC_CLASS_RO_$_ARIBackgroundView:
	.long	388                             ; 0x184
	.long	8                               ; 0x8
	.long	112                             ; 0x70
	.space	4
	.quad	l_OBJC_LAYOUT_BITMAP_
	.quad	l_OBJC_CLASS_NAME_
	.quad	__OBJC_$_INSTANCE_METHODS_ARIBackgroundView@AUTH(da,49936,addr)
	.quad	0
	.quad	__OBJC_$_INSTANCE_VARIABLES_ARIBackgroundView
	.quad	0
	.quad	__OBJC_$_PROP_LIST_ARIBackgroundView

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_ARIBackgroundView

	.linker_option "-framework", "UIKit"
	.linker_option "-framework", "FileProvider"
	.linker_option "-framework", "UserNotifications"
	.linker_option "-framework", "Symbols"
	.linker_option "-framework", "CoreText"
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
	.linker_option "-framework", "CoreGraphics"
	.linker_option "-framework", "CoreFoundation"
	.linker_option "-framework", "UIUtilities"
	.section	__DATA,__objc_imageinfo,regular,no_dead_strip
L_OBJC_IMAGE_INFO:
	.long	0
	.long	80

	.section	__TEXT,__cstring,cstring_literals
l_rl_cn_0:
	.asciz	"ARIBackgroundView"
l_rl_sn_0:
	.asciz	"ARIDynamicView"
	.section	__DATA,__rl_classes,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_cn_0
	.quad	l_rl_sn_0
	.quad	_OBJC_CLASS_$_ARIBackgroundView
.subsections_via_symbols
