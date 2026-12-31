	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[ARISplashViewController initWithSubtitle:]
lCPI0_0:
	.quad	0x3fd47ae147ae147b              ; double 0.32000000000000001
lCPI0_1:
	.quad	0x3f9eb851eb851eb8              ; double 0.029999999999999999
lCPI0_2:
	.quad	0x3fdf5c28f5c28f5c              ; double 0.48999999999999999
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[ARISplashViewController initWithSubtitle:]": ; @"\01-[ARISplashViewController initWithSubtitle:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #176
	stp	x28, x27, [sp, #80]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #96]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #112]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #128]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #144]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #160]            ; 16-byte Folded Spill
	add	x29, sp, #160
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
	mov	x19, x2
	mov	x20, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x21, x0
Lloh0:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGE
Lloh1:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGEOFF]
	stp	x20, x8, [sp, #64]
Lloh2:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh3:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	add	x0, sp, #64
	bl	_objc_msgSendSuper2
	mov	x20, x0
	cbz	x0, LBB0_6
; %bb.1:
Lloh4:
	adrp	x8, _OBJC_IVAR_$_ARISplashViewController._subtitle@PAGE
Lloh5:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARISplashViewController._subtitle@PAGEOFF]
	add	x0, x20, x8
	stp	x0, x21, [sp, #48]              ; 16-byte Folded Spill
	mov	x1, x19
	bl	_objc_storeStrong
Lloh6:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh7:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	mov	x0, x20
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Lloh8:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh9:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_alloc
	mov	x19, x0
Lloh10:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.3@PAGE
Lloh11:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.3@PAGEOFF]
Lloh12:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.5@PAGE
Lloh13:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.5@PAGEOFF]
	mov	w2, #10                         ; =0xa
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh14:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.7@PAGE
Lloh15:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.7@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
Lloh16:
	adrp	x8, _OBJC_IVAR_$_ARISplashViewController._matEffect@PAGE
Lloh17:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARISplashViewController._matEffect@PAGEOFF]
	add	x19, x20, x8
	ldr	x8, [x19]
	str	x0, [x19]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [x19]
Lloh18:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.9@PAGE
Lloh19:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.9@PAGEOFF]
	mov	x1, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh20:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.10@PAGE
Lloh21:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.10@PAGEOFF]
	bl	_objc_alloc
	mov	x22, x0
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.11@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.11@PAGEOFF]
Lloh22:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.16@PAGE
Lloh23:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.16@PAGEOFF]
Lloh24:
	adrp	x2, l__unnamed_cfstring_.14@PAGE
Lloh25:
	add	x2, x2, l__unnamed_cfstring_.14@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x23, x0
	cbnz	x0, LBB0_3
; %bb.2:
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.11@PAGEOFF]
Lloh26:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh27:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
Lloh28:
	adrp	x2, l__unnamed_cfstring_.19@PAGE
Lloh29:
	add	x2, x2, l__unnamed_cfstring_.19@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
LBB0_3:
Lloh30:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.23@PAGE
Lloh31:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.23@PAGEOFF]
	mov	x0, x22
	mov	x2, x23
	bl	_objc_msgSend
Lloh32:
	adrp	x8, _OBJC_IVAR_$_ARISplashViewController._tweakIcon@PAGE
Lloh33:
	ldrsw	x22, [x8, _OBJC_IVAR_$_ARISplashViewController._tweakIcon@PAGEOFF]
	add	x9, x20, x22
	ldr	x8, [x9]
	str	x0, [x9]
	mov	x0, x8
	bl	_objc_release
	cbnz	x19, LBB0_5
; %bb.4:
	mov	x0, x23
	bl	_objc_release
LBB0_5:
	mov	x0, x19
	bl	_objc_release
	ldr	x0, [x20, x22]
Lloh34:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.25@PAGE
Lloh35:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.25@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh36:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.27@PAGE
Lloh37:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.27@PAGEOFF]
	str	x1, [sp, #40]                   ; 8-byte Folded Spill
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
Lloh38:
	adrp	x8, _kCACornerCurveContinuous@GOTPAGE
Lloh39:
	ldr	x8, [x8, _kCACornerCurveContinuous@GOTPAGEOFF]
Lloh40:
	ldr	x24, [x8]
	str	x24, [sp, #32]                  ; 8-byte Folded Spill
	ldr	x0, [x20, x22]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh41:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.29@PAGE
Lloh42:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.29@PAGEOFF]
	str	x1, [sp, #24]                   ; 8-byte Folded Spill
	mov	x2, x24
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
	ldr	x0, [x20, x22]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh43:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.31@PAGE
Lloh44:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.31@PAGEOFF]
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	fmov	d0, #12.00000000
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
	ldr	x0, [x20, x22]
	mov	x1, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh45:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh46:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	bl	_objc_alloc_init
Lloh47:
	adrp	x8, _OBJC_IVAR_$_ARISplashViewController._tweakLabel@PAGE
Lloh48:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARISplashViewController._tweakLabel@PAGEOFF]
	add	x28, x20, x8
	ldr	x8, [x28]
	str	x0, [x28]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x28]
Lloh49:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.37@PAGE
Lloh50:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.37@PAGEOFF]
Lloh51:
	adrp	x2, l__unnamed_cfstring_.35@PAGE
Lloh52:
	add	x2, x2, l__unnamed_cfstring_.35@PAGEOFF
	mov	x1, x25
	str	x25, [sp, #8]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
	ldr	x0, [x28]
Lloh53:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh54:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
	mov	x1, x26
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.40@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.40@PAGEOFF]
Lloh55:
	adrp	x8, _UIFontWeightBold@GOTPAGE
Lloh56:
	ldr	x8, [x8, _UIFontWeightBold@GOTPAGEOFF]
Lloh57:
	ldr	d1, [x8]
Lloh58:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh59:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
	mov	x8, #4630826316843712512        ; =0x4044000000000000
	fmov	d0, x8
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x0, [x28]
Lloh60:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.44@PAGE
Lloh61:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.44@PAGEOFF]
	mov	x1, x19
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x28]
Lloh62:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.46@PAGE
Lloh63:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.46@PAGEOFF]
	mov	x1, x22
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	ldr	x0, [x28]
	mov	x1, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh64:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh65:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	bl	_objc_alloc_init
Lloh66:
	adrp	x8, _OBJC_IVAR_$_ARISplashViewController._description@PAGE
Lloh67:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARISplashViewController._description@PAGEOFF]
	add	x28, x20, x8
	ldr	x8, [x28]
	str	x0, [x28]
	mov	x0, x8
	bl	_objc_release
	ldr	x8, [sp, #48]                   ; 8-byte Folded Reload
	ldr	x2, [x8]
	ldr	x0, [x28]
	mov	x1, x25
	bl	_objc_msgSend
	ldr	x0, [x28]
	mov	x1, x26
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.40@PAGEOFF]
Lloh68:
	adrp	x8, _UIFontWeightMedium@GOTPAGE
Lloh69:
	ldr	x8, [x8, _UIFontWeightMedium@GOTPAGEOFF]
Lloh70:
	ldr	d1, [x8]
	fmov	d0, #14.00000000
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x0, [x28]
	mov	x1, x19
	mov	x2, x26
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
	ldr	x0, [x28]
	mov	x1, x22
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	ldr	x0, [x28]
	mov	x1, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh71:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.47@PAGE
Lloh72:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.47@PAGEOFF]
Lloh73:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.49@PAGE
Lloh74:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.49@PAGEOFF]
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Lloh75:
	adrp	x8, _OBJC_IVAR_$_ARISplashViewController._dismiss@PAGE
Lloh76:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARISplashViewController._dismiss@PAGEOFF]
	add	x28, x20, x8
	ldr	x8, [x28]
	str	x0, [x28]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x28]
Lloh77:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh78:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
Lloh79:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.53@PAGE
Lloh80:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.53@PAGEOFF]
	mov	x2, x20
	mov	w4, #64                         ; =0x40
	bl	_objc_msgSend
	ldr	x0, [x28]
Lloh81:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.58@PAGE
Lloh82:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.58@PAGEOFF]
Lloh83:
	adrp	x2, l__unnamed_cfstring_.56@PAGE
Lloh84:
	add	x2, x2, l__unnamed_cfstring_.56@PAGEOFF
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
	ldr	x0, [x28]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	fmov	d0, #20.00000000
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
	ldr	x0, [x28]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x25
	bl	_objc_release
	ldr	x0, [x28]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldp	x1, x2, [sp, #24]               ; 16-byte Folded Reload
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
Lloh85:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.59@PAGE
Lloh86:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.59@PAGEOFF]
Lloh87:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.61@PAGE
Lloh88:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.61@PAGEOFF]
Lloh89:
	adrp	x8, lCPI0_0@PAGE
Lloh90:
	ldr	d0, [x8, lCPI0_0@PAGEOFF]
Lloh91:
	adrp	x8, lCPI0_1@PAGE
Lloh92:
	ldr	d1, [x8, lCPI0_1@PAGEOFF]
Lloh93:
	adrp	x8, lCPI0_2@PAGE
Lloh94:
	ldr	d2, [x8, lCPI0_2@PAGEOFF]
	fmov	d3, #1.00000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x28]
Lloh95:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh96:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x28]
	mov	x1, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh97:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh98:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	bl	_objc_alloc_init
Lloh99:
	adrp	x8, _OBJC_IVAR_$_ARISplashViewController._ren@PAGE
Lloh100:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARISplashViewController._ren@PAGEOFF]
	add	x25, x20, x8
	ldr	x8, [x25]
	str	x0, [x25]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x25]
Lloh101:
	adrp	x2, l__unnamed_cfstring_.66@PAGE
Lloh102:
	add	x2, x2, l__unnamed_cfstring_.66@PAGEOFF
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_msgSend
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.40@PAGEOFF]
Lloh103:
	adrp	x8, _UIFontWeightLight@GOTPAGE
Lloh104:
	ldr	x8, [x8, _UIFontWeightLight@GOTPAGEOFF]
Lloh105:
	ldr	d1, [x8]
	fmov	d0, #12.00000000
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x0, [x25]
	mov	x1, x19
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x25]
	mov	x1, x22
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	ldr	x0, [x25]
	mov	x1, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh106:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.67@PAGE
Lloh107:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.67@PAGEOFF]
	bl	_objc_alloc_init
Lloh108:
	adrp	x8, _OBJC_IVAR_$_ARISplashViewController._infoStack@PAGE
Lloh109:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARISplashViewController._infoStack@PAGEOFF]
	add	x19, x20, x8
	ldr	x8, [x19]
	str	x0, [x19]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x19]
Lloh110:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.69@PAGE
Lloh111:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.69@PAGEOFF]
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	ldr	x0, [x19]
Lloh112:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.71@PAGE
Lloh113:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.71@PAGEOFF]
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	ldr	x0, [x19]
Lloh114:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh115:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	ldr	x0, [x19]
Lloh116:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.75@PAGE
Lloh117:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.75@PAGEOFF]
	fmov	d0, #10.00000000
	bl	_objc_msgSend
	ldr	x0, [x19]
	mov	x1, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	ldr	x21, [sp, #56]                  ; 8-byte Folded Reload
LBB0_6:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #160]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #144]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #128]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #112]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #96]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #80]             ; 16-byte Folded Reload
	add	sp, sp, #176
	retab
	.loh AdrpLdr	Lloh2, Lloh3
	.loh AdrpLdr	Lloh0, Lloh1
	.loh AdrpAdd	Lloh24, Lloh25
	.loh AdrpLdr	Lloh22, Lloh23
	.loh AdrpLdr	Lloh20, Lloh21
	.loh AdrpLdr	Lloh18, Lloh19
	.loh AdrpLdr	Lloh16, Lloh17
	.loh AdrpLdr	Lloh14, Lloh15
	.loh AdrpLdr	Lloh12, Lloh13
	.loh AdrpAdrp	Lloh10, Lloh12
	.loh AdrpLdr	Lloh10, Lloh11
	.loh AdrpLdr	Lloh8, Lloh9
	.loh AdrpLdr	Lloh6, Lloh7
	.loh AdrpLdr	Lloh4, Lloh5
	.loh AdrpAdd	Lloh28, Lloh29
	.loh AdrpLdr	Lloh26, Lloh27
	.loh AdrpLdr	Lloh32, Lloh33
	.loh AdrpLdr	Lloh30, Lloh31
	.loh AdrpLdr	Lloh116, Lloh117
	.loh AdrpLdr	Lloh114, Lloh115
	.loh AdrpLdr	Lloh112, Lloh113
	.loh AdrpLdr	Lloh110, Lloh111
	.loh AdrpLdr	Lloh108, Lloh109
	.loh AdrpLdr	Lloh106, Lloh107
	.loh AdrpLdrGotLdr	Lloh103, Lloh104, Lloh105
	.loh AdrpAdd	Lloh101, Lloh102
	.loh AdrpLdr	Lloh99, Lloh100
	.loh AdrpLdr	Lloh97, Lloh98
	.loh AdrpLdr	Lloh95, Lloh96
	.loh AdrpLdr	Lloh93, Lloh94
	.loh AdrpAdrp	Lloh91, Lloh93
	.loh AdrpLdr	Lloh91, Lloh92
	.loh AdrpAdrp	Lloh89, Lloh91
	.loh AdrpLdr	Lloh89, Lloh90
	.loh AdrpAdrp	Lloh87, Lloh89
	.loh AdrpLdr	Lloh87, Lloh88
	.loh AdrpAdrp	Lloh85, Lloh87
	.loh AdrpLdr	Lloh85, Lloh86
	.loh AdrpAdd	Lloh83, Lloh84
	.loh AdrpLdr	Lloh81, Lloh82
	.loh AdrpLdr	Lloh79, Lloh80
	.loh AdrpAdrp	Lloh77, Lloh79
	.loh AdrpLdr	Lloh77, Lloh78
	.loh AdrpLdr	Lloh75, Lloh76
	.loh AdrpLdr	Lloh73, Lloh74
	.loh AdrpAdrp	Lloh71, Lloh73
	.loh AdrpLdr	Lloh71, Lloh72
	.loh AdrpLdrGotLdr	Lloh68, Lloh69, Lloh70
	.loh AdrpLdr	Lloh66, Lloh67
	.loh AdrpLdr	Lloh64, Lloh65
	.loh AdrpLdr	Lloh62, Lloh63
	.loh AdrpLdr	Lloh60, Lloh61
	.loh AdrpLdr	Lloh58, Lloh59
	.loh AdrpLdrGotLdr	Lloh55, Lloh56, Lloh57
	.loh AdrpLdr	Lloh53, Lloh54
	.loh AdrpAdd	Lloh51, Lloh52
	.loh AdrpLdr	Lloh49, Lloh50
	.loh AdrpLdr	Lloh47, Lloh48
	.loh AdrpLdr	Lloh45, Lloh46
	.loh AdrpLdr	Lloh43, Lloh44
	.loh AdrpLdr	Lloh41, Lloh42
	.loh AdrpLdrGotLdr	Lloh38, Lloh39, Lloh40
	.loh AdrpLdr	Lloh36, Lloh37
	.loh AdrpLdr	Lloh34, Lloh35
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[ARISplashViewController viewDidLoad]
lCPI1_0:
	.quad	0x4056800000000000              ; double 90
	.quad	0x4051800000000000              ; double 70
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0
lCPI1_1:
	.quad	0x4041800000000000              ; double 35
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[ARISplashViewController viewDidLoad]": ; @"\01-[ARISplashViewController viewDidLoad]"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d11, d10, [sp, #-128]!          ; 16-byte Folded Spill
	stp	d9, d8, [sp, #16]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #32]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #48]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #64]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
	add	x29, sp, #112
	sub	sp, sp, #1040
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
	mov	x23, x0
Lloh118:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh119:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh120:
	ldr	x8, [x8]
	stur	x8, [x29, #-128]
Lloh121:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGE
Lloh122:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGEOFF]
	str	x0, [sp, #784]
	str	x8, [sp, #792]
Lloh123:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh124:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
	add	x0, sp, #784
	bl	_objc_msgSendSuper2
Lloh125:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.79@PAGE
Lloh126:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.79@PAGEOFF]
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh127:
	adrp	x8, _OBJC_IVAR_$_ARISplashViewController._matEffect@PAGE
Lloh128:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARISplashViewController._matEffect@PAGEOFF]
	add	x21, x23, x8
	ldr	x2, [x21]
Lloh129:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.81@PAGE
Lloh130:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.81@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh131:
	adrp	x8, _OBJC_IVAR_$_ARISplashViewController._tweakIcon@PAGE
Lloh132:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARISplashViewController._tweakIcon@PAGEOFF]
	add	x24, x23, x8
	ldr	x2, [x24]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh133:
	adrp	x8, _OBJC_IVAR_$_ARISplashViewController._tweakLabel@PAGE
Lloh134:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARISplashViewController._tweakLabel@PAGEOFF]
	add	x8, x23, x8
	str	x8, [sp, #272]                  ; 8-byte Folded Spill
	ldr	x2, [x8]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh135:
	adrp	x8, _OBJC_IVAR_$_ARISplashViewController._description@PAGE
Lloh136:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARISplashViewController._description@PAGEOFF]
	add	x8, x23, x8
	str	x8, [sp, #760]                  ; 8-byte Folded Spill
	ldr	x2, [x8]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh137:
	adrp	x8, _OBJC_IVAR_$_ARISplashViewController._dismiss@PAGE
Lloh138:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARISplashViewController._dismiss@PAGEOFF]
	add	x8, x23, x8
	str	x8, [sp, #256]                  ; 8-byte Folded Spill
	ldr	x2, [x8]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh139:
	adrp	x8, _OBJC_IVAR_$_ARISplashViewController._ren@PAGE
Lloh140:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARISplashViewController._ren@PAGEOFF]
	add	x8, x23, x8
	str	x8, [sp, #320]                  ; 8-byte Folded Spill
	ldr	x2, [x8]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh141:
	adrp	x8, _OBJC_IVAR_$_ARISplashViewController._infoStack@PAGE
Lloh142:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARISplashViewController._infoStack@PAGEOFF]
	add	x8, x23, x8
	str	x8, [sp, #384]                  ; 8-byte Folded Spill
	ldr	x2, [x8]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
Lloh143:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.82@PAGE
Lloh144:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_.82@PAGEOFF]
	str	x8, [sp, #472]                  ; 8-byte Folded Spill
	ldr	x0, [x21]
Lloh145:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh146:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #720]                  ; 8-byte Folded Spill
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #728]                  ; 8-byte Folded Spill
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #712]                  ; 8-byte Folded Spill
Lloh147:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.86@PAGE
Lloh148:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.86@PAGEOFF]
	mov	x0, x19
	mov	x22, x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #704]                  ; 8-byte Folded Spill
	str	x0, [sp, #800]
	ldr	x0, [x21]
Lloh149:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.88@PAGE
Lloh150:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.88@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #688]                  ; 8-byte Folded Spill
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #696]                  ; 8-byte Folded Spill
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #680]                  ; 8-byte Folded Spill
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #672]                  ; 8-byte Folded Spill
	str	x0, [sp, #808]
	ldr	x0, [x21]
Lloh151:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.90@PAGE
Lloh152:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.90@PAGEOFF]
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #656]                  ; 8-byte Folded Spill
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #664]                  ; 8-byte Folded Spill
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #648]                  ; 8-byte Folded Spill
	mov	x0, x27
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #640]                  ; 8-byte Folded Spill
	str	x0, [sp, #816]
	ldr	x0, [x21]
Lloh153:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.92@PAGE
Lloh154:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.92@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #624]                  ; 8-byte Folded Spill
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #632]                  ; 8-byte Folded Spill
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #616]                  ; 8-byte Folded Spill
	mov	x0, x27
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #608]                  ; 8-byte Folded Spill
	str	x0, [sp, #824]
	mov	x20, x24
	ldr	x0, [x24]
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #592]                  ; 8-byte Folded Spill
Lloh155:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGE
Lloh156:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGEOFF]
Lloh157:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.95@PAGE
Lloh158:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.95@PAGEOFF]
	str	x1, [sp, #216]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #600]                  ; 8-byte Folded Spill
Lloh159:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh160:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
	str	x1, [sp, #200]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x8, #4650248090236747776        ; =0x4089000000000000
	fmov	d10, x8
	fcmp	d2, d10
	mov	w8, #8                          ; =0x8
	csel	x8, x8, xzr, mi
Lloh161:
	adrp	x9, lCPI1_0@PAGE
Lloh162:
	add	x9, x9, lCPI1_0@PAGEOFF
	add	x8, x9, x8
	ldr	d0, [x8]
Lloh163:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.99@PAGE
Lloh164:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.99@PAGEOFF]
	str	x1, [sp, #752]                  ; 8-byte Folded Spill
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #584]                  ; 8-byte Folded Spill
	str	x0, [sp, #832]
	ldr	x0, [x24]
	mov	x27, x19
	str	x19, [sp, #744]                 ; 8-byte Folded Spill
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #576]                  ; 8-byte Folded Spill
	ldr	x0, [x24]
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #568]                  ; 8-byte Folded Spill
	mov	x0, x21
	str	x22, [sp, #768]                 ; 8-byte Folded Spill
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #560]                  ; 8-byte Folded Spill
	str	x0, [sp, #840]
	ldr	x0, [x24]
	str	x25, [sp, #776]                 ; 8-byte Folded Spill
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #544]                  ; 8-byte Folded Spill
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #552]                  ; 8-byte Folded Spill
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #536]                  ; 8-byte Folded Spill
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #528]                  ; 8-byte Folded Spill
	str	x0, [sp, #848]
	ldr	x0, [x24]
Lloh165:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.101@PAGE
Lloh166:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.101@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #512]                  ; 8-byte Folded Spill
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #520]                  ; 8-byte Folded Spill
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #504]                  ; 8-byte Folded Spill
Lloh167:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh168:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
	mov	x8, #4630826316843712512        ; =0x4044000000000000
	fmov	d9, x8
	mov	x0, x25
	mov	x1, x21
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #496]                  ; 8-byte Folded Spill
	str	x0, [sp, #856]
	ldr	x19, [sp, #272]                 ; 8-byte Folded Reload
	ldr	x0, [x19]
	str	x28, [sp, #736]                 ; 8-byte Folded Spill
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #480]                  ; 8-byte Folded Spill
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #488]                  ; 8-byte Folded Spill
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #464]                  ; 8-byte Folded Spill
	mov	x8, #-4591138345127510016       ; =0xc049000000000000
	fmov	d8, x8
	mov	x0, x25
	mov	x1, x21
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #456]                  ; 8-byte Folded Spill
	str	x0, [sp, #864]
	ldr	x0, [x19]
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #448]                  ; 8-byte Folded Spill
	ldr	x24, [sp, #752]                 ; 8-byte Folded Reload
	mov	x1, x24
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #440]                  ; 8-byte Folded Spill
	str	x0, [sp, #872]
	ldr	x0, [x19]
	ldr	x27, [sp, #776]                 ; 8-byte Folded Reload
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #424]                  ; 8-byte Folded Spill
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #432]                  ; 8-byte Folded Spill
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #416]                  ; 8-byte Folded Spill
	mov	x0, x25
	ldr	x28, [sp, #768]                 ; 8-byte Folded Reload
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #408]                  ; 8-byte Folded Spill
	str	x0, [sp, #880]
	ldr	x0, [x19]
	str	x22, [sp, #72]                  ; 8-byte Folded Spill
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #400]                  ; 8-byte Folded Spill
	ldr	x0, [x20]
Lloh169:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.105@PAGE
Lloh170:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.105@PAGEOFF]
	str	x1, [sp, #8]                    ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #392]                  ; 8-byte Folded Spill
	fmov	d0, #5.00000000
	mov	x0, x25
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #376]                  ; 8-byte Folded Spill
	str	x0, [sp, #888]
	ldr	x25, [sp, #760]                 ; 8-byte Folded Reload
	ldr	x0, [x25]
	ldr	x20, [sp, #736]                 ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #360]                  ; 8-byte Folded Spill
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #368]                  ; 8-byte Folded Spill
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #352]                  ; 8-byte Folded Spill
	mov	x0, x27
	mov	x1, x21
	mov	x27, x21
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #344]                  ; 8-byte Folded Spill
	str	x0, [sp, #896]
	ldr	x0, [x25]
	ldr	x21, [sp, #744]                 ; 8-byte Folded Reload
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #336]                  ; 8-byte Folded Spill
Lloh171:
	adrp	x8, lCPI1_1@PAGE
Lloh172:
	ldr	d0, [x8, lCPI1_1@PAGEOFF]
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #328]                  ; 8-byte Folded Spill
	str	x0, [sp, #904]
	ldr	x0, [x25]
	mov	x24, x25
	ldr	x20, [sp, #776]                 ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #304]                  ; 8-byte Folded Spill
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #296]                  ; 8-byte Folded Spill
	mov	x0, x25
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #288]                  ; 8-byte Folded Spill
	str	x0, [sp, #912]
	ldr	x0, [x24]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #280]                  ; 8-byte Folded Spill
	ldr	x0, [x19]
	ldr	x28, [sp, #8]                   ; 8-byte Folded Reload
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #272]                  ; 8-byte Folded Spill
	fmov	d0, #5.00000000
	mov	x0, x25
	mov	x20, x27
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #264]                  ; 8-byte Folded Spill
	str	x0, [sp, #920]
	ldr	x27, [sp, #256]                 ; 8-byte Folded Reload
	ldr	x0, [x27]
	ldr	x24, [sp, #736]                 ; 8-byte Folded Reload
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #240]                  ; 8-byte Folded Spill
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #248]                  ; 8-byte Folded Spill
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #232]                  ; 8-byte Folded Spill
	mov	x8, #-4586634745500139520       ; =0xc059000000000000
	fmov	d0, x8
	mov	x0, x19
	mov	x1, x20
	str	x20, [sp]                       ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #224]                  ; 8-byte Folded Spill
	str	x0, [sp, #928]
	ldr	x0, [x27]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #208]                  ; 8-byte Folded Spill
Lloh173:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGE
Lloh174:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGEOFF]
	ldr	x1, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	fcmp	d3, d10
	mov	x8, #4633641066610819072        ; =0x404e000000000000
	fmov	d0, x8
	mov	x8, #4632233691727265792        ; =0x4049000000000000
	fmov	d1, x8
	fcsel	d0, d1, d0, mi
	mov	x0, x19
	ldr	x19, [sp, #752]                 ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
	str	x0, [sp, #936]
	ldr	x0, [x27]
	ldr	x21, [sp, #776]                 ; 8-byte Folded Reload
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #184]                  ; 8-byte Folded Spill
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #192]                  ; 8-byte Folded Spill
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #176]                  ; 8-byte Folded Spill
	mov	x0, x22
	ldr	x22, [sp, #768]                 ; 8-byte Folded Reload
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]                  ; 8-byte Folded Spill
	str	x0, [sp, #944]
	ldr	x0, [x27]
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	str	x0, [sp, #152]                  ; 8-byte Folded Spill
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #160]                  ; 8-byte Folded Spill
	mov	x1, x28
	mov	x21, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
	mov	x0, x25
	mov	x1, x20
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #136]                  ; 8-byte Folded Spill
	str	x0, [sp, #952]
	ldr	x25, [sp, #320]                 ; 8-byte Folded Reload
	ldr	x0, [x25]
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #128]                  ; 8-byte Folded Spill
	ldr	x0, [x27]
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #120]                  ; 8-byte Folded Spill
	mov	x0, x28
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #112]                  ; 8-byte Folded Spill
	str	x0, [sp, #960]
	ldr	x0, [x25]
	ldr	x1, [sp, #744]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #744]                  ; 8-byte Folded Spill
	fmov	d0, #20.00000000
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #752]                  ; 8-byte Folded Spill
	str	x0, [sp, #968]
	ldr	x0, [x25]
	ldr	x20, [sp, #776]                 ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #96]                   ; 8-byte Folded Spill
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #80]                   ; 8-byte Folded Spill
	str	x0, [sp, #976]
	ldr	x0, [x25]
	mov	x22, x21
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #64]                   ; 8-byte Folded Spill
	ldr	x0, [x27]
	ldr	x27, [sp, #72]                  ; 8-byte Folded Reload
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #256]                  ; 8-byte Folded Spill
	fmov	d0, #-10.00000000
	mov	x0, x19
	ldr	x21, [sp]                       ; 8-byte Folded Reload
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
	str	x0, [sp, #984]
	ldr	x19, [sp, #384]                 ; 8-byte Folded Reload
	ldr	x0, [x19]
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #736]                  ; 8-byte Folded Spill
	mov	x8, #-4592545720011063296       ; =0xc044000000000000
	fmov	d0, x8
	mov	x0, x28
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
	str	x0, [sp, #992]
	ldr	x0, [x19]
	mov	x1, x27
	mov	x28, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
	ldr	x8, [sp, #760]                  ; 8-byte Folded Reload
	ldr	x0, [x8]
	mov	x1, x22
	mov	x24, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #760]                  ; 8-byte Folded Spill
	fmov	d0, #5.00000000
	mov	x0, x27
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
	str	x0, [sp, #1000]
	ldr	x0, [x19]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x27
	ldr	x1, [sp, #768]                  ; 8-byte Folded Reload
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #1008]
	ldr	x0, [x19]
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldr	x0, [x25]
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	fmov	d0, #-10.00000000
	mov	x0, x24
	mov	x1, x21
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #1016]
Lloh175:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.106@PAGE
Lloh176:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.106@PAGEOFF]
Lloh177:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh178:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
	add	x2, sp, #800
	mov	w3, #28                         ; =0x1c
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Lloh179:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.110@PAGE
Lloh180:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.110@PAGEOFF]
	ldr	x0, [sp, #472]                  ; 8-byte Folded Reload
	mov	x2, x25
	bl	_objc_msgSend
	mov	x0, x25
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #760]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #736]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #256]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #752]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #744]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #160]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #176]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #208]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #224]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #232]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #296]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #336]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #344]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #352]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #368]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #392]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #400]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #416]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #432]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #424]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #440]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #448]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #456]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #464]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #488]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #480]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #496]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #504]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #520]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #512]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #528]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #536]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #552]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #544]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #560]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #568]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #576]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #584]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #600]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #592]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #608]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #616]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #632]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #624]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #640]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #648]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #664]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #656]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #672]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #680]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #696]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #688]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #704]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #712]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #728]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #720]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldur	x8, [x29, #-128]
Lloh181:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh182:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh183:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB1_2
; %bb.1:
	add	sp, sp, #1040
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp], #128            ; 16-byte Folded Reload
	retab
LBB1_2:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh181, Lloh182, Lloh183
	.loh AdrpLdr	Lloh179, Lloh180
	.loh AdrpLdr	Lloh177, Lloh178
	.loh AdrpAdrp	Lloh175, Lloh177
	.loh AdrpLdr	Lloh175, Lloh176
	.loh AdrpLdr	Lloh173, Lloh174
	.loh AdrpLdr	Lloh171, Lloh172
	.loh AdrpLdr	Lloh169, Lloh170
	.loh AdrpLdr	Lloh167, Lloh168
	.loh AdrpLdr	Lloh165, Lloh166
	.loh AdrpLdr	Lloh163, Lloh164
	.loh AdrpAdd	Lloh161, Lloh162
	.loh AdrpLdr	Lloh159, Lloh160
	.loh AdrpLdr	Lloh157, Lloh158
	.loh AdrpAdrp	Lloh155, Lloh157
	.loh AdrpLdr	Lloh155, Lloh156
	.loh AdrpLdr	Lloh153, Lloh154
	.loh AdrpLdr	Lloh151, Lloh152
	.loh AdrpLdr	Lloh149, Lloh150
	.loh AdrpLdr	Lloh147, Lloh148
	.loh AdrpLdr	Lloh145, Lloh146
	.loh AdrpLdr	Lloh143, Lloh144
	.loh AdrpLdr	Lloh141, Lloh142
	.loh AdrpLdr	Lloh139, Lloh140
	.loh AdrpLdr	Lloh137, Lloh138
	.loh AdrpLdr	Lloh135, Lloh136
	.loh AdrpLdr	Lloh133, Lloh134
	.loh AdrpLdr	Lloh131, Lloh132
	.loh AdrpLdr	Lloh129, Lloh130
	.loh AdrpLdr	Lloh127, Lloh128
	.loh AdrpLdr	Lloh125, Lloh126
	.loh AdrpLdr	Lloh123, Lloh124
	.loh AdrpLdr	Lloh121, Lloh122
	.loh AdrpLdrGotLdr	Lloh118, Lloh119, Lloh120
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[ARISplashViewController addEntry:image:]
lCPI2_0:
	.quad	0x4052c00000000000              ; double 75
lCPI2_1:
	.quad	0x4077700000000000              ; double 375
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[ARISplashViewController addEntry:image:]": ; @"\01-[ARISplashViewController addEntry:image:]"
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
	mov	x19, x2
	mov	x20, x0
Lloh184:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh185:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh186:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x3
	bl	_objc_retain
	mov	x24, x0
Lloh187:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGE
Lloh188:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_.32@PAGEOFF]
	mov	x0, x19
	bl	_objc_retain
	str	x0, [sp, #112]                  ; 8-byte Folded Spill
	mov	x0, x21
	bl	_objc_alloc_init
	str	x0, [sp, #120]                  ; 8-byte Folded Spill
Lloh189:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.111@PAGE
Lloh190:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.111@PAGEOFF]
	bl	_objc_opt_new
	mov	x27, x0
Lloh191:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.9@PAGE
Lloh192:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.9@PAGEOFF]
	str	x1, [sp, #144]                  ; 8-byte Folded Spill
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh193:
	adrp	x8, _OBJC_IVAR_$_ARISplashViewController._infoStack@PAGE
Lloh194:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARISplashViewController._infoStack@PAGEOFF]
	add	x21, x20, x8
	ldr	x0, [x21]
Lloh195:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.113@PAGE
Lloh196:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.113@PAGEOFF]
	mov	x2, x27
	bl	_objc_msgSend
Lloh197:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.88@PAGE
Lloh198:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.88@PAGEOFF]
	mov	x0, x27
	str	x1, [sp, #152]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh199:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.99@PAGE
Lloh200:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.99@PAGEOFF]
Lloh201:
	adrp	x8, lCPI2_0@PAGE
Lloh202:
	ldr	d0, [x8, lCPI2_0@PAGEOFF]
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh203:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.115@PAGE
Lloh204:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.115@PAGEOFF]
	mov	x1, x22
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
Lloh205:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh206:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
	mov	x0, x27
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x21]
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh207:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.86@PAGE
Lloh208:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.86@PAGEOFF]
	mov	x0, x19
	mov	x28, x1
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x22
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
Lloh209:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.10@PAGE
Lloh210:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.10@PAGEOFF]
	bl	_objc_alloc
	mov	x19, x0
Lloh211:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh212:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
	mov	x0, x24
	mov	w2, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh213:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.23@PAGE
Lloh214:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.23@PAGEOFF]
	mov	x0, x19
	mov	x2, x20
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
Lloh215:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.119@PAGE
Lloh216:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.119@PAGEOFF]
	mov	x0, x21
	mov	x1, x19
	mov	w2, #4                          ; =0x4
	bl	_objc_msgSend
Lloh217:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.121@PAGE
Lloh218:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.121@PAGEOFF]
	mov	x0, x24
	mov	x1, x20
	bl	_objc_msgSend
	mov	x8, #4632233691727265792        ; =0x4049000000000000
	fmov	d1, x8
	fcmp	d0, d1
	b.pl	LBB2_3
; %bb.1:
	mov	x0, x24
	mov	x1, x20
	bl	_objc_msgSend
	mov	x8, #4632233691727265792        ; =0x4049000000000000
	fmov	d0, x8
	fcmp	d1, d0
	b.pl	LBB2_3
; %bb.2:
	mov	x0, x21
	mov	x1, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
LBB2_3:
Lloh219:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.59@PAGE
Lloh220:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.59@PAGEOFF]
Lloh221:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.123@PAGE
Lloh222:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.123@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh223:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.125@PAGE
Lloh224:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.125@PAGEOFF]
	mov	x0, x21
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh225:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.81@PAGE
Lloh226:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.81@PAGEOFF]
	mov	x0, x27
	mov	x1, x19
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x27
	mov	x1, x19
	ldr	x22, [sp, #120]                 ; 8-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
Lloh227:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.82@PAGE
Lloh228:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_.82@PAGEOFF]
	str	x8, [sp, #16]                   ; 8-byte Folded Spill
	mov	x0, x21
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	mov	x0, x21
	ldr	x19, [sp, #152]                 ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
	mov	x0, x20
	mov	x1, x28
	str	x28, [sp, #64]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
	stur	x0, [x29, #-144]
	mov	x0, x21
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp]                        ; 8-byte Folded Spill
Lloh229:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGE
Lloh230:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGEOFF]
Lloh231:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.95@PAGE
Lloh232:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.95@PAGEOFF]
	str	x1, [sp, #56]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
Lloh233:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh234:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
	str	x1, [sp, #40]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
Lloh235:
	adrp	x8, lCPI2_1@PAGE
Lloh236:
	ldr	d8, [x8, lCPI2_1@PAGEOFF]
	fcmp	d2, d8
	mov	x8, #4630826316843712512        ; =0x4044000000000000
	fmov	d0, x8
	fmov	d1, #25.00000000
	fcsel	d0, d1, d0, mi
	mov	x0, x20
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	stur	x0, [x29, #-136]
Lloh237:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.127@PAGE
Lloh238:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.127@PAGEOFF]
	str	x20, [sp, #88]                  ; 8-byte Folded Spill
	mov	x0, x21
	str	x21, [sp, #136]                 ; 8-byte Folded Spill
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x27
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh239:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh240:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
	str	x1, [sp, #96]                   ; 8-byte Folded Spill
	fmov	d0, #5.00000000
	mov	x0, x25
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	stur	x0, [x29, #-128]
Lloh241:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.92@PAGE
Lloh242:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.92@PAGEOFF]
	mov	x0, x21
	mov	x21, x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x24, [sp, #104]                 ; 8-byte Folded Spill
	mov	x24, x0
	mov	x0, x27
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	mov	x1, x28
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	stur	x0, [x29, #-120]
Lloh243:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.106@PAGE
Lloh244:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.106@PAGEOFF]
Lloh245:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh246:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
	str	x1, [sp, #80]                   ; 8-byte Folded Spill
	sub	x2, x29, #144
	mov	w3, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x27, [sp, #128]                 ; 8-byte Folded Spill
	mov	x27, x0
Lloh247:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.110@PAGE
Lloh248:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.110@PAGEOFF]
	str	x1, [sp, #72]                   ; 8-byte Folded Spill
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	mov	x2, x27
	bl	_objc_msgSend
	mov	x0, x27
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp]                        ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Lloh249:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.37@PAGE
Lloh250:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.37@PAGEOFF]
	mov	x0, x22
	ldr	x19, [sp, #112]                 ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
Lloh251:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.40@PAGE
Lloh252:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.40@PAGEOFF]
Lloh253:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGE
Lloh254:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.93@PAGEOFF]
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	fcmp	d2, d8
	fmov	d0, #12.00000000
	fmov	d1, #8.00000000
	fcsel	d0, d1, d0, mi
Lloh255:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.129@PAGE
Lloh256:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.129@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh257:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.44@PAGE
Lloh258:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.44@PAGEOFF]
	mov	x0, x22
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
Lloh259:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh260:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
	mov	x0, x22
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x22
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh261:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.131@PAGE
Lloh262:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.131@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
Lloh263:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.82@PAGE
Lloh264:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_.82@PAGEOFF]
	str	x8, [sp, #40]                   ; 8-byte Folded Spill
Lloh265:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.133@PAGE
Lloh266:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.133@PAGEOFF]
	mov	x0, x22
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
	ldr	x25, [sp, #128]                 ; 8-byte Folded Reload
	mov	x0, x25
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #112]                  ; 8-byte Folded Spill
	mov	x0, x20
	ldr	x20, [sp, #64]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
	str	x0, [sp, #160]
	mov	x0, x22
	ldr	x24, [sp, #152]                 ; 8-byte Folded Reload
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	mov	x0, x25
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x27
	mov	x1, x20
	mov	x24, x20
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #168]
	mov	x0, x22
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	fmov	d0, #10.00000000
	mov	x0, x20
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	str	x0, [sp, #176]
	mov	x0, x22
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x25
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	mov	x1, x24
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #184]
Lloh267:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.106@PAGE
Lloh268:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.106@PAGEOFF]
	add	x2, sp, #160
	ldr	x1, [sp, #80]                   ; 8-byte Folded Reload
	mov	w3, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	mov	x2, x25
	bl	_objc_msgSend
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldur	x8, [x29, #-112]
Lloh269:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh270:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh271:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB2_5
; %bb.4:
	ldp	x29, x30, [sp, #336]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #320]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #304]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #288]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #272]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #256]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #240]              ; 16-byte Folded Reload
	add	sp, sp, #352
	retab
LBB2_5:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh217, Lloh218
	.loh AdrpLdr	Lloh215, Lloh216
	.loh AdrpLdr	Lloh213, Lloh214
	.loh AdrpLdr	Lloh211, Lloh212
	.loh AdrpLdr	Lloh209, Lloh210
	.loh AdrpLdr	Lloh207, Lloh208
	.loh AdrpLdr	Lloh205, Lloh206
	.loh AdrpLdr	Lloh203, Lloh204
	.loh AdrpLdr	Lloh201, Lloh202
	.loh AdrpAdrp	Lloh199, Lloh201
	.loh AdrpLdr	Lloh199, Lloh200
	.loh AdrpLdr	Lloh197, Lloh198
	.loh AdrpLdr	Lloh195, Lloh196
	.loh AdrpLdr	Lloh193, Lloh194
	.loh AdrpLdr	Lloh191, Lloh192
	.loh AdrpLdr	Lloh189, Lloh190
	.loh AdrpLdr	Lloh187, Lloh188
	.loh AdrpLdrGotLdr	Lloh184, Lloh185, Lloh186
	.loh AdrpLdrGotLdr	Lloh269, Lloh270, Lloh271
	.loh AdrpLdr	Lloh267, Lloh268
	.loh AdrpLdr	Lloh265, Lloh266
	.loh AdrpLdr	Lloh263, Lloh264
	.loh AdrpLdr	Lloh261, Lloh262
	.loh AdrpLdr	Lloh259, Lloh260
	.loh AdrpLdr	Lloh257, Lloh258
	.loh AdrpLdr	Lloh255, Lloh256
	.loh AdrpLdr	Lloh253, Lloh254
	.loh AdrpAdrp	Lloh251, Lloh253
	.loh AdrpLdr	Lloh251, Lloh252
	.loh AdrpLdr	Lloh249, Lloh250
	.loh AdrpLdr	Lloh247, Lloh248
	.loh AdrpLdr	Lloh245, Lloh246
	.loh AdrpAdrp	Lloh243, Lloh245
	.loh AdrpLdr	Lloh243, Lloh244
	.loh AdrpLdr	Lloh241, Lloh242
	.loh AdrpLdr	Lloh239, Lloh240
	.loh AdrpLdr	Lloh237, Lloh238
	.loh AdrpLdr	Lloh235, Lloh236
	.loh AdrpLdr	Lloh233, Lloh234
	.loh AdrpLdr	Lloh231, Lloh232
	.loh AdrpAdrp	Lloh229, Lloh231
	.loh AdrpLdr	Lloh229, Lloh230
	.loh AdrpLdr	Lloh227, Lloh228
	.loh AdrpLdr	Lloh225, Lloh226
	.loh AdrpLdr	Lloh223, Lloh224
	.loh AdrpLdr	Lloh221, Lloh222
	.loh AdrpAdrp	Lloh219, Lloh221
	.loh AdrpLdr	Lloh219, Lloh220
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARISplashViewController dismissSelf:]
"-[ARISplashViewController dismissSelf:]": ; @"\01-[ARISplashViewController dismissSelf:]"
	.cfi_startproc
; %bb.0:
Lloh272:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.141@PAGE
Lloh273:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.141@PAGEOFF]
Lloh274:
	adrp	x3, ___block_literal_global@PAGE
Lloh275:
	add	x3, x3, ___block_literal_global@PAGEOFF
	mov	w2, #1                          ; =0x1
	b	_objc_msgSend
	.loh AdrpAdd	Lloh274, Lloh275
	.loh AdrpLdr	Lloh272, Lloh273
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __39-[ARISplashViewController dismissSelf:]_block_invoke
"___39-[ARISplashViewController dismissSelf:]_block_invoke": ; @"__39-[ARISplashViewController dismissSelf:]_block_invoke"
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
Lloh276:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.135@PAGE
Lloh277:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.135@PAGEOFF]
Lloh278:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.137@PAGE
Lloh279:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.137@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh280:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.139@PAGE
Lloh281:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.139@PAGEOFF]
Lloh282:
	adrp	x2, ___kCFBooleanTrue@GOTPAGE
Lloh283:
	ldr	x2, [x2, ___kCFBooleanTrue@GOTPAGEOFF]
Lloh284:
	adrp	x3, l__unnamed_cfstring_@PAGE
Lloh285:
	add	x3, x3, l__unnamed_cfstring_@PAGEOFF
	bl	_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp0
	brk	#0xc471
Ltmp0:
	b	_objc_release
	.loh AdrpAdd	Lloh284, Lloh285
	.loh AdrpLdrGot	Lloh282, Lloh283
	.loh AdrpLdr	Lloh280, Lloh281
	.loh AdrpLdr	Lloh278, Lloh279
	.loh AdrpAdrp	Lloh276, Lloh278
	.loh AdrpLdr	Lloh276, Lloh277
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARISplashViewController viewWillAppear:]
"-[ARISplashViewController viewWillAppear:]": ; @"\01-[ARISplashViewController viewWillAppear:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #32
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh286:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGE
Lloh287:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGEOFF]
	stp	x0, x8, [sp]
Lloh288:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.143@PAGE
Lloh289:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.143@PAGEOFF]
	mov	x0, sp
	bl	_objc_msgSendSuper2
Lloh290:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.135@PAGE
Lloh291:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.135@PAGEOFF]
Lloh292:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.145@PAGE
Lloh293:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.145@PAGEOFF]
	bl	_objc_msgSend
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #32
	retab
	.loh AdrpLdr	Lloh292, Lloh293
	.loh AdrpAdrp	Lloh290, Lloh292
	.loh AdrpLdr	Lloh290, Lloh291
	.loh AdrpLdr	Lloh288, Lloh289
	.loh AdrpLdr	Lloh286, Lloh287
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARISplashViewController viewDidDisappear:]
"-[ARISplashViewController viewDidDisappear:]": ; @"\01-[ARISplashViewController viewDidDisappear:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #32
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh294:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGE
Lloh295:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGEOFF]
	stp	x0, x8, [sp]
Lloh296:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.147@PAGE
Lloh297:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.147@PAGEOFF]
	mov	x0, sp
	bl	_objc_msgSendSuper2
Lloh298:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.135@PAGE
Lloh299:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.135@PAGEOFF]
Lloh300:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.149@PAGE
Lloh301:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.149@PAGEOFF]
	bl	_objc_msgSend
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #32
	retab
	.loh AdrpLdr	Lloh300, Lloh301
	.loh AdrpAdrp	Lloh298, Lloh300
	.loh AdrpLdr	Lloh298, Lloh299
	.loh AdrpLdr	Lloh296, Lloh297
	.loh AdrpLdr	Lloh294, Lloh295
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARISplashViewController .cxx_destruct]
"-[ARISplashViewController .cxx_destruct]": ; @"\01-[ARISplashViewController .cxx_destruct]"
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
Lloh302:
	adrp	x8, _OBJC_IVAR_$_ARISplashViewController._subtitle@PAGE
Lloh303:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARISplashViewController._subtitle@PAGEOFF]
	add	x0, x0, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh304:
	adrp	x8, _OBJC_IVAR_$_ARISplashViewController._infoStack@PAGE
Lloh305:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARISplashViewController._infoStack@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh306:
	adrp	x8, _OBJC_IVAR_$_ARISplashViewController._dismiss@PAGE
Lloh307:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARISplashViewController._dismiss@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh308:
	adrp	x8, _OBJC_IVAR_$_ARISplashViewController._ren@PAGE
Lloh309:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARISplashViewController._ren@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh310:
	adrp	x8, _OBJC_IVAR_$_ARISplashViewController._description@PAGE
Lloh311:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARISplashViewController._description@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh312:
	adrp	x8, _OBJC_IVAR_$_ARISplashViewController._tweakLabel@PAGE
Lloh313:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARISplashViewController._tweakLabel@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh314:
	adrp	x8, _OBJC_IVAR_$_ARISplashViewController._tweakIcon@PAGE
Lloh315:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARISplashViewController._tweakIcon@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh316:
	adrp	x8, _OBJC_IVAR_$_ARISplashViewController._matEffect@PAGE
Lloh317:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARISplashViewController._matEffect@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1
	brk	#0xc471
Ltmp1:
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh316, Lloh317
	.loh AdrpLdr	Lloh314, Lloh315
	.loh AdrpLdr	Lloh312, Lloh313
	.loh AdrpLdr	Lloh310, Lloh311
	.loh AdrpLdr	Lloh308, Lloh309
	.loh AdrpLdr	Lloh306, Lloh307
	.loh AdrpLdr	Lloh304, Lloh305
	.loh AdrpLdr	Lloh302, Lloh303
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"_atriaDidSplashGuide_v2"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	23                              ; 0x17

	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_ARISplashViewController ; @"OBJC_CLASS_$_ARISplashViewController"
	.p2align	3, 0x0
_OBJC_CLASS_$_ARISplashViewController:
	.quad	_OBJC_METACLASS_$_ARISplashViewController@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_ARISplashViewController@AUTH(da,25080,addr)

	.section	__DATA,__objc_superrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_SUP_REFS_$_"
l_OBJC_CLASSLIST_SUP_REFS_$_:
	.quad	_OBJC_CLASS_$_ARISplashViewController

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_:                  ; @OBJC_METH_VAR_NAME_
	.asciz	"init"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_

	.private_extern	_OBJC_IVAR_$_ARISplashViewController._subtitle ; @"OBJC_IVAR_$_ARISplashViewController._subtitle"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARISplashViewController._subtitle
	.p2align	2, 0x0
_OBJC_IVAR_$_ARISplashViewController._subtitle:
	.long	64                              ; 0x40

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1:                ; @OBJC_METH_VAR_NAME_.1
	.asciz	"setModalInPresentation:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.2
_OBJC_SELECTOR_REFERENCES_.2:
	.quad	l_OBJC_METH_VAR_NAME_.1

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_UIVisualEffectView

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.3"
_OBJC_CLASSLIST_REFERENCES_$_.3:
	.quad	_OBJC_CLASS_$_UIBlurEffect

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.4:                ; @OBJC_METH_VAR_NAME_.4
	.asciz	"effectWithStyle:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.5
_OBJC_SELECTOR_REFERENCES_.5:
	.quad	l_OBJC_METH_VAR_NAME_.4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.6:                ; @OBJC_METH_VAR_NAME_.6
	.asciz	"initWithEffect:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.7
_OBJC_SELECTOR_REFERENCES_.7:
	.quad	l_OBJC_METH_VAR_NAME_.6

	.private_extern	_OBJC_IVAR_$_ARISplashViewController._matEffect ; @"OBJC_IVAR_$_ARISplashViewController._matEffect"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARISplashViewController._matEffect
	.p2align	2, 0x0
_OBJC_IVAR_$_ARISplashViewController._matEffect:
	.long	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.8:                ; @OBJC_METH_VAR_NAME_.8
	.asciz	"setTranslatesAutoresizingMaskIntoConstraints:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.9
_OBJC_SELECTOR_REFERENCES_.9:
	.quad	l_OBJC_METH_VAR_NAME_.8

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.10"
_OBJC_CLASSLIST_REFERENCES_$_.10:
	.quad	_OBJC_CLASS_$_UIImageView

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.11"
_OBJC_CLASSLIST_REFERENCES_$_.11:
	.quad	_OBJC_CLASS_$_UIImage

	.section	__TEXT,__cstring,cstring_literals
l_.str.13:                              ; @.str.13
	.asciz	"/var/jb/Library/PreferenceBundles/AtriaPrefs.bundle/glyph.png"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.14
l__unnamed_cfstring_.14:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.13
	.quad	61                              ; 0x3d

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.15:               ; @OBJC_METH_VAR_NAME_.15
	.asciz	"imageWithContentsOfFile:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.16
_OBJC_SELECTOR_REFERENCES_.16:
	.quad	l_OBJC_METH_VAR_NAME_.15

	.section	__TEXT,__cstring,cstring_literals
l_.str.18:                              ; @.str.18
	.asciz	"gearshape"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.19
l__unnamed_cfstring_.19:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.18
	.quad	9                               ; 0x9

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.20:               ; @OBJC_METH_VAR_NAME_.20
	.asciz	"systemImageNamed:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.21
_OBJC_SELECTOR_REFERENCES_.21:
	.quad	l_OBJC_METH_VAR_NAME_.20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.22:               ; @OBJC_METH_VAR_NAME_.22
	.asciz	"initWithImage:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.23
_OBJC_SELECTOR_REFERENCES_.23:
	.quad	l_OBJC_METH_VAR_NAME_.22

	.private_extern	_OBJC_IVAR_$_ARISplashViewController._tweakIcon ; @"OBJC_IVAR_$_ARISplashViewController._tweakIcon"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARISplashViewController._tweakIcon
	.p2align	2, 0x0
_OBJC_IVAR_$_ARISplashViewController._tweakIcon:
	.long	16                              ; 0x10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.24:               ; @OBJC_METH_VAR_NAME_.24
	.asciz	"layer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.25
_OBJC_SELECTOR_REFERENCES_.25:
	.quad	l_OBJC_METH_VAR_NAME_.24

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.26:               ; @OBJC_METH_VAR_NAME_.26
	.asciz	"setMasksToBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.27
_OBJC_SELECTOR_REFERENCES_.27:
	.quad	l_OBJC_METH_VAR_NAME_.26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.28:               ; @OBJC_METH_VAR_NAME_.28
	.asciz	"setCornerCurve:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.29
_OBJC_SELECTOR_REFERENCES_.29:
	.quad	l_OBJC_METH_VAR_NAME_.28

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.30:               ; @OBJC_METH_VAR_NAME_.30
	.asciz	"setCornerRadius:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.31
_OBJC_SELECTOR_REFERENCES_.31:
	.quad	l_OBJC_METH_VAR_NAME_.30

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.32"
_OBJC_CLASSLIST_REFERENCES_$_.32:
	.quad	_OBJC_CLASS_$_UILabel

	.private_extern	_OBJC_IVAR_$_ARISplashViewController._tweakLabel ; @"OBJC_IVAR_$_ARISplashViewController._tweakLabel"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARISplashViewController._tweakLabel
	.p2align	2, 0x0
_OBJC_IVAR_$_ARISplashViewController._tweakLabel:
	.long	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.34:                              ; @.str.34
	.asciz	"Atria"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.35
l__unnamed_cfstring_.35:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.34
	.quad	5                               ; 0x5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.36:               ; @OBJC_METH_VAR_NAME_.36
	.asciz	"setText:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.37
_OBJC_SELECTOR_REFERENCES_.37:
	.quad	l_OBJC_METH_VAR_NAME_.36

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.38:               ; @OBJC_METH_VAR_NAME_.38
	.asciz	"setNumberOfLines:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.39
_OBJC_SELECTOR_REFERENCES_.39:
	.quad	l_OBJC_METH_VAR_NAME_.38

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.40"
_OBJC_CLASSLIST_REFERENCES_$_.40:
	.quad	_OBJC_CLASS_$_UIFont

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.41:               ; @OBJC_METH_VAR_NAME_.41
	.asciz	"systemFontOfSize:weight:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.42
_OBJC_SELECTOR_REFERENCES_.42:
	.quad	l_OBJC_METH_VAR_NAME_.41

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.43:               ; @OBJC_METH_VAR_NAME_.43
	.asciz	"setFont:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.44
_OBJC_SELECTOR_REFERENCES_.44:
	.quad	l_OBJC_METH_VAR_NAME_.43

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.45:               ; @OBJC_METH_VAR_NAME_.45
	.asciz	"setTextAlignment:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.46
_OBJC_SELECTOR_REFERENCES_.46:
	.quad	l_OBJC_METH_VAR_NAME_.45

	.private_extern	_OBJC_IVAR_$_ARISplashViewController._description ; @"OBJC_IVAR_$_ARISplashViewController._description"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARISplashViewController._description
	.p2align	2, 0x0
_OBJC_IVAR_$_ARISplashViewController._description:
	.long	32                              ; 0x20

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.47"
_OBJC_CLASSLIST_REFERENCES_$_.47:
	.quad	_OBJC_CLASS_$_UIButton

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.48:               ; @OBJC_METH_VAR_NAME_.48
	.asciz	"buttonWithType:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.49
_OBJC_SELECTOR_REFERENCES_.49:
	.quad	l_OBJC_METH_VAR_NAME_.48

	.private_extern	_OBJC_IVAR_$_ARISplashViewController._dismiss ; @"OBJC_IVAR_$_ARISplashViewController._dismiss"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARISplashViewController._dismiss
	.p2align	2, 0x0
_OBJC_IVAR_$_ARISplashViewController._dismiss:
	.long	48                              ; 0x30

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.50:               ; @OBJC_METH_VAR_NAME_.50
	.asciz	"dismissSelf:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.51
_OBJC_SELECTOR_REFERENCES_.51:
	.quad	l_OBJC_METH_VAR_NAME_.50

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.52:               ; @OBJC_METH_VAR_NAME_.52
	.asciz	"addTarget:action:forControlEvents:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.53
_OBJC_SELECTOR_REFERENCES_.53:
	.quad	l_OBJC_METH_VAR_NAME_.52

	.section	__TEXT,__cstring,cstring_literals
l_.str.55:                              ; @.str.55
	.asciz	"Dismiss"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.56
l__unnamed_cfstring_.56:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.55
	.quad	7                               ; 0x7

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.57:               ; @OBJC_METH_VAR_NAME_.57
	.asciz	"setTitle:forState:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.58
_OBJC_SELECTOR_REFERENCES_.58:
	.quad	l_OBJC_METH_VAR_NAME_.57

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.59"
_OBJC_CLASSLIST_REFERENCES_$_.59:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.60:               ; @OBJC_METH_VAR_NAME_.60
	.asciz	"colorWithRed:green:blue:alpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.61
_OBJC_SELECTOR_REFERENCES_.61:
	.quad	l_OBJC_METH_VAR_NAME_.60

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.62:               ; @OBJC_METH_VAR_NAME_.62
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.63
_OBJC_SELECTOR_REFERENCES_.63:
	.quad	l_OBJC_METH_VAR_NAME_.62

	.private_extern	_OBJC_IVAR_$_ARISplashViewController._ren ; @"OBJC_IVAR_$_ARISplashViewController._ren"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARISplashViewController._ren
	.p2align	2, 0x0
_OBJC_IVAR_$_ARISplashViewController._ren:
	.long	40                              ; 0x28

	.section	__TEXT,__cstring,cstring_literals
l_.str.65:                              ; @.str.65
	.asciz	"made with love by ren7995"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.66
l__unnamed_cfstring_.66:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.65
	.quad	25                              ; 0x19

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.67"
_OBJC_CLASSLIST_REFERENCES_$_.67:
	.quad	_OBJC_CLASS_$_UIStackView

	.private_extern	_OBJC_IVAR_$_ARISplashViewController._infoStack ; @"OBJC_IVAR_$_ARISplashViewController._infoStack"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARISplashViewController._infoStack
	.p2align	2, 0x0
_OBJC_IVAR_$_ARISplashViewController._infoStack:
	.long	56                              ; 0x38

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.68:               ; @OBJC_METH_VAR_NAME_.68
	.asciz	"setAlignment:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.69
_OBJC_SELECTOR_REFERENCES_.69:
	.quad	l_OBJC_METH_VAR_NAME_.68

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.70:               ; @OBJC_METH_VAR_NAME_.70
	.asciz	"setAxis:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.71
_OBJC_SELECTOR_REFERENCES_.71:
	.quad	l_OBJC_METH_VAR_NAME_.70

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.72:               ; @OBJC_METH_VAR_NAME_.72
	.asciz	"setDistribution:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.73
_OBJC_SELECTOR_REFERENCES_.73:
	.quad	l_OBJC_METH_VAR_NAME_.72

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.74:               ; @OBJC_METH_VAR_NAME_.74
	.asciz	"setSpacing:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.75
_OBJC_SELECTOR_REFERENCES_.75:
	.quad	l_OBJC_METH_VAR_NAME_.74

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.76:               ; @OBJC_METH_VAR_NAME_.76
	.asciz	"viewDidLoad"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.77
_OBJC_SELECTOR_REFERENCES_.77:
	.quad	l_OBJC_METH_VAR_NAME_.76

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.78:               ; @OBJC_METH_VAR_NAME_.78
	.asciz	"view"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.79
_OBJC_SELECTOR_REFERENCES_.79:
	.quad	l_OBJC_METH_VAR_NAME_.78

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.80:               ; @OBJC_METH_VAR_NAME_.80
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.81
_OBJC_SELECTOR_REFERENCES_.81:
	.quad	l_OBJC_METH_VAR_NAME_.80

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.82"
_OBJC_CLASSLIST_REFERENCES_$_.82:
	.quad	_OBJC_CLASS_$_NSLayoutConstraint

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.83:               ; @OBJC_METH_VAR_NAME_.83
	.asciz	"widthAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.84
_OBJC_SELECTOR_REFERENCES_.84:
	.quad	l_OBJC_METH_VAR_NAME_.83

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.85:               ; @OBJC_METH_VAR_NAME_.85
	.asciz	"constraintEqualToAnchor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.86
_OBJC_SELECTOR_REFERENCES_.86:
	.quad	l_OBJC_METH_VAR_NAME_.85

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.87:               ; @OBJC_METH_VAR_NAME_.87
	.asciz	"heightAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.88
_OBJC_SELECTOR_REFERENCES_.88:
	.quad	l_OBJC_METH_VAR_NAME_.87

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.89:               ; @OBJC_METH_VAR_NAME_.89
	.asciz	"centerXAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.90
_OBJC_SELECTOR_REFERENCES_.90:
	.quad	l_OBJC_METH_VAR_NAME_.89

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.91:               ; @OBJC_METH_VAR_NAME_.91
	.asciz	"centerYAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.92
_OBJC_SELECTOR_REFERENCES_.92:
	.quad	l_OBJC_METH_VAR_NAME_.91

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.93"
_OBJC_CLASSLIST_REFERENCES_$_.93:
	.quad	_OBJC_CLASS_$_UIScreen

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.94:               ; @OBJC_METH_VAR_NAME_.94
	.asciz	"mainScreen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.95
_OBJC_SELECTOR_REFERENCES_.95:
	.quad	l_OBJC_METH_VAR_NAME_.94

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.96:               ; @OBJC_METH_VAR_NAME_.96
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.97
_OBJC_SELECTOR_REFERENCES_.97:
	.quad	l_OBJC_METH_VAR_NAME_.96

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.98:               ; @OBJC_METH_VAR_NAME_.98
	.asciz	"constraintEqualToConstant:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.99
_OBJC_SELECTOR_REFERENCES_.99:
	.quad	l_OBJC_METH_VAR_NAME_.98

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.100:              ; @OBJC_METH_VAR_NAME_.100
	.asciz	"topAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.101
_OBJC_SELECTOR_REFERENCES_.101:
	.quad	l_OBJC_METH_VAR_NAME_.100

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.102:              ; @OBJC_METH_VAR_NAME_.102
	.asciz	"constraintEqualToAnchor:constant:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.103
_OBJC_SELECTOR_REFERENCES_.103:
	.quad	l_OBJC_METH_VAR_NAME_.102

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.104:              ; @OBJC_METH_VAR_NAME_.104
	.asciz	"bottomAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.105
_OBJC_SELECTOR_REFERENCES_.105:
	.quad	l_OBJC_METH_VAR_NAME_.104

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.106"
_OBJC_CLASSLIST_REFERENCES_$_.106:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.107:              ; @OBJC_METH_VAR_NAME_.107
	.asciz	"arrayWithObjects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.108
_OBJC_SELECTOR_REFERENCES_.108:
	.quad	l_OBJC_METH_VAR_NAME_.107

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.109:              ; @OBJC_METH_VAR_NAME_.109
	.asciz	"activateConstraints:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.110
_OBJC_SELECTOR_REFERENCES_.110:
	.quad	l_OBJC_METH_VAR_NAME_.109

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.111"
_OBJC_CLASSLIST_REFERENCES_$_.111:
	.quad	_OBJC_CLASS_$_UIView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.112:              ; @OBJC_METH_VAR_NAME_.112
	.asciz	"addArrangedSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.113
_OBJC_SELECTOR_REFERENCES_.113:
	.quad	l_OBJC_METH_VAR_NAME_.112

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.114:              ; @OBJC_METH_VAR_NAME_.114
	.asciz	"setActive:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.115
_OBJC_SELECTOR_REFERENCES_.115:
	.quad	l_OBJC_METH_VAR_NAME_.114

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.116:              ; @OBJC_METH_VAR_NAME_.116
	.asciz	"imageWithRenderingMode:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.117
_OBJC_SELECTOR_REFERENCES_.117:
	.quad	l_OBJC_METH_VAR_NAME_.116

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.118:              ; @OBJC_METH_VAR_NAME_.118
	.asciz	"setContentMode:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.119
_OBJC_SELECTOR_REFERENCES_.119:
	.quad	l_OBJC_METH_VAR_NAME_.118

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.120:              ; @OBJC_METH_VAR_NAME_.120
	.asciz	"size"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.121
_OBJC_SELECTOR_REFERENCES_.121:
	.quad	l_OBJC_METH_VAR_NAME_.120

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.122:              ; @OBJC_METH_VAR_NAME_.122
	.asciz	"labelColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.123
_OBJC_SELECTOR_REFERENCES_.123:
	.quad	l_OBJC_METH_VAR_NAME_.122

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.124:              ; @OBJC_METH_VAR_NAME_.124
	.asciz	"setTintColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.125
_OBJC_SELECTOR_REFERENCES_.125:
	.quad	l_OBJC_METH_VAR_NAME_.124

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.126:              ; @OBJC_METH_VAR_NAME_.126
	.asciz	"leadingAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.127
_OBJC_SELECTOR_REFERENCES_.127:
	.quad	l_OBJC_METH_VAR_NAME_.126

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.128:              ; @OBJC_METH_VAR_NAME_.128
	.asciz	"systemFontOfSize:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.129
_OBJC_SELECTOR_REFERENCES_.129:
	.quad	l_OBJC_METH_VAR_NAME_.128

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.130:              ; @OBJC_METH_VAR_NAME_.130
	.asciz	"sizeToFit"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.131
_OBJC_SELECTOR_REFERENCES_.131:
	.quad	l_OBJC_METH_VAR_NAME_.130

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.132:              ; @OBJC_METH_VAR_NAME_.132
	.asciz	"trailingAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.133
_OBJC_SELECTOR_REFERENCES_.133:
	.quad	l_OBJC_METH_VAR_NAME_.132

	.section	__TEXT,__cstring,cstring_literals
l_.str.134:                             ; @.str.134
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_32_e5_v8?0l" ; @"__block_descriptor_32_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_32_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.134
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	"___39-[ARISplashViewController dismissSelf:]_block_invoke"@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.135"
_OBJC_CLASSLIST_REFERENCES_$_.135:
	.quad	_OBJC_CLASS_$_ARITweakManager

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.136:              ; @OBJC_METH_VAR_NAME_.136
	.asciz	"sharedInstance"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.137
_OBJC_SELECTOR_REFERENCES_.137:
	.quad	l_OBJC_METH_VAR_NAME_.136

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.138:              ; @OBJC_METH_VAR_NAME_.138
	.asciz	"setValue:forKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.139
_OBJC_SELECTOR_REFERENCES_.139:
	.quad	l_OBJC_METH_VAR_NAME_.138

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.140:              ; @OBJC_METH_VAR_NAME_.140
	.asciz	"dismissViewControllerAnimated:completion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.141
_OBJC_SELECTOR_REFERENCES_.141:
	.quad	l_OBJC_METH_VAR_NAME_.140

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.142:              ; @OBJC_METH_VAR_NAME_.142
	.asciz	"viewWillAppear:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.143
_OBJC_SELECTOR_REFERENCES_.143:
	.quad	l_OBJC_METH_VAR_NAME_.142

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.144:              ; @OBJC_METH_VAR_NAME_.144
	.asciz	"dismissFloatingDockIfPossible"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.145
_OBJC_SELECTOR_REFERENCES_.145:
	.quad	l_OBJC_METH_VAR_NAME_.144

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.146:              ; @OBJC_METH_VAR_NAME_.146
	.asciz	"viewDidDisappear:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.147
_OBJC_SELECTOR_REFERENCES_.147:
	.quad	l_OBJC_METH_VAR_NAME_.146

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.148:              ; @OBJC_METH_VAR_NAME_.148
	.asciz	"presentFloatingDockIfPossible"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.149
_OBJC_SELECTOR_REFERENCES_.149:
	.quad	l_OBJC_METH_VAR_NAME_.148

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_:                     ; @OBJC_CLASS_NAME_
	.asciz	"ARISplashViewController"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_ARISplashViewController"
__OBJC_METACLASS_RO_$_ARISplashViewController:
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
	.globl	_OBJC_METACLASS_$_ARISplashViewController ; @"OBJC_METACLASS_$_ARISplashViewController"
	.p2align	3, 0x0
_OBJC_METACLASS_$_ARISplashViewController:
	.quad	_OBJC_METACLASS_$_NSProxy@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_ARISplashViewController@AUTH(da,25080,addr)

	.section	__TEXT,__cstring,cstring_literals
l_OBJC_LAYOUT_BITMAP_:                  ; @OBJC_LAYOUT_BITMAP_
	.asciz	"\b"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.150:              ; @OBJC_METH_VAR_NAME_.150
	.asciz	"initWithSubtitle:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_:                  ; @OBJC_METH_VAR_TYPE_
	.asciz	"@24@0:8@16"

l_OBJC_METH_VAR_TYPE_.151:              ; @OBJC_METH_VAR_TYPE_.151
	.asciz	"v16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.152:              ; @OBJC_METH_VAR_NAME_.152
	.asciz	"addEntry:image:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.153:              ; @OBJC_METH_VAR_TYPE_.153
	.asciz	"v32@0:8@16@24"

l_OBJC_METH_VAR_TYPE_.154:              ; @OBJC_METH_VAR_TYPE_.154
	.asciz	"v24@0:8@16"

l_OBJC_METH_VAR_TYPE_.155:              ; @OBJC_METH_VAR_TYPE_.155
	.asciz	"v20@0:8B16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.156:              ; @OBJC_METH_VAR_NAME_.156
	.asciz	".cxx_destruct"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_ARISplashViewController"
__OBJC_$_INSTANCE_METHODS_ARISplashViewController:
	.long	24                              ; 0x18
	.long	7                               ; 0x7
	.quad	l_OBJC_METH_VAR_NAME_.150
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[ARISplashViewController initWithSubtitle:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.76
	.quad	l_OBJC_METH_VAR_TYPE_.151
	.quad	"-[ARISplashViewController viewDidLoad]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.152
	.quad	l_OBJC_METH_VAR_TYPE_.153
	.quad	"-[ARISplashViewController addEntry:image:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.50
	.quad	l_OBJC_METH_VAR_TYPE_.154
	.quad	"-[ARISplashViewController dismissSelf:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.142
	.quad	l_OBJC_METH_VAR_TYPE_.155
	.quad	"-[ARISplashViewController viewWillAppear:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.146
	.quad	l_OBJC_METH_VAR_TYPE_.155
	.quad	"-[ARISplashViewController viewDidDisappear:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.156
	.quad	l_OBJC_METH_VAR_TYPE_.151
	.quad	"-[ARISplashViewController .cxx_destruct]"@AUTH(ia,0,addr)

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.157:              ; @OBJC_METH_VAR_NAME_.157
	.asciz	"_matEffect"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.158:              ; @OBJC_METH_VAR_TYPE_.158
	.asciz	"@\"UIVisualEffectView\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.159:              ; @OBJC_METH_VAR_NAME_.159
	.asciz	"_tweakIcon"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.160:              ; @OBJC_METH_VAR_TYPE_.160
	.asciz	"@\"UIImageView\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.161:              ; @OBJC_METH_VAR_NAME_.161
	.asciz	"_tweakLabel"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.162:              ; @OBJC_METH_VAR_TYPE_.162
	.asciz	"@\"UILabel\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.163:              ; @OBJC_METH_VAR_NAME_.163
	.asciz	"_description"

l_OBJC_METH_VAR_NAME_.164:              ; @OBJC_METH_VAR_NAME_.164
	.asciz	"_ren"

l_OBJC_METH_VAR_NAME_.165:              ; @OBJC_METH_VAR_NAME_.165
	.asciz	"_dismiss"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.166:              ; @OBJC_METH_VAR_TYPE_.166
	.asciz	"@\"UIButton\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.167:              ; @OBJC_METH_VAR_NAME_.167
	.asciz	"_infoStack"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.168:              ; @OBJC_METH_VAR_TYPE_.168
	.asciz	"@\"UIStackView\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.169:              ; @OBJC_METH_VAR_NAME_.169
	.asciz	"_subtitle"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.170:              ; @OBJC_METH_VAR_TYPE_.170
	.asciz	"@\"NSString\""

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_VARIABLES_ARISplashViewController"
__OBJC_$_INSTANCE_VARIABLES_ARISplashViewController:
	.long	32                              ; 0x20
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARISplashViewController._matEffect
	.quad	l_OBJC_METH_VAR_NAME_.157
	.quad	l_OBJC_METH_VAR_TYPE_.158
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARISplashViewController._tweakIcon
	.quad	l_OBJC_METH_VAR_NAME_.159
	.quad	l_OBJC_METH_VAR_TYPE_.160
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARISplashViewController._tweakLabel
	.quad	l_OBJC_METH_VAR_NAME_.161
	.quad	l_OBJC_METH_VAR_TYPE_.162
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARISplashViewController._description
	.quad	l_OBJC_METH_VAR_NAME_.163
	.quad	l_OBJC_METH_VAR_TYPE_.162
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARISplashViewController._ren
	.quad	l_OBJC_METH_VAR_NAME_.164
	.quad	l_OBJC_METH_VAR_TYPE_.162
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARISplashViewController._dismiss
	.quad	l_OBJC_METH_VAR_NAME_.165
	.quad	l_OBJC_METH_VAR_TYPE_.166
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARISplashViewController._infoStack
	.quad	l_OBJC_METH_VAR_NAME_.167
	.quad	l_OBJC_METH_VAR_TYPE_.168
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARISplashViewController._subtitle
	.quad	l_OBJC_METH_VAR_NAME_.169
	.quad	l_OBJC_METH_VAR_TYPE_.170
	.long	3                               ; 0x3
	.long	8                               ; 0x8

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_ARISplashViewController"
__OBJC_CLASS_RO_$_ARISplashViewController:
	.long	388                             ; 0x184
	.long	8                               ; 0x8
	.long	72                              ; 0x48
	.space	4
	.quad	l_OBJC_LAYOUT_BITMAP_
	.quad	l_OBJC_CLASS_NAME_
	.quad	__OBJC_$_INSTANCE_METHODS_ARISplashViewController@AUTH(da,49936,addr)
	.quad	0
	.quad	__OBJC_$_INSTANCE_VARIABLES_ARISplashViewController
	.quad	0
	.quad	0

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_ARISplashViewController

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
	.asciz	"ARISplashViewController"
l_rl_sn_0:
	.asciz	"UIViewController"
	.section	__DATA,__rl_classes,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_cn_0
	.quad	l_rl_sn_0
	.quad	_OBJC_CLASS_$_ARISplashViewController
.subsections_via_symbols
