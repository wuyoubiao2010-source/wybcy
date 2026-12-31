	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function +[MWThemeManager sharedInstance]
lCPI0_0:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"+[MWThemeManager sharedInstance]":     ; @"\01+[MWThemeManager sharedInstance]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #64
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	add	x8, sp, #8
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #8]
Lloh0:
	adrp	x9, lCPI0_0@PAGE
Lloh1:
	ldr	d0, [x9, lCPI0_0@PAGEOFF]
	str	d0, [sp, #16]
	add	x8, x8, #16
	adrp	x16, "___32+[MWThemeManager sharedInstance]_block_invoke"@PAGE
	add	x16, x16, "___32+[MWThemeManager sharedInstance]_block_invoke"@PAGEOFF
	pacia	x16, x8
Lloh2:
	adrp	x8, "___block_descriptor_40_e5_v8?0l"@PAGE
Lloh3:
	add	x8, x8, "___block_descriptor_40_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #24]
	str	x0, [sp, #40]
Lloh4:
	adrp	x8, _sharedInstance.onceToken@PAGE
Lloh5:
	ldr	x8, [x8, _sharedInstance.onceToken@PAGEOFF]
	cmn	x8, #1
	b.ne	LBB0_3
; %bb.1:
	; InlineAsm Start
	; InlineAsm End
LBB0_2:
Lloh6:
	adrp	x8, _sharedInstance.instance@PAGE
Lloh7:
	ldr	x0, [x8, _sharedInstance.instance@PAGEOFF]
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp0
	brk	#0xc471
Ltmp0:
	b	_objc_retainAutoreleaseReturnValue
LBB0_3:
Lloh8:
	adrp	x0, _sharedInstance.onceToken@PAGE
Lloh9:
	add	x0, x0, _sharedInstance.onceToken@PAGEOFF
	add	x1, sp, #8
	bl	_dispatch_once
	b	LBB0_2
	.loh AdrpLdr	Lloh4, Lloh5
	.loh AdrpAdd	Lloh2, Lloh3
	.loh AdrpLdr	Lloh0, Lloh1
	.loh AdrpLdr	Lloh6, Lloh7
	.loh AdrpAdd	Lloh8, Lloh9
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __32+[MWThemeManager sharedInstance]_block_invoke
"___32+[MWThemeManager sharedInstance]_block_invoke": ; @"__32+[MWThemeManager sharedInstance]_block_invoke"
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
	ldr	x0, [x0, #32]
	bl	_objc_alloc_init
	adrp	x19, _sharedInstance.instance@PAGE
	ldr	x8, [x19, _sharedInstance.instance@PAGEOFF]
	str	x0, [x19, _sharedInstance.instance@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x19, _sharedInstance.instance@PAGEOFF]
Lloh10:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh11:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1
	brk	#0xc471
Ltmp1:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh10, Lloh11
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function +[MWThemeManager isDarkMode]
"+[MWThemeManager isDarkMode]":         ; @"\01+[MWThemeManager isDarkMode]"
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
Lloh12:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh13:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh14:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh15:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	_objc_release
	cbz	x19, LBB2_2
; %bb.1:
Lloh16:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.3@PAGE
Lloh17:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.3@PAGEOFF]
Lloh18:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.5@PAGE
Lloh19:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.5@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh20:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.7@PAGE
Lloh21:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.7@PAGEOFF]
	bl	_objc_msgSend
	cmp	x0, #2
	cset	w19, eq
	mov	x0, x20
	bl	_objc_release
LBB2_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh14, Lloh15
	.loh AdrpAdrp	Lloh12, Lloh14
	.loh AdrpLdr	Lloh12, Lloh13
	.loh AdrpLdr	Lloh20, Lloh21
	.loh AdrpLdr	Lloh18, Lloh19
	.loh AdrpAdrp	Lloh16, Lloh18
	.loh AdrpLdr	Lloh16, Lloh17
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager reload]
"-[MWThemeManager reload]":             ; @"\01-[MWThemeManager reload]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #192
	stp	d9, d8, [sp, #80]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	mov	x20, x0
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGEOFF]
Lloh22:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.11@PAGE
Lloh23:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.11@PAGEOFF]
Lloh24:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh25:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbnz	x0, LBB3_2
; %bb.1:
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_.8@PAGEOFF]
Lloh26:
	adrp	x2, l__unnamed_cfstring_.14@PAGE
Lloh27:
	add	x2, x2, l__unnamed_cfstring_.14@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB3_9
LBB3_2:
	mov	x19, x0
Lloh28:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh29:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
Lloh30:
	adrp	x2, l__unnamed_cfstring_.19@PAGE
Lloh31:
	add	x2, x2, l__unnamed_cfstring_.19@PAGEOFF
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh32:
	adrp	x2, l__unnamed_cfstring_.24@PAGE
Lloh33:
	add	x2, x2, l__unnamed_cfstring_.24@PAGEOFF
	mov	x0, x19
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
Lloh34:
	adrp	x2, l__unnamed_cfstring_.27@PAGE
Lloh35:
	add	x2, x2, l__unnamed_cfstring_.27@PAGEOFF
	mov	x0, x19
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
Lloh36:
	adrp	x2, l__unnamed_cfstring_.30@PAGE
Lloh37:
	add	x2, x2, l__unnamed_cfstring_.30@PAGEOFF
	mov	x0, x19
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Lloh38:
	adrp	x2, l__unnamed_cfstring_.33@PAGE
Lloh39:
	add	x2, x2, l__unnamed_cfstring_.33@PAGEOFF
	mov	x0, x19
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	stp	x19, x0, [sp, #40]              ; 16-byte Folded Spill
Lloh40:
	adrp	x2, l__unnamed_cfstring_.36@PAGE
Lloh41:
	add	x2, x2, l__unnamed_cfstring_.36@PAGEOFF
	mov	x0, x19
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh42:
	adrp	x25, l__unnamed_cfstring_.39@PAGE
Lloh43:
	add	x25, x25, l__unnamed_cfstring_.39@PAGEOFF
	mov	x0, x21
	mov	x19, x21
	mov	x1, x27
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_colorFromDict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh44:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.41@PAGE
Lloh45:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.41@PAGEOFF]
	mov	x0, x20
	mov	x2, x26
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x24
	mov	x1, x27
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_colorFromDict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh46:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.43@PAGE
Lloh47:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.43@PAGEOFF]
	mov	x0, x20
	mov	x2, x26
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x22
	mov	x1, x27
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_colorFromDict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh48:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.45@PAGE
Lloh49:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.45@PAGEOFF]
	mov	x0, x20
	mov	x2, x26
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x28
	mov	x1, x27
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_colorFromDict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh50:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh51:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
	mov	x0, x20
	str	x1, [sp, #16]                   ; 8-byte Folded Spill
	mov	x2, x26
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x23
	mov	x1, x27
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_colorFromDict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh52:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.49@PAGE
Lloh53:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.49@PAGEOFF]
	mov	x0, x20
	str	x1, [sp, #8]                    ; 8-byte Folded Spill
	mov	x2, x26
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	ldr	x24, [sp, #24]                  ; 8-byte Folded Reload
	mov	x0, x24
	mov	x1, x27
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_colorFromDict
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Lloh54:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh55:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
	mov	x0, x20
	mov	x2, x25
	bl	_objc_msgSend
	mov	x0, x25
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
Lloh56:
	adrp	x25, l__unnamed_cfstring_.54@PAGE
Lloh57:
	add	x25, x25, l__unnamed_cfstring_.54@PAGEOFF
	mov	x22, x19
	mov	x0, x19
	mov	x1, x27
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_frameFromDict
Lloh58:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh59:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	ldr	x19, [sp, #72]                  ; 8-byte Folded Reload
	mov	x0, x19
	mov	x1, x27
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_frameFromDict
Lloh60:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.58@PAGE
Lloh61:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.58@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	ldr	x28, [sp, #32]                  ; 8-byte Folded Reload
	mov	x0, x28
	mov	x1, x27
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_frameFromDict
Lloh62:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.60@PAGE
Lloh63:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.60@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	mov	x0, x24
	mov	x1, x27
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_frameFromDict
Lloh64:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.62@PAGE
Lloh65:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.62@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	str	x23, [sp, #56]                  ; 8-byte Folded Spill
	mov	x0, x23
	mov	x1, x27
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_frameFromDict
Lloh66:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh67:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
Lloh68:
	adrp	x21, l__unnamed_cfstring_.67@PAGE
Lloh69:
	add	x21, x21, l__unnamed_cfstring_.67@PAGEOFF
	mov	x0, x22
	mov	x1, x27
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh70:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.69@PAGE
Lloh71:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.69@PAGEOFF]
	mov	x1, x25
	bl	_objc_msgSend
Lloh72:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.71@PAGE
Lloh73:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.71@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
	mov	x0, x19
	mov	x1, x27
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x25
	bl	_objc_msgSend
Lloh74:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh75:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
	mov	x0, x28
	mov	x1, x27
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x1, x25
	bl	_objc_msgSend
Lloh76:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.75@PAGE
Lloh77:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.75@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
	mov	x0, x24
	mov	x1, x27
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x25
	bl	_objc_msgSend
Lloh78:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh79:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
Lloh80:
	adrp	x26, l__unnamed_cfstring_.80@PAGE
Lloh81:
	add	x26, x26, l__unnamed_cfstring_.80@PAGEOFF
	str	x22, [sp, #64]                  ; 8-byte Folded Spill
	mov	x0, x22
	mov	x1, x27
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh82:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh83:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	cmp	w0, #0
	mov	w23, #5                         ; =0x5
	cinc	x2, x23, ne
Lloh84:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh85:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	mov	x0, x19
	mov	x1, x27
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x21
	bl	_objc_msgSend
	cmp	w0, #0
	cinc	x2, x23, ne
Lloh86:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.86@PAGE
Lloh87:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.86@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	mov	x0, x28
	mov	x1, x27
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x21
	bl	_objc_msgSend
	cmp	w0, #0
	cinc	x2, x23, ne
Lloh88:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.88@PAGE
Lloh89:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.88@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	mov	x0, x24
	mov	x1, x27
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x21
	bl	_objc_msgSend
	cmp	w0, #0
	cinc	x2, x23, ne
	ldr	x23, [sp, #48]                  ; 8-byte Folded Reload
Lloh90:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.90@PAGE
Lloh91:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.90@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	mov	x0, x23
	mov	x1, x27
Lloh92:
	adrp	x2, l__unnamed_cfstring_.54@PAGE
Lloh93:
	add	x2, x2, l__unnamed_cfstring_.54@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh94:
	adrp	x2, l__unnamed_cfstring_.93@PAGE
Lloh95:
	add	x2, x2, l__unnamed_cfstring_.93@PAGEOFF
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x25
	bl	_objc_msgSend
Lloh96:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.95@PAGE
Lloh97:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.95@PAGEOFF]
	mov	x0, x20
	mov	x1, x26
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
Lloh98:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh99:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	fmov	d8, #1.00000000
	fcmp	d0, d8
	b.pl	LBB3_4
; %bb.3:
	fmov	d0, #24.00000000
	mov	x0, x20
	mov	x1, x26
	bl	_objc_msgSend
LBB3_4:
Lloh100:
	adrp	x2, l__unnamed_cfstring_.100@PAGE
Lloh101:
	add	x2, x2, l__unnamed_cfstring_.100@PAGEOFF
	ldr	x26, [sp, #56]                  ; 8-byte Folded Reload
	mov	x0, x26
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x25
	bl	_objc_msgSend
Lloh102:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.102@PAGE
Lloh103:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.102@PAGEOFF]
	mov	x0, x20
	mov	x1, x25
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh104:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.104@PAGE
Lloh105:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.104@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	fcmp	d0, d8
	b.pl	LBB3_6
; %bb.5:
	fmov	d0, #12.00000000
	mov	x0, x20
	mov	x1, x25
	bl	_objc_msgSend
LBB3_6:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov.16b	v3, v0
Lloh106:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.106@PAGE
Lloh107:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.106@PAGEOFF]
	mov	x8, #4636737291354636288        ; =0x4059000000000000
	fmov	d0, x8
	movi.2d	v1, #0000000000000000
	mov	x0, x20
	mov.16b	v2, v8
	bl	_objc_msgSend
Lloh108:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.107@PAGE
Lloh109:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.107@PAGEOFF]
Lloh110:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh111:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
	bl	_objc_msgSend
	ldr	x19, [sp, #40]                  ; 8-byte Folded Reload
	cbz	w0, LBB3_8
; %bb.7:
Lloh112:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.111@PAGE
Lloh113:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.111@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh114:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.113@PAGE
Lloh115:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.113@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	mov	x0, x20
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
LBB3_8:
	mov	x0, x26
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #176]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #160]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #144]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #128]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #112]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #96]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #80]               ; 16-byte Folded Reload
	add	sp, sp, #192
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2
	brk	#0xc471
Ltmp2:
	b	_objc_release
LBB3_9:
Lloh116:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.16@PAGE
Lloh117:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.16@PAGEOFF]
	mov	x0, x20
	ldp	x29, x30, [sp, #176]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #160]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #144]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #128]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #112]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #96]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #80]               ; 16-byte Folded Reload
	add	sp, sp, #192
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp3
	brk	#0xc471
Ltmp3:
	b	_objc_msgSend
	.loh AdrpAdd	Lloh24, Lloh25
	.loh AdrpLdr	Lloh22, Lloh23
	.loh AdrpAdd	Lloh26, Lloh27
	.loh AdrpLdr	Lloh98, Lloh99
	.loh AdrpLdr	Lloh96, Lloh97
	.loh AdrpAdd	Lloh94, Lloh95
	.loh AdrpAdd	Lloh92, Lloh93
	.loh AdrpLdr	Lloh90, Lloh91
	.loh AdrpLdr	Lloh88, Lloh89
	.loh AdrpLdr	Lloh86, Lloh87
	.loh AdrpLdr	Lloh84, Lloh85
	.loh AdrpLdr	Lloh82, Lloh83
	.loh AdrpAdd	Lloh80, Lloh81
	.loh AdrpLdr	Lloh78, Lloh79
	.loh AdrpLdr	Lloh76, Lloh77
	.loh AdrpLdr	Lloh74, Lloh75
	.loh AdrpLdr	Lloh72, Lloh73
	.loh AdrpLdr	Lloh70, Lloh71
	.loh AdrpAdd	Lloh68, Lloh69
	.loh AdrpLdr	Lloh66, Lloh67
	.loh AdrpLdr	Lloh64, Lloh65
	.loh AdrpLdr	Lloh62, Lloh63
	.loh AdrpLdr	Lloh60, Lloh61
	.loh AdrpLdr	Lloh58, Lloh59
	.loh AdrpAdd	Lloh56, Lloh57
	.loh AdrpLdr	Lloh54, Lloh55
	.loh AdrpLdr	Lloh52, Lloh53
	.loh AdrpLdr	Lloh50, Lloh51
	.loh AdrpLdr	Lloh48, Lloh49
	.loh AdrpLdr	Lloh46, Lloh47
	.loh AdrpLdr	Lloh44, Lloh45
	.loh AdrpAdd	Lloh42, Lloh43
	.loh AdrpAdd	Lloh40, Lloh41
	.loh AdrpAdd	Lloh38, Lloh39
	.loh AdrpAdd	Lloh36, Lloh37
	.loh AdrpAdd	Lloh34, Lloh35
	.loh AdrpAdd	Lloh32, Lloh33
	.loh AdrpAdd	Lloh30, Lloh31
	.loh AdrpLdr	Lloh28, Lloh29
	.loh AdrpLdr	Lloh104, Lloh105
	.loh AdrpLdr	Lloh102, Lloh103
	.loh AdrpAdd	Lloh100, Lloh101
	.loh AdrpLdr	Lloh110, Lloh111
	.loh AdrpAdrp	Lloh108, Lloh110
	.loh AdrpLdr	Lloh108, Lloh109
	.loh AdrpLdr	Lloh106, Lloh107
	.loh AdrpLdr	Lloh114, Lloh115
	.loh AdrpLdr	Lloh112, Lloh113
	.loh AdrpLdr	Lloh116, Lloh117
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function colorFromDict
_colorFromDict:                         ; @colorFromDict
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
	bl	_objc_retain
	mov	x19, x0
Lloh118:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.114@PAGE
Lloh119:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_.114@PAGEOFF]
	cbz	x0, LBB4_2
; %bb.1:
Lloh120:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh121:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
Lloh122:
	adrp	x2, l__unnamed_cfstring_.221@PAGE
Lloh123:
	add	x2, x2, l__unnamed_cfstring_.221@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh124:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.69@PAGE
Lloh125:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.69@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov.16b	v8, v0
Lloh126:
	adrp	x2, l__unnamed_cfstring_.224@PAGE
Lloh127:
	add	x2, x2, l__unnamed_cfstring_.224@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x23
	bl	_objc_msgSend
	mov.16b	v9, v0
Lloh128:
	adrp	x2, l__unnamed_cfstring_.227@PAGE
Lloh129:
	add	x2, x2, l__unnamed_cfstring_.227@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x1, x23
	bl	_objc_msgSend
	mov.16b	v10, v0
Lloh130:
	adrp	x2, l__unnamed_cfstring_.230@PAGE
Lloh131:
	add	x2, x2, l__unnamed_cfstring_.230@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x23
	bl	_objc_msgSend
	mov.16b	v3, v0
Lloh132:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.116@PAGE
Lloh133:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.116@PAGEOFF]
	mov	x0, x21
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	b	LBB4_3
LBB4_2:
Lloh134:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.218@PAGE
Lloh135:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.218@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
LBB4_3:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp], #112            ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp4
	brk	#0xc471
Ltmp4:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh118, Lloh119
	.loh AdrpLdr	Lloh132, Lloh133
	.loh AdrpAdd	Lloh130, Lloh131
	.loh AdrpAdd	Lloh128, Lloh129
	.loh AdrpAdd	Lloh126, Lloh127
	.loh AdrpLdr	Lloh124, Lloh125
	.loh AdrpAdd	Lloh122, Lloh123
	.loh AdrpLdr	Lloh120, Lloh121
	.loh AdrpLdr	Lloh134, Lloh135
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function frameFromDict
_frameFromDict:                         ; @frameFromDict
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
	cbz	x0, LBB5_2
; %bb.1:
Lloh136:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh137:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
	bl	_objc_retain
	mov	x21, x0
Lloh138:
	adrp	x2, l__unnamed_cfstring_.233@PAGE
Lloh139:
	add	x2, x2, l__unnamed_cfstring_.233@PAGEOFF
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh140:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.69@PAGE
Lloh141:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.69@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov.16b	v8, v0
Lloh142:
	adrp	x2, l__unnamed_cfstring_.236@PAGE
Lloh143:
	add	x2, x2, l__unnamed_cfstring_.236@PAGEOFF
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x22
	bl	_objc_msgSend
	mov.16b	v9, v0
Lloh144:
	adrp	x2, l__unnamed_cfstring_.239@PAGE
Lloh145:
	add	x2, x2, l__unnamed_cfstring_.239@PAGEOFF
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x22
	bl	_objc_msgSend
	mov.16b	v10, v0
Lloh146:
	adrp	x2, l__unnamed_cfstring_.93@PAGE
Lloh147:
	add	x2, x2, l__unnamed_cfstring_.93@PAGEOFF
	mov	x0, x21
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov.16b	v11, v0
	mov	x0, x20
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	b	LBB5_3
LBB5_2:
Lloh148:
	adrp	x8, _CGRectZero@GOTPAGE
Lloh149:
	ldr	x8, [x8, _CGRectZero@GOTPAGEOFF]
	ldp	d8, d9, [x8]
	ldp	d10, d11, [x8, #16]
LBB5_3:
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp], #96             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh146, Lloh147
	.loh AdrpAdd	Lloh144, Lloh145
	.loh AdrpAdd	Lloh142, Lloh143
	.loh AdrpLdr	Lloh140, Lloh141
	.loh AdrpAdd	Lloh138, Lloh139
	.loh AdrpLdr	Lloh136, Lloh137
	.loh AdrpLdrGot	Lloh148, Lloh149
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[MWThemeManager loadDefaults]
lCPI6_0:
	.quad	0x3fd851eb851eb852              ; double 0.38
lCPI6_1:
	.quad	0x3fed1eb851eb851f              ; double 0.91000000000000003
lCPI6_2:
	.quad	0x3fd51eb851eb851f              ; double 0.33000000000000002
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[MWThemeManager loadDefaults]":       ; @"\01-[MWThemeManager loadDefaults]"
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
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.114@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.114@PAGEOFF]
Lloh150:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.116@PAGE
Lloh151:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.116@PAGEOFF]
Lloh152:
	adrp	x8, lCPI6_0@PAGE
Lloh153:
	ldr	d8, [x8, lCPI6_0@PAGEOFF]
	fmov	d0, #1.00000000
	fmov	d3, #1.00000000
	mov	x1, x22
	mov.16b	v1, v8
	mov.16b	v2, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh154:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.41@PAGE
Lloh155:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.41@PAGEOFF]
	mov	x0, x19
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.114@PAGEOFF]
Lloh156:
	adrp	x8, lCPI6_1@PAGE
Lloh157:
	ldr	d9, [x8, lCPI6_1@PAGEOFF]
	fmov	d0, #1.00000000
	fmov	d3, #1.00000000
	mov	x1, x22
	mov.16b	v1, v9
	mov.16b	v2, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh158:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.43@PAGE
Lloh159:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.43@PAGEOFF]
	mov	x0, x19
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.114@PAGEOFF]
	fmov	d1, #1.00000000
	fmov	d3, #1.00000000
	mov	x1, x22
	mov.16b	v0, v8
	mov.16b	v2, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh160:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.45@PAGE
Lloh161:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.45@PAGEOFF]
	mov	x0, x19
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.114@PAGEOFF]
	fmov	d3, #1.00000000
	mov	x1, x22
	mov.16b	v0, v9
	mov.16b	v1, v9
	mov.16b	v2, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh162:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh163:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.114@PAGEOFF]
Lloh164:
	adrp	x8, lCPI6_2@PAGE
Lloh165:
	ldr	d0, [x8, lCPI6_2@PAGEOFF]
	fmov	d3, #1.00000000
	mov	x1, x22
	mov.16b	v1, v0
	mov.16b	v2, v0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh166:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.49@PAGE
Lloh167:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.49@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.114@PAGEOFF]
	fmov	d0, #0.50000000
	fmov	d1, #0.50000000
	fmov	d2, #0.50000000
	fmov	d3, #0.25000000
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh168:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh169:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
	mov	x0, x19
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh170:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh171:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
	fmov	d0, #4.00000000
	fmov	d1, #4.00000000
	fmov	d2, #16.00000000
	fmov	d3, #16.00000000
	mov	x0, x19
	bl	_objc_msgSend
Lloh172:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.58@PAGE
Lloh173:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.58@PAGEOFF]
	fmov	d0, #28.00000000
	fmov	d1, #4.00000000
	fmov	d2, #16.00000000
	fmov	d3, #16.00000000
	mov	x0, x19
	bl	_objc_msgSend
Lloh174:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.60@PAGE
Lloh175:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.60@PAGEOFF]
	mov	x8, #4632515166703976448        ; =0x404a000000000000
	fmov	d0, x8
	fmov	d1, #4.00000000
	fmov	d2, #16.00000000
	fmov	d3, #16.00000000
	mov	x0, x19
	bl	_objc_msgSend
Lloh176:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.62@PAGE
Lloh177:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.62@PAGEOFF]
	mov	x8, #4635048441494372352        ; =0x4053000000000000
	fmov	d0, x8
	movi.2d	v1, #0000000000000000
	fmov	d2, #24.00000000
	fmov	d3, #24.00000000
	mov	x0, x19
	bl	_objc_msgSend
Lloh178:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh179:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
	mov	x8, #4631389266797133824        ; =0x4046000000000000
	fmov	d0, x8
	movi.2d	v1, #0000000000000000
	fmov	d3, #24.00000000
	mov	x0, x19
	mov.16b	v2, v0
	bl	_objc_msgSend
Lloh180:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.71@PAGE
Lloh181:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.71@PAGEOFF]
	fmov	d0, #8.00000000
	mov	x0, x19
	bl	_objc_msgSend
Lloh182:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh183:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
	fmov	d0, #8.00000000
	mov	x0, x19
	bl	_objc_msgSend
Lloh184:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.75@PAGE
Lloh185:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.75@PAGEOFF]
	fmov	d0, #8.00000000
	mov	x0, x19
	bl	_objc_msgSend
Lloh186:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh187:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
	fmov	d0, #5.00000000
	mov	x0, x19
	bl	_objc_msgSend
Lloh188:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh189:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
	mov	x0, x19
	mov	w2, #5                          ; =0x5
	bl	_objc_msgSend
Lloh190:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.86@PAGE
Lloh191:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.86@PAGEOFF]
	mov	x0, x19
	mov	w2, #5                          ; =0x5
	bl	_objc_msgSend
Lloh192:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.88@PAGE
Lloh193:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.88@PAGEOFF]
	mov	x0, x19
	mov	w2, #5                          ; =0x5
	bl	_objc_msgSend
Lloh194:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.90@PAGE
Lloh195:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.90@PAGEOFF]
	mov	x0, x19
	mov	w2, #6                          ; =0x6
	bl	_objc_msgSend
Lloh196:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.95@PAGE
Lloh197:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.95@PAGEOFF]
	fmov	d0, #24.00000000
	mov	x0, x19
	bl	_objc_msgSend
Lloh198:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.102@PAGE
Lloh199:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.102@PAGEOFF]
	fmov	d0, #12.00000000
	mov	x0, x19
	bl	_objc_msgSend
Lloh200:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.106@PAGE
Lloh201:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.106@PAGEOFF]
	mov	x8, #4636737291354636288        ; =0x4059000000000000
	fmov	d0, x8
	movi.2d	v1, #0000000000000000
	fmov	d2, #24.00000000
	fmov	d3, #24.00000000
	mov	x0, x19
	bl	_objc_msgSend
Lloh202:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.107@PAGE
Lloh203:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.107@PAGEOFF]
Lloh204:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh205:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
	bl	_objc_msgSend
	cbz	w0, LBB6_2
; %bb.1:
Lloh206:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.111@PAGE
Lloh207:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.111@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh208:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.113@PAGE
Lloh209:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.113@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x23
	bl	_objc_release
	mov	x0, x19
	mov	x1, x21
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #80               ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp5
	brk	#0xc471
Ltmp5:
	b	_objc_release
LBB6_2:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #80               ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh204, Lloh205
	.loh AdrpAdrp	Lloh202, Lloh204
	.loh AdrpLdr	Lloh202, Lloh203
	.loh AdrpLdr	Lloh200, Lloh201
	.loh AdrpLdr	Lloh198, Lloh199
	.loh AdrpLdr	Lloh196, Lloh197
	.loh AdrpLdr	Lloh194, Lloh195
	.loh AdrpLdr	Lloh192, Lloh193
	.loh AdrpLdr	Lloh190, Lloh191
	.loh AdrpLdr	Lloh188, Lloh189
	.loh AdrpLdr	Lloh186, Lloh187
	.loh AdrpLdr	Lloh184, Lloh185
	.loh AdrpLdr	Lloh182, Lloh183
	.loh AdrpLdr	Lloh180, Lloh181
	.loh AdrpLdr	Lloh178, Lloh179
	.loh AdrpLdr	Lloh176, Lloh177
	.loh AdrpLdr	Lloh174, Lloh175
	.loh AdrpLdr	Lloh172, Lloh173
	.loh AdrpLdr	Lloh170, Lloh171
	.loh AdrpLdr	Lloh168, Lloh169
	.loh AdrpLdr	Lloh166, Lloh167
	.loh AdrpLdr	Lloh164, Lloh165
	.loh AdrpLdr	Lloh162, Lloh163
	.loh AdrpLdr	Lloh160, Lloh161
	.loh AdrpLdr	Lloh158, Lloh159
	.loh AdrpLdr	Lloh156, Lloh157
	.loh AdrpLdr	Lloh154, Lloh155
	.loh AdrpLdr	Lloh152, Lloh153
	.loh AdrpAdrp	Lloh150, Lloh152
	.loh AdrpLdr	Lloh150, Lloh151
	.loh AdrpLdr	Lloh208, Lloh209
	.loh AdrpLdr	Lloh206, Lloh207
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager closeButtonColor]
"-[MWThemeManager closeButtonColor]":   ; @"\01-[MWThemeManager closeButtonColor]"
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #8]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager setCloseButtonColor:]
"-[MWThemeManager setCloseButtonColor:]": ; @"\01-[MWThemeManager setCloseButtonColor:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
	add	x0, x0, #8
	b	_objc_storeStrong
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager minButtonColor]
"-[MWThemeManager minButtonColor]":     ; @"\01-[MWThemeManager minButtonColor]"
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #16]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager setMinButtonColor:]
"-[MWThemeManager setMinButtonColor:]": ; @"\01-[MWThemeManager setMinButtonColor:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
	add	x0, x0, #16
	b	_objc_storeStrong
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager maxButtonColor]
"-[MWThemeManager maxButtonColor]":     ; @"\01-[MWThemeManager maxButtonColor]"
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #24]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager setMaxButtonColor:]
"-[MWThemeManager setMaxButtonColor:]": ; @"\01-[MWThemeManager setMaxButtonColor:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
	add	x0, x0, #24
	b	_objc_storeStrong
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager titleBarColor]
"-[MWThemeManager titleBarColor]":      ; @"\01-[MWThemeManager titleBarColor]"
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #32]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager setTitleBarColor:]
"-[MWThemeManager setTitleBarColor:]":  ; @"\01-[MWThemeManager setTitleBarColor:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
	add	x0, x0, #32
	b	_objc_storeStrong
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager titleLabelColor]
"-[MWThemeManager titleLabelColor]":    ; @"\01-[MWThemeManager titleLabelColor]"
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #40]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager setTitleLabelColor:]
"-[MWThemeManager setTitleLabelColor:]": ; @"\01-[MWThemeManager setTitleLabelColor:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
	add	x0, x0, #40
	b	_objc_storeStrong
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager stretchButtonColor]
"-[MWThemeManager stretchButtonColor]": ; @"\01-[MWThemeManager stretchButtonColor]"
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #48]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager setStretchButtonColor:]
"-[MWThemeManager setStretchButtonColor:]": ; @"\01-[MWThemeManager setStretchButtonColor:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
	add	x0, x0, #48
	b	_objc_storeStrong
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager closeButtonFrame]
"-[MWThemeManager closeButtonFrame]":   ; @"\01-[MWThemeManager closeButtonFrame]"
	.cfi_startproc
; %bb.0:
	ldp	d0, d1, [x0, #136]
	ldp	d2, d3, [x0, #152]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager setCloseButtonFrame:]
"-[MWThemeManager setCloseButtonFrame:]": ; @"\01-[MWThemeManager setCloseButtonFrame:]"
	.cfi_startproc
; %bb.0:
	stp	d0, d1, [x0, #136]
	stp	d2, d3, [x0, #152]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager minButtonFrame]
"-[MWThemeManager minButtonFrame]":     ; @"\01-[MWThemeManager minButtonFrame]"
	.cfi_startproc
; %bb.0:
	ldp	d0, d1, [x0, #168]
	ldp	d2, d3, [x0, #184]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager setMinButtonFrame:]
"-[MWThemeManager setMinButtonFrame:]": ; @"\01-[MWThemeManager setMinButtonFrame:]"
	.cfi_startproc
; %bb.0:
	stp	d0, d1, [x0, #168]
	stp	d2, d3, [x0, #184]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager maxButtonFrame]
"-[MWThemeManager maxButtonFrame]":     ; @"\01-[MWThemeManager maxButtonFrame]"
	.cfi_startproc
; %bb.0:
	ldp	d0, d1, [x0, #200]
	ldp	d2, d3, [x0, #216]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager setMaxButtonFrame:]
"-[MWThemeManager setMaxButtonFrame:]": ; @"\01-[MWThemeManager setMaxButtonFrame:]"
	.cfi_startproc
; %bb.0:
	stp	d0, d1, [x0, #200]
	stp	d2, d3, [x0, #216]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager stretchButtonFrame]
"-[MWThemeManager stretchButtonFrame]": ; @"\01-[MWThemeManager stretchButtonFrame]"
	.cfi_startproc
; %bb.0:
	ldp	d0, d1, [x0, #232]
	ldp	d2, d3, [x0, #248]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager setStretchButtonFrame:]
"-[MWThemeManager setStretchButtonFrame:]": ; @"\01-[MWThemeManager setStretchButtonFrame:]"
	.cfi_startproc
; %bb.0:
	stp	d0, d1, [x0, #232]
	stp	d2, d3, [x0, #248]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager titleLabelFrame]
"-[MWThemeManager titleLabelFrame]":    ; @"\01-[MWThemeManager titleLabelFrame]"
	.cfi_startproc
; %bb.0:
	ldp	d0, d1, [x0, #264]
	ldp	d2, d3, [x0, #280]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager setTitleLabelFrame:]
"-[MWThemeManager setTitleLabelFrame:]": ; @"\01-[MWThemeManager setTitleLabelFrame:]"
	.cfi_startproc
; %bb.0:
	stp	d0, d1, [x0, #264]
	stp	d2, d3, [x0, #280]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager closeButtonCornerRadius]
"-[MWThemeManager closeButtonCornerRadius]": ; @"\01-[MWThemeManager closeButtonCornerRadius]"
	.cfi_startproc
; %bb.0:
	ldr	d0, [x0, #56]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager setCloseButtonCornerRadius:]
"-[MWThemeManager setCloseButtonCornerRadius:]": ; @"\01-[MWThemeManager setCloseButtonCornerRadius:]"
	.cfi_startproc
; %bb.0:
	str	d0, [x0, #56]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager minButtonCornerRadius]
"-[MWThemeManager minButtonCornerRadius]": ; @"\01-[MWThemeManager minButtonCornerRadius]"
	.cfi_startproc
; %bb.0:
	ldr	d0, [x0, #64]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager setMinButtonCornerRadius:]
"-[MWThemeManager setMinButtonCornerRadius:]": ; @"\01-[MWThemeManager setMinButtonCornerRadius:]"
	.cfi_startproc
; %bb.0:
	str	d0, [x0, #64]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager maxButtonCornerRadius]
"-[MWThemeManager maxButtonCornerRadius]": ; @"\01-[MWThemeManager maxButtonCornerRadius]"
	.cfi_startproc
; %bb.0:
	ldr	d0, [x0, #72]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager setMaxButtonCornerRadius:]
"-[MWThemeManager setMaxButtonCornerRadius:]": ; @"\01-[MWThemeManager setMaxButtonCornerRadius:]"
	.cfi_startproc
; %bb.0:
	str	d0, [x0, #72]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager stretchButtonCornerRadius]
"-[MWThemeManager stretchButtonCornerRadius]": ; @"\01-[MWThemeManager stretchButtonCornerRadius]"
	.cfi_startproc
; %bb.0:
	ldr	d0, [x0, #80]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager setStretchButtonCornerRadius:]
"-[MWThemeManager setStretchButtonCornerRadius:]": ; @"\01-[MWThemeManager setStretchButtonCornerRadius:]"
	.cfi_startproc
; %bb.0:
	str	d0, [x0, #80]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager closeButtonAnchor]
"-[MWThemeManager closeButtonAnchor]":  ; @"\01-[MWThemeManager closeButtonAnchor]"
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #88]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager setCloseButtonAnchor:]
"-[MWThemeManager setCloseButtonAnchor:]": ; @"\01-[MWThemeManager setCloseButtonAnchor:]"
	.cfi_startproc
; %bb.0:
	str	x2, [x0, #88]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager minButtonAnchor]
"-[MWThemeManager minButtonAnchor]":    ; @"\01-[MWThemeManager minButtonAnchor]"
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #96]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager setMinButtonAnchor:]
"-[MWThemeManager setMinButtonAnchor:]": ; @"\01-[MWThemeManager setMinButtonAnchor:]"
	.cfi_startproc
; %bb.0:
	str	x2, [x0, #96]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager maxButtonAnchor]
"-[MWThemeManager maxButtonAnchor]":    ; @"\01-[MWThemeManager maxButtonAnchor]"
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #104]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager setMaxButtonAnchor:]
"-[MWThemeManager setMaxButtonAnchor:]": ; @"\01-[MWThemeManager setMaxButtonAnchor:]"
	.cfi_startproc
; %bb.0:
	str	x2, [x0, #104]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager stretchButtonAnchor]
"-[MWThemeManager stretchButtonAnchor]": ; @"\01-[MWThemeManager stretchButtonAnchor]"
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #112]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager setStretchButtonAnchor:]
"-[MWThemeManager setStretchButtonAnchor:]": ; @"\01-[MWThemeManager setStretchButtonAnchor:]"
	.cfi_startproc
; %bb.0:
	str	x2, [x0, #112]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager titleBarHeight]
"-[MWThemeManager titleBarHeight]":     ; @"\01-[MWThemeManager titleBarHeight]"
	.cfi_startproc
; %bb.0:
	ldr	d0, [x0, #120]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager setTitleBarHeight:]
"-[MWThemeManager setTitleBarHeight:]": ; @"\01-[MWThemeManager setTitleBarHeight:]"
	.cfi_startproc
; %bb.0:
	str	d0, [x0, #120]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager titleLabelFontSize]
"-[MWThemeManager titleLabelFontSize]": ; @"\01-[MWThemeManager titleLabelFontSize]"
	.cfi_startproc
; %bb.0:
	ldr	d0, [x0, #128]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager setTitleLabelFontSize:]
"-[MWThemeManager setTitleLabelFontSize:]": ; @"\01-[MWThemeManager setTitleLabelFontSize:]"
	.cfi_startproc
; %bb.0:
	str	d0, [x0, #128]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager sizeChangerFrame]
"-[MWThemeManager sizeChangerFrame]":   ; @"\01-[MWThemeManager sizeChangerFrame]"
	.cfi_startproc
; %bb.0:
	ldp	d0, d1, [x0, #296]
	ldp	d2, d3, [x0, #312]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager setSizeChangerFrame:]
"-[MWThemeManager setSizeChangerFrame:]": ; @"\01-[MWThemeManager setSizeChangerFrame:]"
	.cfi_startproc
; %bb.0:
	stp	d0, d1, [x0, #296]
	stp	d2, d3, [x0, #312]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[MWThemeManager .cxx_destruct]
"-[MWThemeManager .cxx_destruct]":      ; @"\01-[MWThemeManager .cxx_destruct]"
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
	add	x0, x0, #48
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
	add	x0, x19, #40
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
	add	x0, x19, #32
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
	add	x0, x19, #24
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
	add	x0, x19, #16
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
	add	x0, x19, #8
	mov	x1, #0                          ; =0x0
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp6
	brk	#0xc471
Ltmp6:
	b	_objc_storeStrong
	.cfi_endproc
                                        ; -- End function
.zerofill __DATA,__bss,_sharedInstance.instance,8,3 ; @sharedInstance.instance
.zerofill __DATA,__bss,_sharedInstance.onceToken,8,3 ; @sharedInstance.onceToken
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_:                  ; @OBJC_METH_VAR_NAME_
	.asciz	"reload"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"v8@?0"

l_OBJC_LAYOUT_BITMAP_:                  ; @OBJC_LAYOUT_BITMAP_
	.space	1

	.private_extern	"___block_descriptor_40_e5_v8?0l" ; @"__block_descriptor_40_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_40_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_40_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_40_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	40                              ; 0x28
	.quad	l_.str
	.quad	l_OBJC_LAYOUT_BITMAP_

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1:                ; @OBJC_METH_VAR_NAME_.1
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.2
_OBJC_SELECTOR_REFERENCES_.2:
	.quad	l_OBJC_METH_VAR_NAME_.1

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.3"
_OBJC_CLASSLIST_REFERENCES_$_.3:
	.quad	_OBJC_CLASS_$_UITraitCollection

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.4:                ; @OBJC_METH_VAR_NAME_.4
	.asciz	"currentTraitCollection"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.5
_OBJC_SELECTOR_REFERENCES_.5:
	.quad	l_OBJC_METH_VAR_NAME_.4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.6:                ; @OBJC_METH_VAR_NAME_.6
	.asciz	"userInterfaceStyle"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.7
_OBJC_SELECTOR_REFERENCES_.7:
	.quad	l_OBJC_METH_VAR_NAME_.6

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.8"
_OBJC_CLASSLIST_REFERENCES_$_.8:
	.quad	_OBJC_CLASS_$_NSDictionary

	.section	__TEXT,__cstring,cstring_literals
l_.str.9:                               ; @.str.9
	.asciz	"/var/mobile/Library/Preferences/com.milkyway.reborn.theme.plist"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.9
	.quad	63                              ; 0x3f

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.10:               ; @OBJC_METH_VAR_NAME_.10
	.asciz	"dictionaryWithContentsOfFile:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.11
_OBJC_SELECTOR_REFERENCES_.11:
	.quad	l_OBJC_METH_VAR_NAME_.10

	.section	__TEXT,__cstring,cstring_literals
l_.str.13:                              ; @.str.13
	.asciz	"/var/mobile/Library/Preferences/com.milkyway.reborn.theme.default.plist"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.14
l__unnamed_cfstring_.14:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.13
	.quad	71                              ; 0x47

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.15:               ; @OBJC_METH_VAR_NAME_.15
	.asciz	"loadDefaults"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.16
_OBJC_SELECTOR_REFERENCES_.16:
	.quad	l_OBJC_METH_VAR_NAME_.15

	.section	__TEXT,__cstring,cstring_literals
l_.str.18:                              ; @.str.18
	.asciz	"CloseButton"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.19
l__unnamed_cfstring_.19:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.18
	.quad	11                              ; 0xb

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.20:               ; @OBJC_METH_VAR_NAME_.20
	.asciz	"objectForKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.21
_OBJC_SELECTOR_REFERENCES_.21:
	.quad	l_OBJC_METH_VAR_NAME_.20

	.section	__TEXT,__cstring,cstring_literals
l_.str.23:                              ; @.str.23
	.asciz	"MinButton"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.24
l__unnamed_cfstring_.24:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.23
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.26:                              ; @.str.26
	.asciz	"MaxButton"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.27
l__unnamed_cfstring_.27:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.26
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.29:                              ; @.str.29
	.asciz	"StretchButton"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.30
l__unnamed_cfstring_.30:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.29
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.32:                              ; @.str.32
	.asciz	"TitleBar"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.33
l__unnamed_cfstring_.33:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.32
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.35:                              ; @.str.35
	.asciz	"TitleLabel"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.36
l__unnamed_cfstring_.36:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.35
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.38:                              ; @.str.38
	.asciz	"Color"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.39
l__unnamed_cfstring_.39:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.38
	.quad	5                               ; 0x5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.40:               ; @OBJC_METH_VAR_NAME_.40
	.asciz	"setCloseButtonColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.41
_OBJC_SELECTOR_REFERENCES_.41:
	.quad	l_OBJC_METH_VAR_NAME_.40

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.42:               ; @OBJC_METH_VAR_NAME_.42
	.asciz	"setMinButtonColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.43
_OBJC_SELECTOR_REFERENCES_.43:
	.quad	l_OBJC_METH_VAR_NAME_.42

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.44:               ; @OBJC_METH_VAR_NAME_.44
	.asciz	"setMaxButtonColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.45
_OBJC_SELECTOR_REFERENCES_.45:
	.quad	l_OBJC_METH_VAR_NAME_.44

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.46:               ; @OBJC_METH_VAR_NAME_.46
	.asciz	"setTitleBarColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.47
_OBJC_SELECTOR_REFERENCES_.47:
	.quad	l_OBJC_METH_VAR_NAME_.46

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.48:               ; @OBJC_METH_VAR_NAME_.48
	.asciz	"setTitleLabelColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.49
_OBJC_SELECTOR_REFERENCES_.49:
	.quad	l_OBJC_METH_VAR_NAME_.48

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.50:               ; @OBJC_METH_VAR_NAME_.50
	.asciz	"setStretchButtonColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.51
_OBJC_SELECTOR_REFERENCES_.51:
	.quad	l_OBJC_METH_VAR_NAME_.50

	.section	__TEXT,__cstring,cstring_literals
l_.str.53:                              ; @.str.53
	.asciz	"Frame"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.54
l__unnamed_cfstring_.54:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.53
	.quad	5                               ; 0x5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.55:               ; @OBJC_METH_VAR_NAME_.55
	.asciz	"setCloseButtonFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.56
_OBJC_SELECTOR_REFERENCES_.56:
	.quad	l_OBJC_METH_VAR_NAME_.55

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.57:               ; @OBJC_METH_VAR_NAME_.57
	.asciz	"setMinButtonFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.58
_OBJC_SELECTOR_REFERENCES_.58:
	.quad	l_OBJC_METH_VAR_NAME_.57

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.59:               ; @OBJC_METH_VAR_NAME_.59
	.asciz	"setMaxButtonFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.60
_OBJC_SELECTOR_REFERENCES_.60:
	.quad	l_OBJC_METH_VAR_NAME_.59

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.61:               ; @OBJC_METH_VAR_NAME_.61
	.asciz	"setStretchButtonFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.62
_OBJC_SELECTOR_REFERENCES_.62:
	.quad	l_OBJC_METH_VAR_NAME_.61

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.63:               ; @OBJC_METH_VAR_NAME_.63
	.asciz	"setTitleLabelFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.64
_OBJC_SELECTOR_REFERENCES_.64:
	.quad	l_OBJC_METH_VAR_NAME_.63

	.section	__TEXT,__cstring,cstring_literals
l_.str.66:                              ; @.str.66
	.asciz	"CornerRadius"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.67
l__unnamed_cfstring_.67:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.66
	.quad	12                              ; 0xc

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.68:               ; @OBJC_METH_VAR_NAME_.68
	.asciz	"doubleValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.69
_OBJC_SELECTOR_REFERENCES_.69:
	.quad	l_OBJC_METH_VAR_NAME_.68

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.70:               ; @OBJC_METH_VAR_NAME_.70
	.asciz	"setCloseButtonCornerRadius:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.71
_OBJC_SELECTOR_REFERENCES_.71:
	.quad	l_OBJC_METH_VAR_NAME_.70

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.72:               ; @OBJC_METH_VAR_NAME_.72
	.asciz	"setMinButtonCornerRadius:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.73
_OBJC_SELECTOR_REFERENCES_.73:
	.quad	l_OBJC_METH_VAR_NAME_.72

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.74:               ; @OBJC_METH_VAR_NAME_.74
	.asciz	"setMaxButtonCornerRadius:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.75
_OBJC_SELECTOR_REFERENCES_.75:
	.quad	l_OBJC_METH_VAR_NAME_.74

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.76:               ; @OBJC_METH_VAR_NAME_.76
	.asciz	"setStretchButtonCornerRadius:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.77
_OBJC_SELECTOR_REFERENCES_.77:
	.quad	l_OBJC_METH_VAR_NAME_.76

	.section	__TEXT,__cstring,cstring_literals
l_.str.79:                              ; @.str.79
	.asciz	"RightAnchor"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.80
l__unnamed_cfstring_.80:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.79
	.quad	11                              ; 0xb

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.81:               ; @OBJC_METH_VAR_NAME_.81
	.asciz	"boolValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.82
_OBJC_SELECTOR_REFERENCES_.82:
	.quad	l_OBJC_METH_VAR_NAME_.81

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.83:               ; @OBJC_METH_VAR_NAME_.83
	.asciz	"setCloseButtonAnchor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.84
_OBJC_SELECTOR_REFERENCES_.84:
	.quad	l_OBJC_METH_VAR_NAME_.83

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.85:               ; @OBJC_METH_VAR_NAME_.85
	.asciz	"setMinButtonAnchor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.86
_OBJC_SELECTOR_REFERENCES_.86:
	.quad	l_OBJC_METH_VAR_NAME_.85

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.87:               ; @OBJC_METH_VAR_NAME_.87
	.asciz	"setMaxButtonAnchor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.88
_OBJC_SELECTOR_REFERENCES_.88:
	.quad	l_OBJC_METH_VAR_NAME_.87

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.89:               ; @OBJC_METH_VAR_NAME_.89
	.asciz	"setStretchButtonAnchor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.90
_OBJC_SELECTOR_REFERENCES_.90:
	.quad	l_OBJC_METH_VAR_NAME_.89

	.section	__TEXT,__cstring,cstring_literals
l_.str.92:                              ; @.str.92
	.asciz	"Height"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.93
l__unnamed_cfstring_.93:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.92
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.94:               ; @OBJC_METH_VAR_NAME_.94
	.asciz	"setTitleBarHeight:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.95
_OBJC_SELECTOR_REFERENCES_.95:
	.quad	l_OBJC_METH_VAR_NAME_.94

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.96:               ; @OBJC_METH_VAR_NAME_.96
	.asciz	"titleBarHeight"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.97
_OBJC_SELECTOR_REFERENCES_.97:
	.quad	l_OBJC_METH_VAR_NAME_.96

	.section	__TEXT,__cstring,cstring_literals
l_.str.99:                              ; @.str.99
	.asciz	"FontSize"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.100
l__unnamed_cfstring_.100:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.99
	.quad	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.101:              ; @OBJC_METH_VAR_NAME_.101
	.asciz	"setTitleLabelFontSize:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.102
_OBJC_SELECTOR_REFERENCES_.102:
	.quad	l_OBJC_METH_VAR_NAME_.101

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.103:              ; @OBJC_METH_VAR_NAME_.103
	.asciz	"titleLabelFontSize"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.104
_OBJC_SELECTOR_REFERENCES_.104:
	.quad	l_OBJC_METH_VAR_NAME_.103

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.105:              ; @OBJC_METH_VAR_NAME_.105
	.asciz	"setSizeChangerFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.106
_OBJC_SELECTOR_REFERENCES_.106:
	.quad	l_OBJC_METH_VAR_NAME_.105

	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_MWThemeManager    ; @"OBJC_CLASS_$_MWThemeManager"
	.p2align	3, 0x0
_OBJC_CLASS_$_MWThemeManager:
	.quad	_OBJC_METACLASS_$_MWThemeManager@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_NSObject@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_MWThemeManager@AUTH(da,25080,addr)

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.107"
_OBJC_CLASSLIST_REFERENCES_$_.107:
	.quad	_OBJC_CLASS_$_MWThemeManager

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.108:              ; @OBJC_METH_VAR_NAME_.108
	.asciz	"isDarkMode"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.109
_OBJC_SELECTOR_REFERENCES_.109:
	.quad	l_OBJC_METH_VAR_NAME_.108

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.110:              ; @OBJC_METH_VAR_NAME_.110
	.asciz	"titleBarColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.111
_OBJC_SELECTOR_REFERENCES_.111:
	.quad	l_OBJC_METH_VAR_NAME_.110

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.112:              ; @OBJC_METH_VAR_NAME_.112
	.asciz	"titleLabelColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.113
_OBJC_SELECTOR_REFERENCES_.113:
	.quad	l_OBJC_METH_VAR_NAME_.112

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.114"
_OBJC_CLASSLIST_REFERENCES_$_.114:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.115:              ; @OBJC_METH_VAR_NAME_.115
	.asciz	"colorWithRed:green:blue:alpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.116
_OBJC_SELECTOR_REFERENCES_.116:
	.quad	l_OBJC_METH_VAR_NAME_.115

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_:                     ; @OBJC_CLASS_NAME_
	.asciz	"MWThemeManager"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.117:              ; @OBJC_METH_VAR_NAME_.117
	.asciz	"sharedInstance"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_:                  ; @OBJC_METH_VAR_TYPE_
	.asciz	"@16@0:8"

l_OBJC_METH_VAR_TYPE_.118:              ; @OBJC_METH_VAR_TYPE_.118
	.asciz	"B16@0:8"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_CLASS_METHODS_MWThemeManager"
__OBJC_$_CLASS_METHODS_MWThemeManager:
	.long	24                              ; 0x18
	.long	2                               ; 0x2
	.quad	l_OBJC_METH_VAR_NAME_.117
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"+[MWThemeManager sharedInstance]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.108
	.quad	l_OBJC_METH_VAR_TYPE_.118
	.quad	"+[MWThemeManager isDarkMode]"@AUTH(ia,0,addr)

	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_MWThemeManager"
__OBJC_METACLASS_RO_$_MWThemeManager:
	.long	389                             ; 0x185
	.long	40                              ; 0x28
	.long	40                              ; 0x28
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_
	.quad	__OBJC_$_CLASS_METHODS_MWThemeManager@AUTH(da,49936,addr)
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_METACLASS_$_MWThemeManager ; @"OBJC_METACLASS_$_MWThemeManager"
	.p2align	3, 0x0
_OBJC_METACLASS_$_MWThemeManager:
	.quad	_OBJC_METACLASS_$_NSObject@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_NSObject@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_MWThemeManager@AUTH(da,25080,addr)

	.section	__TEXT,__cstring,cstring_literals
l_OBJC_LAYOUT_BITMAP_.120:              ; @OBJC_LAYOUT_BITMAP_.120
	.asciz	"\006"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.121:              ; @OBJC_METH_VAR_TYPE_.121
	.asciz	"v16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.122:              ; @OBJC_METH_VAR_NAME_.122
	.asciz	"closeButtonColor"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.123:              ; @OBJC_METH_VAR_TYPE_.123
	.asciz	"v24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.124:              ; @OBJC_METH_VAR_NAME_.124
	.asciz	"minButtonColor"

l_OBJC_METH_VAR_NAME_.125:              ; @OBJC_METH_VAR_NAME_.125
	.asciz	"maxButtonColor"

l_OBJC_METH_VAR_NAME_.126:              ; @OBJC_METH_VAR_NAME_.126
	.asciz	"stretchButtonColor"

l_OBJC_METH_VAR_NAME_.127:              ; @OBJC_METH_VAR_NAME_.127
	.asciz	"closeButtonFrame"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.128:              ; @OBJC_METH_VAR_TYPE_.128
	.asciz	"{CGRect={CGPoint=dd}{CGSize=dd}}16@0:8"

l_OBJC_METH_VAR_TYPE_.129:              ; @OBJC_METH_VAR_TYPE_.129
	.asciz	"v48@0:8{CGRect={CGPoint=dd}{CGSize=dd}}16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.130:              ; @OBJC_METH_VAR_NAME_.130
	.asciz	"minButtonFrame"

l_OBJC_METH_VAR_NAME_.131:              ; @OBJC_METH_VAR_NAME_.131
	.asciz	"maxButtonFrame"

l_OBJC_METH_VAR_NAME_.132:              ; @OBJC_METH_VAR_NAME_.132
	.asciz	"stretchButtonFrame"

l_OBJC_METH_VAR_NAME_.133:              ; @OBJC_METH_VAR_NAME_.133
	.asciz	"titleLabelFrame"

l_OBJC_METH_VAR_NAME_.134:              ; @OBJC_METH_VAR_NAME_.134
	.asciz	"closeButtonCornerRadius"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.135:              ; @OBJC_METH_VAR_TYPE_.135
	.asciz	"d16@0:8"

l_OBJC_METH_VAR_TYPE_.136:              ; @OBJC_METH_VAR_TYPE_.136
	.asciz	"v24@0:8d16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.137:              ; @OBJC_METH_VAR_NAME_.137
	.asciz	"minButtonCornerRadius"

l_OBJC_METH_VAR_NAME_.138:              ; @OBJC_METH_VAR_NAME_.138
	.asciz	"maxButtonCornerRadius"

l_OBJC_METH_VAR_NAME_.139:              ; @OBJC_METH_VAR_NAME_.139
	.asciz	"stretchButtonCornerRadius"

l_OBJC_METH_VAR_NAME_.140:              ; @OBJC_METH_VAR_NAME_.140
	.asciz	"closeButtonAnchor"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.141:              ; @OBJC_METH_VAR_TYPE_.141
	.asciz	"q16@0:8"

l_OBJC_METH_VAR_TYPE_.142:              ; @OBJC_METH_VAR_TYPE_.142
	.asciz	"v24@0:8q16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.143:              ; @OBJC_METH_VAR_NAME_.143
	.asciz	"minButtonAnchor"

l_OBJC_METH_VAR_NAME_.144:              ; @OBJC_METH_VAR_NAME_.144
	.asciz	"maxButtonAnchor"

l_OBJC_METH_VAR_NAME_.145:              ; @OBJC_METH_VAR_NAME_.145
	.asciz	"stretchButtonAnchor"

l_OBJC_METH_VAR_NAME_.146:              ; @OBJC_METH_VAR_NAME_.146
	.asciz	"sizeChangerFrame"

l_OBJC_METH_VAR_NAME_.147:              ; @OBJC_METH_VAR_NAME_.147
	.asciz	".cxx_destruct"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_MWThemeManager"
__OBJC_$_INSTANCE_METHODS_MWThemeManager:
	.long	24                              ; 0x18
	.long	47                              ; 0x2f
	.quad	l_OBJC_METH_VAR_NAME_
	.quad	l_OBJC_METH_VAR_TYPE_.121
	.quad	"-[MWThemeManager reload]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.15
	.quad	l_OBJC_METH_VAR_TYPE_.121
	.quad	"-[MWThemeManager loadDefaults]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.122
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWThemeManager closeButtonColor]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.40
	.quad	l_OBJC_METH_VAR_TYPE_.123
	.quad	"-[MWThemeManager setCloseButtonColor:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.124
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWThemeManager minButtonColor]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.42
	.quad	l_OBJC_METH_VAR_TYPE_.123
	.quad	"-[MWThemeManager setMinButtonColor:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.125
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWThemeManager maxButtonColor]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.44
	.quad	l_OBJC_METH_VAR_TYPE_.123
	.quad	"-[MWThemeManager setMaxButtonColor:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.110
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWThemeManager titleBarColor]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.46
	.quad	l_OBJC_METH_VAR_TYPE_.123
	.quad	"-[MWThemeManager setTitleBarColor:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.112
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWThemeManager titleLabelColor]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.48
	.quad	l_OBJC_METH_VAR_TYPE_.123
	.quad	"-[MWThemeManager setTitleLabelColor:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.126
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[MWThemeManager stretchButtonColor]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.50
	.quad	l_OBJC_METH_VAR_TYPE_.123
	.quad	"-[MWThemeManager setStretchButtonColor:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.127
	.quad	l_OBJC_METH_VAR_TYPE_.128
	.quad	"-[MWThemeManager closeButtonFrame]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.55
	.quad	l_OBJC_METH_VAR_TYPE_.129
	.quad	"-[MWThemeManager setCloseButtonFrame:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.130
	.quad	l_OBJC_METH_VAR_TYPE_.128
	.quad	"-[MWThemeManager minButtonFrame]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.57
	.quad	l_OBJC_METH_VAR_TYPE_.129
	.quad	"-[MWThemeManager setMinButtonFrame:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.131
	.quad	l_OBJC_METH_VAR_TYPE_.128
	.quad	"-[MWThemeManager maxButtonFrame]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.59
	.quad	l_OBJC_METH_VAR_TYPE_.129
	.quad	"-[MWThemeManager setMaxButtonFrame:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.132
	.quad	l_OBJC_METH_VAR_TYPE_.128
	.quad	"-[MWThemeManager stretchButtonFrame]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.61
	.quad	l_OBJC_METH_VAR_TYPE_.129
	.quad	"-[MWThemeManager setStretchButtonFrame:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.133
	.quad	l_OBJC_METH_VAR_TYPE_.128
	.quad	"-[MWThemeManager titleLabelFrame]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.63
	.quad	l_OBJC_METH_VAR_TYPE_.129
	.quad	"-[MWThemeManager setTitleLabelFrame:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.134
	.quad	l_OBJC_METH_VAR_TYPE_.135
	.quad	"-[MWThemeManager closeButtonCornerRadius]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.70
	.quad	l_OBJC_METH_VAR_TYPE_.136
	.quad	"-[MWThemeManager setCloseButtonCornerRadius:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.137
	.quad	l_OBJC_METH_VAR_TYPE_.135
	.quad	"-[MWThemeManager minButtonCornerRadius]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.72
	.quad	l_OBJC_METH_VAR_TYPE_.136
	.quad	"-[MWThemeManager setMinButtonCornerRadius:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.138
	.quad	l_OBJC_METH_VAR_TYPE_.135
	.quad	"-[MWThemeManager maxButtonCornerRadius]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.74
	.quad	l_OBJC_METH_VAR_TYPE_.136
	.quad	"-[MWThemeManager setMaxButtonCornerRadius:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.139
	.quad	l_OBJC_METH_VAR_TYPE_.135
	.quad	"-[MWThemeManager stretchButtonCornerRadius]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.76
	.quad	l_OBJC_METH_VAR_TYPE_.136
	.quad	"-[MWThemeManager setStretchButtonCornerRadius:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.140
	.quad	l_OBJC_METH_VAR_TYPE_.141
	.quad	"-[MWThemeManager closeButtonAnchor]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.83
	.quad	l_OBJC_METH_VAR_TYPE_.142
	.quad	"-[MWThemeManager setCloseButtonAnchor:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.143
	.quad	l_OBJC_METH_VAR_TYPE_.141
	.quad	"-[MWThemeManager minButtonAnchor]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.85
	.quad	l_OBJC_METH_VAR_TYPE_.142
	.quad	"-[MWThemeManager setMinButtonAnchor:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.144
	.quad	l_OBJC_METH_VAR_TYPE_.141
	.quad	"-[MWThemeManager maxButtonAnchor]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.87
	.quad	l_OBJC_METH_VAR_TYPE_.142
	.quad	"-[MWThemeManager setMaxButtonAnchor:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.145
	.quad	l_OBJC_METH_VAR_TYPE_.141
	.quad	"-[MWThemeManager stretchButtonAnchor]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.89
	.quad	l_OBJC_METH_VAR_TYPE_.142
	.quad	"-[MWThemeManager setStretchButtonAnchor:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.96
	.quad	l_OBJC_METH_VAR_TYPE_.135
	.quad	"-[MWThemeManager titleBarHeight]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.94
	.quad	l_OBJC_METH_VAR_TYPE_.136
	.quad	"-[MWThemeManager setTitleBarHeight:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.103
	.quad	l_OBJC_METH_VAR_TYPE_.135
	.quad	"-[MWThemeManager titleLabelFontSize]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.101
	.quad	l_OBJC_METH_VAR_TYPE_.136
	.quad	"-[MWThemeManager setTitleLabelFontSize:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.146
	.quad	l_OBJC_METH_VAR_TYPE_.128
	.quad	"-[MWThemeManager sizeChangerFrame]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.105
	.quad	l_OBJC_METH_VAR_TYPE_.129
	.quad	"-[MWThemeManager setSizeChangerFrame:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.147
	.quad	l_OBJC_METH_VAR_TYPE_.121
	.quad	"-[MWThemeManager .cxx_destruct]"@AUTH(ia,0,addr)

	.private_extern	_OBJC_IVAR_$_MWThemeManager._closeButtonColor ; @"OBJC_IVAR_$_MWThemeManager._closeButtonColor"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_MWThemeManager._closeButtonColor
	.p2align	2, 0x0
_OBJC_IVAR_$_MWThemeManager._closeButtonColor:
	.long	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.148:              ; @OBJC_METH_VAR_NAME_.148
	.asciz	"_closeButtonColor"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.149:              ; @OBJC_METH_VAR_TYPE_.149
	.asciz	"@\"UIColor\""

	.private_extern	_OBJC_IVAR_$_MWThemeManager._minButtonColor ; @"OBJC_IVAR_$_MWThemeManager._minButtonColor"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_MWThemeManager._minButtonColor
	.p2align	2, 0x0
_OBJC_IVAR_$_MWThemeManager._minButtonColor:
	.long	16                              ; 0x10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.150:              ; @OBJC_METH_VAR_NAME_.150
	.asciz	"_minButtonColor"

	.private_extern	_OBJC_IVAR_$_MWThemeManager._maxButtonColor ; @"OBJC_IVAR_$_MWThemeManager._maxButtonColor"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_MWThemeManager._maxButtonColor
	.p2align	2, 0x0
_OBJC_IVAR_$_MWThemeManager._maxButtonColor:
	.long	24                              ; 0x18

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.151:              ; @OBJC_METH_VAR_NAME_.151
	.asciz	"_maxButtonColor"

	.private_extern	_OBJC_IVAR_$_MWThemeManager._titleBarColor ; @"OBJC_IVAR_$_MWThemeManager._titleBarColor"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_MWThemeManager._titleBarColor
	.p2align	2, 0x0
_OBJC_IVAR_$_MWThemeManager._titleBarColor:
	.long	32                              ; 0x20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.152:              ; @OBJC_METH_VAR_NAME_.152
	.asciz	"_titleBarColor"

	.private_extern	_OBJC_IVAR_$_MWThemeManager._titleLabelColor ; @"OBJC_IVAR_$_MWThemeManager._titleLabelColor"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_MWThemeManager._titleLabelColor
	.p2align	2, 0x0
_OBJC_IVAR_$_MWThemeManager._titleLabelColor:
	.long	40                              ; 0x28

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.153:              ; @OBJC_METH_VAR_NAME_.153
	.asciz	"_titleLabelColor"

	.private_extern	_OBJC_IVAR_$_MWThemeManager._stretchButtonColor ; @"OBJC_IVAR_$_MWThemeManager._stretchButtonColor"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_MWThemeManager._stretchButtonColor
	.p2align	2, 0x0
_OBJC_IVAR_$_MWThemeManager._stretchButtonColor:
	.long	48                              ; 0x30

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.154:              ; @OBJC_METH_VAR_NAME_.154
	.asciz	"_stretchButtonColor"

	.private_extern	_OBJC_IVAR_$_MWThemeManager._closeButtonCornerRadius ; @"OBJC_IVAR_$_MWThemeManager._closeButtonCornerRadius"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_MWThemeManager._closeButtonCornerRadius
	.p2align	2, 0x0
_OBJC_IVAR_$_MWThemeManager._closeButtonCornerRadius:
	.long	56                              ; 0x38

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.155:              ; @OBJC_METH_VAR_NAME_.155
	.asciz	"_closeButtonCornerRadius"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.156:              ; @OBJC_METH_VAR_TYPE_.156
	.asciz	"d"

	.private_extern	_OBJC_IVAR_$_MWThemeManager._minButtonCornerRadius ; @"OBJC_IVAR_$_MWThemeManager._minButtonCornerRadius"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_MWThemeManager._minButtonCornerRadius
	.p2align	2, 0x0
_OBJC_IVAR_$_MWThemeManager._minButtonCornerRadius:
	.long	64                              ; 0x40

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.157:              ; @OBJC_METH_VAR_NAME_.157
	.asciz	"_minButtonCornerRadius"

	.private_extern	_OBJC_IVAR_$_MWThemeManager._maxButtonCornerRadius ; @"OBJC_IVAR_$_MWThemeManager._maxButtonCornerRadius"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_MWThemeManager._maxButtonCornerRadius
	.p2align	2, 0x0
_OBJC_IVAR_$_MWThemeManager._maxButtonCornerRadius:
	.long	72                              ; 0x48

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.158:              ; @OBJC_METH_VAR_NAME_.158
	.asciz	"_maxButtonCornerRadius"

	.private_extern	_OBJC_IVAR_$_MWThemeManager._stretchButtonCornerRadius ; @"OBJC_IVAR_$_MWThemeManager._stretchButtonCornerRadius"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_MWThemeManager._stretchButtonCornerRadius
	.p2align	2, 0x0
_OBJC_IVAR_$_MWThemeManager._stretchButtonCornerRadius:
	.long	80                              ; 0x50

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.159:              ; @OBJC_METH_VAR_NAME_.159
	.asciz	"_stretchButtonCornerRadius"

	.private_extern	_OBJC_IVAR_$_MWThemeManager._closeButtonAnchor ; @"OBJC_IVAR_$_MWThemeManager._closeButtonAnchor"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_MWThemeManager._closeButtonAnchor
	.p2align	2, 0x0
_OBJC_IVAR_$_MWThemeManager._closeButtonAnchor:
	.long	88                              ; 0x58

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.160:              ; @OBJC_METH_VAR_NAME_.160
	.asciz	"_closeButtonAnchor"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.161:              ; @OBJC_METH_VAR_TYPE_.161
	.asciz	"q"

	.private_extern	_OBJC_IVAR_$_MWThemeManager._minButtonAnchor ; @"OBJC_IVAR_$_MWThemeManager._minButtonAnchor"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_MWThemeManager._minButtonAnchor
	.p2align	2, 0x0
_OBJC_IVAR_$_MWThemeManager._minButtonAnchor:
	.long	96                              ; 0x60

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.162:              ; @OBJC_METH_VAR_NAME_.162
	.asciz	"_minButtonAnchor"

	.private_extern	_OBJC_IVAR_$_MWThemeManager._maxButtonAnchor ; @"OBJC_IVAR_$_MWThemeManager._maxButtonAnchor"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_MWThemeManager._maxButtonAnchor
	.p2align	2, 0x0
_OBJC_IVAR_$_MWThemeManager._maxButtonAnchor:
	.long	104                             ; 0x68

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.163:              ; @OBJC_METH_VAR_NAME_.163
	.asciz	"_maxButtonAnchor"

	.private_extern	_OBJC_IVAR_$_MWThemeManager._stretchButtonAnchor ; @"OBJC_IVAR_$_MWThemeManager._stretchButtonAnchor"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_MWThemeManager._stretchButtonAnchor
	.p2align	2, 0x0
_OBJC_IVAR_$_MWThemeManager._stretchButtonAnchor:
	.long	112                             ; 0x70

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.164:              ; @OBJC_METH_VAR_NAME_.164
	.asciz	"_stretchButtonAnchor"

	.private_extern	_OBJC_IVAR_$_MWThemeManager._titleBarHeight ; @"OBJC_IVAR_$_MWThemeManager._titleBarHeight"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_MWThemeManager._titleBarHeight
	.p2align	2, 0x0
_OBJC_IVAR_$_MWThemeManager._titleBarHeight:
	.long	120                             ; 0x78

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.165:              ; @OBJC_METH_VAR_NAME_.165
	.asciz	"_titleBarHeight"

	.private_extern	_OBJC_IVAR_$_MWThemeManager._titleLabelFontSize ; @"OBJC_IVAR_$_MWThemeManager._titleLabelFontSize"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_MWThemeManager._titleLabelFontSize
	.p2align	2, 0x0
_OBJC_IVAR_$_MWThemeManager._titleLabelFontSize:
	.long	128                             ; 0x80

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.166:              ; @OBJC_METH_VAR_NAME_.166
	.asciz	"_titleLabelFontSize"

	.private_extern	_OBJC_IVAR_$_MWThemeManager._closeButtonFrame ; @"OBJC_IVAR_$_MWThemeManager._closeButtonFrame"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_MWThemeManager._closeButtonFrame
	.p2align	2, 0x0
_OBJC_IVAR_$_MWThemeManager._closeButtonFrame:
	.long	136                             ; 0x88

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.167:              ; @OBJC_METH_VAR_NAME_.167
	.asciz	"_closeButtonFrame"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.168:              ; @OBJC_METH_VAR_TYPE_.168
	.asciz	"{CGRect=\"origin\"{CGPoint=\"x\"d\"y\"d}\"size\"{CGSize=\"width\"d\"height\"d}}"

	.private_extern	_OBJC_IVAR_$_MWThemeManager._minButtonFrame ; @"OBJC_IVAR_$_MWThemeManager._minButtonFrame"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_MWThemeManager._minButtonFrame
	.p2align	2, 0x0
_OBJC_IVAR_$_MWThemeManager._minButtonFrame:
	.long	168                             ; 0xa8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.169:              ; @OBJC_METH_VAR_NAME_.169
	.asciz	"_minButtonFrame"

	.private_extern	_OBJC_IVAR_$_MWThemeManager._maxButtonFrame ; @"OBJC_IVAR_$_MWThemeManager._maxButtonFrame"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_MWThemeManager._maxButtonFrame
	.p2align	2, 0x0
_OBJC_IVAR_$_MWThemeManager._maxButtonFrame:
	.long	200                             ; 0xc8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.170:              ; @OBJC_METH_VAR_NAME_.170
	.asciz	"_maxButtonFrame"

	.private_extern	_OBJC_IVAR_$_MWThemeManager._stretchButtonFrame ; @"OBJC_IVAR_$_MWThemeManager._stretchButtonFrame"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_MWThemeManager._stretchButtonFrame
	.p2align	2, 0x0
_OBJC_IVAR_$_MWThemeManager._stretchButtonFrame:
	.long	232                             ; 0xe8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.171:              ; @OBJC_METH_VAR_NAME_.171
	.asciz	"_stretchButtonFrame"

	.private_extern	_OBJC_IVAR_$_MWThemeManager._titleLabelFrame ; @"OBJC_IVAR_$_MWThemeManager._titleLabelFrame"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_MWThemeManager._titleLabelFrame
	.p2align	2, 0x0
_OBJC_IVAR_$_MWThemeManager._titleLabelFrame:
	.long	264                             ; 0x108

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.172:              ; @OBJC_METH_VAR_NAME_.172
	.asciz	"_titleLabelFrame"

	.private_extern	_OBJC_IVAR_$_MWThemeManager._sizeChangerFrame ; @"OBJC_IVAR_$_MWThemeManager._sizeChangerFrame"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_MWThemeManager._sizeChangerFrame
	.p2align	2, 0x0
_OBJC_IVAR_$_MWThemeManager._sizeChangerFrame:
	.long	296                             ; 0x128

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.173:              ; @OBJC_METH_VAR_NAME_.173
	.asciz	"_sizeChangerFrame"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_VARIABLES_MWThemeManager"
__OBJC_$_INSTANCE_VARIABLES_MWThemeManager:
	.long	32                              ; 0x20
	.long	22                              ; 0x16
	.quad	_OBJC_IVAR_$_MWThemeManager._closeButtonColor
	.quad	l_OBJC_METH_VAR_NAME_.148
	.quad	l_OBJC_METH_VAR_TYPE_.149
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWThemeManager._minButtonColor
	.quad	l_OBJC_METH_VAR_NAME_.150
	.quad	l_OBJC_METH_VAR_TYPE_.149
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWThemeManager._maxButtonColor
	.quad	l_OBJC_METH_VAR_NAME_.151
	.quad	l_OBJC_METH_VAR_TYPE_.149
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWThemeManager._titleBarColor
	.quad	l_OBJC_METH_VAR_NAME_.152
	.quad	l_OBJC_METH_VAR_TYPE_.149
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWThemeManager._titleLabelColor
	.quad	l_OBJC_METH_VAR_NAME_.153
	.quad	l_OBJC_METH_VAR_TYPE_.149
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWThemeManager._stretchButtonColor
	.quad	l_OBJC_METH_VAR_NAME_.154
	.quad	l_OBJC_METH_VAR_TYPE_.149
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWThemeManager._closeButtonCornerRadius
	.quad	l_OBJC_METH_VAR_NAME_.155
	.quad	l_OBJC_METH_VAR_TYPE_.156
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWThemeManager._minButtonCornerRadius
	.quad	l_OBJC_METH_VAR_NAME_.157
	.quad	l_OBJC_METH_VAR_TYPE_.156
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWThemeManager._maxButtonCornerRadius
	.quad	l_OBJC_METH_VAR_NAME_.158
	.quad	l_OBJC_METH_VAR_TYPE_.156
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWThemeManager._stretchButtonCornerRadius
	.quad	l_OBJC_METH_VAR_NAME_.159
	.quad	l_OBJC_METH_VAR_TYPE_.156
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWThemeManager._closeButtonAnchor
	.quad	l_OBJC_METH_VAR_NAME_.160
	.quad	l_OBJC_METH_VAR_TYPE_.161
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWThemeManager._minButtonAnchor
	.quad	l_OBJC_METH_VAR_NAME_.162
	.quad	l_OBJC_METH_VAR_TYPE_.161
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWThemeManager._maxButtonAnchor
	.quad	l_OBJC_METH_VAR_NAME_.163
	.quad	l_OBJC_METH_VAR_TYPE_.161
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWThemeManager._stretchButtonAnchor
	.quad	l_OBJC_METH_VAR_NAME_.164
	.quad	l_OBJC_METH_VAR_TYPE_.161
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWThemeManager._titleBarHeight
	.quad	l_OBJC_METH_VAR_NAME_.165
	.quad	l_OBJC_METH_VAR_TYPE_.156
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWThemeManager._titleLabelFontSize
	.quad	l_OBJC_METH_VAR_NAME_.166
	.quad	l_OBJC_METH_VAR_TYPE_.156
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_MWThemeManager._closeButtonFrame
	.quad	l_OBJC_METH_VAR_NAME_.167
	.quad	l_OBJC_METH_VAR_TYPE_.168
	.long	3                               ; 0x3
	.long	32                              ; 0x20
	.quad	_OBJC_IVAR_$_MWThemeManager._minButtonFrame
	.quad	l_OBJC_METH_VAR_NAME_.169
	.quad	l_OBJC_METH_VAR_TYPE_.168
	.long	3                               ; 0x3
	.long	32                              ; 0x20
	.quad	_OBJC_IVAR_$_MWThemeManager._maxButtonFrame
	.quad	l_OBJC_METH_VAR_NAME_.170
	.quad	l_OBJC_METH_VAR_TYPE_.168
	.long	3                               ; 0x3
	.long	32                              ; 0x20
	.quad	_OBJC_IVAR_$_MWThemeManager._stretchButtonFrame
	.quad	l_OBJC_METH_VAR_NAME_.171
	.quad	l_OBJC_METH_VAR_TYPE_.168
	.long	3                               ; 0x3
	.long	32                              ; 0x20
	.quad	_OBJC_IVAR_$_MWThemeManager._titleLabelFrame
	.quad	l_OBJC_METH_VAR_NAME_.172
	.quad	l_OBJC_METH_VAR_TYPE_.168
	.long	3                               ; 0x3
	.long	32                              ; 0x20
	.quad	_OBJC_IVAR_$_MWThemeManager._sizeChangerFrame
	.quad	l_OBJC_METH_VAR_NAME_.173
	.quad	l_OBJC_METH_VAR_TYPE_.168
	.long	3                               ; 0x3
	.long	32                              ; 0x20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_PROP_NAME_ATTR_:                 ; @OBJC_PROP_NAME_ATTR_
	.asciz	"closeButtonColor"

l_OBJC_PROP_NAME_ATTR_.174:             ; @OBJC_PROP_NAME_ATTR_.174
	.asciz	"T@\"UIColor\",&,N,V_closeButtonColor"

l_OBJC_PROP_NAME_ATTR_.175:             ; @OBJC_PROP_NAME_ATTR_.175
	.asciz	"minButtonColor"

l_OBJC_PROP_NAME_ATTR_.176:             ; @OBJC_PROP_NAME_ATTR_.176
	.asciz	"T@\"UIColor\",&,N,V_minButtonColor"

l_OBJC_PROP_NAME_ATTR_.177:             ; @OBJC_PROP_NAME_ATTR_.177
	.asciz	"maxButtonColor"

l_OBJC_PROP_NAME_ATTR_.178:             ; @OBJC_PROP_NAME_ATTR_.178
	.asciz	"T@\"UIColor\",&,N,V_maxButtonColor"

l_OBJC_PROP_NAME_ATTR_.179:             ; @OBJC_PROP_NAME_ATTR_.179
	.asciz	"titleBarColor"

l_OBJC_PROP_NAME_ATTR_.180:             ; @OBJC_PROP_NAME_ATTR_.180
	.asciz	"T@\"UIColor\",&,N,V_titleBarColor"

l_OBJC_PROP_NAME_ATTR_.181:             ; @OBJC_PROP_NAME_ATTR_.181
	.asciz	"titleLabelColor"

l_OBJC_PROP_NAME_ATTR_.182:             ; @OBJC_PROP_NAME_ATTR_.182
	.asciz	"T@\"UIColor\",&,N,V_titleLabelColor"

l_OBJC_PROP_NAME_ATTR_.183:             ; @OBJC_PROP_NAME_ATTR_.183
	.asciz	"stretchButtonColor"

l_OBJC_PROP_NAME_ATTR_.184:             ; @OBJC_PROP_NAME_ATTR_.184
	.asciz	"T@\"UIColor\",&,N,V_stretchButtonColor"

l_OBJC_PROP_NAME_ATTR_.185:             ; @OBJC_PROP_NAME_ATTR_.185
	.asciz	"closeButtonFrame"

l_OBJC_PROP_NAME_ATTR_.186:             ; @OBJC_PROP_NAME_ATTR_.186
	.asciz	"T{CGRect={CGPoint=dd}{CGSize=dd}},N,V_closeButtonFrame"

l_OBJC_PROP_NAME_ATTR_.187:             ; @OBJC_PROP_NAME_ATTR_.187
	.asciz	"minButtonFrame"

l_OBJC_PROP_NAME_ATTR_.188:             ; @OBJC_PROP_NAME_ATTR_.188
	.asciz	"T{CGRect={CGPoint=dd}{CGSize=dd}},N,V_minButtonFrame"

l_OBJC_PROP_NAME_ATTR_.189:             ; @OBJC_PROP_NAME_ATTR_.189
	.asciz	"maxButtonFrame"

l_OBJC_PROP_NAME_ATTR_.190:             ; @OBJC_PROP_NAME_ATTR_.190
	.asciz	"T{CGRect={CGPoint=dd}{CGSize=dd}},N,V_maxButtonFrame"

l_OBJC_PROP_NAME_ATTR_.191:             ; @OBJC_PROP_NAME_ATTR_.191
	.asciz	"stretchButtonFrame"

l_OBJC_PROP_NAME_ATTR_.192:             ; @OBJC_PROP_NAME_ATTR_.192
	.asciz	"T{CGRect={CGPoint=dd}{CGSize=dd}},N,V_stretchButtonFrame"

l_OBJC_PROP_NAME_ATTR_.193:             ; @OBJC_PROP_NAME_ATTR_.193
	.asciz	"titleLabelFrame"

l_OBJC_PROP_NAME_ATTR_.194:             ; @OBJC_PROP_NAME_ATTR_.194
	.asciz	"T{CGRect={CGPoint=dd}{CGSize=dd}},N,V_titleLabelFrame"

l_OBJC_PROP_NAME_ATTR_.195:             ; @OBJC_PROP_NAME_ATTR_.195
	.asciz	"closeButtonCornerRadius"

l_OBJC_PROP_NAME_ATTR_.196:             ; @OBJC_PROP_NAME_ATTR_.196
	.asciz	"Td,N,V_closeButtonCornerRadius"

l_OBJC_PROP_NAME_ATTR_.197:             ; @OBJC_PROP_NAME_ATTR_.197
	.asciz	"minButtonCornerRadius"

l_OBJC_PROP_NAME_ATTR_.198:             ; @OBJC_PROP_NAME_ATTR_.198
	.asciz	"Td,N,V_minButtonCornerRadius"

l_OBJC_PROP_NAME_ATTR_.199:             ; @OBJC_PROP_NAME_ATTR_.199
	.asciz	"maxButtonCornerRadius"

l_OBJC_PROP_NAME_ATTR_.200:             ; @OBJC_PROP_NAME_ATTR_.200
	.asciz	"Td,N,V_maxButtonCornerRadius"

l_OBJC_PROP_NAME_ATTR_.201:             ; @OBJC_PROP_NAME_ATTR_.201
	.asciz	"stretchButtonCornerRadius"

l_OBJC_PROP_NAME_ATTR_.202:             ; @OBJC_PROP_NAME_ATTR_.202
	.asciz	"Td,N,V_stretchButtonCornerRadius"

l_OBJC_PROP_NAME_ATTR_.203:             ; @OBJC_PROP_NAME_ATTR_.203
	.asciz	"closeButtonAnchor"

l_OBJC_PROP_NAME_ATTR_.204:             ; @OBJC_PROP_NAME_ATTR_.204
	.asciz	"Tq,N,V_closeButtonAnchor"

l_OBJC_PROP_NAME_ATTR_.205:             ; @OBJC_PROP_NAME_ATTR_.205
	.asciz	"minButtonAnchor"

l_OBJC_PROP_NAME_ATTR_.206:             ; @OBJC_PROP_NAME_ATTR_.206
	.asciz	"Tq,N,V_minButtonAnchor"

l_OBJC_PROP_NAME_ATTR_.207:             ; @OBJC_PROP_NAME_ATTR_.207
	.asciz	"maxButtonAnchor"

l_OBJC_PROP_NAME_ATTR_.208:             ; @OBJC_PROP_NAME_ATTR_.208
	.asciz	"Tq,N,V_maxButtonAnchor"

l_OBJC_PROP_NAME_ATTR_.209:             ; @OBJC_PROP_NAME_ATTR_.209
	.asciz	"stretchButtonAnchor"

l_OBJC_PROP_NAME_ATTR_.210:             ; @OBJC_PROP_NAME_ATTR_.210
	.asciz	"Tq,N,V_stretchButtonAnchor"

l_OBJC_PROP_NAME_ATTR_.211:             ; @OBJC_PROP_NAME_ATTR_.211
	.asciz	"titleBarHeight"

l_OBJC_PROP_NAME_ATTR_.212:             ; @OBJC_PROP_NAME_ATTR_.212
	.asciz	"Td,N,V_titleBarHeight"

l_OBJC_PROP_NAME_ATTR_.213:             ; @OBJC_PROP_NAME_ATTR_.213
	.asciz	"titleLabelFontSize"

l_OBJC_PROP_NAME_ATTR_.214:             ; @OBJC_PROP_NAME_ATTR_.214
	.asciz	"Td,N,V_titleLabelFontSize"

l_OBJC_PROP_NAME_ATTR_.215:             ; @OBJC_PROP_NAME_ATTR_.215
	.asciz	"sizeChangerFrame"

l_OBJC_PROP_NAME_ATTR_.216:             ; @OBJC_PROP_NAME_ATTR_.216
	.asciz	"T{CGRect={CGPoint=dd}{CGSize=dd}},N,V_sizeChangerFrame"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROP_LIST_MWThemeManager"
__OBJC_$_PROP_LIST_MWThemeManager:
	.long	16                              ; 0x10
	.long	22                              ; 0x16
	.quad	l_OBJC_PROP_NAME_ATTR_
	.quad	l_OBJC_PROP_NAME_ATTR_.174
	.quad	l_OBJC_PROP_NAME_ATTR_.175
	.quad	l_OBJC_PROP_NAME_ATTR_.176
	.quad	l_OBJC_PROP_NAME_ATTR_.177
	.quad	l_OBJC_PROP_NAME_ATTR_.178
	.quad	l_OBJC_PROP_NAME_ATTR_.179
	.quad	l_OBJC_PROP_NAME_ATTR_.180
	.quad	l_OBJC_PROP_NAME_ATTR_.181
	.quad	l_OBJC_PROP_NAME_ATTR_.182
	.quad	l_OBJC_PROP_NAME_ATTR_.183
	.quad	l_OBJC_PROP_NAME_ATTR_.184
	.quad	l_OBJC_PROP_NAME_ATTR_.185
	.quad	l_OBJC_PROP_NAME_ATTR_.186
	.quad	l_OBJC_PROP_NAME_ATTR_.187
	.quad	l_OBJC_PROP_NAME_ATTR_.188
	.quad	l_OBJC_PROP_NAME_ATTR_.189
	.quad	l_OBJC_PROP_NAME_ATTR_.190
	.quad	l_OBJC_PROP_NAME_ATTR_.191
	.quad	l_OBJC_PROP_NAME_ATTR_.192
	.quad	l_OBJC_PROP_NAME_ATTR_.193
	.quad	l_OBJC_PROP_NAME_ATTR_.194
	.quad	l_OBJC_PROP_NAME_ATTR_.195
	.quad	l_OBJC_PROP_NAME_ATTR_.196
	.quad	l_OBJC_PROP_NAME_ATTR_.197
	.quad	l_OBJC_PROP_NAME_ATTR_.198
	.quad	l_OBJC_PROP_NAME_ATTR_.199
	.quad	l_OBJC_PROP_NAME_ATTR_.200
	.quad	l_OBJC_PROP_NAME_ATTR_.201
	.quad	l_OBJC_PROP_NAME_ATTR_.202
	.quad	l_OBJC_PROP_NAME_ATTR_.203
	.quad	l_OBJC_PROP_NAME_ATTR_.204
	.quad	l_OBJC_PROP_NAME_ATTR_.205
	.quad	l_OBJC_PROP_NAME_ATTR_.206
	.quad	l_OBJC_PROP_NAME_ATTR_.207
	.quad	l_OBJC_PROP_NAME_ATTR_.208
	.quad	l_OBJC_PROP_NAME_ATTR_.209
	.quad	l_OBJC_PROP_NAME_ATTR_.210
	.quad	l_OBJC_PROP_NAME_ATTR_.211
	.quad	l_OBJC_PROP_NAME_ATTR_.212
	.quad	l_OBJC_PROP_NAME_ATTR_.213
	.quad	l_OBJC_PROP_NAME_ATTR_.214
	.quad	l_OBJC_PROP_NAME_ATTR_.215
	.quad	l_OBJC_PROP_NAME_ATTR_.216

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_MWThemeManager"
__OBJC_CLASS_RO_$_MWThemeManager:
	.long	388                             ; 0x184
	.long	8                               ; 0x8
	.long	328                             ; 0x148
	.space	4
	.quad	l_OBJC_LAYOUT_BITMAP_.120
	.quad	l_OBJC_CLASS_NAME_
	.quad	__OBJC_$_INSTANCE_METHODS_MWThemeManager@AUTH(da,49936,addr)
	.quad	0
	.quad	__OBJC_$_INSTANCE_VARIABLES_MWThemeManager
	.quad	0
	.quad	__OBJC_$_PROP_LIST_MWThemeManager

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.217:              ; @OBJC_METH_VAR_NAME_.217
	.asciz	"grayColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.218
_OBJC_SELECTOR_REFERENCES_.218:
	.quad	l_OBJC_METH_VAR_NAME_.217

	.section	__TEXT,__cstring,cstring_literals
l_.str.220:                             ; @.str.220
	.asciz	"Red"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.221
l__unnamed_cfstring_.221:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.220
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.223:                             ; @.str.223
	.asciz	"Green"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.224
l__unnamed_cfstring_.224:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.223
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.226:                             ; @.str.226
	.asciz	"Blue"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.227
l__unnamed_cfstring_.227:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.226
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.229:                             ; @.str.229
	.asciz	"Alpha"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.230
l__unnamed_cfstring_.230:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.229
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.232:                             ; @.str.232
	.asciz	"X"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.233
l__unnamed_cfstring_.233:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.232
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.235:                             ; @.str.235
	.asciz	"Y"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.236
l__unnamed_cfstring_.236:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.235
	.quad	1                               ; 0x1

	.section	__TEXT,__cstring,cstring_literals
l_.str.238:                             ; @.str.238
	.asciz	"Width"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.239
l__unnamed_cfstring_.239:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.238
	.quad	5                               ; 0x5

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_MWThemeManager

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
	.asciz	"MWThemeManager"
l_rl_sn_0:
	.asciz	"NSObject"
	.section	__DATA,__rl_classes,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_cn_0
	.quad	l_rl_sn_0
	.quad	_OBJC_CLASS_$_MWThemeManager
.subsections_via_symbols
