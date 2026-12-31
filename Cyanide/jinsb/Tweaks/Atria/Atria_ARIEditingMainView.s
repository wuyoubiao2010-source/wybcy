	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[ARIEditingMainView initWithTarget:]
lCPI0_0:
	.quad	0x407f400000000000              ; double 500
lCPI0_1:
	.quad	0x407db00000000000              ; double 475
lCPI0_2:
	.quad	0xc056800000000000              ; double -90
lCPI0_3:
	.quad	0x4036800000000000              ; double 22.5
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[ARIEditingMainView initWithTarget:]": ; @"\01-[ARIEditingMainView initWithTarget:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d9, d8, [sp, #-112]!            ; 16-byte Folded Spill
	stp	x28, x27, [sp, #16]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #32]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	sub	sp, sp, #688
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
	mov	x20, x0
Lloh0:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh3:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGE
Lloh4:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGEOFF]
	stp	x20, x8, [sp, #288]
Lloh5:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh6:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	add	x0, sp, #288
	bl	_objc_msgSendSuper2
	mov	x20, x0
	cbz	x0, LBB0_16
; %bb.1:
Lloh7:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh8:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh9:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh10:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	str	x1, [sp, #208]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh11:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.4@PAGE
Lloh12:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.4@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x21
	bl	_objc_release
Lloh13:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.5@PAGE
Lloh14:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.5@PAGEOFF]
	bl	_objc_opt_new
Lloh15:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._validsettingsForTarget@PAGE
Lloh16:
	ldrsw	x28, [x8, _OBJC_IVAR_$_ARIEditingMainView._validsettingsForTarget@PAGEOFF]
	add	x9, x20, x28
	ldr	x8, [x9]
	str	x0, [x9]
	mov	x0, x8
	bl	_objc_release
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #256]
	stp	q0, q0, [sp, #224]
	mov	x0, x23
	bl	_objc_retain
Lloh17:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.7@PAGE
Lloh18:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.7@PAGEOFF]
	add	x2, sp, #224
	sub	x3, x29, #240
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB0_10
; %bb.2:
	mov	x24, x0
	ldr	x8, [sp, #240]
	ldr	x22, [x8]
LBB0_3:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB0_4 Depth 2
	mov	x21, #0                         ; =0x0
Lloh19:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.9@PAGE
Lloh20:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.9@PAGEOFF]
Lloh21:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.11@PAGE
Lloh22:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.11@PAGEOFF]
LBB0_4:                                 ;   Parent Loop BB0_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #240]
	ldr	x8, [x8]
	cmp	x8, x22
	b.eq	LBB0_6
; %bb.5:                                ;   in Loop: Header=BB0_4 Depth=2
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
LBB0_6:                                 ;   in Loop: Header=BB0_4 Depth=2
	ldr	x8, [sp, #232]
	ldr	x27, [x8, x21, lsl #3]
	mov	x0, x27
	mov	x1, x25
	mov	x2, x19
	bl	_objc_msgSend
	cbz	w0, LBB0_8
; %bb.7:                                ;   in Loop: Header=BB0_4 Depth=2
	ldr	x0, [x20, x28]
	mov	x1, x26
	mov	x2, x27
	bl	_objc_msgSend
LBB0_8:                                 ;   in Loop: Header=BB0_4 Depth=2
	add	x21, x21, #1
	subs	x24, x24, #1
	b.ne	LBB0_4
; %bb.9:                                ;   in Loop: Header=BB0_3 Depth=1
	add	x2, sp, #224
	sub	x3, x29, #240
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x24, x0
	cbnz	x0, LBB0_3
LBB0_10:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
Lloh23:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh24:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh25:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh26:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Lloh27:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh28:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
	bl	_objc_msgSend
Lloh29:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._showTooltips@PAGE
Lloh30:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._showTooltips@PAGEOFF]
	add	x8, x20, x8
	str	x8, [sp, #72]                   ; 8-byte Folded Spill
	strb	w0, [x8]
	mov	x0, x22
	bl	_objc_release
Lloh31:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.15@PAGE
Lloh32:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.15@PAGEOFF]
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh33:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh34:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
	str	x1, [sp, #152]                  ; 8-byte Folded Spill
	fmov	d0, #12.00000000
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh35:
	adrp	x8, _kCACornerCurveContinuous@GOTPAGE
Lloh36:
	ldr	x8, [x8, _kCACornerCurveContinuous@GOTPAGEOFF]
Lloh37:
	ldr	x21, [x8]
	str	x21, [sp, #144]                 ; 8-byte Folded Spill
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh38:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.19@PAGE
Lloh39:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.19@PAGEOFF]
	str	x1, [sp, #120]                  ; 8-byte Folded Spill
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh40:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh41:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
	fmov	s0, #0.50000000
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh42:
	adrp	x8, _CGSizeZero@GOTPAGE
Lloh43:
	ldr	x8, [x8, _CGSizeZero@GOTPAGEOFF]
	ldp	d8, d9, [x8]
	mov	x0, x20
	mov	x1, x23
	str	x23, [sp, #112]                 ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh44:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.23@PAGE
Lloh45:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.23@PAGEOFF]
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh46:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.25@PAGE
Lloh47:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.25@PAGEOFF]
	fmov	d0, #5.00000000
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh48:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.27@PAGE
Lloh49:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.27@PAGEOFF]
	mov	x0, x20
	mov	x1, x28
	str	x28, [sp, #184]                 ; 8-byte Folded Spill
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh50:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.28@PAGE
Lloh51:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.28@PAGEOFF]
Lloh52:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.30@PAGE
Lloh53:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.30@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh54:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh55:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	bl	_objc_msgSend
	mov.16b	v8, v2
	mov	x0, x22
	bl	_objc_release
Lloh56:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.34@PAGE
Lloh57:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
	str	x1, [sp, #200]                  ; 8-byte Folded Spill
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh58:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh59:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	fcvt	d0, s0
Lloh60:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.38@PAGE
Lloh61:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.38@PAGEOFF]
	mov	x0, x22
	mov	x1, x25
	str	x25, [sp, #160]                 ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh62:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._heightAnchor@PAGE
Lloh63:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._heightAnchor@PAGEOFF]
	add	x21, x20, x8
	ldr	x8, [x21]
	str	x0, [x21]
	mov	x0, x8
	bl	_objc_release
Lloh64:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGE
Lloh65:
	ldr	x23, [x8, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGEOFF]
Lloh66:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.41@PAGE
Lloh67:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.41@PAGEOFF]
	mov	x0, x20
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	fmov	d0, #-25.00000000
	fadd	d0, d8, d0
Lloh68:
	adrp	x8, lCPI0_0@PAGE
Lloh69:
	ldr	d1, [x8, lCPI0_0@PAGEOFF]
	fcmp	d8, d1
Lloh70:
	adrp	x8, lCPI0_1@PAGE
Lloh71:
	ldr	d1, [x8, lCPI0_1@PAGEOFF]
	fcsel	d0, d0, d1, mi
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	stur	x0, [x29, #-256]
	ldr	x8, [x21]
	stur	x8, [x29, #-248]
Lloh72:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.42@PAGE
Lloh73:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.42@PAGEOFF]
Lloh74:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.44@PAGE
Lloh75:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.44@PAGEOFF]
	str	x1, [sp, #208]                  ; 8-byte Folded Spill
	sub	x2, x29, #256
	mov	w3, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh76:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.46@PAGE
Lloh77:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.46@PAGEOFF]
	str	x1, [sp, #192]                  ; 8-byte Folded Spill
	mov	x0, x23
	mov	x2, x26
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
Lloh78:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.47@PAGE
Lloh79:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.47@PAGEOFF]
	bl	_objc_alloc
	mov	x22, x0
Lloh80:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.48@PAGE
Lloh81:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.48@PAGEOFF]
Lloh82:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh83:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
	mov	w2, #6                          ; =0x6
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh84:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh85:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
	mov	x0, x22
	mov	x2, x23
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
Lloh86:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.54@PAGE
Lloh87:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.54@PAGEOFF]
	str	x1, [sp, #168]                  ; 8-byte Folded Spill
	mov	x0, x20
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x21
	mov	x1, x28
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh88:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGE
Lloh89:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGEOFF]
	str	x8, [sp, #64]                   ; 8-byte Folded Spill
	mov	x0, x21
	str	x27, [sp, #176]                 ; 8-byte Folded Spill
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
	mov	x0, x20
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #96]                   ; 8-byte Folded Spill
Lloh90:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh91:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
	mov	x0, x22
	mov	x22, x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
	str	x0, [sp, #496]
	mov	x0, x21
	ldr	x27, [sp, #200]                 ; 8-byte Folded Reload
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #80]                   ; 8-byte Folded Spill
	mov	x0, x20
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
	mov	x0, x23
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	str	x0, [sp, #504]
Lloh92:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.58@PAGE
Lloh93:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.58@PAGEOFF]
	str	x23, [sp, #128]                 ; 8-byte Folded Spill
	mov	x0, x21
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	mov	x1, x22
	str	x22, [sp, #136]                 ; 8-byte Folded Spill
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #512]
Lloh94:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.60@PAGE
Lloh95:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.60@PAGEOFF]
	mov	x0, x21
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x20
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x27
	mov	x1, x22
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #520]
Lloh96:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.42@PAGE
Lloh97:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.42@PAGEOFF]
	add	x2, sp, #496
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	mov	w3, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #192]                  ; 8-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x21
	ldr	x23, [sp, #112]                 ; 8-byte Folded Reload
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh98:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.62@PAGE
Lloh99:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.62@PAGEOFF]
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	fmov	d0, #12.00000000
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh100:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh101:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
	mov	x0, x20
	str	x21, [sp, #96]                  ; 8-byte Folded Spill
	mov	x2, x21
	bl	_objc_msgSend
Lloh102:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.65@PAGE
Lloh103:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.65@PAGEOFF]
	bl	_objc_opt_new
	mov	x21, x0
Lloh104:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.70@PAGE
Lloh105:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.70@PAGEOFF]
Lloh106:
	adrp	x2, l__unnamed_cfstring_.68@PAGE
Lloh107:
	add	x2, x2, l__unnamed_cfstring_.68@PAGEOFF
	bl	_objc_msgSend
Lloh108:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.71@PAGE
Lloh109:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.71@PAGEOFF]
Lloh110:
	adrp	x8, _UIFontWeightSemibold@GOTPAGE
Lloh111:
	ldr	x8, [x8, _UIFontWeightSemibold@GOTPAGEOFF]
Lloh112:
	ldr	d1, [x8]
Lloh113:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh114:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
	str	x1, [sp, #112]                  ; 8-byte Folded Spill
	fmov	d0, #20.00000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh115:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.75@PAGE
Lloh116:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.75@PAGEOFF]
	str	x1, [sp, #104]                  ; 8-byte Folded Spill
	mov	x0, x21
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh117:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh118:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
	str	x1, [sp, #120]                  ; 8-byte Folded Spill
	mov	x0, x21
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Lloh119:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.79@PAGE
Lloh120:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.79@PAGEOFF]
	mov	x0, x21
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Lloh121:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.81@PAGE
Lloh122:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.81@PAGEOFF]
	mov	x0, x21
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Lloh123:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.83@PAGE
Lloh124:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.83@PAGEOFF]
	fmov	d0, #0.50000000
	mov	x0, x21
	bl	_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x21
	ldr	x1, [sp, #184]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh125:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGE
Lloh126:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGEOFF]
	str	x8, [sp, #48]                   ; 8-byte Folded Spill
	mov	x0, x21
	ldr	x22, [sp, #176]                 ; 8-byte Folded Reload
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #80]                   ; 8-byte Folded Spill
Lloh127:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.85@PAGE
Lloh128:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.85@PAGEOFF]
Lloh129:
	adrp	x8, lCPI0_2@PAGE
Lloh130:
	ldr	d0, [x8, lCPI0_2@PAGEOFF]
	mov	x0, x23
	mov	x1, x27
	str	x27, [sp, #152]                 ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #64]                   ; 8-byte Folded Spill
	str	x0, [sp, #464]
	mov	x0, x21
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
	fmov	d0, #30.00000000
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	str	x0, [sp, #472]
	mov	x0, x21
	ldr	x22, [sp, #128]                 ; 8-byte Folded Reload
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x28
	ldr	x1, [sp, #136]                  ; 8-byte Folded Reload
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #480]
Lloh131:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh132:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
	str	x22, [sp, #144]                 ; 8-byte Folded Spill
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	fmov	d0, #5.00000000
	mov	x0, x25
	mov	x1, x27
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #488]
Lloh133:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.42@PAGE
Lloh134:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.42@PAGEOFF]
	add	x2, sp, #464
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	mov	w3, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #192]                  ; 8-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_release
Lloh135:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.89@PAGE
Lloh136:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.89@PAGEOFF]
	mov	x0, x20
	mov	x2, x21
	bl	_objc_msgSend
Lloh137:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.65@PAGE
Lloh138:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.65@PAGEOFF]
	bl	_objc_opt_new
	mov	x24, x0
Lloh139:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.71@PAGE
Lloh140:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.71@PAGEOFF]
Lloh141:
	adrp	x8, _UIFontWeightRegular@GOTPAGE
Lloh142:
	ldr	x8, [x8, _UIFontWeightRegular@GOTPAGEOFF]
Lloh143:
	ldr	d8, [x8]
	fmov	d0, #9.00000000
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	mov.16b	v1, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	mov	x0, x24
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Lloh144:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.91@PAGE
Lloh145:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.91@PAGEOFF]
	str	x1, [sp, #64]                   ; 8-byte Folded Spill
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
	mov	x2, x24
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	mov	x0, x24
	ldr	x1, [sp, #184]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh146:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGE
Lloh147:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGEOFF]
	str	x8, [sp, #24]                   ; 8-byte Folded Spill
	mov	x0, x24
	ldr	x22, [sp, #176]                 ; 8-byte Folded Reload
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #80]                   ; 8-byte Folded Spill
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	mov	x0, x23
	ldr	x23, [sp, #136]                 ; 8-byte Folded Reload
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	str	x0, [sp, #432]
	mov	x0, x24
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
	fmov	d0, #10.00000000
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
	str	x0, [sp, #440]
	mov	x0, x24
	ldr	x22, [sp, #128]                 ; 8-byte Folded Reload
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x25
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #448]
	mov	x0, x24
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
Lloh148:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.93@PAGE
Lloh149:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.93@PAGEOFF]
	str	x1, [sp, #56]                   ; 8-byte Folded Spill
	str	x21, [sp, #88]                  ; 8-byte Folded Spill
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x27
	mov	x1, x23
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #456]
Lloh150:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.42@PAGE
Lloh151:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.42@PAGEOFF]
	add	x2, sp, #432
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	mov	w3, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #192]                  ; 8-byte Folded Reload
	mov	x2, x25
	bl	_objc_msgSend
	mov	x0, x25
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x22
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
	ldr	x0, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_release
Lloh152:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.95@PAGE
Lloh153:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.95@PAGEOFF]
	mov	x0, x20
	str	x24, [sp, #80]                  ; 8-byte Folded Spill
	mov	x2, x24
	bl	_objc_msgSend
Lloh154:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.65@PAGE
Lloh155:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.65@PAGEOFF]
	bl	_objc_opt_new
Lloh156:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._instructions@PAGE
Lloh157:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._instructions@PAGEOFF]
	str	x8, [sp, #40]                   ; 8-byte Folded Spill
	add	x23, x20, x8
	ldr	x8, [x23]
	str	x0, [x23]
	mov	x0, x8
	bl	_objc_release
Lloh158:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.71@PAGE
Lloh159:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.71@PAGEOFF]
	fmov	d0, #12.00000000
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	mov.16b	v1, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x23]
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x23]
Lloh160:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh161:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	ldr	x0, [x23]
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x2, [x23]
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x23]
	ldr	x1, [sp, #184]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh162:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGE
Lloh163:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGEOFF]
	str	x8, [sp, #64]                   ; 8-byte Folded Spill
	ldr	x0, [x23]
	ldr	x21, [sp, #176]                 ; 8-byte Folded Reload
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #120]                  ; 8-byte Folded Spill
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #112]                  ; 8-byte Folded Spill
	fmov	d0, #-20.00000000
	mov	x0, x22
	ldr	x21, [sp, #152]                 ; 8-byte Folded Reload
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
	str	x0, [sp, #400]
	ldr	x0, [x23]
	ldr	x22, [sp, #56]                  ; 8-byte Folded Reload
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
	fmov	d0, #-5.00000000
	mov	x0, x24
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #408]
	ldr	x0, [x23]
	ldr	x21, [sp, #128]                 ; 8-byte Folded Reload
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x22
	ldr	x1, [sp, #136]                  ; 8-byte Folded Reload
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #416]
	ldr	x0, [x23]
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	fmov	d0, #15.00000000
	ldr	x1, [sp, #160]                  ; 8-byte Folded Reload
	mov	x21, x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #424]
Lloh164:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.42@PAGE
Lloh165:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.42@PAGEOFF]
	add	x2, sp, #400
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	mov	w3, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #192]                  ; 8-byte Folded Reload
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	ldrb	w8, [x8]
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.99@PAGE
	tbnz	w8, #0, LBB0_12
; %bb.11:
	ldr	x8, [sp, #40]                   ; 8-byte Folded Reload
	ldr	x0, [x20, x8]
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.99@PAGEOFF]
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
LBB0_12:
Lloh166:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.100@PAGE
Lloh167:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.100@PAGEOFF]
	bl	_objc_opt_new
Lloh168:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._xButton@PAGE
Lloh169:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._xButton@PAGEOFF]
	str	x8, [sp, #112]                  ; 8-byte Folded Spill
	add	x27, x20, x8
	ldr	x8, [x27]
	str	x0, [x27]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x27]
Lloh170:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.102@PAGE
Lloh171:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.102@PAGEOFF]
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	ldr	x2, [x27]
	mov	x0, x20
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	ldr	x0, [x27]
	ldr	x1, [sp, #184]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh172:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGE
Lloh173:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGEOFF]
	str	x8, [sp, #72]                   ; 8-byte Folded Spill
	ldr	x0, [x27]
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]                  ; 8-byte Folded Spill
Lloh174:
	adrp	x8, lCPI0_3@PAGE
Lloh175:
	ldr	d8, [x8, lCPI0_3@PAGEOFF]
	mov	x1, x21
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]                  ; 8-byte Folded Spill
	str	x0, [sp, #368]
	ldr	x0, [x27]
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #120]                  ; 8-byte Folded Spill
	mov	x1, x21
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
	str	x0, [sp, #376]
	ldr	x0, [x27]
	ldr	x22, [sp, #144]                 ; 8-byte Folded Reload
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	fmov	d0, #7.50000000
	mov	x0, x21
	ldr	x23, [sp, #152]                 ; 8-byte Folded Reload
	mov	x1, x23
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	str	x0, [sp, #384]
	ldr	x0, [x27]
Lloh176:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.104@PAGE
Lloh177:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.104@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	fmov	d0, #-7.50000000
	mov	x0, x24
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #392]
Lloh178:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.42@PAGE
Lloh179:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.42@PAGEOFF]
	add	x2, sp, #368
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	mov	w3, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #192]                  ; 8-byte Folded Reload
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
Lloh180:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.105@PAGE
Lloh181:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.105@PAGEOFF]
Lloh182:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.110@PAGE
Lloh183:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.110@PAGEOFF]
	str	x1, [sp, #120]                  ; 8-byte Folded Spill
Lloh184:
	adrp	x2, l__unnamed_cfstring_.108@PAGE
Lloh185:
	add	x2, x2, l__unnamed_cfstring_.108@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x27]
Lloh186:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.112@PAGE
Lloh187:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.112@PAGEOFF]
	str	x1, [sp, #72]                   ; 8-byte Folded Spill
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh188:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.113@PAGE
Lloh189:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.113@PAGEOFF]
Lloh190:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.115@PAGE
Lloh191:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.115@PAGEOFF]
	str	x1, [sp, #136]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x27]
Lloh192:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh193:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
	str	x1, [sp, #128]                  ; 8-byte Folded Spill
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh194:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.100@PAGE
Lloh195:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.100@PAGEOFF]
	bl	_objc_opt_new
Lloh196:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._reset@PAGE
Lloh197:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._reset@PAGEOFF]
	str	x8, [sp, #104]                  ; 8-byte Folded Spill
	add	x24, x20, x8
	ldr	x8, [x24]
	str	x0, [x24]
	mov	x0, x8
	bl	_objc_release
	ldr	x2, [x24]
	mov	x0, x20
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	ldr	x0, [x24]
	ldr	x1, [sp, #184]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh198:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGE
Lloh199:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGEOFF]
	str	x8, [sp, #24]                   ; 8-byte Folded Spill
	ldr	x0, [x24]
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
	ldr	x22, [sp, #160]                 ; 8-byte Folded Reload
	mov	x1, x22
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	str	x0, [sp, #336]
	ldr	x0, [x24]
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	mov	x1, x22
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
	str	x0, [sp, #344]
	ldr	x0, [x24]
	ldr	x21, [sp, #144]                 ; 8-byte Folded Reload
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	fmov	d0, #7.50000000
	mov	x0, x22
	mov	x21, x22
	ldr	x23, [sp, #152]                 ; 8-byte Folded Reload
	mov	x1, x23
	mov	x2, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #352]
	ldr	x0, [x24]
Lloh200:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.119@PAGE
Lloh201:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.119@PAGEOFF]
	str	x25, [sp, #64]                  ; 8-byte Folded Spill
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	fmov	d0, #7.50000000
	mov	x0, x22
	mov	x1, x23
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #360]
Lloh202:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.42@PAGE
Lloh203:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.42@PAGEOFF]
	add	x2, sp, #336
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	mov	w3, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #192]                  ; 8-byte Folded Reload
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Lloh204:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.105@PAGE
Lloh205:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.105@PAGEOFF]
Lloh206:
	adrp	x2, l__unnamed_cfstring_.122@PAGE
Lloh207:
	add	x2, x2, l__unnamed_cfstring_.122@PAGEOFF
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x24]
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh208:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.113@PAGE
Lloh209:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.113@PAGEOFF]
	ldr	x1, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x24]
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh210:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.100@PAGE
Lloh211:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.100@PAGEOFF]
	bl	_objc_opt_new
Lloh212:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._perPage@PAGE
Lloh213:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._perPage@PAGEOFF]
	str	x8, [sp, #120]                  ; 8-byte Folded Spill
	add	x28, x20, x8
	ldr	x8, [x28]
	str	x0, [x28]
	mov	x0, x8
	bl	_objc_release
	ldr	x2, [x28]
	mov	x0, x20
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	ldr	x0, [x28]
	ldr	x1, [sp, #184]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh214:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGE
Lloh215:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGEOFF]
	str	x8, [sp, #72]                   ; 8-byte Folded Spill
	ldr	x0, [x28]
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]                  ; 8-byte Folded Spill
	ldr	x22, [sp, #160]                 ; 8-byte Folded Reload
	mov	x1, x22
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #176]                  ; 8-byte Folded Spill
	str	x0, [sp, #304]
	ldr	x0, [x28]
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
	mov	x1, x22
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]                  ; 8-byte Folded Spill
	str	x0, [sp, #312]
	ldr	x0, [x28]
	ldr	x21, [sp, #144]                 ; 8-byte Folded Reload
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #160]                  ; 8-byte Folded Spill
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	fmov	d0, #7.50000000
	mov	x0, x22
	ldr	x21, [sp, #152]                 ; 8-byte Folded Reload
	mov	x1, x21
	mov	x2, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #320]
	ldr	x0, [x28]
	ldr	x22, [sp, #64]                  ; 8-byte Folded Reload
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	fmov	d0, #7.50000000
	mov	x0, x26
	mov	x1, x21
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #328]
Lloh216:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.42@PAGE
Lloh217:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.42@PAGEOFF]
	add	x2, sp, #304
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	mov	w3, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #192]                  ; 8-byte Folded Reload
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	ldr	x0, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_release
Lloh218:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.113@PAGE
Lloh219:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.113@PAGEOFF]
	ldr	x1, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x28]
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x28]
Lloh220:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.124@PAGE
Lloh221:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.124@PAGEOFF]
	movi.2d	v0, #0000000000000000
	bl	_objc_msgSend
Lloh222:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.129@PAGE
Lloh223:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.129@PAGEOFF]
Lloh224:
	adrp	x2, l__unnamed_cfstring_.127@PAGE
Lloh225:
	add	x2, x2, l__unnamed_cfstring_.127@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB0_14
; %bb.13:
Lloh226:
	adrp	x2, l__unnamed_cfstring_.132@PAGE
Lloh227:
	add	x2, x2, l__unnamed_cfstring_.132@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	cbz	w0, LBB0_15
LBB0_14:
	ldr	x8, [sp, #120]                  ; 8-byte Folded Reload
	ldr	x0, [x20, x8]
Lloh228:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.99@PAGE
Lloh229:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.99@PAGEOFF]
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
LBB0_15:
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.133@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.133@PAGEOFF]
	bl	_objc_alloc
Lloh230:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.135@PAGE
Lloh231:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.135@PAGEOFF]
Lloh232:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.137@PAGE
Lloh233:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.137@PAGEOFF]
	mov	x1, x26
	mov	x2, x20
	bl	_objc_msgSend
	mov	x2, x0
	str	x0, [sp, #208]                  ; 8-byte Folded Spill
	ldr	x21, [sp, #112]                 ; 8-byte Folded Reload
	ldr	x0, [x20, x21]
Lloh234:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.139@PAGE
Lloh235:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.139@PAGEOFF]
	mov	x1, x27
	bl	_objc_msgSend
	ldr	x0, [x20, x21]
Lloh236:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.141@PAGE
Lloh237:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.141@PAGEOFF]
	mov	x1, x28
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.133@PAGEOFF]
	bl	_objc_alloc
Lloh238:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.143@PAGE
Lloh239:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.143@PAGEOFF]
	mov	x1, x26
	mov	x2, x20
	bl	_objc_msgSend
	mov	x2, x0
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
	ldr	x21, [sp, #104]                 ; 8-byte Folded Reload
	ldr	x0, [x20, x21]
	mov	x1, x27
	bl	_objc_msgSend
	ldr	x0, [x20, x21]
	mov	x1, x28
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.133@PAGEOFF]
	bl	_objc_alloc
Lloh240:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.145@PAGE
Lloh241:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.145@PAGEOFF]
	mov	x1, x26
	mov	x2, x20
	bl	_objc_msgSend
	mov	x25, x0
	ldr	x24, [sp, #88]                  ; 8-byte Folded Reload
	mov	x0, x24
	mov	x1, x27
	mov	x2, x25
	bl	_objc_msgSend
	mov	x0, x24
	mov	x1, x28
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.133@PAGEOFF]
	bl	_objc_alloc
Lloh242:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.147@PAGE
Lloh243:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.147@PAGEOFF]
	mov	x1, x26
	mov	x2, x20
	bl	_objc_msgSend
	mov	x23, x0
	ldr	x21, [sp, #120]                 ; 8-byte Folded Reload
	ldr	x0, [x20, x21]
	mov	x1, x27
	mov	x2, x23
	bl	_objc_msgSend
	ldr	x0, [x20, x21]
	mov	x1, x28
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Lloh244:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.148@PAGE
Lloh245:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.148@PAGEOFF]
	bl	_objc_alloc
Lloh246:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.150@PAGE
Lloh247:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.150@PAGEOFF]
	mov	x1, x26
	mov	x2, x20
	bl	_objc_msgSend
	mov	x26, x0
	mov	x0, x20
	mov	x1, x27
	mov	x2, x26
	bl	_objc_msgSend
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.151@PAGE
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.151@PAGEOFF]
Lloh248:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.153@PAGE
Lloh249:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.153@PAGEOFF]
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
Lloh250:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.155@PAGE
Lloh251:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.155@PAGEOFF]
Lloh252:
	adrp	x8, _UIKeyboardWillShowNotification@GOTPAGE
Lloh253:
	ldr	x8, [x8, _UIKeyboardWillShowNotification@GOTPAGEOFF]
Lloh254:
	ldr	x4, [x8]
Lloh255:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.157@PAGE
Lloh256:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.157@PAGEOFF]
	mov	x1, x22
	mov	x2, x20
	mov	x5, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x28
	bl	_objc_release
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.151@PAGEOFF]
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
Lloh257:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.159@PAGE
Lloh258:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.159@PAGEOFF]
Lloh259:
	adrp	x8, _UIKeyboardDidHideNotification@GOTPAGE
Lloh260:
	ldr	x8, [x8, _UIKeyboardDidHideNotification@GOTPAGEOFF]
Lloh261:
	ldr	x4, [x8]
	mov	x1, x22
	mov	x2, x20
	mov	x5, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x27
	bl	_objc_release
Lloh262:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.161@PAGE
Lloh263:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.161@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
LBB0_16:
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-112]
Lloh264:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh265:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh266:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB0_18
; %bb.17:
	mov	x0, x20
	add	sp, sp, #688
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #112              ; 16-byte Folded Reload
	retab
LBB0_18:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh5, Lloh6
	.loh AdrpLdr	Lloh3, Lloh4
	.loh AdrpLdrGotLdr	Lloh0, Lloh1, Lloh2
	.loh AdrpLdr	Lloh17, Lloh18
	.loh AdrpLdr	Lloh15, Lloh16
	.loh AdrpLdr	Lloh13, Lloh14
	.loh AdrpLdr	Lloh11, Lloh12
	.loh AdrpLdr	Lloh9, Lloh10
	.loh AdrpAdrp	Lloh7, Lloh9
	.loh AdrpLdr	Lloh7, Lloh8
	.loh AdrpLdr	Lloh21, Lloh22
	.loh AdrpAdrp	Lloh19, Lloh21
	.loh AdrpLdr	Lloh19, Lloh20
	.loh AdrpLdr	Lloh164, Lloh165
	.loh AdrpLdr	Lloh162, Lloh163
	.loh AdrpLdr	Lloh160, Lloh161
	.loh AdrpLdr	Lloh158, Lloh159
	.loh AdrpLdr	Lloh156, Lloh157
	.loh AdrpLdr	Lloh154, Lloh155
	.loh AdrpLdr	Lloh152, Lloh153
	.loh AdrpLdr	Lloh150, Lloh151
	.loh AdrpLdr	Lloh148, Lloh149
	.loh AdrpLdr	Lloh146, Lloh147
	.loh AdrpLdr	Lloh144, Lloh145
	.loh AdrpLdrGotLdr	Lloh141, Lloh142, Lloh143
	.loh AdrpAdrp	Lloh139, Lloh141
	.loh AdrpLdr	Lloh139, Lloh140
	.loh AdrpLdr	Lloh137, Lloh138
	.loh AdrpLdr	Lloh135, Lloh136
	.loh AdrpLdr	Lloh133, Lloh134
	.loh AdrpLdr	Lloh131, Lloh132
	.loh AdrpLdr	Lloh129, Lloh130
	.loh AdrpAdrp	Lloh127, Lloh129
	.loh AdrpLdr	Lloh127, Lloh128
	.loh AdrpLdr	Lloh125, Lloh126
	.loh AdrpLdr	Lloh123, Lloh124
	.loh AdrpLdr	Lloh121, Lloh122
	.loh AdrpLdr	Lloh119, Lloh120
	.loh AdrpLdr	Lloh117, Lloh118
	.loh AdrpLdr	Lloh115, Lloh116
	.loh AdrpLdr	Lloh113, Lloh114
	.loh AdrpLdrGotLdr	Lloh110, Lloh111, Lloh112
	.loh AdrpAdrp	Lloh108, Lloh110
	.loh AdrpLdr	Lloh108, Lloh109
	.loh AdrpAdd	Lloh106, Lloh107
	.loh AdrpLdr	Lloh104, Lloh105
	.loh AdrpLdr	Lloh102, Lloh103
	.loh AdrpLdr	Lloh100, Lloh101
	.loh AdrpLdr	Lloh98, Lloh99
	.loh AdrpLdr	Lloh96, Lloh97
	.loh AdrpLdr	Lloh94, Lloh95
	.loh AdrpLdr	Lloh92, Lloh93
	.loh AdrpLdr	Lloh90, Lloh91
	.loh AdrpLdr	Lloh88, Lloh89
	.loh AdrpLdr	Lloh86, Lloh87
	.loh AdrpLdr	Lloh84, Lloh85
	.loh AdrpLdr	Lloh82, Lloh83
	.loh AdrpAdrp	Lloh80, Lloh82
	.loh AdrpLdr	Lloh80, Lloh81
	.loh AdrpLdr	Lloh78, Lloh79
	.loh AdrpLdr	Lloh76, Lloh77
	.loh AdrpLdr	Lloh74, Lloh75
	.loh AdrpAdrp	Lloh72, Lloh74
	.loh AdrpLdr	Lloh72, Lloh73
	.loh AdrpLdr	Lloh70, Lloh71
	.loh AdrpAdrp	Lloh68, Lloh70
	.loh AdrpLdr	Lloh68, Lloh69
	.loh AdrpLdr	Lloh66, Lloh67
	.loh AdrpAdrp	Lloh64, Lloh66
	.loh AdrpLdr	Lloh64, Lloh65
	.loh AdrpLdr	Lloh62, Lloh63
	.loh AdrpLdr	Lloh60, Lloh61
	.loh AdrpLdr	Lloh58, Lloh59
	.loh AdrpLdr	Lloh56, Lloh57
	.loh AdrpLdr	Lloh54, Lloh55
	.loh AdrpLdr	Lloh52, Lloh53
	.loh AdrpAdrp	Lloh50, Lloh52
	.loh AdrpLdr	Lloh50, Lloh51
	.loh AdrpLdr	Lloh48, Lloh49
	.loh AdrpLdr	Lloh46, Lloh47
	.loh AdrpLdr	Lloh44, Lloh45
	.loh AdrpLdrGot	Lloh42, Lloh43
	.loh AdrpLdr	Lloh40, Lloh41
	.loh AdrpLdr	Lloh38, Lloh39
	.loh AdrpLdrGotLdr	Lloh35, Lloh36, Lloh37
	.loh AdrpLdr	Lloh33, Lloh34
	.loh AdrpLdr	Lloh31, Lloh32
	.loh AdrpLdr	Lloh29, Lloh30
	.loh AdrpAdd	Lloh27, Lloh28
	.loh AdrpLdr	Lloh25, Lloh26
	.loh AdrpLdr	Lloh23, Lloh24
	.loh AdrpAdd	Lloh224, Lloh225
	.loh AdrpLdr	Lloh222, Lloh223
	.loh AdrpLdr	Lloh220, Lloh221
	.loh AdrpLdr	Lloh218, Lloh219
	.loh AdrpLdr	Lloh216, Lloh217
	.loh AdrpLdr	Lloh214, Lloh215
	.loh AdrpLdr	Lloh212, Lloh213
	.loh AdrpLdr	Lloh210, Lloh211
	.loh AdrpLdr	Lloh208, Lloh209
	.loh AdrpAdd	Lloh206, Lloh207
	.loh AdrpLdr	Lloh204, Lloh205
	.loh AdrpLdr	Lloh202, Lloh203
	.loh AdrpLdr	Lloh200, Lloh201
	.loh AdrpLdr	Lloh198, Lloh199
	.loh AdrpLdr	Lloh196, Lloh197
	.loh AdrpLdr	Lloh194, Lloh195
	.loh AdrpLdr	Lloh192, Lloh193
	.loh AdrpLdr	Lloh190, Lloh191
	.loh AdrpAdrp	Lloh188, Lloh190
	.loh AdrpLdr	Lloh188, Lloh189
	.loh AdrpLdr	Lloh186, Lloh187
	.loh AdrpAdd	Lloh184, Lloh185
	.loh AdrpLdr	Lloh182, Lloh183
	.loh AdrpAdrp	Lloh180, Lloh182
	.loh AdrpLdr	Lloh180, Lloh181
	.loh AdrpLdr	Lloh178, Lloh179
	.loh AdrpLdr	Lloh176, Lloh177
	.loh AdrpLdr	Lloh174, Lloh175
	.loh AdrpLdr	Lloh172, Lloh173
	.loh AdrpLdr	Lloh170, Lloh171
	.loh AdrpLdr	Lloh168, Lloh169
	.loh AdrpLdr	Lloh166, Lloh167
	.loh AdrpAdd	Lloh226, Lloh227
	.loh AdrpLdr	Lloh228, Lloh229
	.loh AdrpLdr	Lloh262, Lloh263
	.loh AdrpLdrGotLdr	Lloh259, Lloh260, Lloh261
	.loh AdrpAdrp	Lloh257, Lloh259
	.loh AdrpLdr	Lloh257, Lloh258
	.loh AdrpLdr	Lloh255, Lloh256
	.loh AdrpLdrGotLdr	Lloh252, Lloh253, Lloh254
	.loh AdrpAdrp	Lloh250, Lloh252
	.loh AdrpLdr	Lloh250, Lloh251
	.loh AdrpLdr	Lloh248, Lloh249
	.loh AdrpLdr	Lloh246, Lloh247
	.loh AdrpLdr	Lloh244, Lloh245
	.loh AdrpLdr	Lloh242, Lloh243
	.loh AdrpLdr	Lloh240, Lloh241
	.loh AdrpLdr	Lloh238, Lloh239
	.loh AdrpLdr	Lloh236, Lloh237
	.loh AdrpLdr	Lloh234, Lloh235
	.loh AdrpLdr	Lloh232, Lloh233
	.loh AdrpAdrp	Lloh230, Lloh232
	.loh AdrpLdr	Lloh230, Lloh231
	.loh AdrpLdrGotLdr	Lloh264, Lloh265, Lloh266
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[ARIEditingMainView setupForSettingKey:]
lCPI1_0:
	.quad	0x4050400000000000              ; double 65
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[ARIEditingMainView setupForSettingKey:]": ; @"\01-[ARIEditingMainView setupForSettingKey:]"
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
	mov	x20, x0
Lloh267:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh268:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh269:
	ldr	x8, [x8]
	str	x8, [sp, #88]
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh270:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.129@PAGE
Lloh271:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.129@PAGEOFF]
Lloh272:
	adrp	x2, l__unnamed_cfstring_.164@PAGE
Lloh273:
	add	x2, x2, l__unnamed_cfstring_.164@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	tbnz	w0, #0, LBB1_2
; %bb.1:
Lloh274:
	adrp	x2, l__unnamed_cfstring_.167@PAGE
Lloh275:
	add	x2, x2, l__unnamed_cfstring_.167@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	tbz	w0, #0, LBB1_3
LBB1_2:
Lloh276:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.168@PAGE
Lloh277:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.168@PAGEOFF]
Lloh278:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh279:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh280:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.170@PAGE
Lloh281:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.170@PAGEOFF]
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	b	LBB1_4
LBB1_3:
Lloh282:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh283:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
LBB1_4:
Lloh284:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh285:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
Lloh286:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.172@PAGE
Lloh287:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.172@PAGEOFF]
	mov	x0, x20
	mov	x2, x19
	bl	_objc_msgSend
Lloh288:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.174@PAGE
Lloh289:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.174@PAGEOFF]
	mov	x0, x27
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh290:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.176@PAGE
Lloh291:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.176@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh292:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.91@PAGE
Lloh293:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.91@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh294:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.70@PAGE
Lloh295:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.70@PAGEOFF]
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
Lloh296:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.178@PAGE
Lloh297:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.178@PAGEOFF]
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	_objc_release
	cbz	x23, LBB1_6
; %bb.5:
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh298:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.187@PAGE
Lloh299:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.187@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x20
	b	LBB1_7
LBB1_6:
Lloh300:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.179@PAGE
Lloh301:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.179@PAGEOFF]
	bl	_objc_alloc
Lloh302:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.181@PAGE
Lloh303:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.181@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x22, x0
Lloh304:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.54@PAGE
Lloh305:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.54@PAGEOFF]
	mov	x0, x20
	mov	x2, x22
	bl	_objc_msgSend
Lloh306:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.27@PAGE
Lloh307:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.27@PAGEOFF]
	mov	x0, x22
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh308:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGE
Lloh309:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGEOFF]
	str	x8, [sp, #24]                   ; 8-byte Folded Spill
Lloh310:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.41@PAGE
Lloh311:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.41@PAGEOFF]
	mov	x0, x22
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
Lloh312:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh313:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
	mov	x0, x25
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
	str	x0, [sp, #56]
Lloh314:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.34@PAGE
Lloh315:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
Lloh316:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.38@PAGE
Lloh317:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.38@PAGEOFF]
Lloh318:
	adrp	x8, lCPI1_0@PAGE
Lloh319:
	ldr	d0, [x8, lCPI1_0@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	str	x0, [sp, #64]
Lloh320:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.58@PAGE
Lloh321:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.58@PAGEOFF]
	mov	x0, x22
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp]                        ; 8-byte Folded Spill
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	mov	x1, x24
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #72]
Lloh322:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.93@PAGE
Lloh323:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.93@PAGEOFF]
	mov	x0, x22
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x20
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh324:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._showTooltips@PAGE
Lloh325:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._showTooltips@PAGEOFF]
	add	x8, x20, x8
	ldrb	w8, [x8]
	cmp	w8, #0
	movi.2d	v0, #0000000000000000
	fmov	d1, #-15.00000000
	fcsel	d0, d1, d0, ne
Lloh326:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.85@PAGE
Lloh327:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.85@PAGEOFF]
	mov	x0, x25
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #80]
Lloh328:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.42@PAGE
Lloh329:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.42@PAGEOFF]
Lloh330:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.44@PAGE
Lloh331:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.44@PAGEOFF]
	add	x2, sp, #56
	mov	w3, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh332:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.46@PAGE
Lloh333:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.46@PAGEOFF]
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [sp]                        ; 8-byte Folded Reload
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
Lloh334:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.183@PAGE
Lloh335:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.183@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
Lloh336:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.185@PAGE
Lloh337:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.185@PAGEOFF]
	mov	x0, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
LBB1_7:
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldr	x8, [sp, #88]
Lloh338:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh339:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh340:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB1_9
; %bb.8:
	ldp	x29, x30, [sp, #176]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #160]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #144]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #128]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #112]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #96]             ; 16-byte Folded Reload
	add	sp, sp, #192
	retab
LBB1_9:
	bl	___stack_chk_fail
	.loh AdrpAdd	Lloh272, Lloh273
	.loh AdrpLdr	Lloh270, Lloh271
	.loh AdrpLdrGotLdr	Lloh267, Lloh268, Lloh269
	.loh AdrpAdd	Lloh274, Lloh275
	.loh AdrpLdr	Lloh280, Lloh281
	.loh AdrpLdr	Lloh278, Lloh279
	.loh AdrpAdrp	Lloh276, Lloh278
	.loh AdrpLdr	Lloh276, Lloh277
	.loh AdrpLdr	Lloh282, Lloh283
	.loh AdrpLdr	Lloh296, Lloh297
	.loh AdrpLdr	Lloh294, Lloh295
	.loh AdrpLdr	Lloh292, Lloh293
	.loh AdrpLdr	Lloh290, Lloh291
	.loh AdrpLdr	Lloh288, Lloh289
	.loh AdrpLdr	Lloh286, Lloh287
	.loh AdrpLdr	Lloh284, Lloh285
	.loh AdrpLdr	Lloh298, Lloh299
	.loh AdrpLdr	Lloh336, Lloh337
	.loh AdrpLdr	Lloh334, Lloh335
	.loh AdrpLdr	Lloh332, Lloh333
	.loh AdrpLdr	Lloh330, Lloh331
	.loh AdrpAdrp	Lloh328, Lloh330
	.loh AdrpLdr	Lloh328, Lloh329
	.loh AdrpLdr	Lloh326, Lloh327
	.loh AdrpLdr	Lloh324, Lloh325
	.loh AdrpLdr	Lloh322, Lloh323
	.loh AdrpLdr	Lloh320, Lloh321
	.loh AdrpLdr	Lloh318, Lloh319
	.loh AdrpAdrp	Lloh316, Lloh318
	.loh AdrpLdr	Lloh316, Lloh317
	.loh AdrpLdr	Lloh314, Lloh315
	.loh AdrpLdr	Lloh312, Lloh313
	.loh AdrpLdr	Lloh310, Lloh311
	.loh AdrpLdr	Lloh308, Lloh309
	.loh AdrpLdr	Lloh306, Lloh307
	.loh AdrpLdr	Lloh304, Lloh305
	.loh AdrpLdr	Lloh302, Lloh303
	.loh AdrpLdr	Lloh300, Lloh301
	.loh AdrpLdrGotLdr	Lloh338, Lloh339, Lloh340
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingMainView didMoveToSuperview]
"-[ARIEditingMainView didMoveToSuperview]": ; @"\01-[ARIEditingMainView didMoveToSuperview]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #96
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
	mov	x19, x0
Lloh341:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGE
Lloh342:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGEOFF]
	stp	x0, x8, [sp]
Lloh343:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.189@PAGE
Lloh344:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.189@PAGEOFF]
	mov	x0, sp
	bl	_objc_msgSendSuper2
Lloh345:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.191@PAGE
Lloh346:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.191@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	_objc_release
	cbz	x20, LBB2_5
; %bb.1:
Lloh347:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.193@PAGE
Lloh348:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.193@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
Lloh349:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh350:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh351:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh352:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh353:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.198@PAGE
Lloh354:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.198@PAGEOFF]
Lloh355:
	adrp	x2, l__unnamed_cfstring_.196@PAGE
Lloh356:
	add	x2, x2, l__unnamed_cfstring_.196@PAGEOFF
	bl	_objc_msgSend
	mov	x23, x0
	mov	x0, x20
	bl	_objc_release
Lloh357:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh358:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
	mov	x0, x19
	mov	x1, x22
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
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cmp	w23, #1
	b.ne	LBB2_3
; %bb.2:
	mov	x8, #4632233691727265792        ; =0x4049000000000000
	fmov	d0, x8
	b	LBB2_4
LBB2_3:
Lloh359:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._editorSpace@PAGE
Lloh360:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._editorSpace@PAGEOFF]
	add	x8, x19, x8
	ldr	d8, [x8]
Lloh361:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._heightAnchor@PAGE
Lloh362:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._heightAnchor@PAGEOFF]
	add	x8, x19, x8
	ldr	x0, [x8]
Lloh363:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.200@PAGE
Lloh364:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.200@PAGEOFF]
	bl	_objc_msgSend
	fsub	d0, d8, d0
LBB2_4:
Lloh365:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.85@PAGE
Lloh366:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.85@PAGEOFF]
	mov	x0, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh367:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._topAnchor@PAGE
Lloh368:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._topAnchor@PAGEOFF]
	add	x19, x19, x8
	ldr	x8, [x19]
	str	x0, [x19]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x19]
Lloh369:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.202@PAGE
Lloh370:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.202@PAGEOFF]
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
LBB2_5:
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #96
	retab
	.loh AdrpLdr	Lloh345, Lloh346
	.loh AdrpLdr	Lloh343, Lloh344
	.loh AdrpLdr	Lloh341, Lloh342
	.loh AdrpLdr	Lloh357, Lloh358
	.loh AdrpAdd	Lloh355, Lloh356
	.loh AdrpLdr	Lloh353, Lloh354
	.loh AdrpLdr	Lloh351, Lloh352
	.loh AdrpAdrp	Lloh349, Lloh351
	.loh AdrpLdr	Lloh349, Lloh350
	.loh AdrpLdr	Lloh347, Lloh348
	.loh AdrpLdr	Lloh363, Lloh364
	.loh AdrpLdr	Lloh361, Lloh362
	.loh AdrpLdr	Lloh359, Lloh360
	.loh AdrpLdr	Lloh369, Lloh370
	.loh AdrpLdr	Lloh367, Lloh368
	.loh AdrpLdr	Lloh365, Lloh366
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingMainView keyboardWillShow:]
"-[ARIEditingMainView keyboardWillShow:]": ; @"\01-[ARIEditingMainView keyboardWillShow:]"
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
Lloh371:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.204@PAGE
Lloh372:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.204@PAGEOFF]
	mov	x0, x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh373:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.209@PAGE
Lloh374:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.209@PAGEOFF]
Lloh375:
	adrp	x2, l__unnamed_cfstring_.207@PAGE
Lloh376:
	add	x2, x2, l__unnamed_cfstring_.207@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh377:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.211@PAGE
Lloh378:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.211@PAGEOFF]
	bl	_objc_msgSend
	fmov	d0, #-25.00000000
	fadd	d0, d1, d0
Lloh379:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.213@PAGE
Lloh380:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.213@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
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
	.loh AdrpLdr	Lloh379, Lloh380
	.loh AdrpLdr	Lloh377, Lloh378
	.loh AdrpAdd	Lloh375, Lloh376
	.loh AdrpLdr	Lloh373, Lloh374
	.loh AdrpLdr	Lloh371, Lloh372
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingMainView keyboardDidHide:]
"-[ARIEditingMainView keyboardDidHide:]": ; @"\01-[ARIEditingMainView keyboardDidHide:]"
	.cfi_startproc
; %bb.0:
Lloh381:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.193@PAGE
Lloh382:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.193@PAGEOFF]
	b	_objc_msgSend
	.loh AdrpLdr	Lloh381, Lloh382
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[ARIEditingMainView _resetEditorSpace]
lCPI5_0:
	.quad	0x3feb333340000000              ; double 0.85000002384185791
lCPI5_1:
	.quad	0xc061800000000000              ; double -140
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[ARIEditingMainView _resetEditorSpace]": ; @"\01-[ARIEditingMainView _resetEditorSpace]"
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
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.28@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.28@PAGEOFF]
Lloh383:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.30@PAGE
Lloh384:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.30@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh385:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh386:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
Lloh387:
	adrp	x8, lCPI5_0@PAGE
Lloh388:
	ldr	d0, [x8, lCPI5_0@PAGEOFF]
	fmul	d8, d3, d0
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.28@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x22
	bl	_objc_msgSend
Lloh389:
	adrp	x8, lCPI5_1@PAGE
Lloh390:
	ldr	d0, [x8, lCPI5_1@PAGEOFF]
	fadd	d0, d3, d0
	fmaxnm	d0, d8, d0
Lloh391:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.213@PAGE
Lloh392:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.213@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #80               ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1
	brk	#0xc471
Ltmp1:
	b	_objc_release
	.loh AdrpLdr	Lloh391, Lloh392
	.loh AdrpAdrp	Lloh389, Lloh391
	.loh AdrpLdr	Lloh389, Lloh390
	.loh AdrpLdr	Lloh387, Lloh388
	.loh AdrpLdr	Lloh385, Lloh386
	.loh AdrpLdr	Lloh383, Lloh384
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingMainView updateForPan:]
"-[ARIEditingMainView updateForPan:]":  ; @"\01-[ARIEditingMainView updateForPan:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d9, d8, [sp, #-64]!             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset b8, -56
	.cfi_offset b9, -64
	mov	x20, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh393:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.191@PAGE
Lloh394:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.191@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	_objc_release
	cbz	x22, LBB6_7
; %bb.1:
Lloh395:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.215@PAGE
Lloh396:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.215@PAGEOFF]
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	cmp	x0, #1
	b.ne	LBB6_3
; %bb.2:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh397:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.217@PAGE
Lloh398:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.217@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
	mov.16b	v8, v1
Lloh399:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.219@PAGE
Lloh400:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.219@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	fsub	d0, d8, d1
Lloh401:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._panTouchdownOffset@PAGE
Lloh402:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._panTouchdownOffset@PAGEOFF]
	add	x8, x20, x8
	str	d0, [x8]
	b	LBB6_6
LBB6_3:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	cmp	x0, #2
	b.eq	LBB6_5
; %bb.4:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	cmp	x0, #3
	b.eq	LBB6_7
LBB6_5:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh403:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.217@PAGE
Lloh404:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.217@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
Lloh405:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._panTouchdownOffset@PAGE
Lloh406:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._panTouchdownOffset@PAGEOFF]
	add	x8, x20, x8
	ldr	d0, [x8]
	fsub	d0, d1, d0
Lloh407:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.221@PAGE
Lloh408:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.221@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
LBB6_6:
	mov	x0, x21
	bl	_objc_release
LBB6_7:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #64               ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2
	brk	#0xc471
Ltmp2:
	b	_objc_release
	.loh AdrpLdr	Lloh393, Lloh394
	.loh AdrpLdr	Lloh395, Lloh396
	.loh AdrpLdr	Lloh401, Lloh402
	.loh AdrpLdr	Lloh399, Lloh400
	.loh AdrpLdr	Lloh397, Lloh398
	.loh AdrpLdr	Lloh407, Lloh408
	.loh AdrpLdr	Lloh405, Lloh406
	.loh AdrpLdr	Lloh403, Lloh404
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingMainView setEditorSpace:]
"-[ARIEditingMainView setEditorSpace:]": ; @"\01-[ARIEditingMainView setEditorSpace:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d9, d8, [sp, #-64]!             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset b8, -56
	.cfi_offset b9, -64
	mov	x19, x0
Lloh409:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._editorSpace@PAGE
Lloh410:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._editorSpace@PAGEOFF]
	add	x22, x0, x8
	str	d0, [x22]
Lloh411:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._topAnchor@PAGE
Lloh412:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._topAnchor@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
Lloh413:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.200@PAGE
Lloh414:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.200@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov.16b	v8, v0
Lloh415:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._heightAnchor@PAGE
Lloh416:
	ldrsw	x21, [x8, _OBJC_IVAR_$_ARIEditingMainView._heightAnchor@PAGEOFF]
	add	x8, x19, x21
	ldr	x0, [x8]
	mov	x1, x20
	bl	_objc_msgSend
	fadd	d0, d8, d0
	ldr	d8, [x22]
	fcmp	d0, d8
	b.le	LBB7_2
; %bb.1:
	ldr	x0, [x19, x21]
	mov	x1, x20
	bl	_objc_msgSend
	fsub	d0, d8, d0
Lloh417:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.221@PAGE
Lloh418:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.221@PAGEOFF]
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #64               ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp3
	brk	#0xc471
Ltmp3:
	b	_objc_msgSend
LBB7_2:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #64               ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh415, Lloh416
	.loh AdrpLdr	Lloh413, Lloh414
	.loh AdrpLdr	Lloh411, Lloh412
	.loh AdrpLdr	Lloh409, Lloh410
	.loh AdrpLdr	Lloh417, Lloh418
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[ARIEditingMainView _animateToPosition:]
lCPI8_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
lCPI8_1:
	.quad	0x3fb99999a0000000              ; double 0.10000000149011612
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[ARIEditingMainView _animateToPosition:]": ; @"\01-[ARIEditingMainView _animateToPosition:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh419:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.222@PAGE
Lloh420:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_.222@PAGEOFF]
	mov	x9, sp
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x9
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp]
Lloh421:
	adrp	x10, lCPI8_0@PAGE
Lloh422:
	ldr	d1, [x10, lCPI8_0@PAGEOFF]
	str	d1, [sp, #8]
	add	x9, x9, #16
	adrp	x16, "___41-[ARIEditingMainView _animateToPosition:]_block_invoke"@PAGE
	add	x16, x16, "___41-[ARIEditingMainView _animateToPosition:]_block_invoke"@PAGEOFF
	pacia	x16, x9
Lloh423:
	adrp	x9, "___block_descriptor_48_e8_32s_e5_v8?0l"@PAGE
Lloh424:
	add	x9, x9, "___block_descriptor_48_e8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x9, [sp, #16]
	str	x0, [sp, #32]
	str	d0, [sp, #40]
Lloh425:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.227@PAGE
Lloh426:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.227@PAGEOFF]
Lloh427:
	adrp	x9, lCPI8_1@PAGE
Lloh428:
	ldr	d0, [x9, lCPI8_1@PAGEOFF]
	mov	x2, sp
	mov	x0, x8
	bl	_objc_msgSend
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
	.loh AdrpLdr	Lloh427, Lloh428
	.loh AdrpAdrp	Lloh425, Lloh427
	.loh AdrpLdr	Lloh425, Lloh426
	.loh AdrpAdd	Lloh423, Lloh424
	.loh AdrpLdr	Lloh421, Lloh422
	.loh AdrpLdr	Lloh419, Lloh420
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __41-[ARIEditingMainView _animateToPosition:]_block_invoke
"___41-[ARIEditingMainView _animateToPosition:]_block_invoke": ; @"__41-[ARIEditingMainView _animateToPosition:]_block_invoke"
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
	mov	x20, x0
	ldr	x0, [x0, #32]
Lloh429:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.191@PAGE
Lloh430:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.191@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh431:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.183@PAGE
Lloh432:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.183@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	d8, [x20, #40]
	mov	x8, #4632233691727265792        ; =0x4049000000000000
	fmov	d0, x8
	fcmp	d8, d0
	b.mi	LBB9_4
; %bb.1:
	ldr	x8, [x20, #32]
Lloh433:
	adrp	x9, _OBJC_IVAR_$_ARIEditingMainView._editorSpace@PAGE
Lloh434:
	ldrsw	x23, [x9, _OBJC_IVAR_$_ARIEditingMainView._editorSpace@PAGEOFF]
	add	x9, x8, x23
	ldr	d9, [x9]
Lloh435:
	adrp	x9, _OBJC_IVAR_$_ARIEditingMainView._heightAnchor@PAGE
Lloh436:
	ldrsw	x24, [x9, _OBJC_IVAR_$_ARIEditingMainView._heightAnchor@PAGEOFF]
	add	x8, x8, x24
	ldr	x0, [x8]
Lloh437:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.200@PAGE
Lloh438:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.200@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	fsub	d0, d9, d0
	fcmp	d8, d0
	b.le	LBB9_3
; %bb.2:
	ldr	x8, [x20, #32]
	ldr	d8, [x8, x23]
	ldr	x0, [x8, x24]
	mov	x1, x22
	bl	_objc_msgSend
	fsub	d0, d8, d0
	b	LBB9_4
LBB9_3:
	ldr	d0, [x20, #40]
LBB9_4:
	ldr	x8, [x20, #32]
Lloh439:
	adrp	x9, _OBJC_IVAR_$_ARIEditingMainView._topAnchor@PAGE
Lloh440:
	ldrsw	x9, [x9, _OBJC_IVAR_$_ARIEditingMainView._topAnchor@PAGEOFF]
	add	x8, x8, x9
	ldr	x0, [x8]
Lloh441:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.224@PAGE
Lloh442:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.224@PAGEOFF]
	bl	_objc_msgSend
	ldr	x0, [x20, #32]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x1, x21
	bl	_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #80               ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp4
	brk	#0xc471
Ltmp4:
	b	_objc_release
	.loh AdrpLdr	Lloh431, Lloh432
	.loh AdrpLdr	Lloh429, Lloh430
	.loh AdrpLdr	Lloh437, Lloh438
	.loh AdrpLdr	Lloh435, Lloh436
	.loh AdrpLdr	Lloh433, Lloh434
	.loh AdrpLdr	Lloh441, Lloh442
	.loh AdrpLdr	Lloh439, Lloh440
	.cfi_endproc
                                        ; -- End function
	.private_extern	___copy_helper_block_e8_32s ; -- Begin function __copy_helper_block_e8_32s
	.globl	___copy_helper_block_e8_32s
	.weak_def_can_be_hidden	___copy_helper_block_e8_32s
	.p2align	2
___copy_helper_block_e8_32s:            ; @__copy_helper_block_e8_32s
	.cfi_startproc
; %bb.0:
	ldr	x0, [x1, #32]
	b	_objc_retain
	.cfi_endproc
                                        ; -- End function
	.private_extern	___destroy_helper_block_e8_32s ; -- Begin function __destroy_helper_block_e8_32s
	.globl	___destroy_helper_block_e8_32s
	.weak_def_can_be_hidden	___destroy_helper_block_e8_32s
	.p2align	2
___destroy_helper_block_e8_32s:         ; @__destroy_helper_block_e8_32s
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #32]
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingMainView closeButtonTapped:]
"-[ARIEditingMainView closeButtonTapped:]": ; @"\01-[ARIEditingMainView closeButtonTapped:]"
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
Lloh443:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh444:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh445:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh446:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh447:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.229@PAGE
Lloh448:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.229@PAGEOFF]
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
Lloh449:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.168@PAGE
Lloh450:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.168@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh451:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.231@PAGE
Lloh452:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.231@PAGEOFF]
	mov	w2, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp5
	brk	#0xc471
Ltmp5:
	b	_objc_release
	.loh AdrpLdr	Lloh451, Lloh452
	.loh AdrpLdr	Lloh449, Lloh450
	.loh AdrpLdr	Lloh447, Lloh448
	.loh AdrpLdr	Lloh445, Lloh446
	.loh AdrpAdrp	Lloh443, Lloh445
	.loh AdrpLdr	Lloh443, Lloh444
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingMainView resetSetting:]
"-[ARIEditingMainView resetSetting:]":  ; @"\01-[ARIEditingMainView resetSetting:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x20, x0
Lloh453:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh454:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh455:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh456:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh457:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.229@PAGE
Lloh458:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.229@PAGEOFF]
	bl	_objc_msgSend
Lloh459:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.233@PAGE
Lloh460:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.233@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh461:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.168@PAGE
Lloh462:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.168@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh463:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.235@PAGE
Lloh464:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.235@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh465:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.237@PAGE
Lloh466:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.237@PAGEOFF]
	mov	x0, x19
	mov	x2, x22
	mov	x3, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
Lloh467:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.178@PAGE
Lloh468:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.178@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh469:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.239@PAGE
Lloh470:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.239@PAGEOFF]
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
Lloh471:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.241@PAGE
Lloh472:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.241@PAGEOFF]
	mov	x0, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp6
	brk	#0xc471
Ltmp6:
	b	_objc_release
	.loh AdrpLdr	Lloh471, Lloh472
	.loh AdrpLdr	Lloh469, Lloh470
	.loh AdrpLdr	Lloh467, Lloh468
	.loh AdrpLdr	Lloh465, Lloh466
	.loh AdrpLdr	Lloh463, Lloh464
	.loh AdrpLdr	Lloh461, Lloh462
	.loh AdrpLdr	Lloh459, Lloh460
	.loh AdrpLdr	Lloh457, Lloh458
	.loh AdrpLdr	Lloh455, Lloh456
	.loh AdrpAdrp	Lloh453, Lloh455
	.loh AdrpLdr	Lloh453, Lloh454
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingMainView handePerPageTap:]
"-[ARIEditingMainView handePerPageTap:]": ; @"\01-[ARIEditingMainView handePerPageTap:]"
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
Lloh473:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh474:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh475:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh476:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh477:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.229@PAGE
Lloh478:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.229@PAGEOFF]
	bl	_objc_msgSend
Lloh479:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.168@PAGE
Lloh480:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.168@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh481:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.243@PAGE
Lloh482:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.243@PAGEOFF]
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
Lloh483:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.161@PAGE
Lloh484:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.161@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x0, x21
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp7
	brk	#0xc471
Ltmp7:
	b	_objc_release
	.loh AdrpLdr	Lloh483, Lloh484
	.loh AdrpLdr	Lloh481, Lloh482
	.loh AdrpLdr	Lloh479, Lloh480
	.loh AdrpLdr	Lloh477, Lloh478
	.loh AdrpLdr	Lloh475, Lloh476
	.loh AdrpAdrp	Lloh473, Lloh475
	.loh AdrpLdr	Lloh473, Lloh474
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingMainView updateIsSingleListView]
"-[ARIEditingMainView updateIsSingleListView]": ; @"\01-[ARIEditingMainView updateIsSingleListView]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #80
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
	mov	x19, x0
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.168@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.168@PAGEOFF]
Lloh485:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh486:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh487:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.245@PAGE
Lloh488:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.245@PAGEOFF]
	bl	_objc_msgSend
	mov	x22, x0
	mov	x0, x20
	bl	_objc_release
	cbz	w22, LBB15_2
; %bb.1:
Lloh489:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh490:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh491:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.246@PAGE
Lloh492:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.246@PAGEOFF]
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.168@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh493:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.235@PAGE
Lloh494:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.235@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh495:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.251@PAGE
Lloh496:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.251@PAGEOFF]
	mov	x0, x20
	mov	x2, x23
	bl	_objc_msgSend
	add	x8, x0, #1
Lloh497:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.253@PAGE
Lloh498:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.253@PAGEOFF]
	str	x8, [sp]
Lloh499:
	adrp	x2, l__unnamed_cfstring_.249@PAGE
Lloh500:
	add	x2, x2, l__unnamed_cfstring_.249@PAGEOFF
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh501:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.255@PAGE
Lloh502:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.255@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh503:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.70@PAGE
Lloh504:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.70@PAGEOFF]
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
Lloh505:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.105@PAGE
Lloh506:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.105@PAGEOFF]
Lloh507:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.110@PAGE
Lloh508:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.110@PAGEOFF]
Lloh509:
	adrp	x2, l__unnamed_cfstring_.258@PAGE
Lloh510:
	add	x2, x2, l__unnamed_cfstring_.258@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh511:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._perPage@PAGE
Lloh512:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._perPage@PAGEOFF]
	add	x8, x19, x8
	ldr	x0, [x8]
Lloh513:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.112@PAGE
Lloh514:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.112@PAGEOFF]
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	b	LBB15_3
LBB15_2:
Lloh515:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.255@PAGE
Lloh516:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.255@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh517:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.70@PAGE
Lloh518:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.70@PAGEOFF]
Lloh519:
	adrp	x2, l__unnamed_cfstring_.261@PAGE
Lloh520:
	add	x2, x2, l__unnamed_cfstring_.261@PAGEOFF
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
Lloh521:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.105@PAGE
Lloh522:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.105@PAGEOFF]
Lloh523:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.110@PAGE
Lloh524:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.110@PAGEOFF]
Lloh525:
	adrp	x2, l__unnamed_cfstring_.264@PAGE
Lloh526:
	add	x2, x2, l__unnamed_cfstring_.264@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh527:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._perPage@PAGE
Lloh528:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._perPage@PAGEOFF]
	add	x8, x19, x8
	ldr	x0, [x8]
Lloh529:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.112@PAGE
Lloh530:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.112@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
LBB15_3:
	mov	x0, x20
	bl	_objc_release
Lloh531:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.178@PAGE
Lloh532:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.178@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh533:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.239@PAGE
Lloh534:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.239@PAGEOFF]
	bl	_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp8
	brk	#0xc471
Ltmp8:
	b	_objc_release
	.loh AdrpLdr	Lloh487, Lloh488
	.loh AdrpLdr	Lloh485, Lloh486
	.loh AdrpLdr	Lloh513, Lloh514
	.loh AdrpLdr	Lloh511, Lloh512
	.loh AdrpAdd	Lloh509, Lloh510
	.loh AdrpLdr	Lloh507, Lloh508
	.loh AdrpAdrp	Lloh505, Lloh507
	.loh AdrpLdr	Lloh505, Lloh506
	.loh AdrpLdr	Lloh503, Lloh504
	.loh AdrpLdr	Lloh501, Lloh502
	.loh AdrpAdd	Lloh499, Lloh500
	.loh AdrpLdr	Lloh497, Lloh498
	.loh AdrpLdr	Lloh495, Lloh496
	.loh AdrpLdr	Lloh493, Lloh494
	.loh AdrpLdr	Lloh491, Lloh492
	.loh AdrpLdr	Lloh489, Lloh490
	.loh AdrpLdr	Lloh529, Lloh530
	.loh AdrpLdr	Lloh527, Lloh528
	.loh AdrpAdd	Lloh525, Lloh526
	.loh AdrpLdr	Lloh523, Lloh524
	.loh AdrpAdrp	Lloh521, Lloh523
	.loh AdrpLdr	Lloh521, Lloh522
	.loh AdrpAdd	Lloh519, Lloh520
	.loh AdrpLdr	Lloh517, Lloh518
	.loh AdrpLdr	Lloh515, Lloh516
	.loh AdrpLdr	Lloh533, Lloh534
	.loh AdrpLdr	Lloh531, Lloh532
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[ARIEditingMainView toggleOptionsView:]
lCPI16_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
lCPI16_1:
	.quad	0x3fd3333340000000              ; double 0.30000001192092896
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[ARIEditingMainView toggleOptionsView:]": ; @"\01-[ARIEditingMainView toggleOptionsView:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #352
	stp	d9, d8, [sp, #240]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #256]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #272]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #288]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #304]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #320]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #336]            ; 16-byte Folded Spill
	add	x29, sp, #336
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
	mov	x20, x0
Lloh535:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh536:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh537:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
Lloh538:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh539:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh540:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh541:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh542:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.229@PAGE
Lloh543:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.229@PAGEOFF]
	bl	_objc_msgSend
Lloh544:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._heightAnchor@PAGE
Lloh545:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._heightAnchor@PAGEOFF]
	add	x8, x20, x8
	ldr	x0, [x8]
Lloh546:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.200@PAGE
Lloh547:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.200@PAGEOFF]
	bl	_objc_msgSend
	mov.16b	v8, v0
Lloh548:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh549:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	fcvt	d0, s0
	fcmp	d8, d0
	b.ne	LBB16_4
; %bb.1:
	str	x19, [sp, #64]                  ; 8-byte Folded Spill
Lloh550:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.91@PAGE
Lloh551:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.91@PAGEOFF]
	mov	x0, x20
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh552:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.70@PAGE
Lloh553:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.70@PAGEOFF]
Lloh554:
	adrp	x2, l__unnamed_cfstring_.68@PAGE
Lloh555:
	add	x2, x2, l__unnamed_cfstring_.68@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
Lloh556:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._instructions@PAGE
Lloh557:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._instructions@PAGEOFF]
	add	x8, x20, x8
	ldr	x0, [x8]
Lloh558:
	adrp	x2, l__unnamed_cfstring_.267@PAGE
Lloh559:
	add	x2, x2, l__unnamed_cfstring_.267@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
Lloh560:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.178@PAGE
Lloh561:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.178@PAGEOFF]
	mov	x0, x20
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_objc_release
	cbz	x21, LBB16_3
; %bb.2:
	mov	x0, x20
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh562:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.269@PAGE
Lloh563:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.269@PAGEOFF]
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
LBB16_3:
Lloh564:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.270@PAGE
Lloh565:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.270@PAGEOFF]
	bl	_objc_alloc_init
Lloh566:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._collection@PAGE
Lloh567:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._collection@PAGEOFF]
	add	x27, x20, x8
	ldr	x8, [x27]
	str	x0, [x27]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x27]
Lloh568:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.27@PAGE
Lloh569:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.27@PAGEOFF]
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	ldr	x0, [x27]
Lloh570:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.124@PAGE
Lloh571:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.124@PAGEOFF]
	movi.2d	v0, #0000000000000000
	bl	_objc_msgSend
	ldr	x2, [x27]
Lloh572:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.54@PAGE
Lloh573:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.54@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
Lloh574:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGE
Lloh575:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_.39@PAGEOFF]
	str	x8, [sp, #32]                   ; 8-byte Folded Spill
	ldr	x0, [x27]
Lloh576:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.41@PAGE
Lloh577:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.41@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
	mov	x0, x20
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
Lloh578:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh579:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
	mov	x0, x21
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	stur	x0, [x29, #-144]
	ldr	x0, [x27]
Lloh580:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh581:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
	mov	x0, x20
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Lloh582:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.93@PAGE
Lloh583:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.93@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
Lloh584:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.85@PAGE
Lloh585:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.85@PAGEOFF]
	fmov	d0, #15.00000000
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	stur	x0, [x29, #-136]
	ldr	x0, [x27]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh586:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._showTooltips@PAGE
Lloh587:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._showTooltips@PAGEOFF]
	add	x8, x20, x8
	ldrb	w8, [x8]
	cmp	w8, #0
	fmov	d0, #-5.00000000
	fmov	d1, #-20.00000000
	fcsel	d0, d1, d0, ne
	mov	x0, x19
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	stur	x0, [x29, #-128]
	ldr	x0, [x27]
Lloh588:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.58@PAGE
Lloh589:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.58@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	mov	x1, x26
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	stur	x0, [x29, #-120]
Lloh590:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.42@PAGE
Lloh591:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.42@PAGEOFF]
Lloh592:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.44@PAGE
Lloh593:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.44@PAGEOFF]
	sub	x2, x29, #144
	mov	w3, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh594:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.46@PAGE
Lloh595:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.46@PAGEOFF]
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	mov	x2, x24
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Lloh596:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.183@PAGE
Lloh597:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.183@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	ldr	x0, [x27]
Lloh598:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.272@PAGE
Lloh599:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.272@PAGEOFF]
	bl	_objc_msgSend
Lloh600:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.222@PAGE
Lloh601:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.222@PAGEOFF]
	add	x8, sp, #152
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #152]
Lloh602:
	adrp	x9, lCPI16_0@PAGE
Lloh603:
	ldr	d0, [x9, lCPI16_0@PAGEOFF]
	str	d0, [sp, #160]
	add	x8, x8, #16
	adrp	x16, "___40-[ARIEditingMainView toggleOptionsView:]_block_invoke"@PAGE
	add	x16, x16, "___40-[ARIEditingMainView toggleOptionsView:]_block_invoke"@PAGEOFF
	pacia	x16, x8
Lloh604:
	adrp	x8, "___block_descriptor_40_e8_32s_e5_v8?0l"@PAGE
Lloh605:
	add	x8, x8, "___block_descriptor_40_e8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #168]
	str	x20, [sp, #184]
Lloh606:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.227@PAGE
Lloh607:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.227@PAGEOFF]
Lloh608:
	adrp	x8, lCPI16_1@PAGE
Lloh609:
	ldr	d0, [x8, lCPI16_1@PAGEOFF]
	add	x2, sp, #152
	bl	_objc_msgSend
	ldr	x19, [sp, #64]                  ; 8-byte Folded Reload
	b	LBB16_5
LBB16_4:
Lloh610:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._instructions@PAGE
Lloh611:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._instructions@PAGEOFF]
	add	x8, x20, x8
	ldr	x0, [x8]
Lloh612:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.70@PAGE
Lloh613:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.70@PAGEOFF]
Lloh614:
	adrp	x2, l__unnamed_cfstring_.277@PAGE
Lloh615:
	add	x2, x2, l__unnamed_cfstring_.277@PAGEOFF
	bl	_objc_msgSend
Lloh616:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.222@PAGE
Lloh617:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.222@PAGEOFF]
	add	x8, sp, #112
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #112]
Lloh618:
	adrp	x9, lCPI16_0@PAGE
Lloh619:
	ldr	d0, [x9, lCPI16_0@PAGEOFF]
	str	d0, [sp, #120]
	add	x8, x8, #16
	adrp	x16, "___40-[ARIEditingMainView toggleOptionsView:]_block_invoke.278"@PAGE
	add	x16, x16, "___40-[ARIEditingMainView toggleOptionsView:]_block_invoke.278"@PAGEOFF
	pacia	x16, x8
Lloh620:
	adrp	x8, "___block_descriptor_40_e8_32s_e5_v8?0l"@PAGE
Lloh621:
	add	x8, x8, "___block_descriptor_40_e8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #128]
	str	x20, [sp, #144]
	add	x8, sp, #72
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #72]
	str	d0, [sp, #80]
	add	x8, x8, #16
	adrp	x16, "___40-[ARIEditingMainView toggleOptionsView:]_block_invoke_2"@PAGE
	add	x16, x16, "___40-[ARIEditingMainView toggleOptionsView:]_block_invoke_2"@PAGEOFF
	pacia	x16, x8
Lloh622:
	adrp	x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGE
Lloh623:
	add	x8, x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGEOFF
	stp	x16, x8, [sp, #88]
	str	x20, [sp, #104]
Lloh624:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.285@PAGE
Lloh625:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.285@PAGEOFF]
Lloh626:
	adrp	x8, lCPI16_1@PAGE
Lloh627:
	ldr	d0, [x8, lCPI16_1@PAGEOFF]
	add	x2, sp, #112
	add	x3, sp, #72
	bl	_objc_msgSend
LBB16_5:
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-112]
Lloh628:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh629:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh630:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB16_7
; %bb.6:
	ldp	x29, x30, [sp, #336]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #320]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #304]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #288]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #272]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #256]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #240]              ; 16-byte Folded Reload
	add	sp, sp, #352
	retab
LBB16_7:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh548, Lloh549
	.loh AdrpLdr	Lloh546, Lloh547
	.loh AdrpLdr	Lloh544, Lloh545
	.loh AdrpLdr	Lloh542, Lloh543
	.loh AdrpLdr	Lloh540, Lloh541
	.loh AdrpAdrp	Lloh538, Lloh540
	.loh AdrpLdr	Lloh538, Lloh539
	.loh AdrpLdrGotLdr	Lloh535, Lloh536, Lloh537
	.loh AdrpLdr	Lloh560, Lloh561
	.loh AdrpAdd	Lloh558, Lloh559
	.loh AdrpLdr	Lloh556, Lloh557
	.loh AdrpAdd	Lloh554, Lloh555
	.loh AdrpLdr	Lloh552, Lloh553
	.loh AdrpLdr	Lloh550, Lloh551
	.loh AdrpLdr	Lloh562, Lloh563
	.loh AdrpLdr	Lloh608, Lloh609
	.loh AdrpAdrp	Lloh606, Lloh608
	.loh AdrpLdr	Lloh606, Lloh607
	.loh AdrpAdd	Lloh604, Lloh605
	.loh AdrpLdr	Lloh602, Lloh603
	.loh AdrpLdr	Lloh600, Lloh601
	.loh AdrpLdr	Lloh598, Lloh599
	.loh AdrpLdr	Lloh596, Lloh597
	.loh AdrpLdr	Lloh594, Lloh595
	.loh AdrpLdr	Lloh592, Lloh593
	.loh AdrpAdrp	Lloh590, Lloh592
	.loh AdrpLdr	Lloh590, Lloh591
	.loh AdrpLdr	Lloh588, Lloh589
	.loh AdrpLdr	Lloh586, Lloh587
	.loh AdrpLdr	Lloh584, Lloh585
	.loh AdrpLdr	Lloh582, Lloh583
	.loh AdrpLdr	Lloh580, Lloh581
	.loh AdrpLdr	Lloh578, Lloh579
	.loh AdrpLdr	Lloh576, Lloh577
	.loh AdrpLdr	Lloh574, Lloh575
	.loh AdrpLdr	Lloh572, Lloh573
	.loh AdrpLdr	Lloh570, Lloh571
	.loh AdrpLdr	Lloh568, Lloh569
	.loh AdrpLdr	Lloh566, Lloh567
	.loh AdrpLdr	Lloh564, Lloh565
	.loh AdrpLdr	Lloh626, Lloh627
	.loh AdrpAdrp	Lloh624, Lloh626
	.loh AdrpLdr	Lloh624, Lloh625
	.loh AdrpAdd	Lloh622, Lloh623
	.loh AdrpAdd	Lloh620, Lloh621
	.loh AdrpLdr	Lloh618, Lloh619
	.loh AdrpLdr	Lloh616, Lloh617
	.loh AdrpAdd	Lloh614, Lloh615
	.loh AdrpLdr	Lloh612, Lloh613
	.loh AdrpLdr	Lloh610, Lloh611
	.loh AdrpLdrGotLdr	Lloh628, Lloh629, Lloh630
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function __40-[ARIEditingMainView toggleOptionsView:]_block_invoke
lCPI17_0:
	.quad	0x3fd999999999999a              ; double 0.40000000000000002
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"___40-[ARIEditingMainView toggleOptionsView:]_block_invoke": ; @"__40-[ARIEditingMainView toggleOptionsView:]_block_invoke"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x20, x0
	ldr	x8, [x0, #32]
Lloh631:
	adrp	x9, _OBJC_IVAR_$_ARIEditingMainView._collection@PAGE
Lloh632:
	ldrsw	x9, [x9, _OBJC_IVAR_$_ARIEditingMainView._collection@PAGEOFF]
	add	x8, x8, x9
	ldr	x0, [x8]
Lloh633:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.124@PAGE
Lloh634:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.124@PAGEOFF]
	fmov	d0, #1.00000000
	mov	x1, x19
	bl	_objc_msgSend
	ldr	x8, [x20, #32]
Lloh635:
	adrp	x9, _OBJC_IVAR_$_ARIEditingMainView._instructions@PAGE
Lloh636:
	ldrsw	x9, [x9, _OBJC_IVAR_$_ARIEditingMainView._instructions@PAGEOFF]
	add	x8, x8, x9
	ldr	x0, [x8]
	fmov	d0, #1.00000000
	mov	x1, x19
	bl	_objc_msgSend
	ldr	x0, [x20, #32]
Lloh637:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.191@PAGE
Lloh638:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.191@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh639:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.183@PAGE
Lloh640:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.183@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x20, #32]
Lloh641:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh642:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
	bl	_objc_msgSend
	fmov	s1, #30.00000000
	fadd	s0, s0, s1
	fcvt	d0, s0
	ldr	x8, [x20, #32]
Lloh643:
	adrp	x9, _OBJC_IVAR_$_ARIEditingMainView._heightAnchor@PAGE
Lloh644:
	ldrsw	x9, [x9, _OBJC_IVAR_$_ARIEditingMainView._heightAnchor@PAGEOFF]
	add	x8, x8, x9
	ldr	x0, [x8]
Lloh645:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.224@PAGE
Lloh646:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.224@PAGEOFF]
	bl	_objc_msgSend
	ldr	x0, [x20, #32]
Lloh647:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.193@PAGE
Lloh648:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.193@PAGEOFF]
	bl	_objc_msgSend
	ldr	x0, [x20, #32]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x23
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [x20, #32]
Lloh649:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.91@PAGE
Lloh650:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.91@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh651:
	adrp	x8, lCPI17_0@PAGE
Lloh652:
	ldr	d0, [x8, lCPI17_0@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [x20, #32]
Lloh653:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.178@PAGE
Lloh654:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.178@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	movi.2d	v0, #0000000000000000
	mov	x1, x19
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	ldr	x8, [x20, #32]
Lloh655:
	adrp	x9, _OBJC_IVAR_$_ARIEditingMainView._reset@PAGE
Lloh656:
	ldrsw	x9, [x9, _OBJC_IVAR_$_ARIEditingMainView._reset@PAGEOFF]
	add	x8, x8, x9
	ldr	x0, [x8]
	movi.2d	v0, #0000000000000000
	mov	x1, x19
	bl	_objc_msgSend
	ldr	x8, [x20, #32]
Lloh657:
	adrp	x9, _OBJC_IVAR_$_ARIEditingMainView._perPage@PAGE
Lloh658:
	ldrsw	x9, [x9, _OBJC_IVAR_$_ARIEditingMainView._perPage@PAGEOFF]
	add	x8, x8, x9
	ldr	x0, [x8]
	fmov	d0, #1.00000000
	mov	x1, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp9
	brk	#0xc471
Ltmp9:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh657, Lloh658
	.loh AdrpLdr	Lloh655, Lloh656
	.loh AdrpLdr	Lloh653, Lloh654
	.loh AdrpLdr	Lloh651, Lloh652
	.loh AdrpLdr	Lloh649, Lloh650
	.loh AdrpLdr	Lloh647, Lloh648
	.loh AdrpLdr	Lloh645, Lloh646
	.loh AdrpLdr	Lloh643, Lloh644
	.loh AdrpLdr	Lloh641, Lloh642
	.loh AdrpLdr	Lloh639, Lloh640
	.loh AdrpLdr	Lloh637, Lloh638
	.loh AdrpLdr	Lloh635, Lloh636
	.loh AdrpLdr	Lloh633, Lloh634
	.loh AdrpLdr	Lloh631, Lloh632
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __40-[ARIEditingMainView toggleOptionsView:]_block_invoke.278
"___40-[ARIEditingMainView toggleOptionsView:]_block_invoke.278": ; @"__40-[ARIEditingMainView toggleOptionsView:]_block_invoke.278"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x20, x0
	ldr	x8, [x0, #32]
Lloh659:
	adrp	x9, _OBJC_IVAR_$_ARIEditingMainView._collection@PAGE
Lloh660:
	ldrsw	x9, [x9, _OBJC_IVAR_$_ARIEditingMainView._collection@PAGEOFF]
	add	x8, x8, x9
	ldr	x0, [x8]
Lloh661:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.124@PAGE
Lloh662:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.124@PAGEOFF]
	movi.2d	v0, #0000000000000000
	mov	x1, x19
	bl	_objc_msgSend
	ldr	x8, [x20, #32]
Lloh663:
	adrp	x9, _OBJC_IVAR_$_ARIEditingMainView._instructions@PAGE
Lloh664:
	ldrsw	x9, [x9, _OBJC_IVAR_$_ARIEditingMainView._instructions@PAGEOFF]
	add	x8, x8, x9
	ldr	x0, [x8]
	fmov	d0, #0.50000000
	mov	x1, x19
	bl	_objc_msgSend
	ldr	x0, [x20, #32]
Lloh665:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.191@PAGE
Lloh666:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.191@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh667:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.183@PAGE
Lloh668:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.183@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x20, #32]
Lloh669:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh670:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
	bl	_objc_msgSend
	fcvt	d0, s0
	ldr	x8, [x20, #32]
Lloh671:
	adrp	x9, _OBJC_IVAR_$_ARIEditingMainView._heightAnchor@PAGE
Lloh672:
	ldrsw	x9, [x9, _OBJC_IVAR_$_ARIEditingMainView._heightAnchor@PAGEOFF]
	add	x8, x8, x9
	ldr	x0, [x8]
Lloh673:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.224@PAGE
Lloh674:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.224@PAGEOFF]
	bl	_objc_msgSend
	ldr	x0, [x20, #32]
Lloh675:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.193@PAGE
Lloh676:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.193@PAGEOFF]
	bl	_objc_msgSend
	ldr	x0, [x20, #32]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x23
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [x20, #32]
Lloh677:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.91@PAGE
Lloh678:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.91@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	fmov	d0, #1.00000000
	mov	x1, x19
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [x20, #32]
Lloh679:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.178@PAGE
Lloh680:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.178@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	fmov	d0, #1.00000000
	mov	x1, x19
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	ldr	x8, [x20, #32]
Lloh681:
	adrp	x9, _OBJC_IVAR_$_ARIEditingMainView._reset@PAGE
Lloh682:
	ldrsw	x9, [x9, _OBJC_IVAR_$_ARIEditingMainView._reset@PAGEOFF]
	add	x8, x8, x9
	ldr	x0, [x8]
	fmov	d0, #1.00000000
	mov	x1, x19
	bl	_objc_msgSend
	ldr	x8, [x20, #32]
Lloh683:
	adrp	x9, _OBJC_IVAR_$_ARIEditingMainView._perPage@PAGE
Lloh684:
	ldrsw	x9, [x9, _OBJC_IVAR_$_ARIEditingMainView._perPage@PAGEOFF]
	add	x8, x8, x9
	ldr	x0, [x8]
	movi.2d	v0, #0000000000000000
	mov	x1, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp10
	brk	#0xc471
Ltmp10:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh683, Lloh684
	.loh AdrpLdr	Lloh681, Lloh682
	.loh AdrpLdr	Lloh679, Lloh680
	.loh AdrpLdr	Lloh677, Lloh678
	.loh AdrpLdr	Lloh675, Lloh676
	.loh AdrpLdr	Lloh673, Lloh674
	.loh AdrpLdr	Lloh671, Lloh672
	.loh AdrpLdr	Lloh669, Lloh670
	.loh AdrpLdr	Lloh667, Lloh668
	.loh AdrpLdr	Lloh665, Lloh666
	.loh AdrpLdr	Lloh663, Lloh664
	.loh AdrpLdr	Lloh661, Lloh662
	.loh AdrpLdr	Lloh659, Lloh660
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __40-[ARIEditingMainView toggleOptionsView:]_block_invoke_2
"___40-[ARIEditingMainView toggleOptionsView:]_block_invoke_2": ; @"__40-[ARIEditingMainView toggleOptionsView:]_block_invoke_2"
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
	ldr	x8, [x0, #32]
Lloh685:
	adrp	x9, _OBJC_IVAR_$_ARIEditingMainView._collection@PAGE
Lloh686:
	ldrsw	x20, [x9, _OBJC_IVAR_$_ARIEditingMainView._collection@PAGEOFF]
	add	x8, x8, x20
	ldr	x0, [x8]
Lloh687:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.280@PAGE
Lloh688:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.280@PAGEOFF]
	bl	_objc_msgSend
	ldr	x8, [x19, #32]
	add	x8, x8, x20
	ldr	x0, [x8]
	str	xzr, [x8]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp11
	brk	#0xc471
Ltmp11:
	b	_objc_release
	.loh AdrpLdr	Lloh687, Lloh688
	.loh AdrpLdr	Lloh685, Lloh686
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingMainView getBaseHeight]
"-[ARIEditingMainView getBaseHeight]":  ; @"\01-[ARIEditingMainView getBaseHeight]"
	.cfi_startproc
; %bb.0:
Lloh689:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._showTooltips@PAGE
Lloh690:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._showTooltips@PAGEOFF]
	add	x8, x0, x8
	ldrb	w8, [x8]
	cmp	w8, #0
	mov	w8, #1120403456                 ; =0x42c80000
	fmov	s0, w8
	mov	w8, #1121714176                 ; =0x42dc0000
	fmov	s1, w8
	fcsel	s0, s1, s0, ne
	ret
	.loh AdrpLdr	Lloh689, Lloh690
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingMainView validsettingsForTarget]
"-[ARIEditingMainView validsettingsForTarget]": ; @"\01-[ARIEditingMainView validsettingsForTarget]"
	.cfi_startproc
; %bb.0:
Lloh691:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._validsettingsForTarget@PAGE
Lloh692:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._validsettingsForTarget@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh691, Lloh692
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingMainView matEffect]
"-[ARIEditingMainView matEffect]":      ; @"\01-[ARIEditingMainView matEffect]"
	.cfi_startproc
; %bb.0:
Lloh693:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._matEffect@PAGE
Lloh694:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._matEffect@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh693, Lloh694
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingMainView setMatEffect:]
"-[ARIEditingMainView setMatEffect:]":  ; @"\01-[ARIEditingMainView setMatEffect:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh695:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._matEffect@PAGE
Lloh696:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._matEffect@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh695, Lloh696
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingMainView currentControls]
"-[ARIEditingMainView currentControls]": ; @"\01-[ARIEditingMainView currentControls]"
	.cfi_startproc
; %bb.0:
Lloh697:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._currentControls@PAGE
Lloh698:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._currentControls@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh697, Lloh698
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingMainView setCurrentControls:]
"-[ARIEditingMainView setCurrentControls:]": ; @"\01-[ARIEditingMainView setCurrentControls:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh699:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._currentControls@PAGE
Lloh700:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._currentControls@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh699, Lloh700
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingMainView currentSettingLabel]
"-[ARIEditingMainView currentSettingLabel]": ; @"\01-[ARIEditingMainView currentSettingLabel]"
	.cfi_startproc
; %bb.0:
Lloh701:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._currentSettingLabel@PAGE
Lloh702:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._currentSettingLabel@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh701, Lloh702
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingMainView setCurrentSettingLabel:]
"-[ARIEditingMainView setCurrentSettingLabel:]": ; @"\01-[ARIEditingMainView setCurrentSettingLabel:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh703:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._currentSettingLabel@PAGE
Lloh704:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._currentSettingLabel@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh703, Lloh704
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingMainView perPageIndicator]
"-[ARIEditingMainView perPageIndicator]": ; @"\01-[ARIEditingMainView perPageIndicator]"
	.cfi_startproc
; %bb.0:
Lloh705:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._perPageIndicator@PAGE
Lloh706:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._perPageIndicator@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh705, Lloh706
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingMainView setPerPageIndicator:]
"-[ARIEditingMainView setPerPageIndicator:]": ; @"\01-[ARIEditingMainView setPerPageIndicator:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh707:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._perPageIndicator@PAGE
Lloh708:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._perPageIndicator@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh707, Lloh708
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingMainView currentSetting]
"-[ARIEditingMainView currentSetting]": ; @"\01-[ARIEditingMainView currentSetting]"
	.cfi_startproc
; %bb.0:
Lloh709:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._currentSetting@PAGE
Lloh710:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._currentSetting@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh709, Lloh710
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingMainView setCurrentSetting:]
"-[ARIEditingMainView setCurrentSetting:]": ; @"\01-[ARIEditingMainView setCurrentSetting:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh711:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._currentSetting@PAGE
Lloh712:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._currentSetting@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh711, Lloh712
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingMainView .cxx_destruct]
"-[ARIEditingMainView .cxx_destruct]":  ; @"\01-[ARIEditingMainView .cxx_destruct]"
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
Lloh713:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._currentSetting@PAGE
Lloh714:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._currentSetting@PAGEOFF]
	add	x0, x0, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh715:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._perPageIndicator@PAGE
Lloh716:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._perPageIndicator@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh717:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._currentSettingLabel@PAGE
Lloh718:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._currentSettingLabel@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh719:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._currentControls@PAGE
Lloh720:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._currentControls@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh721:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._matEffect@PAGE
Lloh722:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._matEffect@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh723:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._instructions@PAGE
Lloh724:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._instructions@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh725:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._xButton@PAGE
Lloh726:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._xButton@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh727:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._perPage@PAGE
Lloh728:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._perPage@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh729:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._reset@PAGE
Lloh730:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._reset@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh731:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._collection@PAGE
Lloh732:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._collection@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh733:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._heightAnchor@PAGE
Lloh734:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._heightAnchor@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh735:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._topAnchor@PAGE
Lloh736:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._topAnchor@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh737:
	adrp	x8, _OBJC_IVAR_$_ARIEditingMainView._validsettingsForTarget@PAGE
Lloh738:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingMainView._validsettingsForTarget@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp12
	brk	#0xc471
Ltmp12:
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh737, Lloh738
	.loh AdrpLdr	Lloh735, Lloh736
	.loh AdrpLdr	Lloh733, Lloh734
	.loh AdrpLdr	Lloh731, Lloh732
	.loh AdrpLdr	Lloh729, Lloh730
	.loh AdrpLdr	Lloh727, Lloh728
	.loh AdrpLdr	Lloh725, Lloh726
	.loh AdrpLdr	Lloh723, Lloh724
	.loh AdrpLdr	Lloh721, Lloh722
	.loh AdrpLdr	Lloh719, Lloh720
	.loh AdrpLdr	Lloh717, Lloh718
	.loh AdrpLdr	Lloh715, Lloh716
	.loh AdrpLdr	Lloh713, Lloh714
	.cfi_endproc
                                        ; -- End function
	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_ARIEditingMainView ; @"OBJC_CLASS_$_ARIEditingMainView"
	.p2align	3, 0x0
_OBJC_CLASS_$_ARIEditingMainView:
	.quad	_OBJC_METACLASS_$_ARIEditingMainView@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_ARIEditingMainView@AUTH(da,25080,addr)

	.section	__DATA,__objc_superrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_SUP_REFS_$_"
l_OBJC_CLASSLIST_SUP_REFS_$_:
	.quad	_OBJC_CLASS_$_ARIEditingMainView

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
	.quad	_OBJC_CLASS_$_ARITweakManager

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1:                ; @OBJC_METH_VAR_NAME_.1
	.asciz	"sharedInstance"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.2
_OBJC_SELECTOR_REFERENCES_.2:
	.quad	l_OBJC_METH_VAR_NAME_.1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.3:                ; @OBJC_METH_VAR_NAME_.3
	.asciz	"editorSettingsKeys"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.4
_OBJC_SELECTOR_REFERENCES_.4:
	.quad	l_OBJC_METH_VAR_NAME_.3

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.5"
_OBJC_CLASSLIST_REFERENCES_$_.5:
	.quad	_OBJC_CLASS_$_NSMutableArray

	.private_extern	_OBJC_IVAR_$_ARIEditingMainView._validsettingsForTarget ; @"OBJC_IVAR_$_ARIEditingMainView._validsettingsForTarget"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIEditingMainView._validsettingsForTarget
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditingMainView._validsettingsForTarget:
	.long	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.6:                ; @OBJC_METH_VAR_NAME_.6
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.7
_OBJC_SELECTOR_REFERENCES_.7:
	.quad	l_OBJC_METH_VAR_NAME_.6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.8:                ; @OBJC_METH_VAR_NAME_.8
	.asciz	"hasPrefix:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.9
_OBJC_SELECTOR_REFERENCES_.9:
	.quad	l_OBJC_METH_VAR_NAME_.8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.10:               ; @OBJC_METH_VAR_NAME_.10
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.11
_OBJC_SELECTOR_REFERENCES_.11:
	.quad	l_OBJC_METH_VAR_NAME_.10

	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"showTooltips"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	12                              ; 0xc

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.12:               ; @OBJC_METH_VAR_NAME_.12
	.asciz	"boolValueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.13
_OBJC_SELECTOR_REFERENCES_.13:
	.quad	l_OBJC_METH_VAR_NAME_.12

	.private_extern	_OBJC_IVAR_$_ARIEditingMainView._showTooltips ; @"OBJC_IVAR_$_ARIEditingMainView._showTooltips"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIEditingMainView._showTooltips
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditingMainView._showTooltips:
	.long	72                              ; 0x48

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.14:               ; @OBJC_METH_VAR_NAME_.14
	.asciz	"layer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.15
_OBJC_SELECTOR_REFERENCES_.15:
	.quad	l_OBJC_METH_VAR_NAME_.14

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.16:               ; @OBJC_METH_VAR_NAME_.16
	.asciz	"setCornerRadius:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.17
_OBJC_SELECTOR_REFERENCES_.17:
	.quad	l_OBJC_METH_VAR_NAME_.16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.18:               ; @OBJC_METH_VAR_NAME_.18
	.asciz	"setCornerCurve:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.19
_OBJC_SELECTOR_REFERENCES_.19:
	.quad	l_OBJC_METH_VAR_NAME_.18

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.20:               ; @OBJC_METH_VAR_NAME_.20
	.asciz	"setShadowOpacity:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.21
_OBJC_SELECTOR_REFERENCES_.21:
	.quad	l_OBJC_METH_VAR_NAME_.20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.22:               ; @OBJC_METH_VAR_NAME_.22
	.asciz	"setShadowOffset:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.23
_OBJC_SELECTOR_REFERENCES_.23:
	.quad	l_OBJC_METH_VAR_NAME_.22

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.24:               ; @OBJC_METH_VAR_NAME_.24
	.asciz	"setShadowRadius:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.25
_OBJC_SELECTOR_REFERENCES_.25:
	.quad	l_OBJC_METH_VAR_NAME_.24

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.26:               ; @OBJC_METH_VAR_NAME_.26
	.asciz	"setTranslatesAutoresizingMaskIntoConstraints:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.27
_OBJC_SELECTOR_REFERENCES_.27:
	.quad	l_OBJC_METH_VAR_NAME_.26

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.28"
_OBJC_CLASSLIST_REFERENCES_$_.28:
	.quad	_OBJC_CLASS_$_UIScreen

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.29:               ; @OBJC_METH_VAR_NAME_.29
	.asciz	"mainScreen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.30
_OBJC_SELECTOR_REFERENCES_.30:
	.quad	l_OBJC_METH_VAR_NAME_.29

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.31:               ; @OBJC_METH_VAR_NAME_.31
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.32
_OBJC_SELECTOR_REFERENCES_.32:
	.quad	l_OBJC_METH_VAR_NAME_.31

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.33:               ; @OBJC_METH_VAR_NAME_.33
	.asciz	"heightAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.34
_OBJC_SELECTOR_REFERENCES_.34:
	.quad	l_OBJC_METH_VAR_NAME_.33

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.35:               ; @OBJC_METH_VAR_NAME_.35
	.asciz	"getBaseHeight"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.36
_OBJC_SELECTOR_REFERENCES_.36:
	.quad	l_OBJC_METH_VAR_NAME_.35

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.37:               ; @OBJC_METH_VAR_NAME_.37
	.asciz	"constraintEqualToConstant:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.38
_OBJC_SELECTOR_REFERENCES_.38:
	.quad	l_OBJC_METH_VAR_NAME_.37

	.private_extern	_OBJC_IVAR_$_ARIEditingMainView._heightAnchor ; @"OBJC_IVAR_$_ARIEditingMainView._heightAnchor"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIEditingMainView._heightAnchor
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditingMainView._heightAnchor:
	.long	24                              ; 0x18

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.39"
_OBJC_CLASSLIST_REFERENCES_$_.39:
	.quad	_OBJC_CLASS_$_NSLayoutConstraint

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.40:               ; @OBJC_METH_VAR_NAME_.40
	.asciz	"widthAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.41
_OBJC_SELECTOR_REFERENCES_.41:
	.quad	l_OBJC_METH_VAR_NAME_.40

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.42"
_OBJC_CLASSLIST_REFERENCES_$_.42:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.43:               ; @OBJC_METH_VAR_NAME_.43
	.asciz	"arrayWithObjects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.44
_OBJC_SELECTOR_REFERENCES_.44:
	.quad	l_OBJC_METH_VAR_NAME_.43

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.45:               ; @OBJC_METH_VAR_NAME_.45
	.asciz	"activateConstraints:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.46
_OBJC_SELECTOR_REFERENCES_.46:
	.quad	l_OBJC_METH_VAR_NAME_.45

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.47"
_OBJC_CLASSLIST_REFERENCES_$_.47:
	.quad	_OBJC_CLASS_$_UIVisualEffectView

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.48"
_OBJC_CLASSLIST_REFERENCES_$_.48:
	.quad	_OBJC_CLASS_$_UIBlurEffect

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.49:               ; @OBJC_METH_VAR_NAME_.49
	.asciz	"effectWithStyle:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.50
_OBJC_SELECTOR_REFERENCES_.50:
	.quad	l_OBJC_METH_VAR_NAME_.49

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.51:               ; @OBJC_METH_VAR_NAME_.51
	.asciz	"initWithEffect:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.52
_OBJC_SELECTOR_REFERENCES_.52:
	.quad	l_OBJC_METH_VAR_NAME_.51

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.53:               ; @OBJC_METH_VAR_NAME_.53
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.54
_OBJC_SELECTOR_REFERENCES_.54:
	.quad	l_OBJC_METH_VAR_NAME_.53

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.55:               ; @OBJC_METH_VAR_NAME_.55
	.asciz	"constraintEqualToAnchor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.56
_OBJC_SELECTOR_REFERENCES_.56:
	.quad	l_OBJC_METH_VAR_NAME_.55

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.57:               ; @OBJC_METH_VAR_NAME_.57
	.asciz	"centerXAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.58
_OBJC_SELECTOR_REFERENCES_.58:
	.quad	l_OBJC_METH_VAR_NAME_.57

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.59:               ; @OBJC_METH_VAR_NAME_.59
	.asciz	"centerYAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.60
_OBJC_SELECTOR_REFERENCES_.60:
	.quad	l_OBJC_METH_VAR_NAME_.59

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.61:               ; @OBJC_METH_VAR_NAME_.61
	.asciz	"setMasksToBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.62
_OBJC_SELECTOR_REFERENCES_.62:
	.quad	l_OBJC_METH_VAR_NAME_.61

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.63:               ; @OBJC_METH_VAR_NAME_.63
	.asciz	"setMatEffect:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.64
_OBJC_SELECTOR_REFERENCES_.64:
	.quad	l_OBJC_METH_VAR_NAME_.63

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.65"
_OBJC_CLASSLIST_REFERENCES_$_.65:
	.quad	_OBJC_CLASS_$_UILabel

	.section	__TEXT,__cstring,cstring_literals
l_.str.67:                              ; @.str.67
	.asciz	"Choose a setting"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.68
l__unnamed_cfstring_.68:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.67
	.quad	16                              ; 0x10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.69:               ; @OBJC_METH_VAR_NAME_.69
	.asciz	"setText:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.70
_OBJC_SELECTOR_REFERENCES_.70:
	.quad	l_OBJC_METH_VAR_NAME_.69

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.71"
_OBJC_CLASSLIST_REFERENCES_$_.71:
	.quad	_OBJC_CLASS_$_UIFont

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.72:               ; @OBJC_METH_VAR_NAME_.72
	.asciz	"systemFontOfSize:weight:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.73
_OBJC_SELECTOR_REFERENCES_.73:
	.quad	l_OBJC_METH_VAR_NAME_.72

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.74:               ; @OBJC_METH_VAR_NAME_.74
	.asciz	"setFont:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.75
_OBJC_SELECTOR_REFERENCES_.75:
	.quad	l_OBJC_METH_VAR_NAME_.74

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.76:               ; @OBJC_METH_VAR_NAME_.76
	.asciz	"setTextAlignment:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.77
_OBJC_SELECTOR_REFERENCES_.77:
	.quad	l_OBJC_METH_VAR_NAME_.76

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.78:               ; @OBJC_METH_VAR_NAME_.78
	.asciz	"setNumberOfLines:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.79
_OBJC_SELECTOR_REFERENCES_.79:
	.quad	l_OBJC_METH_VAR_NAME_.78

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.80:               ; @OBJC_METH_VAR_NAME_.80
	.asciz	"setAdjustsFontSizeToFitWidth:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.81
_OBJC_SELECTOR_REFERENCES_.81:
	.quad	l_OBJC_METH_VAR_NAME_.80

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.82:               ; @OBJC_METH_VAR_NAME_.82
	.asciz	"setMinimumScaleFactor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.83
_OBJC_SELECTOR_REFERENCES_.83:
	.quad	l_OBJC_METH_VAR_NAME_.82

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.84:               ; @OBJC_METH_VAR_NAME_.84
	.asciz	"constraintEqualToAnchor:constant:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.85
_OBJC_SELECTOR_REFERENCES_.85:
	.quad	l_OBJC_METH_VAR_NAME_.84

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.86:               ; @OBJC_METH_VAR_NAME_.86
	.asciz	"topAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.87
_OBJC_SELECTOR_REFERENCES_.87:
	.quad	l_OBJC_METH_VAR_NAME_.86

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.88:               ; @OBJC_METH_VAR_NAME_.88
	.asciz	"setCurrentSettingLabel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.89
_OBJC_SELECTOR_REFERENCES_.89:
	.quad	l_OBJC_METH_VAR_NAME_.88

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.90:               ; @OBJC_METH_VAR_NAME_.90
	.asciz	"currentSettingLabel"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.91
_OBJC_SELECTOR_REFERENCES_.91:
	.quad	l_OBJC_METH_VAR_NAME_.90

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.92:               ; @OBJC_METH_VAR_NAME_.92
	.asciz	"bottomAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.93
_OBJC_SELECTOR_REFERENCES_.93:
	.quad	l_OBJC_METH_VAR_NAME_.92

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.94:               ; @OBJC_METH_VAR_NAME_.94
	.asciz	"setPerPageIndicator:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.95
_OBJC_SELECTOR_REFERENCES_.95:
	.quad	l_OBJC_METH_VAR_NAME_.94

	.private_extern	_OBJC_IVAR_$_ARIEditingMainView._instructions ; @"OBJC_IVAR_$_ARIEditingMainView._instructions"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIEditingMainView._instructions
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditingMainView._instructions:
	.long	64                              ; 0x40

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.96:               ; @OBJC_METH_VAR_NAME_.96
	.asciz	"setLineBreakMode:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.97
_OBJC_SELECTOR_REFERENCES_.97:
	.quad	l_OBJC_METH_VAR_NAME_.96

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.98:               ; @OBJC_METH_VAR_NAME_.98
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.99
_OBJC_SELECTOR_REFERENCES_.99:
	.quad	l_OBJC_METH_VAR_NAME_.98

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.100"
_OBJC_CLASSLIST_REFERENCES_$_.100:
	.quad	_OBJC_CLASS_$_UIImageView

	.private_extern	_OBJC_IVAR_$_ARIEditingMainView._xButton ; @"OBJC_IVAR_$_ARIEditingMainView._xButton"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIEditingMainView._xButton
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditingMainView._xButton:
	.long	56                              ; 0x38

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.101:              ; @OBJC_METH_VAR_NAME_.101
	.asciz	"setContentMode:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.102
_OBJC_SELECTOR_REFERENCES_.102:
	.quad	l_OBJC_METH_VAR_NAME_.101

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.103:              ; @OBJC_METH_VAR_NAME_.103
	.asciz	"trailingAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.104
_OBJC_SELECTOR_REFERENCES_.104:
	.quad	l_OBJC_METH_VAR_NAME_.103

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.105"
_OBJC_CLASSLIST_REFERENCES_$_.105:
	.quad	_OBJC_CLASS_$_UIImage

	.section	__TEXT,__cstring,cstring_literals
l_.str.107:                             ; @.str.107
	.asciz	"xmark"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.108
l__unnamed_cfstring_.108:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.107
	.quad	5                               ; 0x5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.109:              ; @OBJC_METH_VAR_NAME_.109
	.asciz	"systemImageNamed:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.110
_OBJC_SELECTOR_REFERENCES_.110:
	.quad	l_OBJC_METH_VAR_NAME_.109

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.111:              ; @OBJC_METH_VAR_NAME_.111
	.asciz	"setImage:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.112
_OBJC_SELECTOR_REFERENCES_.112:
	.quad	l_OBJC_METH_VAR_NAME_.111

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.113"
_OBJC_CLASSLIST_REFERENCES_$_.113:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.114:              ; @OBJC_METH_VAR_NAME_.114
	.asciz	"labelColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.115
_OBJC_SELECTOR_REFERENCES_.115:
	.quad	l_OBJC_METH_VAR_NAME_.114

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.116:              ; @OBJC_METH_VAR_NAME_.116
	.asciz	"setTintColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.117
_OBJC_SELECTOR_REFERENCES_.117:
	.quad	l_OBJC_METH_VAR_NAME_.116

	.private_extern	_OBJC_IVAR_$_ARIEditingMainView._reset ; @"OBJC_IVAR_$_ARIEditingMainView._reset"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIEditingMainView._reset
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditingMainView._reset:
	.long	40                              ; 0x28

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.118:              ; @OBJC_METH_VAR_NAME_.118
	.asciz	"leadingAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.119
_OBJC_SELECTOR_REFERENCES_.119:
	.quad	l_OBJC_METH_VAR_NAME_.118

	.section	__TEXT,__cstring,cstring_literals
l_.str.121:                             ; @.str.121
	.asciz	"gobackward"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.122
l__unnamed_cfstring_.122:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.121
	.quad	10                              ; 0xa

	.private_extern	_OBJC_IVAR_$_ARIEditingMainView._perPage ; @"OBJC_IVAR_$_ARIEditingMainView._perPage"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIEditingMainView._perPage
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditingMainView._perPage:
	.long	48                              ; 0x30

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.123:              ; @OBJC_METH_VAR_NAME_.123
	.asciz	"setAlpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.124
_OBJC_SELECTOR_REFERENCES_.124:
	.quad	l_OBJC_METH_VAR_NAME_.123

	.section	__TEXT,__cstring,cstring_literals
l_.str.126:                             ; @.str.126
	.asciz	"dock"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.127
l__unnamed_cfstring_.127:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.126
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.128:              ; @OBJC_METH_VAR_NAME_.128
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.129
_OBJC_SELECTOR_REFERENCES_.129:
	.quad	l_OBJC_METH_VAR_NAME_.128

	.section	__TEXT,__cstring,cstring_literals
l_.str.131:                             ; @.str.131
	.asciz	"pagedot"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.132
l__unnamed_cfstring_.132:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.131
	.quad	7                               ; 0x7

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.133"
_OBJC_CLASSLIST_REFERENCES_$_.133:
	.quad	_OBJC_CLASS_$_UITapGestureRecognizer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.134:              ; @OBJC_METH_VAR_NAME_.134
	.asciz	"closeButtonTapped:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.135
_OBJC_SELECTOR_REFERENCES_.135:
	.quad	l_OBJC_METH_VAR_NAME_.134

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.136:              ; @OBJC_METH_VAR_NAME_.136
	.asciz	"initWithTarget:action:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.137
_OBJC_SELECTOR_REFERENCES_.137:
	.quad	l_OBJC_METH_VAR_NAME_.136

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.138:              ; @OBJC_METH_VAR_NAME_.138
	.asciz	"addGestureRecognizer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.139
_OBJC_SELECTOR_REFERENCES_.139:
	.quad	l_OBJC_METH_VAR_NAME_.138

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.140:              ; @OBJC_METH_VAR_NAME_.140
	.asciz	"setUserInteractionEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.141
_OBJC_SELECTOR_REFERENCES_.141:
	.quad	l_OBJC_METH_VAR_NAME_.140

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.142:              ; @OBJC_METH_VAR_NAME_.142
	.asciz	"resetSetting:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.143
_OBJC_SELECTOR_REFERENCES_.143:
	.quad	l_OBJC_METH_VAR_NAME_.142

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.144:              ; @OBJC_METH_VAR_NAME_.144
	.asciz	"toggleOptionsView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.145
_OBJC_SELECTOR_REFERENCES_.145:
	.quad	l_OBJC_METH_VAR_NAME_.144

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.146:              ; @OBJC_METH_VAR_NAME_.146
	.asciz	"handePerPageTap:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.147
_OBJC_SELECTOR_REFERENCES_.147:
	.quad	l_OBJC_METH_VAR_NAME_.146

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.148"
_OBJC_CLASSLIST_REFERENCES_$_.148:
	.quad	_OBJC_CLASS_$_UIPanGestureRecognizer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.149:              ; @OBJC_METH_VAR_NAME_.149
	.asciz	"updateForPan:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.150
_OBJC_SELECTOR_REFERENCES_.150:
	.quad	l_OBJC_METH_VAR_NAME_.149

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.151"
_OBJC_CLASSLIST_REFERENCES_$_.151:
	.quad	_OBJC_CLASS_$_NSNotificationCenter

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.152:              ; @OBJC_METH_VAR_NAME_.152
	.asciz	"defaultCenter"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.153
_OBJC_SELECTOR_REFERENCES_.153:
	.quad	l_OBJC_METH_VAR_NAME_.152

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.154:              ; @OBJC_METH_VAR_NAME_.154
	.asciz	"keyboardWillShow:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.155
_OBJC_SELECTOR_REFERENCES_.155:
	.quad	l_OBJC_METH_VAR_NAME_.154

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.156:              ; @OBJC_METH_VAR_NAME_.156
	.asciz	"addObserver:selector:name:object:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.157
_OBJC_SELECTOR_REFERENCES_.157:
	.quad	l_OBJC_METH_VAR_NAME_.156

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.158:              ; @OBJC_METH_VAR_NAME_.158
	.asciz	"keyboardDidHide:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.159
_OBJC_SELECTOR_REFERENCES_.159:
	.quad	l_OBJC_METH_VAR_NAME_.158

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.160:              ; @OBJC_METH_VAR_NAME_.160
	.asciz	"updateIsSingleListView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.161
_OBJC_SELECTOR_REFERENCES_.161:
	.quad	l_OBJC_METH_VAR_NAME_.160

	.section	__TEXT,__cstring,cstring_literals
l_.str.163:                             ; @.str.163
	.asciz	"dock_columns"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.164
l__unnamed_cfstring_.164:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.163
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.166:                             ; @.str.166
	.asciz	"dock_rows"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.167
l__unnamed_cfstring_.167:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.166
	.quad	9                               ; 0x9

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.168"
_OBJC_CLASSLIST_REFERENCES_$_.168:
	.quad	_OBJC_CLASS_$_ARIEditManager

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.169:              ; @OBJC_METH_VAR_NAME_.169
	.asciz	"setDockLayoutQueued"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.170
_OBJC_SELECTOR_REFERENCES_.170:
	.quad	l_OBJC_METH_VAR_NAME_.169

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.171:              ; @OBJC_METH_VAR_NAME_.171
	.asciz	"setCurrentSetting:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.172
_OBJC_SELECTOR_REFERENCES_.172:
	.quad	l_OBJC_METH_VAR_NAME_.171

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.173:              ; @OBJC_METH_VAR_NAME_.173
	.asciz	"getSettingByKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.174
_OBJC_SELECTOR_REFERENCES_.174:
	.quad	l_OBJC_METH_VAR_NAME_.173

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.175:              ; @OBJC_METH_VAR_NAME_.175
	.asciz	"translation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.176
_OBJC_SELECTOR_REFERENCES_.176:
	.quad	l_OBJC_METH_VAR_NAME_.175

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.177:              ; @OBJC_METH_VAR_NAME_.177
	.asciz	"currentControls"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.178
_OBJC_SELECTOR_REFERENCES_.178:
	.quad	l_OBJC_METH_VAR_NAME_.177

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.179"
_OBJC_CLASSLIST_REFERENCES_$_.179:
	.quad	_OBJC_CLASS_$_ARIEditingControlsView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.180:              ; @OBJC_METH_VAR_NAME_.180
	.asciz	"initWithTargetSetting:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.181
_OBJC_SELECTOR_REFERENCES_.181:
	.quad	l_OBJC_METH_VAR_NAME_.180

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.182:              ; @OBJC_METH_VAR_NAME_.182
	.asciz	"layoutIfNeeded"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.183
_OBJC_SELECTOR_REFERENCES_.183:
	.quad	l_OBJC_METH_VAR_NAME_.182

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.184:              ; @OBJC_METH_VAR_NAME_.184
	.asciz	"setCurrentControls:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.185
_OBJC_SELECTOR_REFERENCES_.185:
	.quad	l_OBJC_METH_VAR_NAME_.184

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.186:              ; @OBJC_METH_VAR_NAME_.186
	.asciz	"setupForSettingKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.187
_OBJC_SELECTOR_REFERENCES_.187:
	.quad	l_OBJC_METH_VAR_NAME_.186

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.188:              ; @OBJC_METH_VAR_NAME_.188
	.asciz	"didMoveToSuperview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.189
_OBJC_SELECTOR_REFERENCES_.189:
	.quad	l_OBJC_METH_VAR_NAME_.188

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.190:              ; @OBJC_METH_VAR_NAME_.190
	.asciz	"superview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.191
_OBJC_SELECTOR_REFERENCES_.191:
	.quad	l_OBJC_METH_VAR_NAME_.190

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.192:              ; @OBJC_METH_VAR_NAME_.192
	.asciz	"_resetEditorSpace"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.193
_OBJC_SELECTOR_REFERENCES_.193:
	.quad	l_OBJC_METH_VAR_NAME_.192

	.section	__TEXT,__cstring,cstring_literals
l_.str.195:                             ; @.str.195
	.asciz	"editorOpenFrom"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.196
l__unnamed_cfstring_.196:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.195
	.quad	14                              ; 0xe

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.197:              ; @OBJC_METH_VAR_NAME_.197
	.asciz	"intValueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.198
_OBJC_SELECTOR_REFERENCES_.198:
	.quad	l_OBJC_METH_VAR_NAME_.197

	.private_extern	_OBJC_IVAR_$_ARIEditingMainView._editorSpace ; @"OBJC_IVAR_$_ARIEditingMainView._editorSpace"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIEditingMainView._editorSpace
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditingMainView._editorSpace:
	.long	88                              ; 0x58

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.199:              ; @OBJC_METH_VAR_NAME_.199
	.asciz	"constant"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.200
_OBJC_SELECTOR_REFERENCES_.200:
	.quad	l_OBJC_METH_VAR_NAME_.199

	.private_extern	_OBJC_IVAR_$_ARIEditingMainView._topAnchor ; @"OBJC_IVAR_$_ARIEditingMainView._topAnchor"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIEditingMainView._topAnchor
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditingMainView._topAnchor:
	.long	16                              ; 0x10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.201:              ; @OBJC_METH_VAR_NAME_.201
	.asciz	"setActive:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.202
_OBJC_SELECTOR_REFERENCES_.202:
	.quad	l_OBJC_METH_VAR_NAME_.201

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.203:              ; @OBJC_METH_VAR_NAME_.203
	.asciz	"userInfo"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.204
_OBJC_SELECTOR_REFERENCES_.204:
	.quad	l_OBJC_METH_VAR_NAME_.203

	.section	__TEXT,__cstring,cstring_literals
l_.str.206:                             ; @.str.206
	.asciz	"UIKeyboardFrameEndUserInfoKey"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.207
l__unnamed_cfstring_.207:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.206
	.quad	29                              ; 0x1d

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.208:              ; @OBJC_METH_VAR_NAME_.208
	.asciz	"objectForKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.209
_OBJC_SELECTOR_REFERENCES_.209:
	.quad	l_OBJC_METH_VAR_NAME_.208

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.210:              ; @OBJC_METH_VAR_NAME_.210
	.asciz	"CGRectValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.211
_OBJC_SELECTOR_REFERENCES_.211:
	.quad	l_OBJC_METH_VAR_NAME_.210

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.212:              ; @OBJC_METH_VAR_NAME_.212
	.asciz	"setEditorSpace:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.213
_OBJC_SELECTOR_REFERENCES_.213:
	.quad	l_OBJC_METH_VAR_NAME_.212

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.214:              ; @OBJC_METH_VAR_NAME_.214
	.asciz	"state"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.215
_OBJC_SELECTOR_REFERENCES_.215:
	.quad	l_OBJC_METH_VAR_NAME_.214

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.216:              ; @OBJC_METH_VAR_NAME_.216
	.asciz	"locationInView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.217
_OBJC_SELECTOR_REFERENCES_.217:
	.quad	l_OBJC_METH_VAR_NAME_.216

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.218:              ; @OBJC_METH_VAR_NAME_.218
	.asciz	"frame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.219
_OBJC_SELECTOR_REFERENCES_.219:
	.quad	l_OBJC_METH_VAR_NAME_.218

	.private_extern	_OBJC_IVAR_$_ARIEditingMainView._panTouchdownOffset ; @"OBJC_IVAR_$_ARIEditingMainView._panTouchdownOffset"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIEditingMainView._panTouchdownOffset
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditingMainView._panTouchdownOffset:
	.long	80                              ; 0x50

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.220:              ; @OBJC_METH_VAR_NAME_.220
	.asciz	"_animateToPosition:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.221
_OBJC_SELECTOR_REFERENCES_.221:
	.quad	l_OBJC_METH_VAR_NAME_.220

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.222"
_OBJC_CLASSLIST_REFERENCES_$_.222:
	.quad	_OBJC_CLASS_$_UIView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.223:              ; @OBJC_METH_VAR_NAME_.223
	.asciz	"setConstant:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.224
_OBJC_SELECTOR_REFERENCES_.224:
	.quad	l_OBJC_METH_VAR_NAME_.223

	.section	__TEXT,__cstring,cstring_literals
l_.str.225:                             ; @.str.225
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_48_e8_32s_e5_v8?0l" ; @"__block_descriptor_48_e8_32s_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_48_e8_32s_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_48_e8_32s_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_48_e8_32s_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	48                              ; 0x30
	.quad	___copy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	l_.str.225
	.quad	256                             ; 0x100

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.226:              ; @OBJC_METH_VAR_NAME_.226
	.asciz	"animateWithDuration:animations:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.227
_OBJC_SELECTOR_REFERENCES_.227:
	.quad	l_OBJC_METH_VAR_NAME_.226

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.228:              ; @OBJC_METH_VAR_NAME_.228
	.asciz	"feedbackForButton"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.229
_OBJC_SELECTOR_REFERENCES_.229:
	.quad	l_OBJC_METH_VAR_NAME_.228

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.230:              ; @OBJC_METH_VAR_NAME_.230
	.asciz	"toggleEditView:withTargetLocation:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.231
_OBJC_SELECTOR_REFERENCES_.231:
	.quad	l_OBJC_METH_VAR_NAME_.230

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.232:              ; @OBJC_METH_VAR_NAME_.232
	.asciz	"currentSetting"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.233
_OBJC_SELECTOR_REFERENCES_.233:
	.quad	l_OBJC_METH_VAR_NAME_.232

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.234:              ; @OBJC_METH_VAR_NAME_.234
	.asciz	"currentIconListViewIfSinglePage"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.235
_OBJC_SELECTOR_REFERENCES_.235:
	.quad	l_OBJC_METH_VAR_NAME_.234

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.236:              ; @OBJC_METH_VAR_NAME_.236
	.asciz	"resetValueForKey:forListView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.237
_OBJC_SELECTOR_REFERENCES_.237:
	.quad	l_OBJC_METH_VAR_NAME_.236

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.238:              ; @OBJC_METH_VAR_NAME_.238
	.asciz	"updateSliderValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.239
_OBJC_SELECTOR_REFERENCES_.239:
	.quad	l_OBJC_METH_VAR_NAME_.238

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.240:              ; @OBJC_METH_VAR_NAME_.240
	.asciz	"updateLayoutForEditing:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.241
_OBJC_SELECTOR_REFERENCES_.241:
	.quad	l_OBJC_METH_VAR_NAME_.240

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.242:              ; @OBJC_METH_VAR_NAME_.242
	.asciz	"toggleSingleListMode"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.243
_OBJC_SELECTOR_REFERENCES_.243:
	.quad	l_OBJC_METH_VAR_NAME_.242

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.244:              ; @OBJC_METH_VAR_NAME_.244
	.asciz	"singleListMode"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.245
_OBJC_SELECTOR_REFERENCES_.245:
	.quad	l_OBJC_METH_VAR_NAME_.244

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.246"
_OBJC_CLASSLIST_REFERENCES_$_.246:
	.quad	_OBJC_CLASS_$_NSString

	.section	__TEXT,__cstring,cstring_literals
l_.str.248:                             ; @.str.248
	.asciz	"Page %lu Only"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.249
l__unnamed_cfstring_.249:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.248
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.250:              ; @OBJC_METH_VAR_NAME_.250
	.asciz	"indexOfListView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.251
_OBJC_SELECTOR_REFERENCES_.251:
	.quad	l_OBJC_METH_VAR_NAME_.250

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.252:              ; @OBJC_METH_VAR_NAME_.252
	.asciz	"stringWithFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.253
_OBJC_SELECTOR_REFERENCES_.253:
	.quad	l_OBJC_METH_VAR_NAME_.252

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.254:              ; @OBJC_METH_VAR_NAME_.254
	.asciz	"perPageIndicator"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.255
_OBJC_SELECTOR_REFERENCES_.255:
	.quad	l_OBJC_METH_VAR_NAME_.254

	.section	__TEXT,__cstring,cstring_literals
l_.str.257:                             ; @.str.257
	.asciz	"doc.fill"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.258
l__unnamed_cfstring_.258:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.257
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.260:                             ; @.str.260
	.space	1

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.261
l__unnamed_cfstring_.261:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.260
	.quad	0                               ; 0x0

	.section	__TEXT,__cstring,cstring_literals
l_.str.263:                             ; @.str.263
	.asciz	"doc"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.264
l__unnamed_cfstring_.264:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.263
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.266:                             ; @.str.266
	.asciz	"Click the page icon to edit this page only"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.267
l__unnamed_cfstring_.267:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.266
	.quad	42                              ; 0x2a

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.268:              ; @OBJC_METH_VAR_NAME_.268
	.asciz	"endTextEntry"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.269
_OBJC_SELECTOR_REFERENCES_.269:
	.quad	l_OBJC_METH_VAR_NAME_.268

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.270"
_OBJC_CLASSLIST_REFERENCES_$_.270:
	.quad	_OBJC_CLASS_$_ARISettingCollectionViewHost

	.private_extern	_OBJC_IVAR_$_ARIEditingMainView._collection ; @"OBJC_IVAR_$_ARIEditingMainView._collection"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIEditingMainView._collection
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditingMainView._collection:
	.long	32                              ; 0x20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.271:              ; @OBJC_METH_VAR_NAME_.271
	.asciz	"setupGradient"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.272
_OBJC_SELECTOR_REFERENCES_.272:
	.quad	l_OBJC_METH_VAR_NAME_.271

	.private_extern	"___block_descriptor_40_e8_32s_e5_v8?0l" ; @"__block_descriptor_40_e8_32s_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_40_e8_32s_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_40_e8_32s_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_40_e8_32s_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	40                              ; 0x28
	.quad	___copy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	l_.str.225
	.quad	256                             ; 0x100

	.section	__TEXT,__cstring,cstring_literals
l_.str.276:                             ; @.str.276
	.asciz	"Click the label at the top to go back"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.277
l__unnamed_cfstring_.277:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.276
	.quad	37                              ; 0x25

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.279:              ; @OBJC_METH_VAR_NAME_.279
	.asciz	"removeFromSuperview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.280
_OBJC_SELECTOR_REFERENCES_.280:
	.quad	l_OBJC_METH_VAR_NAME_.279

	.section	__TEXT,__cstring,cstring_literals
l_.str.281:                             ; @.str.281
	.asciz	"v12@?0B8"

	.private_extern	"___block_descriptor_40_e8_32s_e8_v12?0B8l" ; @"__block_descriptor_40_e8_32s_e8_v12\01?0B8l"
	.section	__DATA,__const
	.globl	"___block_descriptor_40_e8_32s_e8_v12?0B8l"
	.weak_def_can_be_hidden	"___block_descriptor_40_e8_32s_e8_v12?0B8l"
	.p2align	3, 0x0
"___block_descriptor_40_e8_32s_e8_v12?0B8l":
	.quad	0                               ; 0x0
	.quad	40                              ; 0x28
	.quad	___copy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	l_.str.281
	.quad	256                             ; 0x100

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.284:              ; @OBJC_METH_VAR_NAME_.284
	.asciz	"animateWithDuration:animations:completion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.285
_OBJC_SELECTOR_REFERENCES_.285:
	.quad	l_OBJC_METH_VAR_NAME_.284

	.private_extern	_OBJC_IVAR_$_ARIEditingMainView._matEffect ; @"OBJC_IVAR_$_ARIEditingMainView._matEffect"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIEditingMainView._matEffect
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditingMainView._matEffect:
	.long	96                              ; 0x60

	.private_extern	_OBJC_IVAR_$_ARIEditingMainView._currentControls ; @"OBJC_IVAR_$_ARIEditingMainView._currentControls"
	.globl	_OBJC_IVAR_$_ARIEditingMainView._currentControls
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditingMainView._currentControls:
	.long	104                             ; 0x68

	.private_extern	_OBJC_IVAR_$_ARIEditingMainView._currentSettingLabel ; @"OBJC_IVAR_$_ARIEditingMainView._currentSettingLabel"
	.globl	_OBJC_IVAR_$_ARIEditingMainView._currentSettingLabel
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditingMainView._currentSettingLabel:
	.long	112                             ; 0x70

	.private_extern	_OBJC_IVAR_$_ARIEditingMainView._perPageIndicator ; @"OBJC_IVAR_$_ARIEditingMainView._perPageIndicator"
	.globl	_OBJC_IVAR_$_ARIEditingMainView._perPageIndicator
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditingMainView._perPageIndicator:
	.long	120                             ; 0x78

	.private_extern	_OBJC_IVAR_$_ARIEditingMainView._currentSetting ; @"OBJC_IVAR_$_ARIEditingMainView._currentSetting"
	.globl	_OBJC_IVAR_$_ARIEditingMainView._currentSetting
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditingMainView._currentSetting:
	.long	128                             ; 0x80

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_:                     ; @OBJC_CLASS_NAME_
	.asciz	"ARIEditingMainView"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_ARIEditingMainView"
__OBJC_METACLASS_RO_$_ARIEditingMainView:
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
	.globl	_OBJC_METACLASS_$_ARIEditingMainView ; @"OBJC_METACLASS_$_ARIEditingMainView"
	.p2align	3, 0x0
_OBJC_METACLASS_$_ARIEditingMainView:
	.quad	_OBJC_METACLASS_$_NSProxy@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_ARIEditingMainView@AUTH(da,25080,addr)

	.section	__TEXT,__cstring,cstring_literals
l_OBJC_LAYOUT_BITMAP_:                  ; @OBJC_LAYOUT_BITMAP_
	.asciz	"\b5"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.286:              ; @OBJC_METH_VAR_NAME_.286
	.asciz	"initWithTarget:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_:                  ; @OBJC_METH_VAR_TYPE_
	.asciz	"@24@0:8@16"

l_OBJC_METH_VAR_TYPE_.287:              ; @OBJC_METH_VAR_TYPE_.287
	.asciz	"v24@0:8@16"

l_OBJC_METH_VAR_TYPE_.288:              ; @OBJC_METH_VAR_TYPE_.288
	.asciz	"v16@0:8"

l_OBJC_METH_VAR_TYPE_.289:              ; @OBJC_METH_VAR_TYPE_.289
	.asciz	"v24@0:8d16"

l_OBJC_METH_VAR_TYPE_.290:              ; @OBJC_METH_VAR_TYPE_.290
	.asciz	"f16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.291:              ; @OBJC_METH_VAR_NAME_.291
	.asciz	"validsettingsForTarget"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.292:              ; @OBJC_METH_VAR_TYPE_.292
	.asciz	"@16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.293:              ; @OBJC_METH_VAR_NAME_.293
	.asciz	"matEffect"

l_OBJC_METH_VAR_NAME_.294:              ; @OBJC_METH_VAR_NAME_.294
	.asciz	".cxx_destruct"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_ARIEditingMainView"
__OBJC_$_INSTANCE_METHODS_ARIEditingMainView:
	.long	24                              ; 0x18
	.long	27                              ; 0x1b
	.quad	l_OBJC_METH_VAR_NAME_.286
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[ARIEditingMainView initWithTarget:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.186
	.quad	l_OBJC_METH_VAR_TYPE_.287
	.quad	"-[ARIEditingMainView setupForSettingKey:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.188
	.quad	l_OBJC_METH_VAR_TYPE_.288
	.quad	"-[ARIEditingMainView didMoveToSuperview]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.154
	.quad	l_OBJC_METH_VAR_TYPE_.287
	.quad	"-[ARIEditingMainView keyboardWillShow:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.158
	.quad	l_OBJC_METH_VAR_TYPE_.287
	.quad	"-[ARIEditingMainView keyboardDidHide:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.192
	.quad	l_OBJC_METH_VAR_TYPE_.288
	.quad	"-[ARIEditingMainView _resetEditorSpace]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.149
	.quad	l_OBJC_METH_VAR_TYPE_.287
	.quad	"-[ARIEditingMainView updateForPan:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.212
	.quad	l_OBJC_METH_VAR_TYPE_.289
	.quad	"-[ARIEditingMainView setEditorSpace:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.220
	.quad	l_OBJC_METH_VAR_TYPE_.289
	.quad	"-[ARIEditingMainView _animateToPosition:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.134
	.quad	l_OBJC_METH_VAR_TYPE_.287
	.quad	"-[ARIEditingMainView closeButtonTapped:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.142
	.quad	l_OBJC_METH_VAR_TYPE_.287
	.quad	"-[ARIEditingMainView resetSetting:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.146
	.quad	l_OBJC_METH_VAR_TYPE_.287
	.quad	"-[ARIEditingMainView handePerPageTap:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.160
	.quad	l_OBJC_METH_VAR_TYPE_.288
	.quad	"-[ARIEditingMainView updateIsSingleListView]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.144
	.quad	l_OBJC_METH_VAR_TYPE_.287
	.quad	"-[ARIEditingMainView toggleOptionsView:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.35
	.quad	l_OBJC_METH_VAR_TYPE_.290
	.quad	"-[ARIEditingMainView getBaseHeight]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.291
	.quad	l_OBJC_METH_VAR_TYPE_.292
	.quad	"-[ARIEditingMainView validsettingsForTarget]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.293
	.quad	l_OBJC_METH_VAR_TYPE_.292
	.quad	"-[ARIEditingMainView matEffect]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.63
	.quad	l_OBJC_METH_VAR_TYPE_.287
	.quad	"-[ARIEditingMainView setMatEffect:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.177
	.quad	l_OBJC_METH_VAR_TYPE_.292
	.quad	"-[ARIEditingMainView currentControls]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.184
	.quad	l_OBJC_METH_VAR_TYPE_.287
	.quad	"-[ARIEditingMainView setCurrentControls:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.90
	.quad	l_OBJC_METH_VAR_TYPE_.292
	.quad	"-[ARIEditingMainView currentSettingLabel]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.88
	.quad	l_OBJC_METH_VAR_TYPE_.287
	.quad	"-[ARIEditingMainView setCurrentSettingLabel:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.254
	.quad	l_OBJC_METH_VAR_TYPE_.292
	.quad	"-[ARIEditingMainView perPageIndicator]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.94
	.quad	l_OBJC_METH_VAR_TYPE_.287
	.quad	"-[ARIEditingMainView setPerPageIndicator:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.232
	.quad	l_OBJC_METH_VAR_TYPE_.292
	.quad	"-[ARIEditingMainView currentSetting]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.171
	.quad	l_OBJC_METH_VAR_TYPE_.287
	.quad	"-[ARIEditingMainView setCurrentSetting:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.294
	.quad	l_OBJC_METH_VAR_TYPE_.288
	.quad	"-[ARIEditingMainView .cxx_destruct]"@AUTH(ia,0,addr)

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.295:              ; @OBJC_METH_VAR_NAME_.295
	.asciz	"_validsettingsForTarget"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.296:              ; @OBJC_METH_VAR_TYPE_.296
	.asciz	"@\"NSMutableArray\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.297:              ; @OBJC_METH_VAR_NAME_.297
	.asciz	"_topAnchor"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.298:              ; @OBJC_METH_VAR_TYPE_.298
	.asciz	"@\"NSLayoutConstraint\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.299:              ; @OBJC_METH_VAR_NAME_.299
	.asciz	"_heightAnchor"

l_OBJC_METH_VAR_NAME_.300:              ; @OBJC_METH_VAR_NAME_.300
	.asciz	"_collection"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.301:              ; @OBJC_METH_VAR_TYPE_.301
	.asciz	"@\"ARISettingCollectionViewHost\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.302:              ; @OBJC_METH_VAR_NAME_.302
	.asciz	"_reset"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.303:              ; @OBJC_METH_VAR_TYPE_.303
	.asciz	"@\"UIImageView\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.304:              ; @OBJC_METH_VAR_NAME_.304
	.asciz	"_perPage"

l_OBJC_METH_VAR_NAME_.305:              ; @OBJC_METH_VAR_NAME_.305
	.asciz	"_xButton"

l_OBJC_METH_VAR_NAME_.306:              ; @OBJC_METH_VAR_NAME_.306
	.asciz	"_instructions"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.307:              ; @OBJC_METH_VAR_TYPE_.307
	.asciz	"@\"UILabel\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.308:              ; @OBJC_METH_VAR_NAME_.308
	.asciz	"_showTooltips"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.309:              ; @OBJC_METH_VAR_TYPE_.309
	.asciz	"B"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.310:              ; @OBJC_METH_VAR_NAME_.310
	.asciz	"_panTouchdownOffset"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.311:              ; @OBJC_METH_VAR_TYPE_.311
	.asciz	"d"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.312:              ; @OBJC_METH_VAR_NAME_.312
	.asciz	"_editorSpace"

l_OBJC_METH_VAR_NAME_.313:              ; @OBJC_METH_VAR_NAME_.313
	.asciz	"_matEffect"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.314:              ; @OBJC_METH_VAR_TYPE_.314
	.asciz	"@\"UIVisualEffectView\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.315:              ; @OBJC_METH_VAR_NAME_.315
	.asciz	"_currentControls"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.316:              ; @OBJC_METH_VAR_TYPE_.316
	.asciz	"@\"ARIEditingControlsView\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.317:              ; @OBJC_METH_VAR_NAME_.317
	.asciz	"_currentSettingLabel"

l_OBJC_METH_VAR_NAME_.318:              ; @OBJC_METH_VAR_NAME_.318
	.asciz	"_perPageIndicator"

l_OBJC_METH_VAR_NAME_.319:              ; @OBJC_METH_VAR_NAME_.319
	.asciz	"_currentSetting"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.320:              ; @OBJC_METH_VAR_TYPE_.320
	.asciz	"@\"NSString\""

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_VARIABLES_ARIEditingMainView"
__OBJC_$_INSTANCE_VARIABLES_ARIEditingMainView:
	.long	32                              ; 0x20
	.long	16                              ; 0x10
	.quad	_OBJC_IVAR_$_ARIEditingMainView._validsettingsForTarget
	.quad	l_OBJC_METH_VAR_NAME_.295
	.quad	l_OBJC_METH_VAR_TYPE_.296
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIEditingMainView._topAnchor
	.quad	l_OBJC_METH_VAR_NAME_.297
	.quad	l_OBJC_METH_VAR_TYPE_.298
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIEditingMainView._heightAnchor
	.quad	l_OBJC_METH_VAR_NAME_.299
	.quad	l_OBJC_METH_VAR_TYPE_.298
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIEditingMainView._collection
	.quad	l_OBJC_METH_VAR_NAME_.300
	.quad	l_OBJC_METH_VAR_TYPE_.301
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIEditingMainView._reset
	.quad	l_OBJC_METH_VAR_NAME_.302
	.quad	l_OBJC_METH_VAR_TYPE_.303
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIEditingMainView._perPage
	.quad	l_OBJC_METH_VAR_NAME_.304
	.quad	l_OBJC_METH_VAR_TYPE_.303
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIEditingMainView._xButton
	.quad	l_OBJC_METH_VAR_NAME_.305
	.quad	l_OBJC_METH_VAR_TYPE_.303
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIEditingMainView._instructions
	.quad	l_OBJC_METH_VAR_NAME_.306
	.quad	l_OBJC_METH_VAR_TYPE_.307
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIEditingMainView._showTooltips
	.quad	l_OBJC_METH_VAR_NAME_.308
	.quad	l_OBJC_METH_VAR_TYPE_.309
	.long	0                               ; 0x0
	.long	1                               ; 0x1
	.quad	_OBJC_IVAR_$_ARIEditingMainView._panTouchdownOffset
	.quad	l_OBJC_METH_VAR_NAME_.310
	.quad	l_OBJC_METH_VAR_TYPE_.311
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIEditingMainView._editorSpace
	.quad	l_OBJC_METH_VAR_NAME_.312
	.quad	l_OBJC_METH_VAR_TYPE_.311
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIEditingMainView._matEffect
	.quad	l_OBJC_METH_VAR_NAME_.313
	.quad	l_OBJC_METH_VAR_TYPE_.314
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIEditingMainView._currentControls
	.quad	l_OBJC_METH_VAR_NAME_.315
	.quad	l_OBJC_METH_VAR_TYPE_.316
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIEditingMainView._currentSettingLabel
	.quad	l_OBJC_METH_VAR_NAME_.317
	.quad	l_OBJC_METH_VAR_TYPE_.307
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIEditingMainView._perPageIndicator
	.quad	l_OBJC_METH_VAR_NAME_.318
	.quad	l_OBJC_METH_VAR_TYPE_.307
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIEditingMainView._currentSetting
	.quad	l_OBJC_METH_VAR_NAME_.319
	.quad	l_OBJC_METH_VAR_TYPE_.320
	.long	3                               ; 0x3
	.long	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_PROP_NAME_ATTR_:                 ; @OBJC_PROP_NAME_ATTR_
	.asciz	"validsettingsForTarget"

l_OBJC_PROP_NAME_ATTR_.321:             ; @OBJC_PROP_NAME_ATTR_.321
	.asciz	"T@\"NSMutableArray\",R,N,V_validsettingsForTarget"

l_OBJC_PROP_NAME_ATTR_.322:             ; @OBJC_PROP_NAME_ATTR_.322
	.asciz	"matEffect"

l_OBJC_PROP_NAME_ATTR_.323:             ; @OBJC_PROP_NAME_ATTR_.323
	.asciz	"T@\"UIVisualEffectView\",&,N,V_matEffect"

l_OBJC_PROP_NAME_ATTR_.324:             ; @OBJC_PROP_NAME_ATTR_.324
	.asciz	"currentControls"

l_OBJC_PROP_NAME_ATTR_.325:             ; @OBJC_PROP_NAME_ATTR_.325
	.asciz	"T@\"ARIEditingControlsView\",&,N,V_currentControls"

l_OBJC_PROP_NAME_ATTR_.326:             ; @OBJC_PROP_NAME_ATTR_.326
	.asciz	"currentSettingLabel"

l_OBJC_PROP_NAME_ATTR_.327:             ; @OBJC_PROP_NAME_ATTR_.327
	.asciz	"T@\"UILabel\",&,N,V_currentSettingLabel"

l_OBJC_PROP_NAME_ATTR_.328:             ; @OBJC_PROP_NAME_ATTR_.328
	.asciz	"perPageIndicator"

l_OBJC_PROP_NAME_ATTR_.329:             ; @OBJC_PROP_NAME_ATTR_.329
	.asciz	"T@\"UILabel\",&,N,V_perPageIndicator"

l_OBJC_PROP_NAME_ATTR_.330:             ; @OBJC_PROP_NAME_ATTR_.330
	.asciz	"currentSetting"

l_OBJC_PROP_NAME_ATTR_.331:             ; @OBJC_PROP_NAME_ATTR_.331
	.asciz	"T@\"NSString\",&,N,V_currentSetting"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROP_LIST_ARIEditingMainView"
__OBJC_$_PROP_LIST_ARIEditingMainView:
	.long	16                              ; 0x10
	.long	6                               ; 0x6
	.quad	l_OBJC_PROP_NAME_ATTR_
	.quad	l_OBJC_PROP_NAME_ATTR_.321
	.quad	l_OBJC_PROP_NAME_ATTR_.322
	.quad	l_OBJC_PROP_NAME_ATTR_.323
	.quad	l_OBJC_PROP_NAME_ATTR_.324
	.quad	l_OBJC_PROP_NAME_ATTR_.325
	.quad	l_OBJC_PROP_NAME_ATTR_.326
	.quad	l_OBJC_PROP_NAME_ATTR_.327
	.quad	l_OBJC_PROP_NAME_ATTR_.328
	.quad	l_OBJC_PROP_NAME_ATTR_.329
	.quad	l_OBJC_PROP_NAME_ATTR_.330
	.quad	l_OBJC_PROP_NAME_ATTR_.331

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_ARIEditingMainView"
__OBJC_CLASS_RO_$_ARIEditingMainView:
	.long	388                             ; 0x184
	.long	8                               ; 0x8
	.long	136                             ; 0x88
	.space	4
	.quad	l_OBJC_LAYOUT_BITMAP_
	.quad	l_OBJC_CLASS_NAME_
	.quad	__OBJC_$_INSTANCE_METHODS_ARIEditingMainView@AUTH(da,49936,addr)
	.quad	0
	.quad	__OBJC_$_INSTANCE_VARIABLES_ARIEditingMainView
	.quad	0
	.quad	__OBJC_$_PROP_LIST_ARIEditingMainView

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_ARIEditingMainView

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
	.asciz	"ARIEditingMainView"
l_rl_sn_0:
	.asciz	"UIView"
	.section	__DATA,__rl_classes,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_cn_0
	.quad	l_rl_sn_0
	.quad	_OBJC_CLASS_$_ARIEditingMainView
.subsections_via_symbols
