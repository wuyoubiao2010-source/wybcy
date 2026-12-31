	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[MWWindowView init]
"-[MWWindowView init]":                 ; @"\01-[MWWindowView init]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #240
	stp	d9, d8, [sp, #128]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #144]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #160]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #176]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #192]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #208]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #224]            ; 16-byte Folded Spill
	add	x29, sp, #224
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
Lloh0:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGE
Lloh1:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGEOFF]
	stp	x0, x8, [sp, #112]
Lloh2:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh3:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	add	x0, sp, #112
	bl	_objc_msgSendSuper2
	mov	x19, x0
	cbz	x0, LBB0_2
; %bb.1:
Lloh4:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh5:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh6:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh7:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh8:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.4@PAGE
Lloh9:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.4@PAGEOFF]
	bl	_objc_msgSend
Lloh10:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh11:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	mov	x8, #4636737291354636288        ; =0x4059000000000000
	fmov	d8, x8
	movi.2d	v0, #0000000000000000
	mov	x0, x19
	mov.16b	v1, v8
	mov.16b	v2, v8
	mov.16b	v3, v8
	bl	_objc_msgSend
Lloh12:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh13:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	mov	x0, x19
	mov	x1, x27
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh14:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh15:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
	mov	x0, x19
	mov	x1, x23
	str	x23, [sp, #72]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh16:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.12@PAGE
Lloh17:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.12@PAGEOFF]
	str	x1, [sp, #32]                   ; 8-byte Folded Spill
	fmov	d0, #5.00000000
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	adrp	x26, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh18:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.15@PAGE
Lloh19:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.15@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_objc_retainAutorelease
Lloh20:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh21:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
	str	x1, [sp, #48]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh22:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.19@PAGE
Lloh23:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.19@PAGEOFF]
	str	x1, [sp, #40]                   ; 8-byte Folded Spill
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
Lloh24:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh25:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
	mov	x0, x19
	mov	x1, x23
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Lloh26:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.23@PAGE
Lloh27:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.23@PAGEOFF]
	mov	x0, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Lloh28:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.25@PAGE
Lloh29:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.25@PAGEOFF]
	mov	x0, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	adrp	x28, _OBJC_CLASSLIST_REFERENCES_$_.26@PAGE
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.26@PAGEOFF]
	bl	_objc_alloc
	mov	x21, x0
Lloh30:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh31:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	str	x1, [sp, #64]                   ; 8-byte Folded Spill
	mov	x0, x20
	bl	_objc_msgSend
	mov.16b	v3, v0
Lloh32:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.30@PAGE
Lloh33:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.30@PAGEOFF]
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x21
	mov	x25, x1
	mov.16b	v2, v8
	bl	_objc_msgSend
	mov	x21, x0
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
Lloh34:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh35:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	mov	x1, x27
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh36:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.34@PAGE
Lloh37:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
	mov	x0, x21
	mov	x1, x24
	mov	w2, #6                          ; =0x6
	bl	_objc_msgSend
Lloh38:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh39:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.26@PAGEOFF]
	bl	_objc_alloc_init
	mov	x21, x0
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh40:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.38@PAGE
Lloh41:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.38@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	mov	x1, x27
	mov	x26, x27
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh42:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.40@PAGE
Lloh43:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.40@PAGEOFF]
	mov	x0, x21
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x21
	mov	x1, x23
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Lloh44:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh45:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
Lloh46:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGE
Lloh47:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.43@PAGEOFF]
	bl	_objc_alloc
	mov	x22, x0
Lloh48:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.45@PAGE
Lloh49:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.45@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x0, x22
	mov	x23, x25
	mov	x1, x25
	bl	_objc_msgSend
	mov	x21, x0
Lloh50:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh51:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh52:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.49@PAGE
Lloh53:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.49@PAGEOFF]
	mov	x0, x21
	str	x21, [sp, #104]                 ; 8-byte Folded Spill
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh54:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.50@PAGE
Lloh55:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.50@PAGEOFF]
Lloh56:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh57:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
Lloh58:
	adrp	x8, _UIFontWeightBold@GOTPAGE
Lloh59:
	ldr	x8, [x8, _UIFontWeightBold@GOTPAGEOFF]
Lloh60:
	ldr	d1, [x8]
Lloh61:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.54@PAGE
Lloh62:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.54@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh63:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh64:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
	mov	x0, x21
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh65:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.58@PAGE
Lloh66:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.58@PAGEOFF]
Lloh67:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh68:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
	mov	x0, x21
	bl	_objc_msgSend
	mov	x0, x21
	mov	x1, x24
	mov	w2, #62                         ; =0x3e
	bl	_objc_msgSend
Lloh69:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.60@PAGE
Lloh70:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.60@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
Lloh71:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.61@PAGE
Lloh72:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.61@PAGEOFF]
	bl	_objc_alloc
	mov	x22, x0
Lloh73:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh74:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x0, x22
	mov	x1, x25
	str	x25, [sp, #8]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x21, x0
Lloh75:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.65@PAGE
Lloh76:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.65@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x21
	mov	x1, x27
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh77:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.67@PAGE
Lloh78:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.67@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov	x0, x21
	ldr	x25, [sp, #72]                  ; 8-byte Folded Reload
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x28, [sp, #32]                  ; 8-byte Folded Reload
	mov	x1, x28
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh79:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.69@PAGE
Lloh80:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.69@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cmp	x0, #6
	mov	w8, #4                          ; =0x4
	csinc	x2, x8, xzr, ne
	mov	x0, x21
	mov	x1, x24
	mov	x27, x24
	bl	_objc_msgSend
Lloh81:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.71@PAGE
Lloh82:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.71@PAGEOFF]
Lloh83:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh84:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
	mov	x0, x21
	str	x21, [sp, #96]                  ; 8-byte Folded Spill
	mov	x1, x24
	mov	x2, x19
	mov	w4, #64                         ; =0x40
	bl	_objc_msgSend
Lloh85:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.75@PAGE
Lloh86:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.75@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
Lloh87:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.61@PAGE
Lloh88:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.61@PAGEOFF]
	bl	_objc_alloc
	mov	x22, x0
Lloh89:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh90:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x0, x22
	mov	x1, x23
	bl	_objc_msgSend
	mov	x23, x0
Lloh91:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.79@PAGE
Lloh92:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.79@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	str	x26, [sp, #16]                  ; 8-byte Folded Spill
	mov	x1, x26
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh93:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.81@PAGE
Lloh94:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.81@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov	x0, x23
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x21, x28
	mov	x1, x28
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh95:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.83@PAGE
Lloh96:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.83@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cmp	x0, #6
	mov	w8, #4                          ; =0x4
	csinc	x2, x8, xzr, ne
	mov	x0, x23
	mov	x1, x27
	bl	_objc_msgSend
Lloh97:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.85@PAGE
Lloh98:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.85@PAGEOFF]
	mov	x0, x23
	str	x23, [sp, #80]                  ; 8-byte Folded Spill
	mov	x1, x24
	mov	x2, x19
	mov	w4, #64                         ; =0x40
	bl	_objc_msgSend
Lloh99:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh100:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
	mov	x0, x19
	mov	x2, x23
	bl	_objc_msgSend
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_.61@PAGE
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.61@PAGEOFF]
	bl	_objc_alloc
	mov	x22, x0
Lloh101:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.89@PAGE
Lloh102:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.89@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x0, x22
	ldr	x28, [sp, #8]                   ; 8-byte Folded Reload
	mov	x1, x28
	bl	_objc_msgSend
	mov	x23, x0
Lloh103:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.91@PAGE
Lloh104:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.91@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	mov	x1, x26
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh105:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.93@PAGE
Lloh106:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.93@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov	x0, x23
	ldr	x26, [sp, #72]                  ; 8-byte Folded Reload
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x21
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh107:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.95@PAGE
Lloh108:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.95@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cmp	x0, #6
	mov	w8, #4                          ; =0x4
	csinc	x2, x8, xzr, ne
	mov	x0, x23
	mov	x1, x27
	bl	_objc_msgSend
Lloh109:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh110:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
	mov	x0, x23
	mov	x1, x24
	mov	x2, x19
	mov	w4, #64                         ; =0x40
	bl	_objc_msgSend
Lloh111:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.99@PAGE
Lloh112:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.99@PAGEOFF]
	mov	x0, x19
	mov	x2, x23
	str	x23, [sp, #24]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.61@PAGEOFF]
	bl	_objc_alloc
	mov	x22, x0
Lloh113:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.101@PAGE
Lloh114:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.101@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x0, x22
	mov	x1, x28
	bl	_objc_msgSend
	mov	x25, x0
Lloh115:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh116:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x25
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	x2, x24
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
Lloh117:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.105@PAGE
Lloh118:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.105@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov	x0, x25
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x21
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	mov	x0, x25
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh119:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.107@PAGE
Lloh120:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.107@PAGEOFF]
	movi.2d	v0, #0000000000000000
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	_objc_retainAutorelease
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x24, x0
	mov	x0, x25
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov	x2, x24
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
Lloh121:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh122:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cmp	x0, #6
	mov	w8, #4                          ; =0x4
	csinc	x2, x8, xzr, ne
	mov	x0, x25
	mov	x1, x27
	bl	_objc_msgSend
Lloh123:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.111@PAGE
Lloh124:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.111@PAGEOFF]
	mov	x0, x19
	mov	x2, x25
	bl	_objc_msgSend
Lloh125:
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGE
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGEOFF]
	bl	_objc_alloc
Lloh126:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.114@PAGE
Lloh127:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.114@PAGEOFF]
Lloh128:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.116@PAGE
Lloh129:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.116@PAGEOFF]
	mov	x1, x26
	mov	x2, x19
	bl	_objc_msgSend
	mov	x2, x0
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
Lloh130:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.118@PAGE
Lloh131:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.118@PAGEOFF]
	ldr	x28, [sp, #88]                  ; 8-byte Folded Reload
	mov	x0, x28
	mov	x1, x27
	bl	_objc_msgSend
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.119@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.119@PAGEOFF]
	bl	_objc_alloc
Lloh132:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.121@PAGE
Lloh133:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.121@PAGEOFF]
	mov	x1, x26
	mov	x2, x19
	bl	_objc_msgSend
	mov	x2, x0
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	mov	x0, x28
	mov	x1, x27
	bl	_objc_msgSend
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.112@PAGEOFF]
	bl	_objc_alloc
Lloh134:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.123@PAGE
Lloh135:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.123@PAGEOFF]
	mov	x1, x26
	mov	x2, x19
	bl	_objc_msgSend
	mov	x2, x0
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	mov	x0, x25
	mov	x1, x27
	bl	_objc_msgSend
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.119@PAGEOFF]
	bl	_objc_alloc
Lloh136:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.125@PAGE
Lloh137:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.125@PAGEOFF]
	mov	x1, x26
	mov	x2, x19
	bl	_objc_msgSend
	mov	x24, x0
Lloh138:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.127@PAGE
Lloh139:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.127@PAGEOFF]
	mov	w2, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x0, x25
	mov	x1, x27
	mov	x2, x24
	bl	_objc_msgSend
Lloh140:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGE
Lloh141:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.128@PAGEOFF]
	bl	_objc_alloc
Lloh142:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.130@PAGE
Lloh143:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.130@PAGEOFF]
	mov	x1, x26
	mov	x2, x19
	bl	_objc_msgSend
	mov	x26, x0
	mov	x0, x25
	mov	x1, x27
	mov	x2, x26
	bl	_objc_msgSend
Lloh144:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.132@PAGE
Lloh145:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.132@PAGEOFF]
	mov	x0, x28
	mov	x1, x22
	mov	x2, x25
	bl	_objc_msgSend
	mov	x0, x28
	mov	x1, x22
	ldr	x2, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x0, x28
	mov	x1, x22
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x28
	mov	x1, x22
	ldr	x2, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x0, x28
	mov	x1, x22
	ldr	x2, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x0, x19
	mov	x1, x22
	ldr	x23, [sp, #56]                  ; 8-byte Folded Reload
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x19
	mov	x1, x22
	mov	x2, x28
	bl	_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov.16b	v1, v0
Lloh146:
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.133@PAGE
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.133@PAGEOFF]
Lloh147:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.135@PAGE
Lloh148:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.135@PAGEOFF]
	fmov	d0, #1.00000000
	mov	x1, x27
	mov	x2, x23
	mov	w3, #3                          ; =0x3
	mov	x4, #0                          ; =0x0
	mov	x5, x19
	mov	w6, #3                          ; =0x3
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
Lloh149:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.137@PAGE
Lloh150:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.137@PAGEOFF]
	mov	x0, x19
	mov	x1, x22
	mov	x2, x28
	bl	_objc_msgSend
	mov	x0, x28
	bl	_objc_release
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.133@PAGEOFF]
	fmov	d0, #1.00000000
	movi.2d	v1, #0000000000000000
	mov	x1, x27
	mov	x2, x23
	mov	w3, #1                          ; =0x1
	mov	x4, #0                          ; =0x0
	mov	x5, x19
	mov	w6, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x19
	mov	x1, x22
	mov	x2, x28
	bl	_objc_msgSend
	mov	x0, x28
	bl	_objc_release
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.133@PAGEOFF]
	fmov	d0, #1.00000000
	movi.2d	v1, #0000000000000000
	mov	x1, x27
	mov	x2, x23
	mov	w3, #2                          ; =0x2
	mov	x4, #0                          ; =0x0
	mov	x5, x19
	mov	w6, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x19
	mov	x1, x22
	mov	x2, x28
	bl	_objc_msgSend
	mov	x0, x28
	bl	_objc_release
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.133@PAGEOFF]
	fmov	d0, #1.00000000
	movi.2d	v1, #0000000000000000
	mov	x1, x27
	mov	x2, x23
	mov	w3, #4                          ; =0x4
	mov	x4, #0                          ; =0x0
	mov	x5, x19
	mov	w6, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x19
	mov	x1, x22
	mov	x2, x27
	bl	_objc_msgSend
	mov	x0, x27
	bl	_objc_release
	mov	x0, x19
	bl	_objc_retain
	mov	x0, x26
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #80]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
LBB0_2:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #224]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #208]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #192]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #176]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #160]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #144]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #128]              ; 16-byte Folded Reload
	add	sp, sp, #240
	retab
	.loh AdrpLdr	Lloh2, Lloh3
	.loh AdrpLdr	Lloh0, Lloh1
	.loh AdrpLdr	Lloh149, Lloh150
	.loh AdrpLdr	Lloh147, Lloh148
	.loh AdrpLdr	Lloh144, Lloh145
	.loh AdrpLdr	Lloh142, Lloh143
	.loh AdrpLdr	Lloh140, Lloh141
	.loh AdrpLdr	Lloh138, Lloh139
	.loh AdrpLdr	Lloh136, Lloh137
	.loh AdrpLdr	Lloh134, Lloh135
	.loh AdrpLdr	Lloh132, Lloh133
	.loh AdrpLdr	Lloh130, Lloh131
	.loh AdrpLdr	Lloh128, Lloh129
	.loh AdrpAdrp	Lloh126, Lloh128
	.loh AdrpLdr	Lloh126, Lloh127
	.loh AdrpAdrp	Lloh125, Lloh146
	.loh AdrpLdr	Lloh123, Lloh124
	.loh AdrpLdr	Lloh121, Lloh122
	.loh AdrpLdr	Lloh119, Lloh120
	.loh AdrpLdr	Lloh117, Lloh118
	.loh AdrpLdr	Lloh115, Lloh116
	.loh AdrpLdr	Lloh113, Lloh114
	.loh AdrpLdr	Lloh111, Lloh112
	.loh AdrpLdr	Lloh109, Lloh110
	.loh AdrpLdr	Lloh107, Lloh108
	.loh AdrpLdr	Lloh105, Lloh106
	.loh AdrpLdr	Lloh103, Lloh104
	.loh AdrpLdr	Lloh101, Lloh102
	.loh AdrpLdr	Lloh99, Lloh100
	.loh AdrpLdr	Lloh97, Lloh98
	.loh AdrpLdr	Lloh95, Lloh96
	.loh AdrpLdr	Lloh93, Lloh94
	.loh AdrpLdr	Lloh91, Lloh92
	.loh AdrpLdr	Lloh89, Lloh90
	.loh AdrpLdr	Lloh87, Lloh88
	.loh AdrpLdr	Lloh85, Lloh86
	.loh AdrpLdr	Lloh83, Lloh84
	.loh AdrpAdrp	Lloh81, Lloh83
	.loh AdrpLdr	Lloh81, Lloh82
	.loh AdrpLdr	Lloh79, Lloh80
	.loh AdrpLdr	Lloh77, Lloh78
	.loh AdrpLdr	Lloh75, Lloh76
	.loh AdrpLdr	Lloh73, Lloh74
	.loh AdrpLdr	Lloh71, Lloh72
	.loh AdrpLdr	Lloh69, Lloh70
	.loh AdrpAdd	Lloh67, Lloh68
	.loh AdrpLdr	Lloh65, Lloh66
	.loh AdrpLdr	Lloh63, Lloh64
	.loh AdrpLdr	Lloh61, Lloh62
	.loh AdrpLdrGotLdr	Lloh58, Lloh59, Lloh60
	.loh AdrpLdr	Lloh56, Lloh57
	.loh AdrpAdrp	Lloh54, Lloh56
	.loh AdrpLdr	Lloh54, Lloh55
	.loh AdrpLdr	Lloh52, Lloh53
	.loh AdrpLdr	Lloh50, Lloh51
	.loh AdrpLdr	Lloh48, Lloh49
	.loh AdrpLdr	Lloh46, Lloh47
	.loh AdrpLdr	Lloh44, Lloh45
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
	.loh AdrpLdr	Lloh18, Lloh19
	.loh AdrpLdr	Lloh16, Lloh17
	.loh AdrpLdr	Lloh14, Lloh15
	.loh AdrpLdr	Lloh12, Lloh13
	.loh AdrpLdr	Lloh10, Lloh11
	.loh AdrpLdr	Lloh8, Lloh9
	.loh AdrpLdr	Lloh6, Lloh7
	.loh AdrpAdrp	Lloh4, Lloh6
	.loh AdrpLdr	Lloh4, Lloh5
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView initWithContentView:identifier:scene:]
"-[MWWindowView initWithContentView:identifier:scene:]": ; @"\01-[MWWindowView initWithContentView:identifier:scene:]"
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
	mov	x21, x4
	mov	x20, x3
	mov	x23, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	_objc_retain
	mov	x22, x0
Lloh151:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh152:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, x23
	bl	_objc_msgSend
	mov	x21, x0
	cbz	x0, LBB1_2
; %bb.1:
Lloh153:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.139@PAGE
Lloh154:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.139@PAGEOFF]
	mov	x0, x21
	mov	x2, x20
	bl	_objc_msgSend
Lloh155:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.141@PAGE
Lloh156:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.141@PAGEOFF]
	mov	x0, x21
	mov	x2, x19
	bl	_objc_msgSend
Lloh157:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.143@PAGE
Lloh158:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.143@PAGEOFF]
	mov	x0, x21
	mov	x2, x22
	bl	_objc_msgSend
Lloh159:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.145@PAGE
Lloh160:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.145@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
Lloh161:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.147@PAGE
Lloh162:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.147@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh163:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.132@PAGE
Lloh164:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.132@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
Lloh165:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.149@PAGE
Lloh166:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.149@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	mov.16b	v8, v2
	mov.16b	v9, v3
Lloh167:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh168:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh169:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh170:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh171:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh172:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	bl	_objc_msgSend
	mov.16b	v10, v0
	mov	x0, x23
	bl	_objc_release
Lloh173:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.151@PAGE
Lloh174:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.151@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
Lloh175:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh176:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	cmp	x0, #1
	fcsel	d0, d8, d9, eq
	fcsel	d1, d9, d8, eq
	fmov	d3, #0.50000000
	fmul	d2, d0, d3
	fmadd	d3, d1, d3, d10
	mov	x8, #4636737291354636288        ; =0x4059000000000000
	fmov	d1, x8
	movi.2d	v0, #0000000000000000
	mov	x0, x21
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_retain
LBB1_2:
	mov	x0, x22
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp], #96             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh151, Lloh152
	.loh AdrpLdr	Lloh175, Lloh176
	.loh AdrpLdr	Lloh173, Lloh174
	.loh AdrpLdr	Lloh171, Lloh172
	.loh AdrpLdr	Lloh169, Lloh170
	.loh AdrpAdrp	Lloh167, Lloh169
	.loh AdrpLdr	Lloh167, Lloh168
	.loh AdrpLdr	Lloh165, Lloh166
	.loh AdrpLdr	Lloh163, Lloh164
	.loh AdrpLdr	Lloh161, Lloh162
	.loh AdrpLdr	Lloh159, Lloh160
	.loh AdrpLdr	Lloh157, Lloh158
	.loh AdrpLdr	Lloh155, Lloh156
	.loh AdrpLdr	Lloh153, Lloh154
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView applyHostOrientation]
"-[MWWindowView applyHostOrientation]": ; @"\01-[MWWindowView applyHostOrientation]"
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception0
; %bb.0:
	pacibsp
	stp	x26, x25, [sp, #-80]!           ; 16-byte Folded Spill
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
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	mov	x21, x0
Lloh177:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.153@PAGE
Lloh178:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.153@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB2_50
; %bb.1:
	mov	x19, x0
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.154@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.154@PAGEOFF]
Lloh179:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.156@PAGE
Lloh180:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.156@PAGEOFF]
	bl	_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	bl	_objc_release
	cbz	w22, LBB2_50
; %bb.2:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.154@PAGEOFF]
Lloh181:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.158@PAGE
Lloh182:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.158@PAGEOFF]
Ltmp0:
	bl	_objc_msgSend
Ltmp1:
; %bb.3:
Ltmp3:
	mov	x23, x0
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp4:
; %bb.4:
	mov	x22, x0
Lloh183:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.160@PAGE
Lloh184:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.160@PAGEOFF]
Ltmp5:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp6:
; %bb.5:
	mov	x19, x0
	mov	x0, x22
	bl	_objc_release
	sub	x8, x23, #5
	cmn	x8, #4
	b.lo	LBB2_10
; %bb.6:
Lloh185:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.162@PAGE
Lloh186:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.162@PAGEOFF]
Ltmp7:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp8:
; %bb.7:
	tbz	w0, #0, LBB2_10
; %bb.8:
Ltmp9:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
Ltmp10:
; %bb.9:
	cmp	x0, x23
	b.ne	LBB2_12
LBB2_10:
	mov	w20, #0                         ; =0x0
LBB2_11:
	mov	x0, x19
	bl	_objc_release
	b	LBB2_51
LBB2_12:
Ltmp12:
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp13:
; %bb.13:
	mov	x24, x0
Lloh187:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.164@PAGE
Lloh188:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.164@PAGEOFF]
Ltmp14:
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp15:
; %bb.14:
	tbz	w0, #0, LBB2_18
; %bb.15:
Ltmp16:
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp17:
; %bb.16:
Ltmp18:
	mov	x25, x0
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp19:
; %bb.17:
	mov	x22, x0
	mov	x0, x25
	bl	_objc_release
	b	LBB2_19
LBB2_18:
	mov	x22, #0                         ; =0x0
LBB2_19:
	mov	x0, x24
	bl	_objc_release
Lloh189:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.166@PAGE
Lloh190:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.166@PAGEOFF]
Ltmp20:
	mov	x0, x22
	mov	x1, x24
	bl	_objc_opt_respondsToSelector
Ltmp21:
; %bb.20:
	tbz	w0, #0, LBB2_24
; %bb.21:
Ltmp23:
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
Ltmp24:
; %bb.22:
	cbz	x0, LBB2_24
; %bb.23:
	mov	w8, #1                          ; =0x1
	lsl	w8, w8, w23
	tst	x0, x8
	b.eq	LBB2_42
LBB2_24:
Lloh191:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.168@PAGE
Lloh192:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.168@PAGEOFF]
Ltmp26:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp27:
; %bb.25:
	mov	x24, x0
Lloh193:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.170@PAGE
Lloh194:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.170@PAGEOFF]
Ltmp28:
	mov	x1, x25
	bl	_objc_opt_respondsToSelector
Ltmp29:
; %bb.26:
	tbz	w0, #0, LBB2_39
; %bb.27:
Ltmp30:
	mov	x0, x24
	mov	x1, x25
	mov	x2, x23
	bl	_objc_msgSend
Ltmp31:
; %bb.28:
Ltmp32:
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp33:
; %bb.29:
	mov	x25, x0
Lloh195:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.172@PAGE
Lloh196:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.172@PAGEOFF]
Ltmp34:
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
Ltmp35:
; %bb.30:
	mov	x26, x0
	mov	x0, x25
	bl	_objc_release
	tbz	w26, #0, LBB2_33
; %bb.31:
Ltmp44:
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp45:
; %bb.32:
Ltmp46:
	mov	x20, x0
	mov	x1, x23
	mov	x2, x24
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp47:
	b	LBB2_38
LBB2_33:
Ltmp36:
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp37:
; %bb.34:
	mov	x25, x0
Lloh197:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.174@PAGE
Lloh198:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.174@PAGEOFF]
Ltmp38:
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
Ltmp39:
; %bb.35:
	mov	x26, x0
	mov	x0, x25
	bl	_objc_release
	tbz	w26, #0, LBB2_39
; %bb.36:
Ltmp40:
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp41:
; %bb.37:
Ltmp42:
	mov	x20, x0
	mov	x1, x23
	mov	x2, x24
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp43:
LBB2_38:
	mov	x0, x20
	bl	_objc_release
	mov	w20, #1                         ; =0x1
	b	LBB2_40
LBB2_39:
	mov	w20, #0                         ; =0x0
LBB2_40:
	mov	x0, x24
	bl	_objc_release
LBB2_41:
	mov	x0, x22
	bl	_objc_release
	b	LBB2_11
LBB2_42:
	mov	w20, #0                         ; =0x0
	b	LBB2_41
LBB2_43:
Ltmp25:
	b	LBB2_48
LBB2_44:
Ltmp22:
	b	LBB2_48
LBB2_45:
Ltmp48:
	b	LBB2_48
LBB2_46:
Ltmp2:
	b	LBB2_48
LBB2_47:
Ltmp11:
LBB2_48:
	cmp	w1, #1
	b.ne	LBB2_52
; %bb.49:
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB2_50:
	mov	w20, #0                         ; =0x0
LBB2_51:
	mov	x0, x20
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	retab
LBB2_52:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh177, Lloh178
	.loh AdrpLdr	Lloh179, Lloh180
	.loh AdrpLdr	Lloh181, Lloh182
	.loh AdrpLdr	Lloh183, Lloh184
	.loh AdrpLdr	Lloh185, Lloh186
	.loh AdrpLdr	Lloh187, Lloh188
	.loh AdrpLdr	Lloh189, Lloh190
	.loh AdrpLdr	Lloh191, Lloh192
	.loh AdrpLdr	Lloh193, Lloh194
	.loh AdrpLdr	Lloh195, Lloh196
	.loh AdrpLdr	Lloh197, Lloh198
Lfunc_end0:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table2:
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
	.uleb128 Ltmp11-Lfunc_begin0            ;     jumps to Ltmp11
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp6-Lfunc_begin0             ; >> Call Site 4 <<
	.uleb128 Ltmp7-Ltmp6                    ;   Call between Ltmp6 and Ltmp7
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp7-Lfunc_begin0             ; >> Call Site 5 <<
	.uleb128 Ltmp10-Ltmp7                   ;   Call between Ltmp7 and Ltmp10
	.uleb128 Ltmp11-Lfunc_begin0            ;     jumps to Ltmp11
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp10-Lfunc_begin0            ; >> Call Site 6 <<
	.uleb128 Ltmp12-Ltmp10                  ;   Call between Ltmp10 and Ltmp12
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp12-Lfunc_begin0            ; >> Call Site 7 <<
	.uleb128 Ltmp19-Ltmp12                  ;   Call between Ltmp12 and Ltmp19
	.uleb128 Ltmp22-Lfunc_begin0            ;     jumps to Ltmp22
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp19-Lfunc_begin0            ; >> Call Site 8 <<
	.uleb128 Ltmp20-Ltmp19                  ;   Call between Ltmp19 and Ltmp20
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp20-Lfunc_begin0            ; >> Call Site 9 <<
	.uleb128 Ltmp21-Ltmp20                  ;   Call between Ltmp20 and Ltmp21
	.uleb128 Ltmp22-Lfunc_begin0            ;     jumps to Ltmp22
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp23-Lfunc_begin0            ; >> Call Site 10 <<
	.uleb128 Ltmp24-Ltmp23                  ;   Call between Ltmp23 and Ltmp24
	.uleb128 Ltmp25-Lfunc_begin0            ;     jumps to Ltmp25
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp26-Lfunc_begin0            ; >> Call Site 11 <<
	.uleb128 Ltmp35-Ltmp26                  ;   Call between Ltmp26 and Ltmp35
	.uleb128 Ltmp48-Lfunc_begin0            ;     jumps to Ltmp48
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp35-Lfunc_begin0            ; >> Call Site 12 <<
	.uleb128 Ltmp44-Ltmp35                  ;   Call between Ltmp35 and Ltmp44
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp44-Lfunc_begin0            ; >> Call Site 13 <<
	.uleb128 Ltmp39-Ltmp44                  ;   Call between Ltmp44 and Ltmp39
	.uleb128 Ltmp48-Lfunc_begin0            ;     jumps to Ltmp48
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp39-Lfunc_begin0            ; >> Call Site 14 <<
	.uleb128 Ltmp40-Ltmp39                  ;   Call between Ltmp39 and Ltmp40
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp40-Lfunc_begin0            ; >> Call Site 15 <<
	.uleb128 Ltmp43-Ltmp40                  ;   Call between Ltmp40 and Ltmp43
	.uleb128 Ltmp48-Lfunc_begin0            ;     jumps to Ltmp48
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp43-Lfunc_begin0            ; >> Call Site 16 <<
	.uleb128 Lfunc_end0-Ltmp43              ;   Call between Ltmp43 and Lfunc_end0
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
Ltmp158:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp158
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[MWWindowView contentIsCounterRotated]
"-[MWWindowView contentIsCounterRotated]": ; @"\01-[MWWindowView contentIsCounterRotated]"
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception1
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
Lloh199:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.153@PAGE
Lloh200:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.153@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB3_9
; %bb.1:
	mov	x21, x0
Lloh201:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.154@PAGE
Lloh202:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.154@PAGEOFF]
Lloh203:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.156@PAGE
Lloh204:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.156@PAGEOFF]
	bl	_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
	cbz	w22, LBB3_9
; %bb.2:
Ltmp49:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp50:
; %bb.3:
	mov	x20, x0
Lloh205:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.160@PAGE
Lloh206:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.160@PAGEOFF]
Ltmp51:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp52:
; %bb.4:
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
Lloh207:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.176@PAGE
Lloh208:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.176@PAGEOFF]
Ltmp53:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
Ltmp54:
; %bb.5:
	tbz	w0, #0, LBB3_8
; %bb.6:
Ltmp55:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp56:
; %bb.7:
	cmp	x0, #100
	cset	w20, eq
	mov	x0, x19
	bl	_objc_release
	b	LBB3_10
LBB3_8:
	mov	x0, x19
	bl	_objc_release
LBB3_9:
	mov	w20, #0                         ; =0x0
LBB3_10:
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB3_11:
Ltmp57:
	cmp	w1, #1
	b.ne	LBB3_13
; %bb.12:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB3_9
LBB3_13:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh199, Lloh200
	.loh AdrpLdr	Lloh203, Lloh204
	.loh AdrpAdrp	Lloh201, Lloh203
	.loh AdrpLdr	Lloh201, Lloh202
	.loh AdrpLdr	Lloh205, Lloh206
	.loh AdrpLdr	Lloh207, Lloh208
Lfunc_end1:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table3:
Lexception1:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase1-Lttbaseref1
Lttbaseref1:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end1-Lcst_begin1
Lcst_begin1:
	.uleb128 Lfunc_begin1-Lfunc_begin1      ; >> Call Site 1 <<
	.uleb128 Ltmp49-Lfunc_begin1            ;   Call between Lfunc_begin1 and Ltmp49
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp49-Lfunc_begin1            ; >> Call Site 2 <<
	.uleb128 Ltmp52-Ltmp49                  ;   Call between Ltmp49 and Ltmp52
	.uleb128 Ltmp57-Lfunc_begin1            ;     jumps to Ltmp57
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp52-Lfunc_begin1            ; >> Call Site 3 <<
	.uleb128 Ltmp53-Ltmp52                  ;   Call between Ltmp52 and Ltmp53
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp53-Lfunc_begin1            ; >> Call Site 4 <<
	.uleb128 Ltmp56-Ltmp53                  ;   Call between Ltmp53 and Ltmp56
	.uleb128 Ltmp57-Lfunc_begin1            ;     jumps to Ltmp57
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp56-Lfunc_begin1            ; >> Call Site 5 <<
	.uleb128 Lfunc_end1-Ltmp56              ;   Call between Ltmp56 and Lfunc_end1
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end1:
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
Ltmp159:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp159
Lttbase1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[MWWindowView contentViewOrientation]
"-[MWWindowView contentViewOrientation]": ; @"\01-[MWWindowView contentViewOrientation]"
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception2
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
Lloh209:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.153@PAGE
Lloh210:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.153@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_objc_release
	cbz	x21, LBB4_28
; %bb.1:
Lloh211:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.178@PAGE
Lloh212:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.178@PAGEOFF]
Ltmp58:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp59:
; %bb.2:
	cbz	w0, LBB4_13
; %bb.3:
Ltmp60:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp61:
; %bb.4:
	mov	x22, x0
Lloh213:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.164@PAGE
Lloh214:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.164@PAGEOFF]
Ltmp62:
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp63:
; %bb.5:
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
	tbz	w23, #0, LBB4_13
; %bb.6:
Ltmp65:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp66:
; %bb.7:
Ltmp67:
	mov	x22, x0
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp68:
; %bb.8:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Lloh215:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.162@PAGE
Lloh216:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.162@PAGEOFF]
Ltmp69:
	mov	x0, x21
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp70:
; %bb.9:
	tbz	w0, #0, LBB4_12
; %bb.10:
Ltmp72:
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
Ltmp73:
; %bb.11:
	mov	x22, x0
	sub	x8, x0, #5
	cmn	x8, #4
	b.hs	LBB4_30
LBB4_12:
	mov	x0, x21
	bl	_objc_release
LBB4_13:
Ltmp75:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp76:
; %bb.14:
	mov	x22, x0
Lloh217:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.160@PAGE
Lloh218:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.160@PAGEOFF]
Ltmp77:
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp78:
; %bb.15:
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
	tbz	w23, #0, LBB4_28
; %bb.16:
Ltmp80:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp81:
; %bb.17:
Ltmp82:
	mov	x20, x0
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp83:
; %bb.18:
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
Lloh219:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.162@PAGE
Lloh220:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.162@PAGEOFF]
Ltmp84:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp85:
; %bb.19:
	tbz	w0, #0, LBB4_27
; %bb.20:
Lloh221:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.179@PAGE
Lloh222:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_.179@PAGEOFF]
Lloh223:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.181@PAGE
Lloh224:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.181@PAGEOFF]
Ltmp87:
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp88:
; %bb.21:
	mov	x22, x0
Lloh225:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.183@PAGE
Lloh226:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.183@PAGEOFF]
Ltmp89:
	mov	x0, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp90:
; %bb.22:
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
Lloh227:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.185@PAGE
Lloh228:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.185@PAGEOFF]
Ltmp91:
	mov	x0, x20
	mov	x2, x21
	bl	_objc_msgSend
Ltmp92:
; %bb.23:
Lloh229:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.187@PAGE
Lloh230:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.187@PAGEOFF]
Ltmp93:
	mov	x0, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp94:
; %bb.24:
Lloh231:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.189@PAGE
Lloh232:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.189@PAGEOFF]
Ltmp95:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp96:
; %bb.25:
	str	xzr, [sp, #8]
Lloh233:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.191@PAGE
Lloh234:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.191@PAGEOFF]
Ltmp98:
	add	x2, sp, #8
	mov	x0, x20
	bl	_objc_msgSend
Ltmp99:
; %bb.26:
	ldr	x22, [sp, #8]
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	b	LBB4_31
LBB4_27:
	mov	x0, x19
	bl	_objc_release
LBB4_28:
	mov	w22, #1                         ; =0x1
LBB4_29:
	mov	x0, x22
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	retab
LBB4_30:
	mov	x0, x21
LBB4_31:
	bl	_objc_release
	b	LBB4_29
LBB4_32:
Ltmp74:
	b	LBB4_41
LBB4_33:
Ltmp100:
	b	LBB4_38
LBB4_34:
Ltmp71:
	b	LBB4_41
LBB4_35:
Ltmp97:
	b	LBB4_38
LBB4_36:
Ltmp86:
	b	LBB4_38
LBB4_37:
Ltmp79:
LBB4_38:
	cmp	w1, #1
	b.ne	LBB4_43
; %bb.39:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB4_28
LBB4_40:
Ltmp64:
LBB4_41:
	cmp	w1, #1
	b.ne	LBB4_43
; %bb.42:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB4_13
LBB4_43:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh209, Lloh210
	.loh AdrpLdr	Lloh211, Lloh212
	.loh AdrpLdr	Lloh213, Lloh214
	.loh AdrpLdr	Lloh215, Lloh216
	.loh AdrpLdr	Lloh217, Lloh218
	.loh AdrpLdr	Lloh219, Lloh220
	.loh AdrpLdr	Lloh223, Lloh224
	.loh AdrpAdrp	Lloh221, Lloh223
	.loh AdrpLdr	Lloh221, Lloh222
	.loh AdrpLdr	Lloh225, Lloh226
	.loh AdrpLdr	Lloh227, Lloh228
	.loh AdrpLdr	Lloh229, Lloh230
	.loh AdrpLdr	Lloh231, Lloh232
	.loh AdrpLdr	Lloh233, Lloh234
Lfunc_end2:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table4:
Lexception2:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase2-Lttbaseref2
Lttbaseref2:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end2-Lcst_begin2
Lcst_begin2:
	.uleb128 Lfunc_begin2-Lfunc_begin2      ; >> Call Site 1 <<
	.uleb128 Ltmp58-Lfunc_begin2            ;   Call between Lfunc_begin2 and Ltmp58
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp58-Lfunc_begin2            ; >> Call Site 2 <<
	.uleb128 Ltmp63-Ltmp58                  ;   Call between Ltmp58 and Ltmp63
	.uleb128 Ltmp64-Lfunc_begin2            ;     jumps to Ltmp64
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp63-Lfunc_begin2            ; >> Call Site 3 <<
	.uleb128 Ltmp65-Ltmp63                  ;   Call between Ltmp63 and Ltmp65
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp65-Lfunc_begin2            ; >> Call Site 4 <<
	.uleb128 Ltmp68-Ltmp65                  ;   Call between Ltmp65 and Ltmp68
	.uleb128 Ltmp71-Lfunc_begin2            ;     jumps to Ltmp71
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp68-Lfunc_begin2            ; >> Call Site 5 <<
	.uleb128 Ltmp69-Ltmp68                  ;   Call between Ltmp68 and Ltmp69
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp69-Lfunc_begin2            ; >> Call Site 6 <<
	.uleb128 Ltmp70-Ltmp69                  ;   Call between Ltmp69 and Ltmp70
	.uleb128 Ltmp71-Lfunc_begin2            ;     jumps to Ltmp71
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp72-Lfunc_begin2            ; >> Call Site 7 <<
	.uleb128 Ltmp73-Ltmp72                  ;   Call between Ltmp72 and Ltmp73
	.uleb128 Ltmp74-Lfunc_begin2            ;     jumps to Ltmp74
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp73-Lfunc_begin2            ; >> Call Site 8 <<
	.uleb128 Ltmp75-Ltmp73                  ;   Call between Ltmp73 and Ltmp75
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp75-Lfunc_begin2            ; >> Call Site 9 <<
	.uleb128 Ltmp78-Ltmp75                  ;   Call between Ltmp75 and Ltmp78
	.uleb128 Ltmp79-Lfunc_begin2            ;     jumps to Ltmp79
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp78-Lfunc_begin2            ; >> Call Site 10 <<
	.uleb128 Ltmp80-Ltmp78                  ;   Call between Ltmp78 and Ltmp80
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp80-Lfunc_begin2            ; >> Call Site 11 <<
	.uleb128 Ltmp83-Ltmp80                  ;   Call between Ltmp80 and Ltmp83
	.uleb128 Ltmp86-Lfunc_begin2            ;     jumps to Ltmp86
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp83-Lfunc_begin2            ; >> Call Site 12 <<
	.uleb128 Ltmp84-Ltmp83                  ;   Call between Ltmp83 and Ltmp84
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp84-Lfunc_begin2            ; >> Call Site 13 <<
	.uleb128 Ltmp85-Ltmp84                  ;   Call between Ltmp84 and Ltmp85
	.uleb128 Ltmp86-Lfunc_begin2            ;     jumps to Ltmp86
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp87-Lfunc_begin2            ; >> Call Site 14 <<
	.uleb128 Ltmp90-Ltmp87                  ;   Call between Ltmp87 and Ltmp90
	.uleb128 Ltmp97-Lfunc_begin2            ;     jumps to Ltmp97
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp90-Lfunc_begin2            ; >> Call Site 15 <<
	.uleb128 Ltmp91-Ltmp90                  ;   Call between Ltmp90 and Ltmp91
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp91-Lfunc_begin2            ; >> Call Site 16 <<
	.uleb128 Ltmp96-Ltmp91                  ;   Call between Ltmp91 and Ltmp96
	.uleb128 Ltmp97-Lfunc_begin2            ;     jumps to Ltmp97
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp98-Lfunc_begin2            ; >> Call Site 17 <<
	.uleb128 Ltmp99-Ltmp98                  ;   Call between Ltmp98 and Ltmp99
	.uleb128 Ltmp100-Lfunc_begin2           ;     jumps to Ltmp100
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp99-Lfunc_begin2            ; >> Call Site 18 <<
	.uleb128 Lfunc_end2-Ltmp99              ;   Call between Ltmp99 and Lfunc_end2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end2:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp160:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp160
Lttbase2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[MWWindowView contentViewFrame]
"-[MWWindowView contentViewFrame]":     ; @"\01-[MWWindowView contentViewFrame]"
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception3
; %bb.0:
	pacibsp
	sub	sp, sp, #112
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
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
Lloh235:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.153@PAGE
Lloh236:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.153@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_objc_release
	cbz	x21, LBB5_18
; %bb.1:
Ltmp101:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp102:
; %bb.2:
	mov	x22, x0
Lloh237:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.160@PAGE
Lloh238:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.160@PAGEOFF]
Ltmp103:
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp104:
; %bb.3:
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
	tbz	w23, #0, LBB5_18
; %bb.4:
Ltmp106:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp107:
; %bb.5:
Ltmp108:
	mov	x22, x0
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp109:
; %bb.6:
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
Lloh239:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.195@PAGE
Lloh240:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.195@PAGEOFF]
Ltmp110:
	mov	x0, x20
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp111:
; %bb.7:
	tbz	w0, #0, LBB5_17
; %bb.8:
Lloh241:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.179@PAGE
Lloh242:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_.179@PAGEOFF]
Lloh243:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.181@PAGE
Lloh244:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.181@PAGEOFF]
Ltmp113:
	mov	x0, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp114:
; %bb.9:
	mov	x23, x0
Lloh245:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.183@PAGE
Lloh246:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.183@PAGEOFF]
Ltmp115:
	mov	x0, x21
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp116:
; %bb.10:
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
Lloh247:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.185@PAGE
Lloh248:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.185@PAGEOFF]
Ltmp117:
	mov	x0, x21
	mov	x2, x22
	bl	_objc_msgSend
Ltmp118:
; %bb.11:
Lloh249:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.187@PAGE
Lloh250:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.187@PAGEOFF]
Ltmp119:
	mov	x0, x21
	mov	x2, x20
	bl	_objc_msgSend
Ltmp120:
; %bb.12:
Lloh251:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.189@PAGE
Lloh252:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.189@PAGEOFF]
Ltmp121:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp122:
; %bb.13:
Lloh253:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.191@PAGE
Lloh254:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.191@PAGEOFF]
Ltmp123:
	mov	x2, sp
	mov	x0, x21
	bl	_objc_msgSend
Ltmp124:
; %bb.14:
	ldp	d9, d8, [sp, #16]
	mov	x0, x21
	bl	_objc_release
	fcmp	d9, #0.0
	b.le	LBB5_17
; %bb.15:
	fcmp	d8, #0.0
	b.le	LBB5_17
; %bb.16:
	mov	x0, x20
	bl	_objc_release
	ldp	d0, d1, [sp]
	ldp	d2, d3, [sp, #16]
	b	LBB5_19
LBB5_17:
	mov	x0, x20
	bl	_objc_release
LBB5_18:
Lloh255:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.154@PAGE
Lloh256:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.154@PAGEOFF]
Lloh257:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.193@PAGE
Lloh258:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.193@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
LBB5_19:
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
LBB5_20:
Ltmp125:
	b	LBB5_23
LBB5_21:
Ltmp112:
	b	LBB5_23
LBB5_22:
Ltmp105:
LBB5_23:
	cmp	w1, #1
	b.ne	LBB5_25
; %bb.24:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB5_18
LBB5_25:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh235, Lloh236
	.loh AdrpLdr	Lloh237, Lloh238
	.loh AdrpLdr	Lloh239, Lloh240
	.loh AdrpLdr	Lloh243, Lloh244
	.loh AdrpAdrp	Lloh241, Lloh243
	.loh AdrpLdr	Lloh241, Lloh242
	.loh AdrpLdr	Lloh245, Lloh246
	.loh AdrpLdr	Lloh247, Lloh248
	.loh AdrpLdr	Lloh249, Lloh250
	.loh AdrpLdr	Lloh251, Lloh252
	.loh AdrpLdr	Lloh253, Lloh254
	.loh AdrpLdr	Lloh257, Lloh258
	.loh AdrpAdrp	Lloh255, Lloh257
	.loh AdrpLdr	Lloh255, Lloh256
Lfunc_end3:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table5:
Lexception3:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase3-Lttbaseref3
Lttbaseref3:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end3-Lcst_begin3
Lcst_begin3:
	.uleb128 Lfunc_begin3-Lfunc_begin3      ; >> Call Site 1 <<
	.uleb128 Ltmp101-Lfunc_begin3           ;   Call between Lfunc_begin3 and Ltmp101
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp101-Lfunc_begin3           ; >> Call Site 2 <<
	.uleb128 Ltmp104-Ltmp101                ;   Call between Ltmp101 and Ltmp104
	.uleb128 Ltmp105-Lfunc_begin3           ;     jumps to Ltmp105
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp104-Lfunc_begin3           ; >> Call Site 3 <<
	.uleb128 Ltmp106-Ltmp104                ;   Call between Ltmp104 and Ltmp106
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp106-Lfunc_begin3           ; >> Call Site 4 <<
	.uleb128 Ltmp109-Ltmp106                ;   Call between Ltmp106 and Ltmp109
	.uleb128 Ltmp112-Lfunc_begin3           ;     jumps to Ltmp112
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp109-Lfunc_begin3           ; >> Call Site 5 <<
	.uleb128 Ltmp110-Ltmp109                ;   Call between Ltmp109 and Ltmp110
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp110-Lfunc_begin3           ; >> Call Site 6 <<
	.uleb128 Ltmp111-Ltmp110                ;   Call between Ltmp110 and Ltmp111
	.uleb128 Ltmp112-Lfunc_begin3           ;     jumps to Ltmp112
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp113-Lfunc_begin3           ; >> Call Site 7 <<
	.uleb128 Ltmp116-Ltmp113                ;   Call between Ltmp113 and Ltmp116
	.uleb128 Ltmp125-Lfunc_begin3           ;     jumps to Ltmp125
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp116-Lfunc_begin3           ; >> Call Site 8 <<
	.uleb128 Ltmp117-Ltmp116                ;   Call between Ltmp116 and Ltmp117
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp117-Lfunc_begin3           ; >> Call Site 9 <<
	.uleb128 Ltmp124-Ltmp117                ;   Call between Ltmp117 and Ltmp124
	.uleb128 Ltmp125-Lfunc_begin3           ;     jumps to Ltmp125
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp124-Lfunc_begin3           ; >> Call Site 10 <<
	.uleb128 Lfunc_end3-Ltmp124             ;   Call between Ltmp124 and Lfunc_end3
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end3:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	0                               ; >> Action Record 2 <<
                                        ;   Cleanup
	.byte	125                             ;   Continue to action 1
	.byte	1                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 2
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp161:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp161
Lttbase3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[MWWindowView updateContentViewFrame:]
"-[MWWindowView updateContentViewFrame:]": ; @"\01-[MWWindowView updateContentViewFrame:]"
Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception4
; %bb.0:
	pacibsp
	sub	sp, sp, #96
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
	mov	x19, x0
	stp	d0, d1, [sp]
	stp	d2, d3, [sp, #16]
Lloh259:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.153@PAGE
Lloh260:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.153@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_objc_release
	cbz	x21, LBB6_24
; %bb.1:
Ltmp126:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp127:
; %bb.2:
	mov	x22, x0
Lloh261:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.197@PAGE
Lloh262:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.197@PAGEOFF]
Ltmp128:
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
Ltmp129:
; %bb.3:
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
	tbz	w23, #0, LBB6_22
; %bb.4:
Ltmp130:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp131:
; %bb.5:
Ltmp132:
	mov	x22, x0
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp133:
; %bb.6:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
	cbz	x21, LBB6_23
; %bb.7:
Lloh263:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh264:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
Ltmp134:
	mov	x0, x21
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
Ltmp135:
; %bb.8:
	tbz	w0, #0, LBB6_16
; %bb.9:
Lloh265:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.179@PAGE
Lloh266:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.179@PAGEOFF]
Lloh267:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.181@PAGE
Lloh268:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.181@PAGEOFF]
Ltmp136:
	mov	x0, x21
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp137:
; %bb.10:
	mov	x24, x0
Lloh269:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.183@PAGE
Lloh270:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.183@PAGEOFF]
Ltmp138:
	mov	x0, x22
	mov	x2, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp139:
; %bb.11:
	mov	x22, x0
	mov	x0, x24
	bl	_objc_release
Lloh271:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.185@PAGE
Lloh272:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.185@PAGEOFF]
Ltmp140:
	mov	x0, x22
	mov	x2, x23
	bl	_objc_msgSend
Ltmp141:
; %bb.12:
Lloh273:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.187@PAGE
Lloh274:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.187@PAGEOFF]
Ltmp142:
	mov	x0, x22
	mov	x2, x21
	bl	_objc_msgSend
Ltmp143:
; %bb.13:
Lloh275:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.199@PAGE
Lloh276:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.199@PAGEOFF]
Ltmp144:
	mov	x2, sp
	mov	x0, x22
	mov	w3, #2                          ; =0x2
	bl	_objc_msgSend
Ltmp145:
; %bb.14:
Lloh277:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.189@PAGE
Lloh278:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.189@PAGEOFF]
Ltmp146:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp147:
; %bb.15:
	mov	x0, x22
	bl	_objc_release
LBB6_16:
Ltmp149:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp150:
; %bb.17:
	mov	x23, x0
Lloh279:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.174@PAGE
Lloh280:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.174@PAGEOFF]
Ltmp151:
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
Ltmp152:
; %bb.18:
	mov	x24, x0
	mov	x0, x23
	bl	_objc_release
	tbz	w24, #0, LBB6_23
; %bb.19:
Ltmp153:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp154:
; %bb.20:
Ltmp155:
	mov	x19, x0
	mov	x1, x22
	mov	x2, x21
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp156:
; %bb.21:
	mov	x0, x19
	bl	_objc_release
	b	LBB6_23
LBB6_22:
	mov	x21, #0                         ; =0x0
LBB6_23:
	mov	x0, x21
	bl	_objc_release
LBB6_24:
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #96
	retab
LBB6_25:
Ltmp148:
	b	LBB6_27
LBB6_26:
Ltmp157:
LBB6_27:
	cmp	w1, #1
	b.ne	LBB6_29
; %bb.28:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB6_24
LBB6_29:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh259, Lloh260
	.loh AdrpLdr	Lloh261, Lloh262
	.loh AdrpLdr	Lloh263, Lloh264
	.loh AdrpLdr	Lloh267, Lloh268
	.loh AdrpAdrp	Lloh265, Lloh267
	.loh AdrpLdr	Lloh265, Lloh266
	.loh AdrpLdr	Lloh269, Lloh270
	.loh AdrpLdr	Lloh271, Lloh272
	.loh AdrpLdr	Lloh273, Lloh274
	.loh AdrpLdr	Lloh275, Lloh276
	.loh AdrpLdr	Lloh277, Lloh278
	.loh AdrpLdr	Lloh279, Lloh280
Lfunc_end4:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table6:
Lexception4:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase4-Lttbaseref4
Lttbaseref4:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end4-Lcst_begin4
Lcst_begin4:
	.uleb128 Lfunc_begin4-Lfunc_begin4      ; >> Call Site 1 <<
	.uleb128 Ltmp126-Lfunc_begin4           ;   Call between Lfunc_begin4 and Ltmp126
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp126-Lfunc_begin4           ; >> Call Site 2 <<
	.uleb128 Ltmp129-Ltmp126                ;   Call between Ltmp126 and Ltmp129
	.uleb128 Ltmp157-Lfunc_begin4           ;     jumps to Ltmp157
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp129-Lfunc_begin4           ; >> Call Site 3 <<
	.uleb128 Ltmp130-Ltmp129                ;   Call between Ltmp129 and Ltmp130
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp130-Lfunc_begin4           ; >> Call Site 4 <<
	.uleb128 Ltmp133-Ltmp130                ;   Call between Ltmp130 and Ltmp133
	.uleb128 Ltmp157-Lfunc_begin4           ;     jumps to Ltmp157
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp133-Lfunc_begin4           ; >> Call Site 5 <<
	.uleb128 Ltmp134-Ltmp133                ;   Call between Ltmp133 and Ltmp134
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp134-Lfunc_begin4           ; >> Call Site 6 <<
	.uleb128 Ltmp135-Ltmp134                ;   Call between Ltmp134 and Ltmp135
	.uleb128 Ltmp157-Lfunc_begin4           ;     jumps to Ltmp157
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp136-Lfunc_begin4           ; >> Call Site 7 <<
	.uleb128 Ltmp139-Ltmp136                ;   Call between Ltmp136 and Ltmp139
	.uleb128 Ltmp148-Lfunc_begin4           ;     jumps to Ltmp148
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp139-Lfunc_begin4           ; >> Call Site 8 <<
	.uleb128 Ltmp140-Ltmp139                ;   Call between Ltmp139 and Ltmp140
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp140-Lfunc_begin4           ; >> Call Site 9 <<
	.uleb128 Ltmp147-Ltmp140                ;   Call between Ltmp140 and Ltmp147
	.uleb128 Ltmp148-Lfunc_begin4           ;     jumps to Ltmp148
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp147-Lfunc_begin4           ; >> Call Site 10 <<
	.uleb128 Ltmp149-Ltmp147                ;   Call between Ltmp147 and Ltmp149
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp149-Lfunc_begin4           ; >> Call Site 11 <<
	.uleb128 Ltmp152-Ltmp149                ;   Call between Ltmp149 and Ltmp152
	.uleb128 Ltmp157-Lfunc_begin4           ;     jumps to Ltmp157
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp152-Lfunc_begin4           ; >> Call Site 12 <<
	.uleb128 Ltmp153-Ltmp152                ;   Call between Ltmp152 and Ltmp153
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp153-Lfunc_begin4           ; >> Call Site 13 <<
	.uleb128 Ltmp156-Ltmp153                ;   Call between Ltmp153 and Ltmp156
	.uleb128 Ltmp157-Lfunc_begin4           ;     jumps to Ltmp157
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp156-Lfunc_begin4           ; >> Call Site 14 <<
	.uleb128 Lfunc_end4-Ltmp156             ;   Call between Ltmp156 and Lfunc_end4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end4:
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
Ltmp162:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp162
Lttbase4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[MWWindowView layoutSubviews]
lCPI7_0:
	.quad	0x3ff921fb54442d18              ; double 1.5707963267948966
lCPI7_1:
	.quad	0xbff921fb54442d18              ; double -1.5707963267948966
lCPI7_2:
	.quad	0x400921fb54442d18              ; double 3.1415926535897931
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[MWWindowView layoutSubviews]":       ; @"\01-[MWWindowView layoutSubviews]"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d13, d12, [sp, #-144]!          ; 16-byte Folded Spill
	stp	d11, d10, [sp, #16]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #48]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #64]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #80]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #128]            ; 16-byte Folded Spill
	add	x29, sp, #128
	sub	sp, sp, #464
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
	mov	x20, x0
Lloh281:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh282:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh283:
	ldr	x8, [x8]
	stur	x8, [x29, #-136]
Lloh284:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGE
Lloh285:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGEOFF]
	stp	x0, x8, [sp, #312]
Lloh286:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.201@PAGE
Lloh287:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.201@PAGEOFF]
	add	x0, sp, #312
	bl	_objc_msgSendSuper2
Lloh288:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.202@PAGE
Lloh289:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.202@PAGEOFF]
Lloh290:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.207@PAGE
Lloh291:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.207@PAGEOFF]
Lloh292:
	adrp	x2, l__unnamed_cfstring_.205@PAGE
Lloh293:
	add	x2, x2, l__unnamed_cfstring_.205@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh294:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.151@PAGE
Lloh295:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.151@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x21, x0
Lloh296:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.149@PAGE
Lloh297:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.149@PAGEOFF]
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov.16b	v8, v2
	mov.16b	v9, v3
Lloh298:
	adrp	x0, l__unnamed_cfstring_.210@PAGE
Lloh299:
	add	x0, x0, l__unnamed_cfstring_.210@PAGEOFF
	bl	_rl_NSClassFromString
	cbz	x0, LBB7_5
; %bb.1:
	mov	x24, x0
Lloh300:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.212@PAGE
Lloh301:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.212@PAGEOFF]
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	bl	_objc_release
	cbz	x25, LBB7_5
; %bb.2:
Lloh302:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh303:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	mov	x0, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh304:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.214@PAGE
Lloh305:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.214@PAGEOFF]
	mov	x0, x25
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
Lloh306:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.216@PAGE
Lloh307:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.216@PAGEOFF]
	mov	x0, x24
	mov	x1, x25
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB7_6
; %bb.3:
	mov	x0, x24
	mov	x1, x25
	bl	_objc_msgSend
	cbz	w0, LBB7_6
; %bb.4:
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Lloh308:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.218@PAGE
Lloh309:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.218@PAGEOFF]
	mov	x0, x19
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh310:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.220@PAGE
Lloh311:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.220@PAGEOFF]
	bl	_objc_msgSend
	mov	x23, x0
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	b	LBB7_7
LBB7_5:
	mov	w23, #0                         ; =0x0
	b	LBB7_8
LBB7_6:
	mov	w23, #0                         ; =0x0
LBB7_7:
	mov	x0, x24
	bl	_objc_release
LBB7_8:
Lloh312:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.147@PAGE
Lloh313:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.147@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Lloh314:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.195@PAGE
Lloh315:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.195@PAGEOFF]
	mov	x1, x24
	bl	_objc_msgSend
	mov.16b	v11, v2
	mov.16b	v10, v3
	mov	x0, x25
	bl	_objc_release
Lloh316:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.222@PAGE
Lloh317:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.222@PAGEOFF]
	mov	x0, x20
	mov	x2, x21
	bl	_objc_msgSend
Lloh318:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.178@PAGE
Lloh319:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.178@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cbz	w0, LBB7_12
; %bb.9:
	cmp	x21, #3
	b.eq	LBB7_17
; %bb.10:
	cmp	x21, #4
	b.ne	LBB7_18
; %bb.11:
Lloh320:
	adrp	x8, lCPI7_0@PAGE
Lloh321:
	ldr	d12, [x8, lCPI7_0@PAGEOFF]
	b	LBB7_19
LBB7_12:
	cbz	w23, LBB7_15
; %bb.13:
Lloh322:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.226@PAGE
Lloh323:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.226@PAGEOFF]
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh324:
	adrp	x8, _CGAffineTransformIdentity@GOTPAGE
Lloh325:
	ldr	x8, [x8, _CGAffineTransformIdentity@GOTPAGEOFF]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #256]
	ldr	q0, [x8, #32]
	str	q0, [sp, #288]
Lloh326:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.228@PAGE
Lloh327:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.228@PAGEOFF]
	add	x2, sp, #256
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x24
	bl	_objc_msgSend
	mov.16b	v8, v2
	mov.16b	v9, v3
	mov	x0, x23
	bl	_objc_release
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh328:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh329:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov.16b	v2, v8
	mov.16b	v3, v9
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh330:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.224@PAGE
Lloh331:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.224@PAGEOFF]
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x20
	cmp	x21, #1
	b.ne	LBB7_31
; %bb.14:
	mov.16b	v2, v11
	mov.16b	v3, v10
	b	LBB7_32
LBB7_15:
	cmp	x21, #3
	fcsel	d1, d9, d8, lo
	fcsel	d0, d8, d9, lo
	fdiv	d0, d11, d0
	fdiv	d1, d10, d1
	add	x8, sp, #48
	bl	_CGAffineTransformMakeScale
Lloh332:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.226@PAGE
Lloh333:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.226@PAGEOFF]
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp, #256]
	ldr	q0, [sp, #80]
	str	q0, [sp, #288]
Lloh334:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.228@PAGE
Lloh335:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.228@PAGEOFF]
	add	x2, sp, #256
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov.16b	v11, v0
	mov.16b	v10, v1
	mov.16b	v8, v2
	mov.16b	v9, v3
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh336:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh337:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	mov.16b	v0, v11
	mov.16b	v1, v10
	cmp	x21, #2
	b.hi	LBB7_33
; %bb.16:
	mov.16b	v2, v8
	mov.16b	v3, v9
	b	LBB7_34
LBB7_17:
Lloh338:
	adrp	x8, lCPI7_1@PAGE
Lloh339:
	ldr	d12, [x8, lCPI7_1@PAGEOFF]
	b	LBB7_19
LBB7_18:
	cmp	x21, #2
Lloh340:
	adrp	x8, lCPI7_2@PAGE
Lloh341:
	ldr	d0, [x8, lCPI7_2@PAGEOFF]
	movi.2d	v1, #0000000000000000
	fcsel	d12, d0, d1, eq
LBB7_19:
Lloh342:
	adrp	x8, _CGAffineTransformIdentity@GOTPAGE
Lloh343:
	ldr	x8, [x8, _CGAffineTransformIdentity@GOTPAGEOFF]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #256]
	ldr	q2, [x8, #32]
	str	q2, [sp, #288]
	stp	q1, q0, [sp, #16]               ; 32-byte Folded Spill
	str	q2, [sp]                        ; 16-byte Folded Spill
	cbz	w23, LBB7_21
; %bb.20:
	cmp	x21, #2
	fcsel	d8, d10, d11, hi
	fcsel	d9, d11, d10, hi
Lloh344:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.224@PAGE
Lloh345:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.224@PAGEOFF]
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x0, x20
	mov.16b	v2, v8
	mov.16b	v3, v9
	bl	_objc_msgSend
	b	LBB7_24
LBB7_21:
	fcmp	d8, #0.0
	b.le	LBB7_24
; %bb.22:
	fcmp	d9, #0.0
	b.le	LBB7_24
; %bb.23:
	cmp	x21, #2
	fcsel	d0, d9, d8, hi
	fdiv	d0, d11, d0
	fcsel	d1, d8, d9, hi
	fdiv	d1, d10, d1
	add	x8, sp, #256
	bl	_CGAffineTransformMakeScale
LBB7_24:
Lloh346:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.226@PAGE
Lloh347:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.226@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldp	q0, q1, [sp, #16]               ; 32-byte Folded Reload
	stp	q1, q0, [sp, #208]
	ldr	q0, [sp]                        ; 16-byte Folded Reload
	str	q0, [sp, #240]
Lloh348:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.228@PAGE
Lloh349:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.228@PAGEOFF]
	add	x2, sp, #208
	mov	x1, x22
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh350:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.230@PAGE
Lloh351:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.230@PAGEOFF]
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov.16b	v2, v8
	mov.16b	v3, v9
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	fmov	d0, #0.50000000
	fmul	d11, d11, d0
	fmul	d10, d10, d0
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh352:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.232@PAGE
Lloh353:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.232@PAGEOFF]
	mov.16b	v0, v11
	mov.16b	v1, v10
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldp	q0, q1, [sp, #256]
	stp	q0, q1, [sp, #208]
	ldr	q0, [sp, #288]
	str	q0, [sp, #240]
	add	x8, sp, #160
	add	x0, sp, #208
	mov.16b	v0, v12
	bl	_CGAffineTransformRotate
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldp	q0, q1, [sp, #160]
	stp	q0, q1, [sp, #208]
	ldr	q0, [sp, #192]
	str	q0, [sp, #240]
	add	x2, sp, #208
	mov	x1, x22
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh354:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.234@PAGE
Lloh355:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.234@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Lloh356:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.236@PAGE
Lloh357:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.236@PAGEOFF]
	add	x2, sp, #96
	add	x3, sp, #328
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB7_35
; %bb.25:
	mov	x22, x0
	ldr	x8, [sp, #112]
	ldr	x24, [x8]
	adrp	x25, _OBJC_SELECTOR_REFERENCES_.6@PAGE
LBB7_26:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB7_27 Depth 2
	mov	x26, #0                         ; =0x0
	ldr	x23, [x25, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
LBB7_27:                                ;   Parent Loop BB7_26 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB7_29
; %bb.28:                               ;   in Loop: Header=BB7_27 Depth=2
	mov	x0, x20
	bl	_objc_enumerationMutation
LBB7_29:                                ;   in Loop: Header=BB7_27 Depth=2
	ldr	x8, [sp, #104]
	ldr	x0, [x8, x26, lsl #3]
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	mov	x1, x23
	mov.16b	v2, v8
	mov.16b	v3, v9
	bl	_objc_msgSend
	add	x26, x26, #1
	subs	x22, x22, #1
	b.ne	LBB7_27
; %bb.30:                               ;   in Loop: Header=BB7_26 Depth=1
	add	x2, sp, #96
	add	x3, sp, #328
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x22, x0
	cbnz	x0, LBB7_26
	b	LBB7_35
LBB7_31:
	mov.16b	v2, v10
	mov.16b	v3, v11
LBB7_32:
	bl	_objc_msgSend
	b	LBB7_36
LBB7_33:
	mov.16b	v2, v9
	mov.16b	v3, v8
LBB7_34:
	bl	_objc_msgSend
LBB7_35:
	mov	x0, x20
	bl	_objc_release
LBB7_36:
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-136]
Lloh358:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh359:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh360:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB7_38
; %bb.37:
	add	sp, sp, #464
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #16]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp], #144            ; 16-byte Folded Reload
	retab
LBB7_38:
	bl	___stack_chk_fail
	.loh AdrpAdd	Lloh298, Lloh299
	.loh AdrpLdr	Lloh296, Lloh297
	.loh AdrpLdr	Lloh294, Lloh295
	.loh AdrpAdd	Lloh292, Lloh293
	.loh AdrpLdr	Lloh290, Lloh291
	.loh AdrpAdrp	Lloh288, Lloh290
	.loh AdrpLdr	Lloh288, Lloh289
	.loh AdrpLdr	Lloh286, Lloh287
	.loh AdrpLdr	Lloh284, Lloh285
	.loh AdrpLdrGotLdr	Lloh281, Lloh282, Lloh283
	.loh AdrpLdr	Lloh300, Lloh301
	.loh AdrpLdr	Lloh306, Lloh307
	.loh AdrpLdr	Lloh304, Lloh305
	.loh AdrpLdr	Lloh302, Lloh303
	.loh AdrpLdr	Lloh310, Lloh311
	.loh AdrpLdr	Lloh308, Lloh309
	.loh AdrpLdr	Lloh318, Lloh319
	.loh AdrpLdr	Lloh316, Lloh317
	.loh AdrpLdr	Lloh314, Lloh315
	.loh AdrpLdr	Lloh312, Lloh313
	.loh AdrpLdr	Lloh320, Lloh321
	.loh AdrpLdr	Lloh330, Lloh331
	.loh AdrpLdr	Lloh328, Lloh329
	.loh AdrpLdr	Lloh326, Lloh327
	.loh AdrpLdrGot	Lloh324, Lloh325
	.loh AdrpLdr	Lloh322, Lloh323
	.loh AdrpLdr	Lloh336, Lloh337
	.loh AdrpLdr	Lloh334, Lloh335
	.loh AdrpLdr	Lloh332, Lloh333
	.loh AdrpLdr	Lloh338, Lloh339
	.loh AdrpLdr	Lloh340, Lloh341
	.loh AdrpLdrGot	Lloh342, Lloh343
	.loh AdrpLdr	Lloh344, Lloh345
	.loh AdrpLdr	Lloh356, Lloh357
	.loh AdrpLdr	Lloh354, Lloh355
	.loh AdrpLdr	Lloh352, Lloh353
	.loh AdrpLdr	Lloh350, Lloh351
	.loh AdrpLdr	Lloh348, Lloh349
	.loh AdrpLdr	Lloh346, Lloh347
	.loh AdrpLdrGotLdr	Lloh358, Lloh359, Lloh360
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView followContentOrientation]
"-[MWWindowView followContentOrientation]": ; @"\01-[MWWindowView followContentOrientation]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #144
	stp	d13, d12, [sp, #48]             ; 16-byte Folded Spill
	stp	d11, d10, [sp, #64]             ; 16-byte Folded Spill
	stp	d9, d8, [sp, #80]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -56
	.cfi_offset b9, -64
	.cfi_offset b10, -72
	.cfi_offset b11, -80
	.cfi_offset b12, -88
	.cfi_offset b13, -96
	mov	x19, x0
Lloh361:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.153@PAGE
Lloh362:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.153@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, LBB8_9
; %bb.1:
Lloh363:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.238@PAGE
Lloh364:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.238@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	cbz	x0, LBB8_9
; %bb.2:
Lloh365:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.154@PAGE
Lloh366:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.154@PAGEOFF]
Lloh367:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.156@PAGE
Lloh368:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.156@PAGEOFF]
	bl	_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
	tbz	w22, #0, LBB8_8
; %bb.3:
Lloh369:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.145@PAGE
Lloh370:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.145@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
Lloh371:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.151@PAGE
Lloh372:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.151@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	cmp	x21, x0
	b.eq	LBB8_8
; %bb.4:
	cmp	x21, #2
	cset	w21, hi
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	cmp	x0, #3
	cset	w8, lo
	eor	w8, w21, w8
	tbnz	w8, #0, LBB8_7
; %bb.5:
Lloh373:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.240@PAGE
Lloh374:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.240@PAGEOFF]
	mov	x8, sp
	mov	x0, x19
	bl	_objc_msgSend
	mov	x0, sp
	bl	_CGAffineTransformIsIdentity
	cbz	w0, LBB8_7
; %bb.6:
Lloh375:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.195@PAGE
Lloh376:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.195@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov.16b	v10, v2
	mov.16b	v11, v3
Lloh377:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.147@PAGE
Lloh378:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.147@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x20
	bl	_objc_msgSend
	mov.16b	v12, v2
	mov.16b	v13, v3
	mov	x0, x21
	bl	_objc_release
	fsub	d0, d10, d12
	fadd	d2, d13, d0
	fsub	d0, d11, d13
	fadd	d3, d12, d0
Lloh379:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh380:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	mov	x0, x19
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_objc_msgSend
LBB8_7:
Lloh381:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.242@PAGE
Lloh382:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.242@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
Lloh383:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.244@PAGE
Lloh384:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.244@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
LBB8_8:
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #80]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #64]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #144
	retab
LBB8_9:
	mov	x0, x21
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #80]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #64]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #144
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp163
	brk	#0xc471
Ltmp163:
	b	_objc_release
	.loh AdrpLdr	Lloh361, Lloh362
	.loh AdrpLdr	Lloh363, Lloh364
	.loh AdrpLdr	Lloh367, Lloh368
	.loh AdrpAdrp	Lloh365, Lloh367
	.loh AdrpLdr	Lloh365, Lloh366
	.loh AdrpLdr	Lloh371, Lloh372
	.loh AdrpLdr	Lloh369, Lloh370
	.loh AdrpLdr	Lloh373, Lloh374
	.loh AdrpLdr	Lloh379, Lloh380
	.loh AdrpLdr	Lloh377, Lloh378
	.loh AdrpLdr	Lloh375, Lloh376
	.loh AdrpLdr	Lloh383, Lloh384
	.loh AdrpLdr	Lloh381, Lloh382
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[MWWindowView updateLayers]
lCPI9_0:
	.quad	0x408f400000000000              ; double 1000
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[MWWindowView updateLayers]":         ; @"\01-[MWWindowView updateLayers]"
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
	sub	sp, sp, #752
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
	mov	x27, x0
Lloh385:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh386:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh387:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
Lloh388:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.246@PAGE
Lloh389:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.246@PAGEOFF]
	bl	_objc_msgSend
	cbz	w0, LBB9_35
; %bb.1:
Lloh390:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.153@PAGE
Lloh391:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.153@PAGEOFF]
	mov	x0, x27
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	_objc_release
	cbz	x20, LBB9_35
; %bb.2:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #320]
	stp	q0, q0, [sp, #288]
Lloh392:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.226@PAGE
Lloh393:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.226@PAGEOFF]
	mov	x0, x27
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh394:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.234@PAGE
Lloh395:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.234@PAGEOFF]
	str	x1, [sp, #96]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
Lloh396:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.236@PAGE
Lloh397:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.236@PAGEOFF]
	add	x2, sp, #288
	sub	x3, x29, #240
	mov	x0, x23
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB9_9
; %bb.3:
	mov	x24, x0
	ldr	x8, [sp, #304]
	ldr	x19, [x8]
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.248@PAGE
LBB9_4:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB9_5 Depth 2
	mov	x20, #0                         ; =0x0
	ldr	x25, [x26, _OBJC_SELECTOR_REFERENCES_.248@PAGEOFF]
LBB9_5:                                 ;   Parent Loop BB9_4 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #304]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB9_7
; %bb.6:                                ;   in Loop: Header=BB9_5 Depth=2
	mov	x0, x23
	bl	_objc_enumerationMutation
LBB9_7:                                 ;   in Loop: Header=BB9_5 Depth=2
	ldr	x8, [sp, #296]
	ldr	x0, [x8, x20, lsl #3]
	mov	x1, x25
	bl	_objc_msgSend
	add	x20, x20, #1
	subs	x24, x24, #1
	b.ne	LBB9_5
; %bb.8:                                ;   in Loop: Header=BB9_4 Depth=1
	add	x2, sp, #288
	sub	x3, x29, #240
	mov	x0, x23
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x24, x0
	cbnz	x0, LBB9_4
LBB9_9:
	mov	x0, x23
	bl	_objc_release
	mov	x0, x27
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh398:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.250@PAGE
Lloh399:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.250@PAGEOFF]
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
	mov	x25, x0
	mov	x0, x24
	bl	_objc_release
	tbz	w25, #0, LBB9_35
; %bb.10:
	mov	x0, x27
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x21
	bl	_objc_release
Lloh400:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.252@PAGE
Lloh401:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.252@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, LBB9_34
; %bb.11:
	mov	x0, x27
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh402:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.254@PAGE
Lloh403:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.254@PAGEOFF]
	str	x1, [sp, #88]                   ; 8-byte Folded Spill
	bl	_objc_opt_respondsToSelector
	mov	x23, x0
	mov	x0, x21
	bl	_objc_release
	tbz	w23, #0, LBB9_34
; %bb.12:
	stp	x20, x19, [sp, #8]              ; 16-byte Folded Spill
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #256]
	stp	q0, q0, [sp, #224]
	mov	x0, x20
	bl	_objc_retain
	add	x2, sp, #224
	add	x3, sp, #480
	str	x0, [sp, #120]                  ; 8-byte Folded Spill
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	ldr	x20, [sp, #88]                  ; 8-byte Folded Reload
	str	x0, [sp, #152]                  ; 8-byte Folded Spill
	cbz	x0, LBB9_33
; %bb.13:
	ldr	x8, [sp, #240]
	ldr	x8, [x8]
	str	x8, [sp, #144]                  ; 8-byte Folded Spill
Lloh404:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh405:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh406:
	ldr	d0, [x8]
Lloh407:
	adrp	x8, lCPI9_0@PAGE
Lloh408:
	ldr	d1, [x8, lCPI9_0@PAGEOFF]
	fadd	d8, d0, d1
	adrp	x25, _OBJC_SELECTOR_REFERENCES_.248@PAGE
	stp	x28, x27, [sp, #72]             ; 16-byte Folded Spill
LBB9_14:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB9_15 Depth 2
                                        ;       Child Loop BB9_23 Depth 3
                                        ;         Child Loop BB9_24 Depth 4
	mov	x19, #0                         ; =0x0
Lloh409:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.259@PAGE
Lloh410:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.259@PAGEOFF]
Lloh411:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.195@PAGE
Lloh412:
	ldr	x10, [x8, _OBJC_SELECTOR_REFERENCES_.195@PAGEOFF]
Lloh413:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh414:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	stp	x10, x8, [sp, #104]             ; 16-byte Folded Spill
Lloh415:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.132@PAGE
Lloh416:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.132@PAGEOFF]
	stp	x8, x9, [sp, #128]              ; 16-byte Folded Spill
Lloh417:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.261@PAGE
Lloh418:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.261@PAGEOFF]
Lloh419:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.193@PAGE
Lloh420:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.193@PAGEOFF]
	stp	x8, x9, [sp, #56]               ; 16-byte Folded Spill
Lloh421:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.263@PAGE
Lloh422:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.263@PAGEOFF]
Lloh423:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh424:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	stp	x8, x9, [sp, #40]               ; 16-byte Folded Spill
Lloh425:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.265@PAGE
Lloh426:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.265@PAGEOFF]
Lloh427:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.267@PAGE
Lloh428:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.267@PAGEOFF]
	stp	x8, x9, [sp, #24]               ; 16-byte Folded Spill
LBB9_15:                                ;   Parent Loop BB9_14 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB9_23 Depth 3
                                        ;         Child Loop BB9_24 Depth 4
	ldr	x8, [sp, #240]
	ldr	x8, [x8]
	ldr	x9, [sp, #144]                  ; 8-byte Folded Reload
	cmp	x8, x9
	b.eq	LBB9_17
; %bb.16:                               ;   in Loop: Header=BB9_15 Depth=2
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
LBB9_17:                                ;   in Loop: Header=BB9_15 Depth=2
	ldr	x8, [sp, #232]
	ldr	x21, [x8, x19, lsl #3]
	mov	x0, x27
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x23
	bl	_objc_release
	cbz	x24, LBB9_31
; %bb.18:                               ;   in Loop: Header=BB9_15 Depth=2
	mov	x0, x24
	bl	_objc_opt_class
	bl	_rl_NSStringFromClass
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x1, [sp, #136]                  ; 8-byte Folded Reload
Lloh429:
	adrp	x2, l__unnamed_cfstring_.257@PAGE
Lloh430:
	add	x2, x2, l__unnamed_cfstring_.257@PAGEOFF
	bl	_objc_msgSend
	cbz	w0, LBB9_29
; %bb.19:                               ;   in Loop: Header=BB9_15 Depth=2
Lloh431:
	adrp	x8, _updateLayers.kbWindow@PAGE
Lloh432:
	ldr	x0, [x8, _updateLayers.kbWindow@PAGEOFF]
	cbnz	x0, LBB9_21
; %bb.20:                               ;   in Loop: Header=BB9_15 Depth=2
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.154@PAGE
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.154@PAGEOFF]
	bl	_objc_alloc
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	adrp	x20, _updateLayers.kbWindow@PAGE
	ldr	x8, [x20, _updateLayers.kbWindow@PAGEOFF]
	str	x0, [x20, _updateLayers.kbWindow@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.154@PAGEOFF]
	ldr	x2, [x20, _updateLayers.kbWindow@PAGEOFF]
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	ldr	x0, [x20, _updateLayers.kbWindow@PAGEOFF]
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Lloh433:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
Lloh434:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x20, _updateLayers.kbWindow@PAGEOFF]
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [x20, _updateLayers.kbWindow@PAGEOFF]
	ldr	x1, [sp, #32]                   ; 8-byte Folded Reload
	mov.16b	v0, v8
	bl	_objc_msgSend
	ldr	x0, [x20, _updateLayers.kbWindow@PAGEOFF]
	ldr	x1, [sp, #24]                   ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	ldr	x0, [x20, _updateLayers.kbWindow@PAGEOFF]
LBB9_21:                                ;   in Loop: Header=BB9_15 Depth=2
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #192]
	stp	q0, q0, [sp, #160]
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	add	x2, sp, #160
	add	x3, sp, #352
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB9_28
; %bb.22:                               ;   in Loop: Header=BB9_15 Depth=2
	mov	x23, x0
	ldr	x8, [sp, #176]
	ldr	x20, [x8]
LBB9_23:                                ;   Parent Loop BB9_14 Depth=1
                                        ;     Parent Loop BB9_15 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB9_24 Depth 4
	mov	x27, #0                         ; =0x0
	ldr	x28, [x25, _OBJC_SELECTOR_REFERENCES_.248@PAGEOFF]
LBB9_24:                                ;   Parent Loop BB9_14 Depth=1
                                        ;     Parent Loop BB9_15 Depth=2
                                        ;       Parent Loop BB9_23 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	LBB9_26
; %bb.25:                               ;   in Loop: Header=BB9_24 Depth=4
	mov	x0, x21
	bl	_objc_enumerationMutation
LBB9_26:                                ;   in Loop: Header=BB9_24 Depth=4
	ldr	x8, [sp, #168]
	ldr	x0, [x8, x27, lsl #3]
	mov	x1, x28
	bl	_objc_msgSend
	add	x27, x27, #1
	subs	x23, x23, #1
	b.ne	LBB9_24
; %bb.27:                               ;   in Loop: Header=BB9_23 Depth=3
	add	x2, sp, #160
	add	x3, sp, #352
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x23, x0
	cbnz	x0, LBB9_23
LBB9_28:                                ;   in Loop: Header=BB9_15 Depth=2
	mov	x0, x21
	bl	_objc_release
Lloh435:
	adrp	x8, _updateLayers.kbWindow@PAGE
Lloh436:
	ldr	x0, [x8, _updateLayers.kbWindow@PAGEOFF]
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	mov	x2, x24
	bl	_objc_msgSend
	ldp	x28, x27, [sp, #72]             ; 16-byte Folded Reload
	ldr	x20, [sp, #88]                  ; 8-byte Folded Reload
	b	LBB9_30
LBB9_29:                                ;   in Loop: Header=BB9_15 Depth=2
	mov	x0, x27
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x0, x24
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	mov	x0, x27
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	mov	x2, x24
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
LBB9_30:                                ;   in Loop: Header=BB9_15 Depth=2
	mov	x0, x26
	bl	_objc_release
LBB9_31:                                ;   in Loop: Header=BB9_15 Depth=2
	mov	x0, x24
	bl	_objc_release
	add	x19, x19, #1
	ldr	x8, [sp, #152]                  ; 8-byte Folded Reload
	cmp	x19, x8
	b.ne	LBB9_15
; %bb.32:                               ;   in Loop: Header=BB9_14 Depth=1
	add	x2, sp, #224
	add	x3, sp, #480
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	str	x0, [sp, #152]                  ; 8-byte Folded Spill
	cbnz	x0, LBB9_14
LBB9_33:
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	bl	_objc_release
Lloh437:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.201@PAGE
Lloh438:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.201@PAGEOFF]
	mov	x0, x27
	bl	_objc_msgSend
	ldp	x20, x19, [sp, #8]              ; 16-byte Folded Reload
LBB9_34:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
LBB9_35:
	ldur	x8, [x29, #-112]
Lloh439:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh440:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh441:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB9_37
; %bb.36:
	add	sp, sp, #752
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #112              ; 16-byte Folded Reload
	retab
LBB9_37:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh388, Lloh389
	.loh AdrpLdrGotLdr	Lloh385, Lloh386, Lloh387
	.loh AdrpLdr	Lloh390, Lloh391
	.loh AdrpLdr	Lloh396, Lloh397
	.loh AdrpLdr	Lloh394, Lloh395
	.loh AdrpLdr	Lloh392, Lloh393
	.loh AdrpLdr	Lloh398, Lloh399
	.loh AdrpLdr	Lloh400, Lloh401
	.loh AdrpLdr	Lloh402, Lloh403
	.loh AdrpLdr	Lloh407, Lloh408
	.loh AdrpLdrGotLdr	Lloh404, Lloh405, Lloh406
	.loh AdrpLdr	Lloh427, Lloh428
	.loh AdrpAdrp	Lloh425, Lloh427
	.loh AdrpLdr	Lloh425, Lloh426
	.loh AdrpLdr	Lloh423, Lloh424
	.loh AdrpAdrp	Lloh421, Lloh423
	.loh AdrpLdr	Lloh421, Lloh422
	.loh AdrpLdr	Lloh419, Lloh420
	.loh AdrpAdrp	Lloh417, Lloh419
	.loh AdrpLdr	Lloh417, Lloh418
	.loh AdrpLdr	Lloh415, Lloh416
	.loh AdrpLdr	Lloh413, Lloh414
	.loh AdrpAdrp	Lloh411, Lloh413
	.loh AdrpLdr	Lloh411, Lloh412
	.loh AdrpAdrp	Lloh409, Lloh411
	.loh AdrpLdr	Lloh409, Lloh410
	.loh AdrpAdd	Lloh429, Lloh430
	.loh AdrpLdr	Lloh431, Lloh432
	.loh AdrpLdr	Lloh433, Lloh434
	.loh AdrpLdr	Lloh435, Lloh436
	.loh AdrpLdr	Lloh437, Lloh438
	.loh AdrpLdrGotLdr	Lloh439, Lloh440, Lloh441
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView titleBarPanAction:]
"-[MWWindowView titleBarPanAction:]":   ; @"\01-[MWWindowView titleBarPanAction:]"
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
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh442:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.269@PAGE
Lloh443:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.269@PAGEOFF]
	bl	_objc_msgSend
Lloh444:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.271@PAGE
Lloh445:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.271@PAGEOFF]
	cmp	x0, #1
	b.ne	LBB10_2
; %bb.1:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh446:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.273@PAGE
Lloh447:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.273@PAGEOFF]
	mov	x0, x19
	mov	x1, x22
	mov	x2, x23
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov	x0, x23
	bl	_objc_release
Lloh448:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.275@PAGE
Lloh449:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.275@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	fsub	d0, d8, d0
	fsub	d1, d9, d1
Lloh450:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.277@PAGE
Lloh451:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.277@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh452:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.279@PAGE
Lloh453:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.279@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	b	LBB10_3
LBB10_2:
Lloh454:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.273@PAGE
Lloh455:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.273@PAGEOFF]
LBB10_3:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov	x0, x21
	bl	_objc_release
Lloh456:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.281@PAGE
Lloh457:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.281@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	fsub	d8, d8, d0
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	fsub	d1, d9, d1
Lloh458:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.232@PAGE
Lloh459:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.232@PAGEOFF]
	mov	x0, x20
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #80               ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp164
	brk	#0xc471
Ltmp164:
	b	_objc_release
	.loh AdrpLdr	Lloh444, Lloh445
	.loh AdrpLdr	Lloh442, Lloh443
	.loh AdrpLdr	Lloh452, Lloh453
	.loh AdrpLdr	Lloh450, Lloh451
	.loh AdrpLdr	Lloh448, Lloh449
	.loh AdrpLdr	Lloh446, Lloh447
	.loh AdrpLdr	Lloh454, Lloh455
	.loh AdrpLdr	Lloh458, Lloh459
	.loh AdrpLdr	Lloh456, Lloh457
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView titleBarTapAction:]
"-[MWWindowView titleBarTapAction:]":   ; @"\01-[MWWindowView titleBarTapAction:]"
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
Lloh460:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.271@PAGE
Lloh461:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.271@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh462:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.279@PAGE
Lloh463:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.279@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp165
	brk	#0xc471
Ltmp165:
	b	_objc_release
	.loh AdrpLdr	Lloh462, Lloh463
	.loh AdrpLdr	Lloh460, Lloh461
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView sizeChangePan:]
"-[MWWindowView sizeChangePan:]":       ; @"\01-[MWWindowView sizeChangePan:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d11, d10, [sp, #-112]!          ; 16-byte Folded Spill
	stp	d9, d8, [sp, #16]               ; 16-byte Folded Spill
	stp	x26, x25, [sp, #32]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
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
	.cfi_offset b10, -104
	.cfi_offset b11, -112
	mov	x19, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x20, x0
Lloh464:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.269@PAGE
Lloh465:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.269@PAGEOFF]
	bl	_objc_msgSend
Lloh466:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.273@PAGE
Lloh467:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.273@PAGEOFF]
	adrp	x23, _OBJC_SELECTOR_REFERENCES_.283@PAGE
	adrp	x25, _OBJC_SELECTOR_REFERENCES_.195@PAGE
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.285@PAGE
	cmp	x0, #1
	b.ne	LBB12_2
; %bb.1:
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	bl	_objc_msgSend
	ldr	x1, [x23, _OBJC_SELECTOR_REFERENCES_.283@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	ldr	x1, [x25, _OBJC_SELECTOR_REFERENCES_.195@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_.285@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
LBB12_2:
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	bl	_objc_msgSend
	mov.16b	v9, v0
	mov.16b	v8, v1
Lloh468:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.287@PAGE
Lloh469:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.287@PAGEOFF]
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	fsub	d10, d9, d0
Lloh470:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.289@PAGE
Lloh471:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.289@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cbz	w0, LBB12_4
; %bb.3:
Lloh472:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.149@PAGE
Lloh473:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.149@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov.16b	v8, v2
	mov.16b	v9, v3
Lloh474:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.151@PAGE
Lloh475:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.151@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cmp	x0, #1
	fdiv	d0, d8, d9
	fdiv	d1, d9, d8
	fcsel	d0, d0, d1, ne
	fmul	d8, d10, d0
	b	LBB12_5
LBB12_4:
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	fsub	d8, d8, d1
LBB12_5:
Lloh476:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.291@PAGE
Lloh477:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.291@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	fadd	d2, d10, d2
	fcvt	s4, d8
	fcvt	d4, s4
	fadd	d3, d3, d4
Lloh478:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh479:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	ldr	x1, [x25, _OBJC_SELECTOR_REFERENCES_.195@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_.285@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	bl	_objc_msgSend
	ldr	x1, [x23, _OBJC_SELECTOR_REFERENCES_.283@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
Lloh480:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.271@PAGE
Lloh481:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.271@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh482:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.279@PAGE
Lloh483:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.279@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
Lloh484:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.201@PAGE
Lloh485:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.201@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp], #112            ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp166
	brk	#0xc471
Ltmp166:
	b	_objc_release
	.loh AdrpLdr	Lloh466, Lloh467
	.loh AdrpLdr	Lloh464, Lloh465
	.loh AdrpLdr	Lloh470, Lloh471
	.loh AdrpLdr	Lloh468, Lloh469
	.loh AdrpLdr	Lloh474, Lloh475
	.loh AdrpLdr	Lloh472, Lloh473
	.loh AdrpLdr	Lloh484, Lloh485
	.loh AdrpLdr	Lloh482, Lloh483
	.loh AdrpLdr	Lloh480, Lloh481
	.loh AdrpLdr	Lloh478, Lloh479
	.loh AdrpLdr	Lloh476, Lloh477
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[MWWindowView sizeChangeDoubleTap:]
lCPI13_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
lCPI13_1:
	.quad	0x3fc999999999999a              ; double 0.20000000000000001
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[MWWindowView sizeChangeDoubleTap:]": ; @"\01-[MWWindowView sizeChangeDoubleTap:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #208
	stp	d11, d10, [sp, #112]            ; 16-byte Folded Spill
	stp	d9, d8, [sp, #128]              ; 16-byte Folded Spill
	stp	x24, x23, [sp, #144]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #160]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #176]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #192]            ; 16-byte Folded Spill
	add	x29, sp, #192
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
	mov	x19, x0
Lloh486:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.151@PAGE
Lloh487:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.151@PAGEOFF]
	bl	_objc_msgSend
	mov	x20, x0
Lloh488:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.149@PAGE
Lloh489:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.149@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	cmp	x20, #1
	fcsel	d9, d2, d3, eq
	fcsel	d10, d3, d2, eq
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh490:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh491:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh492:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh493:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov	x0, x20
	bl	_objc_release
Lloh494:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.26@PAGE
Lloh495:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.26@PAGEOFF]
	add	x8, sp, #48
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #48]
Lloh496:
	adrp	x9, lCPI13_0@PAGE
Lloh497:
	ldr	d0, [x9, lCPI13_0@PAGEOFF]
	str	d0, [sp, #56]
	add	x8, x8, #16
	adrp	x16, "___36-[MWWindowView sizeChangeDoubleTap:]_block_invoke"@PAGE
	add	x16, x16, "___36-[MWWindowView sizeChangeDoubleTap:]_block_invoke"@PAGEOFF
	pacia	x16, x8
Lloh498:
	adrp	x8, "___block_descriptor_64_e8_32s_e5_v8?0l"@PAGE
Lloh499:
	add	x8, x8, "___block_descriptor_64_e8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #64]
	str	x19, [sp, #80]
	stp	d9, d10, [sp, #88]
	str	d8, [sp, #104]
	add	x8, sp, #8
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #8]
	str	d0, [sp, #16]
	add	x8, x8, #16
	adrp	x16, "___36-[MWWindowView sizeChangeDoubleTap:]_block_invoke.293"@PAGE
	add	x16, x16, "___36-[MWWindowView sizeChangeDoubleTap:]_block_invoke.293"@PAGEOFF
	pacia	x16, x8
Lloh500:
	adrp	x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGE
Lloh501:
	add	x8, x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGEOFF
	stp	x16, x8, [sp, #24]
	str	x19, [sp, #40]
Lloh502:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.298@PAGE
Lloh503:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.298@PAGEOFF]
Lloh504:
	adrp	x8, lCPI13_1@PAGE
Lloh505:
	ldr	d0, [x8, lCPI13_1@PAGEOFF]
	movi.2d	v8, #0000000000000000
	movi.2d	v1, #0000000000000000
	add	x3, sp, #48
	add	x4, sp, #8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh506:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.289@PAGE
Lloh507:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.289@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x20, x0
	cbz	w0, LBB13_2
; %bb.1:
Lloh508:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGE
Lloh509:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.13@PAGEOFF]
Lloh510:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.263@PAGE
Lloh511:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.263@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh512:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.300@PAGE
Lloh513:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.300@PAGEOFF]
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh514:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh515:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	mov	x2, x21
	bl	_objc_msgSend
	fmov	d8, #2.00000000
	b	LBB13_3
LBB13_2:
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh516:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh517:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh518:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.300@PAGE
Lloh519:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.300@PAGEOFF]
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh520:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh521:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
LBB13_3:
	mov	x0, x23
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh522:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh523:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh524:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.107@PAGE
Lloh525:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.107@PAGEOFF]
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
Lloh526:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.23@PAGE
Lloh527:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.23@PAGEOFF]
	eor	w2, w20, #0x1
	mov	x0, x19
	bl	_objc_msgSend
	ldp	x29, x30, [sp, #192]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #176]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #160]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #144]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #128]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #112]            ; 16-byte Folded Reload
	add	sp, sp, #208
	retab
	.loh AdrpLdr	Lloh506, Lloh507
	.loh AdrpLdr	Lloh504, Lloh505
	.loh AdrpAdrp	Lloh502, Lloh504
	.loh AdrpLdr	Lloh502, Lloh503
	.loh AdrpAdd	Lloh500, Lloh501
	.loh AdrpAdd	Lloh498, Lloh499
	.loh AdrpLdr	Lloh496, Lloh497
	.loh AdrpLdr	Lloh494, Lloh495
	.loh AdrpLdr	Lloh492, Lloh493
	.loh AdrpLdr	Lloh490, Lloh491
	.loh AdrpLdr	Lloh488, Lloh489
	.loh AdrpLdr	Lloh486, Lloh487
	.loh AdrpLdr	Lloh514, Lloh515
	.loh AdrpLdr	Lloh512, Lloh513
	.loh AdrpLdr	Lloh510, Lloh511
	.loh AdrpAdrp	Lloh508, Lloh510
	.loh AdrpLdr	Lloh508, Lloh509
	.loh AdrpLdr	Lloh520, Lloh521
	.loh AdrpLdr	Lloh518, Lloh519
	.loh AdrpLdr	Lloh516, Lloh517
	.loh AdrpLdr	Lloh526, Lloh527
	.loh AdrpLdr	Lloh524, Lloh525
	.loh AdrpLdr	Lloh522, Lloh523
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __36-[MWWindowView sizeChangeDoubleTap:]_block_invoke
"___36-[MWWindowView sizeChangeDoubleTap:]_block_invoke": ; @"__36-[MWWindowView sizeChangeDoubleTap:]_block_invoke"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d9, d8, [sp, #-48]!             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset b8, -40
	.cfi_offset b9, -48
	mov	x19, x0
	ldr	x0, [x0, #32]
Lloh528:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.195@PAGE
Lloh529:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.195@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov.16b	v8, v0
	ldr	x0, [x19, #32]
	mov	x1, x20
	bl	_objc_msgSend
	ldp	d2, d0, [x19, #40]
	ldr	d3, [x19, #56]
	fadd	d3, d0, d3
	ldr	x0, [x19, #32]
Lloh530:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh531:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	mov.16b	v0, v8
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #48               ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp167
	brk	#0xc471
Ltmp167:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh530, Lloh531
	.loh AdrpLdr	Lloh528, Lloh529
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
	.p2align	2                               ; -- Begin function __36-[MWWindowView sizeChangeDoubleTap:]_block_invoke.293
"___36-[MWWindowView sizeChangeDoubleTap:]_block_invoke.293": ; @"__36-[MWWindowView sizeChangeDoubleTap:]_block_invoke.293"
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #32]
Lloh532:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.201@PAGE
Lloh533:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.201@PAGEOFF]
	b	_objc_msgSend
	.loh AdrpLdr	Lloh532, Lloh533
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[MWWindowView sizeChangeLongPressAction:]
lCPI18_0:
	.quad	0x4012d97c7f3321d2              ; double 4.7123889803846897
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[MWWindowView sizeChangeLongPressAction:]": ; @"\01-[MWWindowView sizeChangeLongPressAction:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #144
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
	mov	x19, x0
Lloh534:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.269@PAGE
Lloh535:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.269@PAGEOFF]
	mov	x0, x2
	bl	_objc_msgSend
	cmp	x0, #1
	b.ne	LBB18_6
; %bb.1:
Lloh536:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.301@PAGE
Lloh537:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.301@PAGEOFF]
Lloh538:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.303@PAGE
Lloh539:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.303@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh540:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.305@PAGE
Lloh541:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.305@PAGEOFF]
	bl	_objc_msgSend
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
	cmp	x20, #3
	b.eq	LBB18_4
; %bb.2:
	cmp	x20, #1
	b.ne	LBB18_6
; %bb.3:
Lloh542:
	adrp	x8, _CGAffineTransformIdentity@GOTPAGE
Lloh543:
	ldr	x8, [x8, _CGAffineTransformIdentity@GOTPAGEOFF]
	ldp	q0, q1, [x8]
	stp	q0, q1, [sp, #48]
	ldr	q0, [x8, #32]
	b	LBB18_5
LBB18_4:
Lloh544:
	adrp	x8, lCPI18_0@PAGE
Lloh545:
	ldr	d0, [x8, lCPI18_0@PAGEOFF]
	mov	x8, sp
	bl	_CGAffineTransformMakeRotation
	ldp	q0, q1, [sp]
	stp	q0, q1, [sp, #48]
	ldr	q0, [sp, #32]
LBB18_5:
	str	q0, [sp, #80]
Lloh546:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.228@PAGE
Lloh547:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.228@PAGEOFF]
	add	x2, sp, #48
	mov	x0, x19
	bl	_objc_msgSend
LBB18_6:
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	add	sp, sp, #144
	retab
	.loh AdrpLdr	Lloh534, Lloh535
	.loh AdrpLdr	Lloh540, Lloh541
	.loh AdrpLdr	Lloh538, Lloh539
	.loh AdrpAdrp	Lloh536, Lloh538
	.loh AdrpLdr	Lloh536, Lloh537
	.loh AdrpLdrGot	Lloh542, Lloh543
	.loh AdrpLdr	Lloh544, Lloh545
	.loh AdrpLdr	Lloh546, Lloh547
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView closeButtonAction:]
"-[MWWindowView closeButtonAction:]":   ; @"\01-[MWWindowView closeButtonAction:]"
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
	mov	x19, x0
Lloh548:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.307@PAGE
Lloh549:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.307@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_objc_release
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.309@PAGE
	cbz	x21, LBB19_4
; %bb.1:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x21, [x24, _OBJC_SELECTOR_REFERENCES_.309@PAGEOFF]
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
	tbz	w23, #0, LBB19_3
; %bb.2:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
LBB19_3:
Lloh550:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.311@PAGE
Lloh551:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.311@PAGEOFF]
	mov	x0, x19
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
LBB19_4:
Lloh552:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.313@PAGE
Lloh553:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.313@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_objc_release
	cbz	x21, LBB19_8
; %bb.5:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	ldr	x21, [x24, _OBJC_SELECTOR_REFERENCES_.309@PAGEOFF]
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
	tbz	w23, #0, LBB19_7
; %bb.6:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x1, x21
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
LBB19_7:
Lloh554:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.315@PAGE
Lloh555:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.315@PAGEOFF]
	mov	x0, x19
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
LBB19_8:
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.316@PAGE
	ldr	x20, [x23, _OBJC_CLASSLIST_REFERENCES_$_.316@PAGEOFF]
Lloh556:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.212@PAGE
Lloh557:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.212@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh558:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.318@PAGE
Lloh559:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.318@PAGEOFF]
	mov	x0, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh560:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.153@PAGE
Lloh561:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.153@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh562:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.320@PAGE
Lloh563:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.320@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
	cbz	x20, LBB19_10
; %bb.9:
Lloh564:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.321@PAGE
Lloh565:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.321@PAGEOFF]
Lloh566:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh567:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh568:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.323@PAGE
Lloh569:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.323@PAGEOFF]
	mov	x2, x20
	mov	w3, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x22, [x23, _OBJC_CLASSLIST_REFERENCES_$_.316@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh570:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.325@PAGE
Lloh571:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.325@PAGEOFF]
	mov	x0, x22
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
LBB19_10:
Lloh572:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.154@PAGE
Lloh573:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.154@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh574:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.327@PAGE
Lloh575:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.327@PAGEOFF]
	mov	x0, x22
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
Lloh576:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.226@PAGE
Lloh577:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.226@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x22, [x24, _OBJC_SELECTOR_REFERENCES_.309@PAGEOFF]
	mov	x1, x22
	bl	_objc_opt_respondsToSelector
	mov	x24, x0
	mov	x0, x23
	bl	_objc_release
	tbz	w24, #0, LBB19_12
; %bb.11:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x22
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
LBB19_12:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh578:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.248@PAGE
Lloh579:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.248@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp168
	brk	#0xc471
Ltmp168:
	b	_objc_release
	.loh AdrpLdr	Lloh548, Lloh549
	.loh AdrpLdr	Lloh550, Lloh551
	.loh AdrpLdr	Lloh552, Lloh553
	.loh AdrpLdr	Lloh554, Lloh555
	.loh AdrpLdr	Lloh562, Lloh563
	.loh AdrpLdr	Lloh560, Lloh561
	.loh AdrpLdr	Lloh558, Lloh559
	.loh AdrpLdr	Lloh556, Lloh557
	.loh AdrpLdr	Lloh570, Lloh571
	.loh AdrpLdr	Lloh568, Lloh569
	.loh AdrpLdr	Lloh566, Lloh567
	.loh AdrpAdrp	Lloh564, Lloh566
	.loh AdrpLdr	Lloh564, Lloh565
	.loh AdrpLdr	Lloh576, Lloh577
	.loh AdrpLdr	Lloh574, Lloh575
	.loh AdrpLdr	Lloh572, Lloh573
	.loh AdrpLdr	Lloh578, Lloh579
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[MWWindowView minButtonAction:]
lCPI20_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
lCPI20_1:
	.quad	0x3fc999999999999a              ; double 0.20000000000000001
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[MWWindowView minButtonAction:]":     ; @"\01-[MWWindowView minButtonAction:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #224
	stp	x22, x21, [sp, #176]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #192]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #208]            ; 16-byte Folded Spill
	add	x29, sp, #208
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x20, x0
Lloh580:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh581:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh582:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh583:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh584:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.246@PAGE
Lloh585:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.246@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	cbz	w0, LBB20_2
; %bb.1:
Lloh586:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.195@PAGE
Lloh587:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.195@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Lloh588:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.329@PAGE
Lloh589:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.329@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
Lloh590:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.331@PAGE
Lloh591:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.331@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x21
	bl	_objc_msgSend
Lloh592:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.333@PAGE
Lloh593:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.333@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh594:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.335@PAGE
Lloh595:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.335@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x21
	bl	_objc_msgSend
Lloh596:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.337@PAGE
Lloh597:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.337@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh598:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.26@PAGE
Lloh599:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_.26@PAGEOFF]
	sub	x8, x29, #80
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	stur	x16, [x29, #-80]
Lloh600:
	adrp	x9, lCPI20_0@PAGE
Lloh601:
	ldr	d0, [x9, lCPI20_0@PAGEOFF]
	stur	d0, [x29, #-72]
	add	x8, x8, #16
	adrp	x16, "___32-[MWWindowView minButtonAction:]_block_invoke"@PAGE
	add	x16, x16, "___32-[MWWindowView minButtonAction:]_block_invoke"@PAGEOFF
	pacia	x16, x8
Lloh602:
	adrp	x8, "___block_descriptor_48_e8_32s40s_e5_v8?0l"@PAGE
Lloh603:
	add	x8, x8, "___block_descriptor_48_e8_32s40s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [x29, #-64]
	stp	x20, x19, [x29, #-48]
	add	x8, sp, #88
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #88]
	str	d0, [sp, #96]
	add	x8, x8, #16
	adrp	x16, "___32-[MWWindowView minButtonAction:]_block_invoke.338"@PAGE
	add	x16, x16, "___32-[MWWindowView minButtonAction:]_block_invoke.338"@PAGEOFF
	pacia	x16, x8
Lloh604:
	adrp	x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGE
Lloh605:
	add	x8, x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGEOFF
	stp	x16, x8, [sp, #104]
	str	x20, [sp, #120]
Lloh606:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.298@PAGE
Lloh607:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.298@PAGEOFF]
	mov	x0, x19
	bl	_objc_retain
Lloh608:
	adrp	x8, lCPI20_1@PAGE
Lloh609:
	ldr	d0, [x8, lCPI20_1@PAGEOFF]
	movi.2d	v1, #0000000000000000
	sub	x3, x29, #80
	add	x4, sp, #88
	mov	x0, x21
	mov	x1, x22
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh610:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.25@PAGE
Lloh611:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.25@PAGEOFF]
	mov	x0, x20
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	ldur	x0, [x29, #-40]
	b	LBB20_3
LBB20_2:
Lloh612:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.26@PAGE
Lloh613:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_.26@PAGEOFF]
	add	x8, sp, #40
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #40]
Lloh614:
	adrp	x9, lCPI20_0@PAGE
Lloh615:
	ldr	d0, [x9, lCPI20_0@PAGEOFF]
	str	d0, [sp, #48]
	add	x8, x8, #16
	adrp	x16, "___32-[MWWindowView minButtonAction:]_block_invoke_2"@PAGE
	add	x16, x16, "___32-[MWWindowView minButtonAction:]_block_invoke_2"@PAGEOFF
	pacia	x16, x8
Lloh616:
	adrp	x8, "___block_descriptor_48_e8_32s40s_e5_v8?0l"@PAGE
Lloh617:
	add	x8, x8, "___block_descriptor_48_e8_32s40s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #56]
	stp	x20, x19, [sp, #72]
	mov	x8, sp
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp]
	str	d0, [sp, #8]
	add	x8, x8, #16
	adrp	x16, "___32-[MWWindowView minButtonAction:]_block_invoke_3"@PAGE
	add	x16, x16, "___32-[MWWindowView minButtonAction:]_block_invoke_3"@PAGEOFF
	pacia	x16, x8
Lloh618:
	adrp	x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGE
Lloh619:
	add	x8, x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGEOFF
	stp	x16, x8, [sp, #16]
	str	x20, [sp, #32]
Lloh620:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.298@PAGE
Lloh621:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.298@PAGEOFF]
	mov	x0, x19
	bl	_objc_retain
Lloh622:
	adrp	x8, lCPI20_1@PAGE
Lloh623:
	ldr	d0, [x8, lCPI20_1@PAGEOFF]
	movi.2d	v1, #0000000000000000
	add	x3, sp, #40
	mov	x4, sp
	mov	x0, x21
	mov	x1, x22
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh624:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.25@PAGE
Lloh625:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.25@PAGEOFF]
	mov	x0, x20
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	ldr	x0, [sp, #80]
LBB20_3:
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #208]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #192]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #176]            ; 16-byte Folded Reload
	add	sp, sp, #224
	retab
	.loh AdrpLdr	Lloh584, Lloh585
	.loh AdrpLdr	Lloh582, Lloh583
	.loh AdrpAdrp	Lloh580, Lloh582
	.loh AdrpLdr	Lloh580, Lloh581
	.loh AdrpLdr	Lloh610, Lloh611
	.loh AdrpLdr	Lloh608, Lloh609
	.loh AdrpLdr	Lloh606, Lloh607
	.loh AdrpAdd	Lloh604, Lloh605
	.loh AdrpAdd	Lloh602, Lloh603
	.loh AdrpLdr	Lloh600, Lloh601
	.loh AdrpLdr	Lloh598, Lloh599
	.loh AdrpLdr	Lloh596, Lloh597
	.loh AdrpLdr	Lloh594, Lloh595
	.loh AdrpLdr	Lloh592, Lloh593
	.loh AdrpLdr	Lloh590, Lloh591
	.loh AdrpLdr	Lloh588, Lloh589
	.loh AdrpLdr	Lloh586, Lloh587
	.loh AdrpLdr	Lloh624, Lloh625
	.loh AdrpLdr	Lloh622, Lloh623
	.loh AdrpLdr	Lloh620, Lloh621
	.loh AdrpAdd	Lloh618, Lloh619
	.loh AdrpAdd	Lloh616, Lloh617
	.loh AdrpLdr	Lloh614, Lloh615
	.loh AdrpLdr	Lloh612, Lloh613
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __32-[MWWindowView minButtonAction:]_block_invoke
"___32-[MWWindowView minButtonAction:]_block_invoke": ; @"__32-[MWWindowView minButtonAction:]_block_invoke"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d11, d10, [sp, #-80]!           ; 16-byte Folded Spill
	stp	d9, d8, [sp, #16]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -56
	.cfi_offset b9, -64
	.cfi_offset b10, -72
	.cfi_offset b11, -80
	mov	x19, x0
	ldr	x0, [x0, #32]
Lloh626:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh627:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh628:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.107@PAGE
Lloh629:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.107@PAGEOFF]
	fmov	d0, #1.00000000
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x19, #32]
Lloh630:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.195@PAGE
Lloh631:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.195@PAGEOFF]
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov.16b	v9, v1
	ldr	x0, [x19, #40]
Lloh632:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh633:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	bl	_objc_msgSend
	mov.16b	v3, v0
	ldr	x0, [x19, #32]
Lloh634:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh635:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	mov	x8, #4636737291354636288        ; =0x4059000000000000
	fmov	d10, x8
	mov	x1, x21
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	bl	_objc_msgSend
	ldr	x0, [x19, #32]
Lloh636:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.335@PAGE
Lloh637:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.335@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	fmov	d3, #24.00000000
	mov	x1, x21
	mov.16b	v2, v10
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x19, #32]
Lloh638:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.331@PAGE
Lloh639:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.331@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	fmov	d3, #24.00000000
	mov	x1, x21
	mov.16b	v2, v10
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x19, #40]
Lloh640:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh641:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [x19, #32]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh642:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh643:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp], #80             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp169
	brk	#0xc471
Ltmp169:
	b	_objc_release
	.loh AdrpLdr	Lloh642, Lloh643
	.loh AdrpLdr	Lloh640, Lloh641
	.loh AdrpLdr	Lloh638, Lloh639
	.loh AdrpLdr	Lloh636, Lloh637
	.loh AdrpLdr	Lloh634, Lloh635
	.loh AdrpLdr	Lloh632, Lloh633
	.loh AdrpLdr	Lloh630, Lloh631
	.loh AdrpLdr	Lloh628, Lloh629
	.loh AdrpLdr	Lloh626, Lloh627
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
	tbz	x16, #62, Ltmp170
	brk	#0xc471
Ltmp170:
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
	tbz	x16, #62, Ltmp171
	brk	#0xc471
Ltmp171:
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __32-[MWWindowView minButtonAction:]_block_invoke.338
"___32-[MWWindowView minButtonAction:]_block_invoke.338": ; @"__32-[MWWindowView minButtonAction:]_block_invoke.338"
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
	ldr	x0, [x0, #32]
Lloh644:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh645:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh646:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.107@PAGE
Lloh647:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.107@PAGEOFF]
	movi.2d	v0, #0000000000000000
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x19, #32]
Lloh648:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.201@PAGE
Lloh649:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.201@PAGEOFF]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp172
	brk	#0xc471
Ltmp172:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh648, Lloh649
	.loh AdrpLdr	Lloh646, Lloh647
	.loh AdrpLdr	Lloh644, Lloh645
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __32-[MWWindowView minButtonAction:]_block_invoke_2
"___32-[MWWindowView minButtonAction:]_block_invoke_2": ; @"__32-[MWWindowView minButtonAction:]_block_invoke_2"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d11, d10, [sp, #-80]!           ; 16-byte Folded Spill
	stp	d9, d8, [sp, #16]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -56
	.cfi_offset b9, -64
	.cfi_offset b10, -72
	.cfi_offset b11, -80
	mov	x19, x0
	ldr	x0, [x0, #32]
Lloh650:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh651:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh652:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.107@PAGE
Lloh653:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.107@PAGEOFF]
	fmov	d0, #1.00000000
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x19, #32]
Lloh654:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.195@PAGE
Lloh655:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.195@PAGEOFF]
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov.16b	v9, v1
	ldr	x0, [x19, #32]
Lloh656:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.340@PAGE
Lloh657:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	bl	_objc_msgSend
	ldr	x0, [x19, #32]
Lloh658:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh659:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	mov	x1, x20
	mov.16b	v0, v8
	mov.16b	v1, v9
	bl	_objc_msgSend
	ldr	x0, [x19, #32]
Lloh660:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.342@PAGE
Lloh661:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.342@PAGEOFF]
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov.16b	v10, v2
	mov.16b	v11, v3
	ldr	x0, [x19, #32]
Lloh662:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.335@PAGE
Lloh663:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.335@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x20
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x19, #32]
Lloh664:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.344@PAGE
Lloh665:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.344@PAGEOFF]
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov.16b	v10, v2
	mov.16b	v11, v3
	ldr	x0, [x19, #32]
Lloh666:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.331@PAGE
Lloh667:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.331@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x20
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x19, #40]
Lloh668:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.79@PAGE
Lloh669:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.79@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x0, [x19, #32]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh670:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh671:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp], #80             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp173
	brk	#0xc471
Ltmp173:
	b	_objc_release
	.loh AdrpLdr	Lloh670, Lloh671
	.loh AdrpLdr	Lloh668, Lloh669
	.loh AdrpLdr	Lloh666, Lloh667
	.loh AdrpLdr	Lloh664, Lloh665
	.loh AdrpLdr	Lloh662, Lloh663
	.loh AdrpLdr	Lloh660, Lloh661
	.loh AdrpLdr	Lloh658, Lloh659
	.loh AdrpLdr	Lloh656, Lloh657
	.loh AdrpLdr	Lloh654, Lloh655
	.loh AdrpLdr	Lloh652, Lloh653
	.loh AdrpLdr	Lloh650, Lloh651
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __32-[MWWindowView minButtonAction:]_block_invoke_3
"___32-[MWWindowView minButtonAction:]_block_invoke_3": ; @"__32-[MWWindowView minButtonAction:]_block_invoke_3"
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
	ldr	x0, [x0, #32]
Lloh672:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh673:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh674:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.107@PAGE
Lloh675:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.107@PAGEOFF]
	movi.2d	v0, #0000000000000000
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x19, #32]
Lloh676:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.201@PAGE
Lloh677:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.201@PAGEOFF]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp174
	brk	#0xc471
Ltmp174:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh676, Lloh677
	.loh AdrpLdr	Lloh674, Lloh675
	.loh AdrpLdr	Lloh672, Lloh673
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[MWWindowView maxButtonAction:]
lCPI27_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
lCPI27_1:
	.quad	0x3fc999999999999a              ; double 0.20000000000000001
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[MWWindowView maxButtonAction:]":     ; @"\01-[MWWindowView maxButtonAction:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #96
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh678:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.26@PAGE
Lloh679:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_.26@PAGEOFF]
	add	x9, sp, #40
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x9
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #40]
Lloh680:
	adrp	x10, lCPI27_0@PAGE
Lloh681:
	ldr	d0, [x10, lCPI27_0@PAGEOFF]
	str	d0, [sp, #48]
	add	x9, x9, #16
	adrp	x16, "___32-[MWWindowView maxButtonAction:]_block_invoke"@PAGE
	add	x16, x16, "___32-[MWWindowView maxButtonAction:]_block_invoke"@PAGEOFF
	pacia	x16, x9
Lloh682:
	adrp	x9, "___block_descriptor_40_e8_32s_e5_v8?0l"@PAGE
Lloh683:
	add	x9, x9, "___block_descriptor_40_e8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x9, [sp, #56]
	str	x0, [sp, #72]
	mov	x9, sp
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x9
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp]
	str	d0, [sp, #8]
	add	x9, x9, #16
	adrp	x16, "___32-[MWWindowView maxButtonAction:]_block_invoke.347"@PAGE
	add	x16, x16, "___32-[MWWindowView maxButtonAction:]_block_invoke.347"@PAGEOFF
	pacia	x16, x9
Lloh684:
	adrp	x9, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGE
Lloh685:
	add	x9, x9, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGEOFF
	stp	x16, x9, [sp, #16]
	str	x0, [sp, #32]
Lloh686:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.298@PAGE
Lloh687:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.298@PAGEOFF]
Lloh688:
	adrp	x9, lCPI27_1@PAGE
Lloh689:
	ldr	d0, [x9, lCPI27_1@PAGEOFF]
	movi.2d	v1, #0000000000000000
	add	x3, sp, #40
	mov	x4, sp
	mov	x0, x8
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	add	sp, sp, #96
	retab
	.loh AdrpLdr	Lloh688, Lloh689
	.loh AdrpAdrp	Lloh686, Lloh688
	.loh AdrpLdr	Lloh686, Lloh687
	.loh AdrpAdd	Lloh684, Lloh685
	.loh AdrpAdd	Lloh682, Lloh683
	.loh AdrpLdr	Lloh680, Lloh681
	.loh AdrpLdr	Lloh678, Lloh679
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __32-[MWWindowView maxButtonAction:]_block_invoke
"___32-[MWWindowView maxButtonAction:]_block_invoke": ; @"__32-[MWWindowView maxButtonAction:]_block_invoke"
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
Lloh690:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.154@PAGE
Lloh691:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.154@PAGEOFF]
	ldr	x2, [x19, #32]
Lloh692:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.193@PAGE
Lloh693:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.193@PAGEOFF]
	bl	_objc_msgSend
	ldr	x0, [x19, #32]
Lloh694:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh695:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp175
	brk	#0xc471
Ltmp175:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh694, Lloh695
	.loh AdrpLdr	Lloh692, Lloh693
	.loh AdrpAdrp	Lloh690, Lloh692
	.loh AdrpLdr	Lloh690, Lloh691
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __32-[MWWindowView maxButtonAction:]_block_invoke.347
"___32-[MWWindowView maxButtonAction:]_block_invoke.347": ; @"__32-[MWWindowView maxButtonAction:]_block_invoke.347"
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #32]
Lloh696:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.201@PAGE
Lloh697:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.201@PAGEOFF]
	b	_objc_msgSend
	.loh AdrpLdr	Lloh696, Lloh697
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView mainView]
"-[MWWindowView mainView]":             ; @"\01-[MWWindowView mainView]"
	.cfi_startproc
; %bb.0:
Lloh698:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._mainView@PAGE
Lloh699:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._mainView@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh698, Lloh699
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setMainView:]
"-[MWWindowView setMainView:]":         ; @"\01-[MWWindowView setMainView:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh700:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._mainView@PAGE
Lloh701:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._mainView@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh700, Lloh701
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView bundleIdentifier]
"-[MWWindowView bundleIdentifier]":     ; @"\01-[MWWindowView bundleIdentifier]"
	.cfi_startproc
; %bb.0:
Lloh702:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._bundleIdentifier@PAGE
Lloh703:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._bundleIdentifier@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh702, Lloh703
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setBundleIdentifier:]
"-[MWWindowView setBundleIdentifier:]": ; @"\01-[MWWindowView setBundleIdentifier:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh704:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._bundleIdentifier@PAGE
Lloh705:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._bundleIdentifier@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh704, Lloh705
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView contentView]
"-[MWWindowView contentView]":          ; @"\01-[MWWindowView contentView]"
	.cfi_startproc
; %bb.0:
Lloh706:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._contentView@PAGE
Lloh707:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._contentView@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh706, Lloh707
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setContentView:]
"-[MWWindowView setContentView:]":      ; @"\01-[MWWindowView setContentView:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh708:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._contentView@PAGE
Lloh709:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._contentView@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh708, Lloh709
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView titleLabel]
"-[MWWindowView titleLabel]":           ; @"\01-[MWWindowView titleLabel]"
	.cfi_startproc
; %bb.0:
Lloh710:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._titleLabel@PAGE
Lloh711:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._titleLabel@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh710, Lloh711
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setTitleLabel:]
"-[MWWindowView setTitleLabel:]":       ; @"\01-[MWWindowView setTitleLabel:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh712:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._titleLabel@PAGE
Lloh713:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._titleLabel@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh712, Lloh713
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView oldRequester]
"-[MWWindowView oldRequester]":         ; @"\01-[MWWindowView oldRequester]"
	.cfi_startproc
; %bb.0:
Lloh714:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._oldRequester@PAGE
Lloh715:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._oldRequester@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh714, Lloh715
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setOldRequester:]
"-[MWWindowView setOldRequester:]":     ; @"\01-[MWWindowView setOldRequester:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh716:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._oldRequester@PAGE
Lloh717:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._oldRequester@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh716, Lloh717
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView titleBar]
"-[MWWindowView titleBar]":             ; @"\01-[MWWindowView titleBar]"
	.cfi_startproc
; %bb.0:
Lloh718:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._titleBar@PAGE
Lloh719:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._titleBar@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh718, Lloh719
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setTitleBar:]
"-[MWWindowView setTitleBar:]":         ; @"\01-[MWWindowView setTitleBar:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh720:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._titleBar@PAGE
Lloh721:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._titleBar@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh720, Lloh721
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView closeButton]
"-[MWWindowView closeButton]":          ; @"\01-[MWWindowView closeButton]"
	.cfi_startproc
; %bb.0:
Lloh722:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._closeButton@PAGE
Lloh723:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._closeButton@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh722, Lloh723
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setCloseButton:]
"-[MWWindowView setCloseButton:]":      ; @"\01-[MWWindowView setCloseButton:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh724:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._closeButton@PAGE
Lloh725:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._closeButton@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh724, Lloh725
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView minButton]
"-[MWWindowView minButton]":            ; @"\01-[MWWindowView minButton]"
	.cfi_startproc
; %bb.0:
Lloh726:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._minButton@PAGE
Lloh727:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._minButton@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh726, Lloh727
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setMinButton:]
"-[MWWindowView setMinButton:]":        ; @"\01-[MWWindowView setMinButton:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh728:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._minButton@PAGE
Lloh729:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._minButton@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh728, Lloh729
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView maxButton]
"-[MWWindowView maxButton]":            ; @"\01-[MWWindowView maxButton]"
	.cfi_startproc
; %bb.0:
Lloh730:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._maxButton@PAGE
Lloh731:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._maxButton@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh730, Lloh731
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setMaxButton:]
"-[MWWindowView setMaxButton:]":        ; @"\01-[MWWindowView setMaxButton:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh732:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._maxButton@PAGE
Lloh733:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._maxButton@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh732, Lloh733
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView sizeChanger]
"-[MWWindowView sizeChanger]":          ; @"\01-[MWWindowView sizeChanger]"
	.cfi_startproc
; %bb.0:
Lloh734:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._sizeChanger@PAGE
Lloh735:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._sizeChanger@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh734, Lloh735
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setSizeChanger:]
"-[MWWindowView setSizeChanger:]":      ; @"\01-[MWWindowView setSizeChanger:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh736:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._sizeChanger@PAGE
Lloh737:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._sizeChanger@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh736, Lloh737
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView isOpen]
"-[MWWindowView isOpen]":               ; @"\01-[MWWindowView isOpen]"
	.cfi_startproc
; %bb.0:
Lloh738:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._isOpen@PAGE
Lloh739:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._isOpen@PAGEOFF]
	add	x8, x0, x8
	ldrb	w0, [x8]
	ret
	.loh AdrpLdr	Lloh738, Lloh739
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setIsOpen:]
"-[MWWindowView setIsOpen:]":           ; @"\01-[MWWindowView setIsOpen:]"
	.cfi_startproc
; %bb.0:
Lloh740:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._isOpen@PAGE
Lloh741:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._isOpen@PAGEOFF]
	add	x8, x0, x8
	strb	w2, [x8]
	ret
	.loh AdrpLdr	Lloh740, Lloh741
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView offset]
"-[MWWindowView offset]":               ; @"\01-[MWWindowView offset]"
	.cfi_startproc
; %bb.0:
Lloh742:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._offset@PAGE
Lloh743:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._offset@PAGEOFF]
	add	x8, x0, x8
	ldp	d0, d1, [x8]
	ret
	.loh AdrpLdr	Lloh742, Lloh743
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setOffset:]
"-[MWWindowView setOffset:]":           ; @"\01-[MWWindowView setOffset:]"
	.cfi_startproc
; %bb.0:
Lloh744:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._offset@PAGE
Lloh745:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._offset@PAGEOFF]
	add	x8, x0, x8
	stp	d0, d1, [x8]
	ret
	.loh AdrpLdr	Lloh744, Lloh745
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView prevPos]
"-[MWWindowView prevPos]":              ; @"\01-[MWWindowView prevPos]"
	.cfi_startproc
; %bb.0:
Lloh746:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._prevPos@PAGE
Lloh747:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._prevPos@PAGEOFF]
	add	x8, x0, x8
	ldp	d0, d1, [x8]
	ret
	.loh AdrpLdr	Lloh746, Lloh747
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setPrevPos:]
"-[MWWindowView setPrevPos:]":          ; @"\01-[MWWindowView setPrevPos:]"
	.cfi_startproc
; %bb.0:
Lloh748:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._prevPos@PAGE
Lloh749:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._prevPos@PAGEOFF]
	add	x8, x0, x8
	stp	d0, d1, [x8]
	ret
	.loh AdrpLdr	Lloh748, Lloh749
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView oldFrame]
"-[MWWindowView oldFrame]":             ; @"\01-[MWWindowView oldFrame]"
	.cfi_startproc
; %bb.0:
Lloh750:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._oldFrame@PAGE
Lloh751:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._oldFrame@PAGEOFF]
	add	x8, x0, x8
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	ret
	.loh AdrpLdr	Lloh750, Lloh751
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setOldFrame:]
"-[MWWindowView setOldFrame:]":         ; @"\01-[MWWindowView setOldFrame:]"
	.cfi_startproc
; %bb.0:
Lloh752:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._oldFrame@PAGE
Lloh753:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._oldFrame@PAGEOFF]
	add	x8, x0, x8
	stp	d0, d1, [x8]
	stp	d2, d3, [x8, #16]
	ret
	.loh AdrpLdr	Lloh752, Lloh753
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView prevFrame]
"-[MWWindowView prevFrame]":            ; @"\01-[MWWindowView prevFrame]"
	.cfi_startproc
; %bb.0:
Lloh754:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._prevFrame@PAGE
Lloh755:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._prevFrame@PAGEOFF]
	add	x8, x0, x8
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	ret
	.loh AdrpLdr	Lloh754, Lloh755
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setPrevFrame:]
"-[MWWindowView setPrevFrame:]":        ; @"\01-[MWWindowView setPrevFrame:]"
	.cfi_startproc
; %bb.0:
Lloh756:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._prevFrame@PAGE
Lloh757:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._prevFrame@PAGEOFF]
	add	x8, x0, x8
	stp	d0, d1, [x8]
	stp	d2, d3, [x8, #16]
	ret
	.loh AdrpLdr	Lloh756, Lloh757
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView isAspectLock]
"-[MWWindowView isAspectLock]":         ; @"\01-[MWWindowView isAspectLock]"
	.cfi_startproc
; %bb.0:
Lloh758:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._isAspectLock@PAGE
Lloh759:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._isAspectLock@PAGEOFF]
	add	x8, x0, x8
	ldrb	w0, [x8]
	ret
	.loh AdrpLdr	Lloh758, Lloh759
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setIsAspectLock:]
"-[MWWindowView setIsAspectLock:]":     ; @"\01-[MWWindowView setIsAspectLock:]"
	.cfi_startproc
; %bb.0:
Lloh760:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._isAspectLock@PAGE
Lloh761:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._isAspectLock@PAGEOFF]
	add	x8, x0, x8
	strb	w2, [x8]
	ret
	.loh AdrpLdr	Lloh760, Lloh761
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView saveTitleLabelFrame]
"-[MWWindowView saveTitleLabelFrame]":  ; @"\01-[MWWindowView saveTitleLabelFrame]"
	.cfi_startproc
; %bb.0:
Lloh762:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._saveTitleLabelFrame@PAGE
Lloh763:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._saveTitleLabelFrame@PAGEOFF]
	add	x8, x0, x8
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	ret
	.loh AdrpLdr	Lloh762, Lloh763
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setSaveTitleLabelFrame:]
"-[MWWindowView setSaveTitleLabelFrame:]": ; @"\01-[MWWindowView setSaveTitleLabelFrame:]"
	.cfi_startproc
; %bb.0:
Lloh764:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._saveTitleLabelFrame@PAGE
Lloh765:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._saveTitleLabelFrame@PAGEOFF]
	add	x8, x0, x8
	stp	d0, d1, [x8]
	stp	d2, d3, [x8, #16]
	ret
	.loh AdrpLdr	Lloh764, Lloh765
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView saveMinButtonFrame]
"-[MWWindowView saveMinButtonFrame]":   ; @"\01-[MWWindowView saveMinButtonFrame]"
	.cfi_startproc
; %bb.0:
Lloh766:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._saveMinButtonFrame@PAGE
Lloh767:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._saveMinButtonFrame@PAGEOFF]
	add	x8, x0, x8
	ldp	d0, d1, [x8]
	ldp	d2, d3, [x8, #16]
	ret
	.loh AdrpLdr	Lloh766, Lloh767
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setSaveMinButtonFrame:]
"-[MWWindowView setSaveMinButtonFrame:]": ; @"\01-[MWWindowView setSaveMinButtonFrame:]"
	.cfi_startproc
; %bb.0:
Lloh768:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._saveMinButtonFrame@PAGE
Lloh769:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._saveMinButtonFrame@PAGEOFF]
	add	x8, x0, x8
	stp	d0, d1, [x8]
	stp	d2, d3, [x8, #16]
	ret
	.loh AdrpLdr	Lloh768, Lloh769
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView scene]
"-[MWWindowView scene]":                ; @"\01-[MWWindowView scene]"
	.cfi_startproc
; %bb.0:
Lloh770:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._scene@PAGE
Lloh771:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._scene@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh770, Lloh771
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setScene:]
"-[MWWindowView setScene:]":            ; @"\01-[MWWindowView setScene:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh772:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._scene@PAGE
Lloh773:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._scene@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh772, Lloh773
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView laidOutOrientation]
"-[MWWindowView laidOutOrientation]":   ; @"\01-[MWWindowView laidOutOrientation]"
	.cfi_startproc
; %bb.0:
Lloh774:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._laidOutOrientation@PAGE
Lloh775:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._laidOutOrientation@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh774, Lloh775
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setLaidOutOrientation:]
"-[MWWindowView setLaidOutOrientation:]": ; @"\01-[MWWindowView setLaidOutOrientation:]"
	.cfi_startproc
; %bb.0:
Lloh776:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._laidOutOrientation@PAGE
Lloh777:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._laidOutOrientation@PAGEOFF]
	add	x8, x0, x8
	str	x2, [x8]
	ret
	.loh AdrpLdr	Lloh776, Lloh777
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView foregroundAssertion]
"-[MWWindowView foregroundAssertion]":  ; @"\01-[MWWindowView foregroundAssertion]"
	.cfi_startproc
; %bb.0:
Lloh778:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._foregroundAssertion@PAGE
Lloh779:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._foregroundAssertion@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh778, Lloh779
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setForegroundAssertion:]
"-[MWWindowView setForegroundAssertion:]": ; @"\01-[MWWindowView setForegroundAssertion:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh780:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._foregroundAssertion@PAGE
Lloh781:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._foregroundAssertion@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh780, Lloh781
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView processAssertion]
"-[MWWindowView processAssertion]":     ; @"\01-[MWWindowView processAssertion]"
	.cfi_startproc
; %bb.0:
Lloh782:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._processAssertion@PAGE
Lloh783:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._processAssertion@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh782, Lloh783
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView setProcessAssertion:]
"-[MWWindowView setProcessAssertion:]": ; @"\01-[MWWindowView setProcessAssertion:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh784:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._processAssertion@PAGE
Lloh785:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._processAssertion@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh784, Lloh785
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWWindowView .cxx_destruct]
"-[MWWindowView .cxx_destruct]":        ; @"\01-[MWWindowView .cxx_destruct]"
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
Lloh786:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._processAssertion@PAGE
Lloh787:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._processAssertion@PAGEOFF]
	add	x0, x0, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh788:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._foregroundAssertion@PAGE
Lloh789:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._foregroundAssertion@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh790:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._scene@PAGE
Lloh791:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._scene@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh792:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._sizeChanger@PAGE
Lloh793:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._sizeChanger@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh794:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._maxButton@PAGE
Lloh795:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._maxButton@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh796:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._minButton@PAGE
Lloh797:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._minButton@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh798:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._closeButton@PAGE
Lloh799:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._closeButton@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh800:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._titleBar@PAGE
Lloh801:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._titleBar@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh802:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._oldRequester@PAGE
Lloh803:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._oldRequester@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh804:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._titleLabel@PAGE
Lloh805:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._titleLabel@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh806:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._contentView@PAGE
Lloh807:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._contentView@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh808:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._bundleIdentifier@PAGE
Lloh809:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._bundleIdentifier@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh810:
	adrp	x8, _OBJC_IVAR_$_MWWindowView._mainView@PAGE
Lloh811:
	ldrsw	x8, [x8, _OBJC_IVAR_$_MWWindowView._mainView@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp176
	brk	#0xc471
Ltmp176:
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh810, Lloh811
	.loh AdrpLdr	Lloh808, Lloh809
	.loh AdrpLdr	Lloh806, Lloh807
	.loh AdrpLdr	Lloh804, Lloh805
	.loh AdrpLdr	Lloh802, Lloh803
	.loh AdrpLdr	Lloh800, Lloh801
	.loh AdrpLdr	Lloh798, Lloh799
	.loh AdrpLdr	Lloh796, Lloh797
	.loh AdrpLdr	Lloh794, Lloh795
	.loh AdrpLdr	Lloh792, Lloh793
	.loh AdrpLdr	Lloh790, Lloh791
	.loh AdrpLdr	Lloh788, Lloh789
	.loh AdrpLdr	Lloh786, Lloh787
	.cfi_endproc
                                        ; -- End function
	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_MWWindowView      ; @"OBJC_CLASS_$_MWWindowView"
	.p2align	3, 0x0
_OBJC_CLASS_$_MWWindowView:
	.quad	_OBJC_METACLASS_$_MWWindowView@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_MWWindowView@AUTH(da,25080,addr)

	.section	__DATA,__objc_superrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_SUP_REFS_$_"
l_OBJC_CLASSLIST_SUP_REFS_$_:
	.quad	_OBJC_CLASS_$_MWWindowView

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
	.quad	_OBJC_CLASS_$_MWThemeManager

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1:                ; @OBJC_METH_VAR_NAME_.1
	.asciz	"sharedInstance"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.2
_OBJC_SELECTOR_REFERENCES_.2:
	.quad	l_OBJC_METH_VAR_NAME_.1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.3:                ; @OBJC_METH_VAR_NAME_.3
	.asciz	"reload"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.4
_OBJC_SELECTOR_REFERENCES_.4:
	.quad	l_OBJC_METH_VAR_NAME_.3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.5:                ; @OBJC_METH_VAR_NAME_.5
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.6
_OBJC_SELECTOR_REFERENCES_.6:
	.quad	l_OBJC_METH_VAR_NAME_.5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.7:                ; @OBJC_METH_VAR_NAME_.7
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.8
_OBJC_SELECTOR_REFERENCES_.8:
	.quad	l_OBJC_METH_VAR_NAME_.7

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.9:                ; @OBJC_METH_VAR_NAME_.9
	.asciz	"layer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.10
_OBJC_SELECTOR_REFERENCES_.10:
	.quad	l_OBJC_METH_VAR_NAME_.9

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.11:               ; @OBJC_METH_VAR_NAME_.11
	.asciz	"setCornerRadius:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.12
_OBJC_SELECTOR_REFERENCES_.12:
	.quad	l_OBJC_METH_VAR_NAME_.11

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.13"
_OBJC_CLASSLIST_REFERENCES_$_.13:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.14:               ; @OBJC_METH_VAR_NAME_.14
	.asciz	"grayColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.15
_OBJC_SELECTOR_REFERENCES_.15:
	.quad	l_OBJC_METH_VAR_NAME_.14

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.16:               ; @OBJC_METH_VAR_NAME_.16
	.asciz	"CGColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.17
_OBJC_SELECTOR_REFERENCES_.17:
	.quad	l_OBJC_METH_VAR_NAME_.16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.18:               ; @OBJC_METH_VAR_NAME_.18
	.asciz	"setBorderColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.19
_OBJC_SELECTOR_REFERENCES_.19:
	.quad	l_OBJC_METH_VAR_NAME_.18

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.20:               ; @OBJC_METH_VAR_NAME_.20
	.asciz	"setClipsToBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.21
_OBJC_SELECTOR_REFERENCES_.21:
	.quad	l_OBJC_METH_VAR_NAME_.20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.22:               ; @OBJC_METH_VAR_NAME_.22
	.asciz	"setIsAspectLock:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.23
_OBJC_SELECTOR_REFERENCES_.23:
	.quad	l_OBJC_METH_VAR_NAME_.22

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.24:               ; @OBJC_METH_VAR_NAME_.24
	.asciz	"setIsOpen:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.25
_OBJC_SELECTOR_REFERENCES_.25:
	.quad	l_OBJC_METH_VAR_NAME_.24

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.26"
_OBJC_CLASSLIST_REFERENCES_$_.26:
	.quad	_OBJC_CLASS_$_UIView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.27:               ; @OBJC_METH_VAR_NAME_.27
	.asciz	"titleBarHeight"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.28
_OBJC_SELECTOR_REFERENCES_.28:
	.quad	l_OBJC_METH_VAR_NAME_.27

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.29:               ; @OBJC_METH_VAR_NAME_.29
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.30
_OBJC_SELECTOR_REFERENCES_.30:
	.quad	l_OBJC_METH_VAR_NAME_.29

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.31:               ; @OBJC_METH_VAR_NAME_.31
	.asciz	"titleBarColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.32
_OBJC_SELECTOR_REFERENCES_.32:
	.quad	l_OBJC_METH_VAR_NAME_.31

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.33:               ; @OBJC_METH_VAR_NAME_.33
	.asciz	"setAutoresizingMask:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.34
_OBJC_SELECTOR_REFERENCES_.34:
	.quad	l_OBJC_METH_VAR_NAME_.33

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.35:               ; @OBJC_METH_VAR_NAME_.35
	.asciz	"setTitleBar:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.36
_OBJC_SELECTOR_REFERENCES_.36:
	.quad	l_OBJC_METH_VAR_NAME_.35

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.37:               ; @OBJC_METH_VAR_NAME_.37
	.asciz	"darkGrayColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.38
_OBJC_SELECTOR_REFERENCES_.38:
	.quad	l_OBJC_METH_VAR_NAME_.37

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.39:               ; @OBJC_METH_VAR_NAME_.39
	.asciz	"setTranslatesAutoresizingMaskIntoConstraints:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.40
_OBJC_SELECTOR_REFERENCES_.40:
	.quad	l_OBJC_METH_VAR_NAME_.39

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.41:               ; @OBJC_METH_VAR_NAME_.41
	.asciz	"setMainView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.42
_OBJC_SELECTOR_REFERENCES_.42:
	.quad	l_OBJC_METH_VAR_NAME_.41

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.43"
_OBJC_CLASSLIST_REFERENCES_$_.43:
	.quad	_OBJC_CLASS_$_UILabel

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.44:               ; @OBJC_METH_VAR_NAME_.44
	.asciz	"titleLabelFrame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.45
_OBJC_SELECTOR_REFERENCES_.45:
	.quad	l_OBJC_METH_VAR_NAME_.44

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.46:               ; @OBJC_METH_VAR_NAME_.46
	.asciz	"titleLabelColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.47
_OBJC_SELECTOR_REFERENCES_.47:
	.quad	l_OBJC_METH_VAR_NAME_.46

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.48:               ; @OBJC_METH_VAR_NAME_.48
	.asciz	"setTextColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.49
_OBJC_SELECTOR_REFERENCES_.49:
	.quad	l_OBJC_METH_VAR_NAME_.48

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.50"
_OBJC_CLASSLIST_REFERENCES_$_.50:
	.quad	_OBJC_CLASS_$_UIFont

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.51:               ; @OBJC_METH_VAR_NAME_.51
	.asciz	"titleLabelFontSize"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.52
_OBJC_SELECTOR_REFERENCES_.52:
	.quad	l_OBJC_METH_VAR_NAME_.51

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.53:               ; @OBJC_METH_VAR_NAME_.53
	.asciz	"systemFontOfSize:weight:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.54
_OBJC_SELECTOR_REFERENCES_.54:
	.quad	l_OBJC_METH_VAR_NAME_.53

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.55:               ; @OBJC_METH_VAR_NAME_.55
	.asciz	"setFont:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.56
_OBJC_SELECTOR_REFERENCES_.56:
	.quad	l_OBJC_METH_VAR_NAME_.55

	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.space	1

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	0                               ; 0x0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.57:               ; @OBJC_METH_VAR_NAME_.57
	.asciz	"setText:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.58
_OBJC_SELECTOR_REFERENCES_.58:
	.quad	l_OBJC_METH_VAR_NAME_.57

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.59:               ; @OBJC_METH_VAR_NAME_.59
	.asciz	"setTitleLabel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.60
_OBJC_SELECTOR_REFERENCES_.60:
	.quad	l_OBJC_METH_VAR_NAME_.59

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.61"
_OBJC_CLASSLIST_REFERENCES_$_.61:
	.quad	_OBJC_CLASS_$_UIButton

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.62:               ; @OBJC_METH_VAR_NAME_.62
	.asciz	"closeButtonFrame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.63
_OBJC_SELECTOR_REFERENCES_.63:
	.quad	l_OBJC_METH_VAR_NAME_.62

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.64:               ; @OBJC_METH_VAR_NAME_.64
	.asciz	"closeButtonColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.65
_OBJC_SELECTOR_REFERENCES_.65:
	.quad	l_OBJC_METH_VAR_NAME_.64

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.66:               ; @OBJC_METH_VAR_NAME_.66
	.asciz	"closeButtonCornerRadius"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.67
_OBJC_SELECTOR_REFERENCES_.67:
	.quad	l_OBJC_METH_VAR_NAME_.66

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.68:               ; @OBJC_METH_VAR_NAME_.68
	.asciz	"closeButtonAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.69
_OBJC_SELECTOR_REFERENCES_.69:
	.quad	l_OBJC_METH_VAR_NAME_.68

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.70:               ; @OBJC_METH_VAR_NAME_.70
	.asciz	"closeButtonAction:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.71
_OBJC_SELECTOR_REFERENCES_.71:
	.quad	l_OBJC_METH_VAR_NAME_.70

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.72:               ; @OBJC_METH_VAR_NAME_.72
	.asciz	"addTarget:action:forControlEvents:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.73
_OBJC_SELECTOR_REFERENCES_.73:
	.quad	l_OBJC_METH_VAR_NAME_.72

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.74:               ; @OBJC_METH_VAR_NAME_.74
	.asciz	"setCloseButton:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.75
_OBJC_SELECTOR_REFERENCES_.75:
	.quad	l_OBJC_METH_VAR_NAME_.74

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.76:               ; @OBJC_METH_VAR_NAME_.76
	.asciz	"minButtonFrame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.77
_OBJC_SELECTOR_REFERENCES_.77:
	.quad	l_OBJC_METH_VAR_NAME_.76

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.78:               ; @OBJC_METH_VAR_NAME_.78
	.asciz	"minButtonColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.79
_OBJC_SELECTOR_REFERENCES_.79:
	.quad	l_OBJC_METH_VAR_NAME_.78

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.80:               ; @OBJC_METH_VAR_NAME_.80
	.asciz	"minButtonCornerRadius"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.81
_OBJC_SELECTOR_REFERENCES_.81:
	.quad	l_OBJC_METH_VAR_NAME_.80

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.82:               ; @OBJC_METH_VAR_NAME_.82
	.asciz	"minButtonAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.83
_OBJC_SELECTOR_REFERENCES_.83:
	.quad	l_OBJC_METH_VAR_NAME_.82

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.84:               ; @OBJC_METH_VAR_NAME_.84
	.asciz	"minButtonAction:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.85
_OBJC_SELECTOR_REFERENCES_.85:
	.quad	l_OBJC_METH_VAR_NAME_.84

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.86:               ; @OBJC_METH_VAR_NAME_.86
	.asciz	"setMinButton:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.87
_OBJC_SELECTOR_REFERENCES_.87:
	.quad	l_OBJC_METH_VAR_NAME_.86

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.88:               ; @OBJC_METH_VAR_NAME_.88
	.asciz	"maxButtonFrame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.89
_OBJC_SELECTOR_REFERENCES_.89:
	.quad	l_OBJC_METH_VAR_NAME_.88

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.90:               ; @OBJC_METH_VAR_NAME_.90
	.asciz	"maxButtonColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.91
_OBJC_SELECTOR_REFERENCES_.91:
	.quad	l_OBJC_METH_VAR_NAME_.90

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.92:               ; @OBJC_METH_VAR_NAME_.92
	.asciz	"maxButtonCornerRadius"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.93
_OBJC_SELECTOR_REFERENCES_.93:
	.quad	l_OBJC_METH_VAR_NAME_.92

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.94:               ; @OBJC_METH_VAR_NAME_.94
	.asciz	"maxButtonAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.95
_OBJC_SELECTOR_REFERENCES_.95:
	.quad	l_OBJC_METH_VAR_NAME_.94

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.96:               ; @OBJC_METH_VAR_NAME_.96
	.asciz	"maxButtonAction:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.97
_OBJC_SELECTOR_REFERENCES_.97:
	.quad	l_OBJC_METH_VAR_NAME_.96

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.98:               ; @OBJC_METH_VAR_NAME_.98
	.asciz	"setMaxButton:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.99
_OBJC_SELECTOR_REFERENCES_.99:
	.quad	l_OBJC_METH_VAR_NAME_.98

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.100:              ; @OBJC_METH_VAR_NAME_.100
	.asciz	"stretchButtonFrame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.101
_OBJC_SELECTOR_REFERENCES_.101:
	.quad	l_OBJC_METH_VAR_NAME_.100

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.102:              ; @OBJC_METH_VAR_NAME_.102
	.asciz	"stretchButtonColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.103
_OBJC_SELECTOR_REFERENCES_.103:
	.quad	l_OBJC_METH_VAR_NAME_.102

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.104:              ; @OBJC_METH_VAR_NAME_.104
	.asciz	"stretchButtonCornerRadius"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.105
_OBJC_SELECTOR_REFERENCES_.105:
	.quad	l_OBJC_METH_VAR_NAME_.104

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.106:              ; @OBJC_METH_VAR_NAME_.106
	.asciz	"setBorderWidth:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.107
_OBJC_SELECTOR_REFERENCES_.107:
	.quad	l_OBJC_METH_VAR_NAME_.106

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.108:              ; @OBJC_METH_VAR_NAME_.108
	.asciz	"stretchButtonAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.109
_OBJC_SELECTOR_REFERENCES_.109:
	.quad	l_OBJC_METH_VAR_NAME_.108

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.110:              ; @OBJC_METH_VAR_NAME_.110
	.asciz	"setSizeChanger:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.111
_OBJC_SELECTOR_REFERENCES_.111:
	.quad	l_OBJC_METH_VAR_NAME_.110

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.112"
_OBJC_CLASSLIST_REFERENCES_$_.112:
	.quad	_OBJC_CLASS_$_UIPanGestureRecognizer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.113:              ; @OBJC_METH_VAR_NAME_.113
	.asciz	"titleBarPanAction:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.114
_OBJC_SELECTOR_REFERENCES_.114:
	.quad	l_OBJC_METH_VAR_NAME_.113

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.115:              ; @OBJC_METH_VAR_NAME_.115
	.asciz	"initWithTarget:action:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.116
_OBJC_SELECTOR_REFERENCES_.116:
	.quad	l_OBJC_METH_VAR_NAME_.115

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.117:              ; @OBJC_METH_VAR_NAME_.117
	.asciz	"addGestureRecognizer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.118
_OBJC_SELECTOR_REFERENCES_.118:
	.quad	l_OBJC_METH_VAR_NAME_.117

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.119"
_OBJC_CLASSLIST_REFERENCES_$_.119:
	.quad	_OBJC_CLASS_$_UITapGestureRecognizer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.120:              ; @OBJC_METH_VAR_NAME_.120
	.asciz	"titleBarTapAction:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.121
_OBJC_SELECTOR_REFERENCES_.121:
	.quad	l_OBJC_METH_VAR_NAME_.120

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.122:              ; @OBJC_METH_VAR_NAME_.122
	.asciz	"sizeChangePan:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.123
_OBJC_SELECTOR_REFERENCES_.123:
	.quad	l_OBJC_METH_VAR_NAME_.122

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.124:              ; @OBJC_METH_VAR_NAME_.124
	.asciz	"sizeChangeDoubleTap:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.125
_OBJC_SELECTOR_REFERENCES_.125:
	.quad	l_OBJC_METH_VAR_NAME_.124

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.126:              ; @OBJC_METH_VAR_NAME_.126
	.asciz	"setNumberOfTapsRequired:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.127
_OBJC_SELECTOR_REFERENCES_.127:
	.quad	l_OBJC_METH_VAR_NAME_.126

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.128"
_OBJC_CLASSLIST_REFERENCES_$_.128:
	.quad	_OBJC_CLASS_$_UILongPressGestureRecognizer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.129:              ; @OBJC_METH_VAR_NAME_.129
	.asciz	"sizeChangeLongPressAction:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.130
_OBJC_SELECTOR_REFERENCES_.130:
	.quad	l_OBJC_METH_VAR_NAME_.129

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.131:              ; @OBJC_METH_VAR_NAME_.131
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.132
_OBJC_SELECTOR_REFERENCES_.132:
	.quad	l_OBJC_METH_VAR_NAME_.131

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.133"
_OBJC_CLASSLIST_REFERENCES_$_.133:
	.quad	_OBJC_CLASS_$_NSLayoutConstraint

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.134:              ; @OBJC_METH_VAR_NAME_.134
	.asciz	"constraintWithItem:attribute:relatedBy:toItem:attribute:multiplier:constant:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.135
_OBJC_SELECTOR_REFERENCES_.135:
	.quad	l_OBJC_METH_VAR_NAME_.134

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.136:              ; @OBJC_METH_VAR_NAME_.136
	.asciz	"addConstraint:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.137
_OBJC_SELECTOR_REFERENCES_.137:
	.quad	l_OBJC_METH_VAR_NAME_.136

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.138:              ; @OBJC_METH_VAR_NAME_.138
	.asciz	"setBundleIdentifier:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.139
_OBJC_SELECTOR_REFERENCES_.139:
	.quad	l_OBJC_METH_VAR_NAME_.138

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.140:              ; @OBJC_METH_VAR_NAME_.140
	.asciz	"setContentView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.141
_OBJC_SELECTOR_REFERENCES_.141:
	.quad	l_OBJC_METH_VAR_NAME_.140

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.142:              ; @OBJC_METH_VAR_NAME_.142
	.asciz	"setScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.143
_OBJC_SELECTOR_REFERENCES_.143:
	.quad	l_OBJC_METH_VAR_NAME_.142

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.144:              ; @OBJC_METH_VAR_NAME_.144
	.asciz	"applyHostOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.145
_OBJC_SELECTOR_REFERENCES_.145:
	.quad	l_OBJC_METH_VAR_NAME_.144

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.146:              ; @OBJC_METH_VAR_NAME_.146
	.asciz	"mainView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.147
_OBJC_SELECTOR_REFERENCES_.147:
	.quad	l_OBJC_METH_VAR_NAME_.146

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.148:              ; @OBJC_METH_VAR_NAME_.148
	.asciz	"contentViewFrame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.149
_OBJC_SELECTOR_REFERENCES_.149:
	.quad	l_OBJC_METH_VAR_NAME_.148

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.150:              ; @OBJC_METH_VAR_NAME_.150
	.asciz	"contentViewOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.151
_OBJC_SELECTOR_REFERENCES_.151:
	.quad	l_OBJC_METH_VAR_NAME_.150

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.152:              ; @OBJC_METH_VAR_NAME_.152
	.asciz	"scene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.153
_OBJC_SELECTOR_REFERENCES_.153:
	.quad	l_OBJC_METH_VAR_NAME_.152

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.154"
_OBJC_CLASSLIST_REFERENCES_$_.154:
	.quad	_OBJC_CLASS_$_MWPassthroughWindow

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.155:              ; @OBJC_METH_VAR_NAME_.155
	.asciz	"followsSceneRotation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.156
_OBJC_SELECTOR_REFERENCES_.156:
	.quad	l_OBJC_METH_VAR_NAME_.155

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.157:              ; @OBJC_METH_VAR_NAME_.157
	.asciz	"systemInterfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.158
_OBJC_SELECTOR_REFERENCES_.158:
	.quad	l_OBJC_METH_VAR_NAME_.157

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.159:              ; @OBJC_METH_VAR_NAME_.159
	.asciz	"settings"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.160
_OBJC_SELECTOR_REFERENCES_.160:
	.quad	l_OBJC_METH_VAR_NAME_.159

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.161:              ; @OBJC_METH_VAR_NAME_.161
	.asciz	"interfaceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.162
_OBJC_SELECTOR_REFERENCES_.162:
	.quad	l_OBJC_METH_VAR_NAME_.161

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.163:              ; @OBJC_METH_VAR_NAME_.163
	.asciz	"clientSettings"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.164
_OBJC_SELECTOR_REFERENCES_.164:
	.quad	l_OBJC_METH_VAR_NAME_.163

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.165:              ; @OBJC_METH_VAR_NAME_.165
	.asciz	"supportedInterfaceOrientations"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.166
_OBJC_SELECTOR_REFERENCES_.166:
	.quad	l_OBJC_METH_VAR_NAME_.165

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.167:              ; @OBJC_METH_VAR_NAME_.167
	.asciz	"mutableCopy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.168
_OBJC_SELECTOR_REFERENCES_.168:
	.quad	l_OBJC_METH_VAR_NAME_.167

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.169:              ; @OBJC_METH_VAR_NAME_.169
	.asciz	"setInterfaceOrientation:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.170
_OBJC_SELECTOR_REFERENCES_.170:
	.quad	l_OBJC_METH_VAR_NAME_.169

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.171:              ; @OBJC_METH_VAR_NAME_.171
	.asciz	"updateSettings:withTransitionContext:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.172
_OBJC_SELECTOR_REFERENCES_.172:
	.quad	l_OBJC_METH_VAR_NAME_.171

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.173:              ; @OBJC_METH_VAR_NAME_.173
	.asciz	"updateSettings:withTransitionContext:completion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.174
_OBJC_SELECTOR_REFERENCES_.174:
	.quad	l_OBJC_METH_VAR_NAME_.173

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.175:              ; @OBJC_METH_VAR_NAME_.175
	.asciz	"interfaceOrientationMode"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.176
_OBJC_SELECTOR_REFERENCES_.176:
	.quad	l_OBJC_METH_VAR_NAME_.175

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.177:              ; @OBJC_METH_VAR_NAME_.177
	.asciz	"contentIsCounterRotated"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.178
_OBJC_SELECTOR_REFERENCES_.178:
	.quad	l_OBJC_METH_VAR_NAME_.177

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.179"
_OBJC_CLASSLIST_REFERENCES_$_.179:
	.quad	_OBJC_CLASS_$_NSInvocation

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.180:              ; @OBJC_METH_VAR_NAME_.180
	.asciz	"methodSignatureForSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.181
_OBJC_SELECTOR_REFERENCES_.181:
	.quad	l_OBJC_METH_VAR_NAME_.180

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.182:              ; @OBJC_METH_VAR_NAME_.182
	.asciz	"invocationWithMethodSignature:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.183
_OBJC_SELECTOR_REFERENCES_.183:
	.quad	l_OBJC_METH_VAR_NAME_.182

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.184:              ; @OBJC_METH_VAR_NAME_.184
	.asciz	"setSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.185
_OBJC_SELECTOR_REFERENCES_.185:
	.quad	l_OBJC_METH_VAR_NAME_.184

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.186:              ; @OBJC_METH_VAR_NAME_.186
	.asciz	"setTarget:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.187
_OBJC_SELECTOR_REFERENCES_.187:
	.quad	l_OBJC_METH_VAR_NAME_.186

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.188:              ; @OBJC_METH_VAR_NAME_.188
	.asciz	"invoke"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.189
_OBJC_SELECTOR_REFERENCES_.189:
	.quad	l_OBJC_METH_VAR_NAME_.188

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.190:              ; @OBJC_METH_VAR_NAME_.190
	.asciz	"getReturnValue:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.191
_OBJC_SELECTOR_REFERENCES_.191:
	.quad	l_OBJC_METH_VAR_NAME_.190

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.192:              ; @OBJC_METH_VAR_NAME_.192
	.asciz	"screenBoundsForView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.193
_OBJC_SELECTOR_REFERENCES_.193:
	.quad	l_OBJC_METH_VAR_NAME_.192

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.194:              ; @OBJC_METH_VAR_NAME_.194
	.asciz	"frame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.195
_OBJC_SELECTOR_REFERENCES_.195:
	.quad	l_OBJC_METH_VAR_NAME_.194

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.196:              ; @OBJC_METH_VAR_NAME_.196
	.asciz	"mutableSettings"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.197
_OBJC_SELECTOR_REFERENCES_.197:
	.quad	l_OBJC_METH_VAR_NAME_.196

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.198:              ; @OBJC_METH_VAR_NAME_.198
	.asciz	"setArgument:atIndex:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.199
_OBJC_SELECTOR_REFERENCES_.199:
	.quad	l_OBJC_METH_VAR_NAME_.198

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.200:              ; @OBJC_METH_VAR_NAME_.200
	.asciz	"layoutSubviews"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.201
_OBJC_SELECTOR_REFERENCES_.201:
	.quad	l_OBJC_METH_VAR_NAME_.200

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.202"
_OBJC_CLASSLIST_REFERENCES_$_.202:
	.quad	_OBJC_CLASS_$_NSDictionary

	.section	__TEXT,__cstring,cstring_literals
l_.str.204:                             ; @.str.204
	.asciz	"/var/mobile/Library/Preferences/com.milkyway.reborn.scalemode.plist"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.205
l__unnamed_cfstring_.205:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.204
	.quad	67                              ; 0x43

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.206:              ; @OBJC_METH_VAR_NAME_.206
	.asciz	"dictionaryWithContentsOfFile:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.207
_OBJC_SELECTOR_REFERENCES_.207:
	.quad	l_OBJC_METH_VAR_NAME_.206

	.section	__TEXT,__cstring,cstring_literals
l_.str.209:                             ; @.str.209
	.asciz	"SBApplicationController"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.210
l__unnamed_cfstring_.210:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.209
	.quad	23                              ; 0x17

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.211:              ; @OBJC_METH_VAR_NAME_.211
	.asciz	"bundleIdentifier"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.212
_OBJC_SELECTOR_REFERENCES_.212:
	.quad	l_OBJC_METH_VAR_NAME_.211

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.213:              ; @OBJC_METH_VAR_NAME_.213
	.asciz	"applicationWithBundleIdentifier:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.214
_OBJC_SELECTOR_REFERENCES_.214:
	.quad	l_OBJC_METH_VAR_NAME_.213

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.215:              ; @OBJC_METH_VAR_NAME_.215
	.asciz	"isMedusaCapable"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.216
_OBJC_SELECTOR_REFERENCES_.216:
	.quad	l_OBJC_METH_VAR_NAME_.215

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.217:              ; @OBJC_METH_VAR_NAME_.217
	.asciz	"objectForKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.218
_OBJC_SELECTOR_REFERENCES_.218:
	.quad	l_OBJC_METH_VAR_NAME_.217

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.219:              ; @OBJC_METH_VAR_NAME_.219
	.asciz	"boolValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.220
_OBJC_SELECTOR_REFERENCES_.220:
	.quad	l_OBJC_METH_VAR_NAME_.219

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.221:              ; @OBJC_METH_VAR_NAME_.221
	.asciz	"setLaidOutOrientation:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.222
_OBJC_SELECTOR_REFERENCES_.222:
	.quad	l_OBJC_METH_VAR_NAME_.221

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.223:              ; @OBJC_METH_VAR_NAME_.223
	.asciz	"updateContentViewFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.224
_OBJC_SELECTOR_REFERENCES_.224:
	.quad	l_OBJC_METH_VAR_NAME_.223

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.225:              ; @OBJC_METH_VAR_NAME_.225
	.asciz	"contentView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.226
_OBJC_SELECTOR_REFERENCES_.226:
	.quad	l_OBJC_METH_VAR_NAME_.225

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.227:              ; @OBJC_METH_VAR_NAME_.227
	.asciz	"setTransform:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.228
_OBJC_SELECTOR_REFERENCES_.228:
	.quad	l_OBJC_METH_VAR_NAME_.227

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.229:              ; @OBJC_METH_VAR_NAME_.229
	.asciz	"setBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.230
_OBJC_SELECTOR_REFERENCES_.230:
	.quad	l_OBJC_METH_VAR_NAME_.229

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.231:              ; @OBJC_METH_VAR_NAME_.231
	.asciz	"setCenter:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.232
_OBJC_SELECTOR_REFERENCES_.232:
	.quad	l_OBJC_METH_VAR_NAME_.231

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.233:              ; @OBJC_METH_VAR_NAME_.233
	.asciz	"subviews"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.234
_OBJC_SELECTOR_REFERENCES_.234:
	.quad	l_OBJC_METH_VAR_NAME_.233

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.235:              ; @OBJC_METH_VAR_NAME_.235
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.236
_OBJC_SELECTOR_REFERENCES_.236:
	.quad	l_OBJC_METH_VAR_NAME_.235

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.237:              ; @OBJC_METH_VAR_NAME_.237
	.asciz	"laidOutOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.238
_OBJC_SELECTOR_REFERENCES_.238:
	.quad	l_OBJC_METH_VAR_NAME_.237

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.239:              ; @OBJC_METH_VAR_NAME_.239
	.asciz	"transform"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.240
_OBJC_SELECTOR_REFERENCES_.240:
	.quad	l_OBJC_METH_VAR_NAME_.239

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.241:              ; @OBJC_METH_VAR_NAME_.241
	.asciz	"setNeedsLayout"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.242
_OBJC_SELECTOR_REFERENCES_.242:
	.quad	l_OBJC_METH_VAR_NAME_.241

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.243:              ; @OBJC_METH_VAR_NAME_.243
	.asciz	"layoutIfNeeded"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.244
_OBJC_SELECTOR_REFERENCES_.244:
	.quad	l_OBJC_METH_VAR_NAME_.243

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.245:              ; @OBJC_METH_VAR_NAME_.245
	.asciz	"isOpen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.246
_OBJC_SELECTOR_REFERENCES_.246:
	.quad	l_OBJC_METH_VAR_NAME_.245

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.247:              ; @OBJC_METH_VAR_NAME_.247
	.asciz	"removeFromSuperview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.248
_OBJC_SELECTOR_REFERENCES_.248:
	.quad	l_OBJC_METH_VAR_NAME_.247

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.249:              ; @OBJC_METH_VAR_NAME_.249
	.asciz	"layerManager"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.250
_OBJC_SELECTOR_REFERENCES_.250:
	.quad	l_OBJC_METH_VAR_NAME_.249

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.251:              ; @OBJC_METH_VAR_NAME_.251
	.asciz	"layers"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.252
_OBJC_SELECTOR_REFERENCES_.252:
	.quad	l_OBJC_METH_VAR_NAME_.251

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.253:              ; @OBJC_METH_VAR_NAME_.253
	.asciz	"_createHostViewForLayer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.254
_OBJC_SELECTOR_REFERENCES_.254:
	.quad	l_OBJC_METH_VAR_NAME_.253

	.section	__TEXT,__cstring,cstring_literals
l_.str.256:                             ; @.str.256
	.asciz	"_UIExternalSceneLayerHostView"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.257
l__unnamed_cfstring_.257:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.256
	.quad	29                              ; 0x1d

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.258:              ; @OBJC_METH_VAR_NAME_.258
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.259
_OBJC_SELECTOR_REFERENCES_.259:
	.quad	l_OBJC_METH_VAR_NAME_.258

.zerofill __DATA,__bss,_updateLayers.kbWindow,8,3 ; @updateLayers.kbWindow
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.260:              ; @OBJC_METH_VAR_NAME_.260
	.asciz	"initWithNoRotation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.261
_OBJC_SELECTOR_REFERENCES_.261:
	.quad	l_OBJC_METH_VAR_NAME_.260

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.262:              ; @OBJC_METH_VAR_NAME_.262
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.263
_OBJC_SELECTOR_REFERENCES_.263:
	.quad	l_OBJC_METH_VAR_NAME_.262

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.264:              ; @OBJC_METH_VAR_NAME_.264
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.265
_OBJC_SELECTOR_REFERENCES_.265:
	.quad	l_OBJC_METH_VAR_NAME_.264

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.266:              ; @OBJC_METH_VAR_NAME_.266
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.267
_OBJC_SELECTOR_REFERENCES_.267:
	.quad	l_OBJC_METH_VAR_NAME_.266

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.268:              ; @OBJC_METH_VAR_NAME_.268
	.asciz	"state"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.269
_OBJC_SELECTOR_REFERENCES_.269:
	.quad	l_OBJC_METH_VAR_NAME_.268

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.270:              ; @OBJC_METH_VAR_NAME_.270
	.asciz	"superview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.271
_OBJC_SELECTOR_REFERENCES_.271:
	.quad	l_OBJC_METH_VAR_NAME_.270

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.272:              ; @OBJC_METH_VAR_NAME_.272
	.asciz	"locationInView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.273
_OBJC_SELECTOR_REFERENCES_.273:
	.quad	l_OBJC_METH_VAR_NAME_.272

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.274:              ; @OBJC_METH_VAR_NAME_.274
	.asciz	"center"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.275
_OBJC_SELECTOR_REFERENCES_.275:
	.quad	l_OBJC_METH_VAR_NAME_.274

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.276:              ; @OBJC_METH_VAR_NAME_.276
	.asciz	"setOffset:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.277
_OBJC_SELECTOR_REFERENCES_.277:
	.quad	l_OBJC_METH_VAR_NAME_.276

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.278:              ; @OBJC_METH_VAR_NAME_.278
	.asciz	"bringSubviewToFront:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.279
_OBJC_SELECTOR_REFERENCES_.279:
	.quad	l_OBJC_METH_VAR_NAME_.278

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.280:              ; @OBJC_METH_VAR_NAME_.280
	.asciz	"offset"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.281
_OBJC_SELECTOR_REFERENCES_.281:
	.quad	l_OBJC_METH_VAR_NAME_.280

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.282:              ; @OBJC_METH_VAR_NAME_.282
	.asciz	"setPrevPos:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.283
_OBJC_SELECTOR_REFERENCES_.283:
	.quad	l_OBJC_METH_VAR_NAME_.282

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.284:              ; @OBJC_METH_VAR_NAME_.284
	.asciz	"setOldFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.285
_OBJC_SELECTOR_REFERENCES_.285:
	.quad	l_OBJC_METH_VAR_NAME_.284

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.286:              ; @OBJC_METH_VAR_NAME_.286
	.asciz	"prevPos"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.287
_OBJC_SELECTOR_REFERENCES_.287:
	.quad	l_OBJC_METH_VAR_NAME_.286

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.288:              ; @OBJC_METH_VAR_NAME_.288
	.asciz	"isAspectLock"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.289
_OBJC_SELECTOR_REFERENCES_.289:
	.quad	l_OBJC_METH_VAR_NAME_.288

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.290:              ; @OBJC_METH_VAR_NAME_.290
	.asciz	"oldFrame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.291
_OBJC_SELECTOR_REFERENCES_.291:
	.quad	l_OBJC_METH_VAR_NAME_.290

	.section	__TEXT,__cstring,cstring_literals
l_.str.292:                             ; @.str.292
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_64_e8_32s_e5_v8?0l" ; @"__block_descriptor_64_e8_32s_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_64_e8_32s_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_64_e8_32s_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_64_e8_32s_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	64                              ; 0x40
	.quad	___copy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	l_.str.292
	.quad	256                             ; 0x100

	.section	__TEXT,__cstring,cstring_literals
l_.str.294:                             ; @.str.294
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
	.quad	l_.str.294
	.quad	256                             ; 0x100

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.297:              ; @OBJC_METH_VAR_NAME_.297
	.asciz	"animateWithDuration:delay:options:animations:completion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.298
_OBJC_SELECTOR_REFERENCES_.298:
	.quad	l_OBJC_METH_VAR_NAME_.297

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.299:              ; @OBJC_METH_VAR_NAME_.299
	.asciz	"sizeChanger"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.300
_OBJC_SELECTOR_REFERENCES_.300:
	.quad	l_OBJC_METH_VAR_NAME_.299

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.301"
_OBJC_CLASSLIST_REFERENCES_$_.301:
	.quad	_OBJC_CLASS_$_UIDevice

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.302:              ; @OBJC_METH_VAR_NAME_.302
	.asciz	"currentDevice"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.303
_OBJC_SELECTOR_REFERENCES_.303:
	.quad	l_OBJC_METH_VAR_NAME_.302

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.304:              ; @OBJC_METH_VAR_NAME_.304
	.asciz	"orientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.305
_OBJC_SELECTOR_REFERENCES_.305:
	.quad	l_OBJC_METH_VAR_NAME_.304

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.306:              ; @OBJC_METH_VAR_NAME_.306
	.asciz	"foregroundAssertion"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.307
_OBJC_SELECTOR_REFERENCES_.307:
	.quad	l_OBJC_METH_VAR_NAME_.306

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.308:              ; @OBJC_METH_VAR_NAME_.308
	.asciz	"invalidate"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.309
_OBJC_SELECTOR_REFERENCES_.309:
	.quad	l_OBJC_METH_VAR_NAME_.308

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.310:              ; @OBJC_METH_VAR_NAME_.310
	.asciz	"setForegroundAssertion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.311
_OBJC_SELECTOR_REFERENCES_.311:
	.quad	l_OBJC_METH_VAR_NAME_.310

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.312:              ; @OBJC_METH_VAR_NAME_.312
	.asciz	"processAssertion"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.313
_OBJC_SELECTOR_REFERENCES_.313:
	.quad	l_OBJC_METH_VAR_NAME_.312

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.314:              ; @OBJC_METH_VAR_NAME_.314
	.asciz	"setProcessAssertion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.315
_OBJC_SELECTOR_REFERENCES_.315:
	.quad	l_OBJC_METH_VAR_NAME_.314

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.316"
_OBJC_CLASSLIST_REFERENCES_$_.316:
	.quad	_OBJC_CLASS_$_MWSceneHelper

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.317:              ; @OBJC_METH_VAR_NAME_.317
	.asciz	"stopKeepAliveForBundleID:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.318
_OBJC_SELECTOR_REFERENCES_.318:
	.quad	l_OBJC_METH_VAR_NAME_.317

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.319:              ; @OBJC_METH_VAR_NAME_.319
	.asciz	"identifier"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.320
_OBJC_SELECTOR_REFERENCES_.320:
	.quad	l_OBJC_METH_VAR_NAME_.319

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.321"
_OBJC_CLASSLIST_REFERENCES_$_.321:
	.quad	_OBJC_CLASS_$_MWBackgrounderManager

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.322:              ; @OBJC_METH_VAR_NAME_.322
	.asciz	"setForegroundSceneID:enabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.323
_OBJC_SELECTOR_REFERENCES_.323:
	.quad	l_OBJC_METH_VAR_NAME_.322

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.324:              ; @OBJC_METH_VAR_NAME_.324
	.asciz	"sleepScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.325
_OBJC_SELECTOR_REFERENCES_.325:
	.quad	l_OBJC_METH_VAR_NAME_.324

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.326:              ; @OBJC_METH_VAR_NAME_.326
	.asciz	"removeWindowedId:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.327
_OBJC_SELECTOR_REFERENCES_.327:
	.quad	l_OBJC_METH_VAR_NAME_.326

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.328:              ; @OBJC_METH_VAR_NAME_.328
	.asciz	"setPrevFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.329
_OBJC_SELECTOR_REFERENCES_.329:
	.quad	l_OBJC_METH_VAR_NAME_.328

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.330:              ; @OBJC_METH_VAR_NAME_.330
	.asciz	"titleLabel"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.331
_OBJC_SELECTOR_REFERENCES_.331:
	.quad	l_OBJC_METH_VAR_NAME_.330

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.332:              ; @OBJC_METH_VAR_NAME_.332
	.asciz	"setSaveTitleLabelFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.333
_OBJC_SELECTOR_REFERENCES_.333:
	.quad	l_OBJC_METH_VAR_NAME_.332

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.334:              ; @OBJC_METH_VAR_NAME_.334
	.asciz	"minButton"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.335
_OBJC_SELECTOR_REFERENCES_.335:
	.quad	l_OBJC_METH_VAR_NAME_.334

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.336:              ; @OBJC_METH_VAR_NAME_.336
	.asciz	"setSaveMinButtonFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.337
_OBJC_SELECTOR_REFERENCES_.337:
	.quad	l_OBJC_METH_VAR_NAME_.336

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
	.quad	l_.str.292
	.quad	512                             ; 0x200

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.339:              ; @OBJC_METH_VAR_NAME_.339
	.asciz	"prevFrame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.340
_OBJC_SELECTOR_REFERENCES_.340:
	.quad	l_OBJC_METH_VAR_NAME_.339

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.341:              ; @OBJC_METH_VAR_NAME_.341
	.asciz	"saveMinButtonFrame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.342
_OBJC_SELECTOR_REFERENCES_.342:
	.quad	l_OBJC_METH_VAR_NAME_.341

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.343:              ; @OBJC_METH_VAR_NAME_.343
	.asciz	"saveTitleLabelFrame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.344
_OBJC_SELECTOR_REFERENCES_.344:
	.quad	l_OBJC_METH_VAR_NAME_.343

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
	.quad	l_.str.292
	.quad	256                             ; 0x100

	.private_extern	_OBJC_IVAR_$_MWWindowView._mainView ; @"OBJC_IVAR_$_MWWindowView._mainView"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_MWWindowView._mainView
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._mainView:
	.long	16                              ; 0x10

	.private_extern	_OBJC_IVAR_$_MWWindowView._bundleIdentifier ; @"OBJC_IVAR_$_MWWindowView._bundleIdentifier"
	.globl	_OBJC_IVAR_$_MWWindowView._bundleIdentifier
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._bundleIdentifier:
	.long	24                              ; 0x18

	.private_extern	_OBJC_IVAR_$_MWWindowView._contentView ; @"OBJC_IVAR_$_MWWindowView._contentView"
	.globl	_OBJC_IVAR_$_MWWindowView._contentView
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._contentView:
	.long	32                              ; 0x20

	.private_extern	_OBJC_IVAR_$_MWWindowView._titleLabel ; @"OBJC_IVAR_$_MWWindowView._titleLabel"
	.globl	_OBJC_IVAR_$_MWWindowView._titleLabel
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._titleLabel:
	.long	40                              ; 0x28

	.private_extern	_OBJC_IVAR_$_MWWindowView._oldRequester ; @"OBJC_IVAR_$_MWWindowView._oldRequester"
	.globl	_OBJC_IVAR_$_MWWindowView._oldRequester
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._oldRequester:
	.long	48                              ; 0x30

	.private_extern	_OBJC_IVAR_$_MWWindowView._titleBar ; @"OBJC_IVAR_$_MWWindowView._titleBar"
	.globl	_OBJC_IVAR_$_MWWindowView._titleBar
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._titleBar:
	.long	56                              ; 0x38

	.private_extern	_OBJC_IVAR_$_MWWindowView._closeButton ; @"OBJC_IVAR_$_MWWindowView._closeButton"
	.globl	_OBJC_IVAR_$_MWWindowView._closeButton
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._closeButton:
	.long	64                              ; 0x40

	.private_extern	_OBJC_IVAR_$_MWWindowView._minButton ; @"OBJC_IVAR_$_MWWindowView._minButton"
	.globl	_OBJC_IVAR_$_MWWindowView._minButton
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._minButton:
	.long	72                              ; 0x48

	.private_extern	_OBJC_IVAR_$_MWWindowView._maxButton ; @"OBJC_IVAR_$_MWWindowView._maxButton"
	.globl	_OBJC_IVAR_$_MWWindowView._maxButton
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._maxButton:
	.long	80                              ; 0x50

	.private_extern	_OBJC_IVAR_$_MWWindowView._sizeChanger ; @"OBJC_IVAR_$_MWWindowView._sizeChanger"
	.globl	_OBJC_IVAR_$_MWWindowView._sizeChanger
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._sizeChanger:
	.long	88                              ; 0x58

	.private_extern	_OBJC_IVAR_$_MWWindowView._isOpen ; @"OBJC_IVAR_$_MWWindowView._isOpen"
	.globl	_OBJC_IVAR_$_MWWindowView._isOpen
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._isOpen:
	.long	8                               ; 0x8

	.private_extern	_OBJC_IVAR_$_MWWindowView._offset ; @"OBJC_IVAR_$_MWWindowView._offset"
	.globl	_OBJC_IVAR_$_MWWindowView._offset
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._offset:
	.long	128                             ; 0x80

	.private_extern	_OBJC_IVAR_$_MWWindowView._prevPos ; @"OBJC_IVAR_$_MWWindowView._prevPos"
	.globl	_OBJC_IVAR_$_MWWindowView._prevPos
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._prevPos:
	.long	144                             ; 0x90

	.private_extern	_OBJC_IVAR_$_MWWindowView._oldFrame ; @"OBJC_IVAR_$_MWWindowView._oldFrame"
	.globl	_OBJC_IVAR_$_MWWindowView._oldFrame
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._oldFrame:
	.long	160                             ; 0xa0

	.private_extern	_OBJC_IVAR_$_MWWindowView._prevFrame ; @"OBJC_IVAR_$_MWWindowView._prevFrame"
	.globl	_OBJC_IVAR_$_MWWindowView._prevFrame
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._prevFrame:
	.long	192                             ; 0xc0

	.private_extern	_OBJC_IVAR_$_MWWindowView._isAspectLock ; @"OBJC_IVAR_$_MWWindowView._isAspectLock"
	.globl	_OBJC_IVAR_$_MWWindowView._isAspectLock
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._isAspectLock:
	.long	9                               ; 0x9

	.private_extern	_OBJC_IVAR_$_MWWindowView._saveTitleLabelFrame ; @"OBJC_IVAR_$_MWWindowView._saveTitleLabelFrame"
	.globl	_OBJC_IVAR_$_MWWindowView._saveTitleLabelFrame
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._saveTitleLabelFrame:
	.long	224                             ; 0xe0

	.private_extern	_OBJC_IVAR_$_MWWindowView._saveMinButtonFrame ; @"OBJC_IVAR_$_MWWindowView._saveMinButtonFrame"
	.globl	_OBJC_IVAR_$_MWWindowView._saveMinButtonFrame
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._saveMinButtonFrame:
	.long	256                             ; 0x100

	.private_extern	_OBJC_IVAR_$_MWWindowView._scene ; @"OBJC_IVAR_$_MWWindowView._scene"
	.globl	_OBJC_IVAR_$_MWWindowView._scene
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._scene:
	.long	96                              ; 0x60

	.private_extern	_OBJC_IVAR_$_MWWindowView._laidOutOrientation ; @"OBJC_IVAR_$_MWWindowView._laidOutOrientation"
	.globl	_OBJC_IVAR_$_MWWindowView._laidOutOrientation
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._laidOutOrientation:
	.long	104                             ; 0x68

	.private_extern	_OBJC_IVAR_$_MWWindowView._foregroundAssertion ; @"OBJC_IVAR_$_MWWindowView._foregroundAssertion"
	.globl	_OBJC_IVAR_$_MWWindowView._foregroundAssertion
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._foregroundAssertion:
	.long	112                             ; 0x70

	.private_extern	_OBJC_IVAR_$_MWWindowView._processAssertion ; @"OBJC_IVAR_$_MWWindowView._processAssertion"
	.globl	_OBJC_IVAR_$_MWWindowView._processAssertion
	.p2align	2, 0x0
_OBJC_IVAR_$_MWWindowView._processAssertion:
	.long	120                             ; 0x78

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_:                     ; @OBJC_CLASS_NAME_
	.asciz	"MWWindowView"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_MWWindowView"
__OBJC_METACLASS_RO_$_MWWindowView:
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
	.globl	_OBJC_METACLASS_$_MWWindowView  ; @"OBJC_METACLASS_$_MWWindowView"
	.p2align	3, 0x0
_OBJC_METACLASS_$_MWWindowView:
	.quad	_OBJC_METACLASS_$_NSProxy@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_MWWindowView@AUTH(da,25080,addr)

	.section	__TEXT,__cstring,cstring_literals
l_OBJC_LAYOUT_BITMAP_:                  ; @OBJC_LAYOUT_BITMAP_
	.asciz	"\033\022"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_:                  ; @OBJC_METH_VAR_TYPE_
	.asciz	"@16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.348:              ; @OBJC_METH_VAR_NAME_.348
	.asciz	"initWithContentView:identifier:scene:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.349:              ; @OBJC_METH_VAR_TYPE_.349
	.asciz	"@40@0:8@16@24@32"

l_OBJC_METH_VAR_TYPE_.350:              ; @OBJC_METH_VAR_TYPE_.350
	.asciz	"B16@0:8"

l_OBJC_METH_VAR_TYPE_.351:              ; @OBJC_METH_VAR_TYPE_.351
	.asciz	"Q16@0:8"

l_OBJC_METH_VAR_TYPE_.352:              ; @OBJC_METH_VAR_TYPE_.352
	.asciz	"{CGRect={CGPoint=dd}{CGSize=dd}}16@0:8"

l_OBJC_METH_VAR_TYPE_.353:              ; @OBJC_METH_VAR_TYPE_.353
	.asciz	"v48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16"

l_OBJC_METH_VAR_TYPE_.354:              ; @OBJC_METH_VAR_TYPE_.354
	.asciz	"v16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.355:              ; @OBJC_METH_VAR_NAME_.355
	.asciz	"followContentOrientation"

l_OBJC_METH_VAR_NAME_.356:              ; @OBJC_METH_VAR_NAME_.356
	.asciz	"updateLayers"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.357:              ; @OBJC_METH_VAR_TYPE_.357
	.asciz	"v24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.358:              ; @OBJC_METH_VAR_NAME_.358
	.asciz	"oldRequester"

l_OBJC_METH_VAR_NAME_.359:              ; @OBJC_METH_VAR_NAME_.359
	.asciz	"setOldRequester:"

l_OBJC_METH_VAR_NAME_.360:              ; @OBJC_METH_VAR_NAME_.360
	.asciz	"titleBar"

l_OBJC_METH_VAR_NAME_.361:              ; @OBJC_METH_VAR_NAME_.361
	.asciz	"closeButton"

l_OBJC_METH_VAR_NAME_.362:              ; @OBJC_METH_VAR_NAME_.362
	.asciz	"maxButton"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.363:              ; @OBJC_METH_VAR_TYPE_.363
	.asciz	"v20@0:8B16"

l_OBJC_METH_VAR_TYPE_.364:              ; @OBJC_METH_VAR_TYPE_.364
	.asciz	"{CGPoint=dd}16@0:8"

l_OBJC_METH_VAR_TYPE_.365:              ; @OBJC_METH_VAR_TYPE_.365
	.asciz	"v32@0:8{CGPoint=dd}16"

l_OBJC_METH_VAR_TYPE_.366:              ; @OBJC_METH_VAR_TYPE_.366
	.asciz	"v24@0:8Q16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.367:              ; @OBJC_METH_VAR_NAME_.367
	.asciz	".cxx_destruct"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_MWWindowView"
__OBJC_$_INSTANCE_METHODS_MWWindowView:
	.long	24                              ; 0x18
	.long	63                              ; 0x3f
	.quad	l_OBJC_METH_VAR_NAME_
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView init]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.348
	.quad	l_OBJC_METH_VAR_TYPE_.349
	.quad	"-[MWWindowView initWithContentView:identifier:scene:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.144
	.quad	l_OBJC_METH_VAR_TYPE_.350
	.quad	"-[MWWindowView applyHostOrientation]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.177
	.quad	l_OBJC_METH_VAR_TYPE_.350
	.quad	"-[MWWindowView contentIsCounterRotated]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.150
	.quad	l_OBJC_METH_VAR_TYPE_.351
	.quad	"-[MWWindowView contentViewOrientation]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.148
	.quad	l_OBJC_METH_VAR_TYPE_.352
	.quad	"-[MWWindowView contentViewFrame]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.223
	.quad	l_OBJC_METH_VAR_TYPE_.353
	.quad	"-[MWWindowView updateContentViewFrame:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.200
	.quad	l_OBJC_METH_VAR_TYPE_.354
	.quad	"-[MWWindowView layoutSubviews]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.355
	.quad	l_OBJC_METH_VAR_TYPE_.354
	.quad	"-[MWWindowView followContentOrientation]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.356
	.quad	l_OBJC_METH_VAR_TYPE_.354
	.quad	"-[MWWindowView updateLayers]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.113
	.quad	l_OBJC_METH_VAR_TYPE_.357
	.quad	"-[MWWindowView titleBarPanAction:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.120
	.quad	l_OBJC_METH_VAR_TYPE_.357
	.quad	"-[MWWindowView titleBarTapAction:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.122
	.quad	l_OBJC_METH_VAR_TYPE_.357
	.quad	"-[MWWindowView sizeChangePan:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.124
	.quad	l_OBJC_METH_VAR_TYPE_.357
	.quad	"-[MWWindowView sizeChangeDoubleTap:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.129
	.quad	l_OBJC_METH_VAR_TYPE_.357
	.quad	"-[MWWindowView sizeChangeLongPressAction:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.70
	.quad	l_OBJC_METH_VAR_TYPE_.357
	.quad	"-[MWWindowView closeButtonAction:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.84
	.quad	l_OBJC_METH_VAR_TYPE_.357
	.quad	"-[MWWindowView minButtonAction:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.96
	.quad	l_OBJC_METH_VAR_TYPE_.357
	.quad	"-[MWWindowView maxButtonAction:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.146
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView mainView]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.41
	.quad	l_OBJC_METH_VAR_TYPE_.357
	.quad	"-[MWWindowView setMainView:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.211
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView bundleIdentifier]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.138
	.quad	l_OBJC_METH_VAR_TYPE_.357
	.quad	"-[MWWindowView setBundleIdentifier:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.225
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView contentView]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.140
	.quad	l_OBJC_METH_VAR_TYPE_.357
	.quad	"-[MWWindowView setContentView:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.330
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView titleLabel]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.59
	.quad	l_OBJC_METH_VAR_TYPE_.357
	.quad	"-[MWWindowView setTitleLabel:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.358
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView oldRequester]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.359
	.quad	l_OBJC_METH_VAR_TYPE_.357
	.quad	"-[MWWindowView setOldRequester:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.360
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView titleBar]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.35
	.quad	l_OBJC_METH_VAR_TYPE_.357
	.quad	"-[MWWindowView setTitleBar:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.361
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView closeButton]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.74
	.quad	l_OBJC_METH_VAR_TYPE_.357
	.quad	"-[MWWindowView setCloseButton:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.334
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView minButton]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.86
	.quad	l_OBJC_METH_VAR_TYPE_.357
	.quad	"-[MWWindowView setMinButton:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.362
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView maxButton]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.98
	.quad	l_OBJC_METH_VAR_TYPE_.357
	.quad	"-[MWWindowView setMaxButton:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.299
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView sizeChanger]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.110
	.quad	l_OBJC_METH_VAR_TYPE_.357
	.quad	"-[MWWindowView setSizeChanger:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.245
	.quad	l_OBJC_METH_VAR_TYPE_.350
	.quad	"-[MWWindowView isOpen]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.24
	.quad	l_OBJC_METH_VAR_TYPE_.363
	.quad	"-[MWWindowView setIsOpen:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.280
	.quad	l_OBJC_METH_VAR_TYPE_.364
	.quad	"-[MWWindowView offset]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.276
	.quad	l_OBJC_METH_VAR_TYPE_.365
	.quad	"-[MWWindowView setOffset:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.286
	.quad	l_OBJC_METH_VAR_TYPE_.364
	.quad	"-[MWWindowView prevPos]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.282
	.quad	l_OBJC_METH_VAR_TYPE_.365
	.quad	"-[MWWindowView setPrevPos:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.290
	.quad	l_OBJC_METH_VAR_TYPE_.352
	.quad	"-[MWWindowView oldFrame]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.284
	.quad	l_OBJC_METH_VAR_TYPE_.353
	.quad	"-[MWWindowView setOldFrame:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.339
	.quad	l_OBJC_METH_VAR_TYPE_.352
	.quad	"-[MWWindowView prevFrame]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.328
	.quad	l_OBJC_METH_VAR_TYPE_.353
	.quad	"-[MWWindowView setPrevFrame:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.288
	.quad	l_OBJC_METH_VAR_TYPE_.350
	.quad	"-[MWWindowView isAspectLock]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.22
	.quad	l_OBJC_METH_VAR_TYPE_.363
	.quad	"-[MWWindowView setIsAspectLock:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.343
	.quad	l_OBJC_METH_VAR_TYPE_.352
	.quad	"-[MWWindowView saveTitleLabelFrame]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.332
	.quad	l_OBJC_METH_VAR_TYPE_.353
	.quad	"-[MWWindowView setSaveTitleLabelFrame:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.341
	.quad	l_OBJC_METH_VAR_TYPE_.352
	.quad	"-[MWWindowView saveMinButtonFrame]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.336
	.quad	l_OBJC_METH_VAR_TYPE_.353
	.quad	"-[MWWindowView setSaveMinButtonFrame:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.152
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView scene]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.142
	.quad	l_OBJC_METH_VAR_TYPE_.357
	.quad	"-[MWWindowView setScene:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.237
	.quad	l_OBJC_METH_VAR_TYPE_.351
	.quad	"-[MWWindowView laidOutOrientation]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.221
	.quad	l_OBJC_METH_VAR_TYPE_.366
	.quad	"-[MWWindowView setLaidOutOrientation:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.306
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView foregroundAssertion]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.310
	.quad	l_OBJC_METH_VAR_TYPE_.357
	.quad	"-[MWWindowView setForegroundAssertion:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.312
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWWindowView processAssertion]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.314
	.quad	l_OBJC_METH_VAR_TYPE_.357
	.quad	"-[MWWindowView setProcessAssertion:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.367
	.quad	l_OBJC_METH_VAR_TYPE_.354
	.quad	"-[MWWindowView .cxx_destruct]"@AUTH(ia,0,addr)

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.368:              ; @OBJC_METH_VAR_NAME_.368
	.asciz	"_isOpen"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.369:              ; @OBJC_METH_VAR_TYPE_.369
	.asciz	"B"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.370:              ; @OBJC_METH_VAR_NAME_.370
	.asciz	"_isAspectLock"

l_OBJC_METH_VAR_NAME_.371:              ; @OBJC_METH_VAR_NAME_.371
	.asciz	"_mainView"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.372:              ; @OBJC_METH_VAR_TYPE_.372
	.asciz	"@\"UIView\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.373:              ; @OBJC_METH_VAR_NAME_.373
	.asciz	"_bundleIdentifier"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.374:              ; @OBJC_METH_VAR_TYPE_.374
	.asciz	"@\"NSString\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.375:              ; @OBJC_METH_VAR_NAME_.375
	.asciz	"_contentView"

l_OBJC_METH_VAR_NAME_.376:              ; @OBJC_METH_VAR_NAME_.376
	.asciz	"_titleLabel"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.377:              ; @OBJC_METH_VAR_TYPE_.377
	.asciz	"@\"UILabel\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.378:              ; @OBJC_METH_VAR_NAME_.378
	.asciz	"_oldRequester"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.379:              ; @OBJC_METH_VAR_TYPE_.379
	.asciz	"@"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.380:              ; @OBJC_METH_VAR_NAME_.380
	.asciz	"_titleBar"

l_OBJC_METH_VAR_NAME_.381:              ; @OBJC_METH_VAR_NAME_.381
	.asciz	"_closeButton"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.382:              ; @OBJC_METH_VAR_TYPE_.382
	.asciz	"@\"UIButton\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.383:              ; @OBJC_METH_VAR_NAME_.383
	.asciz	"_minButton"

l_OBJC_METH_VAR_NAME_.384:              ; @OBJC_METH_VAR_NAME_.384
	.asciz	"_maxButton"

l_OBJC_METH_VAR_NAME_.385:              ; @OBJC_METH_VAR_NAME_.385
	.asciz	"_sizeChanger"

l_OBJC_METH_VAR_NAME_.386:              ; @OBJC_METH_VAR_NAME_.386
	.asciz	"_scene"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.387:              ; @OBJC_METH_VAR_TYPE_.387
	.asciz	"@\"FBScene\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.388:              ; @OBJC_METH_VAR_NAME_.388
	.asciz	"_laidOutOrientation"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.389:              ; @OBJC_METH_VAR_TYPE_.389
	.asciz	"Q"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.390:              ; @OBJC_METH_VAR_NAME_.390
	.asciz	"_foregroundAssertion"

l_OBJC_METH_VAR_NAME_.391:              ; @OBJC_METH_VAR_NAME_.391
	.asciz	"_processAssertion"

l_OBJC_METH_VAR_NAME_.392:              ; @OBJC_METH_VAR_NAME_.392
	.asciz	"_offset"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.393:              ; @OBJC_METH_VAR_TYPE_.393
	.asciz	"{CGPoint=\"x\"d\"y\"d}"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.394:              ; @OBJC_METH_VAR_NAME_.394
	.asciz	"_prevPos"

l_OBJC_METH_VAR_NAME_.395:              ; @OBJC_METH_VAR_NAME_.395
	.asciz	"_oldFrame"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.396:              ; @OBJC_METH_VAR_TYPE_.396
	.asciz	"{CGRect=\"origin\"{CGPoint=\"x\"d\"y\"d}\"size\"{CGSize=\"width\"d\"height\"d}}"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.397:              ; @OBJC_METH_VAR_NAME_.397
	.asciz	"_prevFrame"

l_OBJC_METH_VAR_NAME_.398:              ; @OBJC_METH_VAR_NAME_.398
	.asciz	"_saveTitleLabelFrame"

l_OBJC_METH_VAR_NAME_.399:              ; @OBJC_METH_VAR_NAME_.399
	.asciz	"_saveMinButtonFrame"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_VARIABLES_MWWindowView"
__OBJC_$_INSTANCE_VARIABLES_MWWindowView:
	.long	32                              ; 0x20
	.long	22                              ; 0x16
	.quad	_OBJC_IVAR_$_MWWindowView._isOpen
	.quad	l_OBJC_METH_VAR_NAME_.368
	.quad	l_OBJC_METH_VAR_TYPE_.369
	.long	0                               ; 0x0
	.long	1                               ; 0x1
	.quad	_OBJC_IVAR_$_MWWindowView._isAspectLock
	.quad	l_OBJC_METH_VAR_NAME_.370
	.quad	l_OBJC_METH_VAR_TYPE_.369
	.long	0                               ; 0x0
	.long	1                               ; 0x1
	.quad	_OBJC_IVAR_$_MWWindowView._mainView
	.quad	l_OBJC_METH_VAR_NAME_.371
	.quad	l_OBJC_METH_VAR_TYPE_.372
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._bundleIdentifier
	.quad	l_OBJC_METH_VAR_NAME_.373
	.quad	l_OBJC_METH_VAR_TYPE_.374
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._contentView
	.quad	l_OBJC_METH_VAR_NAME_.375
	.quad	l_OBJC_METH_VAR_TYPE_.372
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._titleLabel
	.quad	l_OBJC_METH_VAR_NAME_.376
	.quad	l_OBJC_METH_VAR_TYPE_.377
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._oldRequester
	.quad	l_OBJC_METH_VAR_NAME_.378
	.quad	l_OBJC_METH_VAR_TYPE_.379
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._titleBar
	.quad	l_OBJC_METH_VAR_NAME_.380
	.quad	l_OBJC_METH_VAR_TYPE_.372
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._closeButton
	.quad	l_OBJC_METH_VAR_NAME_.381
	.quad	l_OBJC_METH_VAR_TYPE_.382
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._minButton
	.quad	l_OBJC_METH_VAR_NAME_.383
	.quad	l_OBJC_METH_VAR_TYPE_.382
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._maxButton
	.quad	l_OBJC_METH_VAR_NAME_.384
	.quad	l_OBJC_METH_VAR_TYPE_.382
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._sizeChanger
	.quad	l_OBJC_METH_VAR_NAME_.385
	.quad	l_OBJC_METH_VAR_TYPE_.372
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._scene
	.quad	l_OBJC_METH_VAR_NAME_.386
	.quad	l_OBJC_METH_VAR_TYPE_.387
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._laidOutOrientation
	.quad	l_OBJC_METH_VAR_NAME_.388
	.quad	l_OBJC_METH_VAR_TYPE_.389
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._foregroundAssertion
	.quad	l_OBJC_METH_VAR_NAME_.390
	.quad	l_OBJC_METH_VAR_TYPE_.379
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._processAssertion
	.quad	l_OBJC_METH_VAR_NAME_.391
	.quad	l_OBJC_METH_VAR_TYPE_.379
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWWindowView._offset
	.quad	l_OBJC_METH_VAR_NAME_.392
	.quad	l_OBJC_METH_VAR_TYPE_.393
	.long	3                               ; 0x3
	.long	16                              ; 0x10
	.quad	_OBJC_IVAR_$_MWWindowView._prevPos
	.quad	l_OBJC_METH_VAR_NAME_.394
	.quad	l_OBJC_METH_VAR_TYPE_.393
	.long	3                               ; 0x3
	.long	16                              ; 0x10
	.quad	_OBJC_IVAR_$_MWWindowView._oldFrame
	.quad	l_OBJC_METH_VAR_NAME_.395
	.quad	l_OBJC_METH_VAR_TYPE_.396
	.long	3                               ; 0x3
	.long	32                              ; 0x20
	.quad	_OBJC_IVAR_$_MWWindowView._prevFrame
	.quad	l_OBJC_METH_VAR_NAME_.397
	.quad	l_OBJC_METH_VAR_TYPE_.396
	.long	3                               ; 0x3
	.long	32                              ; 0x20
	.quad	_OBJC_IVAR_$_MWWindowView._saveTitleLabelFrame
	.quad	l_OBJC_METH_VAR_NAME_.398
	.quad	l_OBJC_METH_VAR_TYPE_.396
	.long	3                               ; 0x3
	.long	32                              ; 0x20
	.quad	_OBJC_IVAR_$_MWWindowView._saveMinButtonFrame
	.quad	l_OBJC_METH_VAR_NAME_.399
	.quad	l_OBJC_METH_VAR_TYPE_.396
	.long	3                               ; 0x3
	.long	32                              ; 0x20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_PROP_NAME_ATTR_:                 ; @OBJC_PROP_NAME_ATTR_
	.asciz	"mainView"

l_OBJC_PROP_NAME_ATTR_.400:             ; @OBJC_PROP_NAME_ATTR_.400
	.asciz	"T@\"UIView\",&,N,V_mainView"

l_OBJC_PROP_NAME_ATTR_.401:             ; @OBJC_PROP_NAME_ATTR_.401
	.asciz	"bundleIdentifier"

l_OBJC_PROP_NAME_ATTR_.402:             ; @OBJC_PROP_NAME_ATTR_.402
	.asciz	"T@\"NSString\",&,N,V_bundleIdentifier"

l_OBJC_PROP_NAME_ATTR_.403:             ; @OBJC_PROP_NAME_ATTR_.403
	.asciz	"contentView"

l_OBJC_PROP_NAME_ATTR_.404:             ; @OBJC_PROP_NAME_ATTR_.404
	.asciz	"T@\"UIView\",&,N,V_contentView"

l_OBJC_PROP_NAME_ATTR_.405:             ; @OBJC_PROP_NAME_ATTR_.405
	.asciz	"titleLabel"

l_OBJC_PROP_NAME_ATTR_.406:             ; @OBJC_PROP_NAME_ATTR_.406
	.asciz	"T@\"UILabel\",&,N,V_titleLabel"

l_OBJC_PROP_NAME_ATTR_.407:             ; @OBJC_PROP_NAME_ATTR_.407
	.asciz	"oldRequester"

l_OBJC_PROP_NAME_ATTR_.408:             ; @OBJC_PROP_NAME_ATTR_.408
	.asciz	"T@,&,N,V_oldRequester"

l_OBJC_PROP_NAME_ATTR_.409:             ; @OBJC_PROP_NAME_ATTR_.409
	.asciz	"titleBar"

l_OBJC_PROP_NAME_ATTR_.410:             ; @OBJC_PROP_NAME_ATTR_.410
	.asciz	"T@\"UIView\",&,N,V_titleBar"

l_OBJC_PROP_NAME_ATTR_.411:             ; @OBJC_PROP_NAME_ATTR_.411
	.asciz	"closeButton"

l_OBJC_PROP_NAME_ATTR_.412:             ; @OBJC_PROP_NAME_ATTR_.412
	.asciz	"T@\"UIButton\",&,N,V_closeButton"

l_OBJC_PROP_NAME_ATTR_.413:             ; @OBJC_PROP_NAME_ATTR_.413
	.asciz	"minButton"

l_OBJC_PROP_NAME_ATTR_.414:             ; @OBJC_PROP_NAME_ATTR_.414
	.asciz	"T@\"UIButton\",&,N,V_minButton"

l_OBJC_PROP_NAME_ATTR_.415:             ; @OBJC_PROP_NAME_ATTR_.415
	.asciz	"maxButton"

l_OBJC_PROP_NAME_ATTR_.416:             ; @OBJC_PROP_NAME_ATTR_.416
	.asciz	"T@\"UIButton\",&,N,V_maxButton"

l_OBJC_PROP_NAME_ATTR_.417:             ; @OBJC_PROP_NAME_ATTR_.417
	.asciz	"sizeChanger"

l_OBJC_PROP_NAME_ATTR_.418:             ; @OBJC_PROP_NAME_ATTR_.418
	.asciz	"T@\"UIView\",&,N,V_sizeChanger"

l_OBJC_PROP_NAME_ATTR_.419:             ; @OBJC_PROP_NAME_ATTR_.419
	.asciz	"isOpen"

l_OBJC_PROP_NAME_ATTR_.420:             ; @OBJC_PROP_NAME_ATTR_.420
	.asciz	"TB,N,V_isOpen"

l_OBJC_PROP_NAME_ATTR_.421:             ; @OBJC_PROP_NAME_ATTR_.421
	.asciz	"offset"

l_OBJC_PROP_NAME_ATTR_.422:             ; @OBJC_PROP_NAME_ATTR_.422
	.asciz	"T{CGPoint=dd},N,V_offset"

l_OBJC_PROP_NAME_ATTR_.423:             ; @OBJC_PROP_NAME_ATTR_.423
	.asciz	"prevPos"

l_OBJC_PROP_NAME_ATTR_.424:             ; @OBJC_PROP_NAME_ATTR_.424
	.asciz	"T{CGPoint=dd},N,V_prevPos"

l_OBJC_PROP_NAME_ATTR_.425:             ; @OBJC_PROP_NAME_ATTR_.425
	.asciz	"oldFrame"

l_OBJC_PROP_NAME_ATTR_.426:             ; @OBJC_PROP_NAME_ATTR_.426
	.asciz	"T{CGRect={CGPoint=dd}{CGSize=dd}},N,V_oldFrame"

l_OBJC_PROP_NAME_ATTR_.427:             ; @OBJC_PROP_NAME_ATTR_.427
	.asciz	"prevFrame"

l_OBJC_PROP_NAME_ATTR_.428:             ; @OBJC_PROP_NAME_ATTR_.428
	.asciz	"T{CGRect={CGPoint=dd}{CGSize=dd}},N,V_prevFrame"

l_OBJC_PROP_NAME_ATTR_.429:             ; @OBJC_PROP_NAME_ATTR_.429
	.asciz	"isAspectLock"

l_OBJC_PROP_NAME_ATTR_.430:             ; @OBJC_PROP_NAME_ATTR_.430
	.asciz	"TB,N,V_isAspectLock"

l_OBJC_PROP_NAME_ATTR_.431:             ; @OBJC_PROP_NAME_ATTR_.431
	.asciz	"saveTitleLabelFrame"

l_OBJC_PROP_NAME_ATTR_.432:             ; @OBJC_PROP_NAME_ATTR_.432
	.asciz	"T{CGRect={CGPoint=dd}{CGSize=dd}},N,V_saveTitleLabelFrame"

l_OBJC_PROP_NAME_ATTR_.433:             ; @OBJC_PROP_NAME_ATTR_.433
	.asciz	"saveMinButtonFrame"

l_OBJC_PROP_NAME_ATTR_.434:             ; @OBJC_PROP_NAME_ATTR_.434
	.asciz	"T{CGRect={CGPoint=dd}{CGSize=dd}},N,V_saveMinButtonFrame"

l_OBJC_PROP_NAME_ATTR_.435:             ; @OBJC_PROP_NAME_ATTR_.435
	.asciz	"scene"

l_OBJC_PROP_NAME_ATTR_.436:             ; @OBJC_PROP_NAME_ATTR_.436
	.asciz	"T@\"FBScene\",&,N,V_scene"

l_OBJC_PROP_NAME_ATTR_.437:             ; @OBJC_PROP_NAME_ATTR_.437
	.asciz	"laidOutOrientation"

l_OBJC_PROP_NAME_ATTR_.438:             ; @OBJC_PROP_NAME_ATTR_.438
	.asciz	"TQ,N,V_laidOutOrientation"

l_OBJC_PROP_NAME_ATTR_.439:             ; @OBJC_PROP_NAME_ATTR_.439
	.asciz	"foregroundAssertion"

l_OBJC_PROP_NAME_ATTR_.440:             ; @OBJC_PROP_NAME_ATTR_.440
	.asciz	"T@,&,N,V_foregroundAssertion"

l_OBJC_PROP_NAME_ATTR_.441:             ; @OBJC_PROP_NAME_ATTR_.441
	.asciz	"processAssertion"

l_OBJC_PROP_NAME_ATTR_.442:             ; @OBJC_PROP_NAME_ATTR_.442
	.asciz	"T@,&,N,V_processAssertion"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROP_LIST_MWWindowView"
__OBJC_$_PROP_LIST_MWWindowView:
	.long	16                              ; 0x10
	.long	22                              ; 0x16
	.quad	l_OBJC_PROP_NAME_ATTR_
	.quad	l_OBJC_PROP_NAME_ATTR_.400
	.quad	l_OBJC_PROP_NAME_ATTR_.401
	.quad	l_OBJC_PROP_NAME_ATTR_.402
	.quad	l_OBJC_PROP_NAME_ATTR_.403
	.quad	l_OBJC_PROP_NAME_ATTR_.404
	.quad	l_OBJC_PROP_NAME_ATTR_.405
	.quad	l_OBJC_PROP_NAME_ATTR_.406
	.quad	l_OBJC_PROP_NAME_ATTR_.407
	.quad	l_OBJC_PROP_NAME_ATTR_.408
	.quad	l_OBJC_PROP_NAME_ATTR_.409
	.quad	l_OBJC_PROP_NAME_ATTR_.410
	.quad	l_OBJC_PROP_NAME_ATTR_.411
	.quad	l_OBJC_PROP_NAME_ATTR_.412
	.quad	l_OBJC_PROP_NAME_ATTR_.413
	.quad	l_OBJC_PROP_NAME_ATTR_.414
	.quad	l_OBJC_PROP_NAME_ATTR_.415
	.quad	l_OBJC_PROP_NAME_ATTR_.416
	.quad	l_OBJC_PROP_NAME_ATTR_.417
	.quad	l_OBJC_PROP_NAME_ATTR_.418
	.quad	l_OBJC_PROP_NAME_ATTR_.419
	.quad	l_OBJC_PROP_NAME_ATTR_.420
	.quad	l_OBJC_PROP_NAME_ATTR_.421
	.quad	l_OBJC_PROP_NAME_ATTR_.422
	.quad	l_OBJC_PROP_NAME_ATTR_.423
	.quad	l_OBJC_PROP_NAME_ATTR_.424
	.quad	l_OBJC_PROP_NAME_ATTR_.425
	.quad	l_OBJC_PROP_NAME_ATTR_.426
	.quad	l_OBJC_PROP_NAME_ATTR_.427
	.quad	l_OBJC_PROP_NAME_ATTR_.428
	.quad	l_OBJC_PROP_NAME_ATTR_.429
	.quad	l_OBJC_PROP_NAME_ATTR_.430
	.quad	l_OBJC_PROP_NAME_ATTR_.431
	.quad	l_OBJC_PROP_NAME_ATTR_.432
	.quad	l_OBJC_PROP_NAME_ATTR_.433
	.quad	l_OBJC_PROP_NAME_ATTR_.434
	.quad	l_OBJC_PROP_NAME_ATTR_.435
	.quad	l_OBJC_PROP_NAME_ATTR_.436
	.quad	l_OBJC_PROP_NAME_ATTR_.437
	.quad	l_OBJC_PROP_NAME_ATTR_.438
	.quad	l_OBJC_PROP_NAME_ATTR_.439
	.quad	l_OBJC_PROP_NAME_ATTR_.440
	.quad	l_OBJC_PROP_NAME_ATTR_.441
	.quad	l_OBJC_PROP_NAME_ATTR_.442

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_MWWindowView"
__OBJC_CLASS_RO_$_MWWindowView:
	.long	388                             ; 0x184
	.long	8                               ; 0x8
	.long	288                             ; 0x120
	.space	4
	.quad	l_OBJC_LAYOUT_BITMAP_
	.quad	l_OBJC_CLASS_NAME_
	.quad	__OBJC_$_INSTANCE_METHODS_MWWindowView@AUTH(da,49936,addr)
	.quad	0
	.quad	__OBJC_$_INSTANCE_VARIABLES_MWWindowView
	.quad	0
	.quad	__OBJC_$_PROP_LIST_MWWindowView

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_MWWindowView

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
	.asciz	"MWWindowView"
l_rl_sn_0:
	.asciz	"UIView"
	.section	__DATA,__rl_classes,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_cn_0
	.quad	l_rl_sn_0
	.quad	_OBJC_CLASS_$_MWWindowView
.subsections_via_symbols
