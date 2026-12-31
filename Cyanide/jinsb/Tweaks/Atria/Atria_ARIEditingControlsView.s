	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[ARIEditingControlsView initWithTargetSetting:]
lCPI0_0:
	.quad	0xc061800000000000              ; double -140
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[ARIEditingControlsView initWithTargetSetting:]": ; @"\01-[ARIEditingControlsView initWithTargetSetting:]"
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
	sub	sp, sp, #400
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
	mov	x19, x0
Lloh0:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x2
	bl	_objc_retain
	mov	x21, x0
Lloh3:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGE
Lloh4:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGEOFF]
	stp	x19, x8, [sp, #216]
Lloh5:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh6:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	add	x0, sp, #216
	bl	_objc_msgSendSuper2
	mov	x20, x0
	cbz	x0, LBB0_2
; %bb.1:
Lloh7:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh8:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh9:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh10:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh11:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.4@PAGE
Lloh12:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.4@PAGEOFF]
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
	mov	x0, x19
	bl	_objc_release
Lloh13:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh14:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	mov.16b	v8, v0
Lloh15:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh16:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	mov.16b	v9, v0
Lloh17:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh18:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
	mov	x0, x20
	mov	x2, x21
	bl	_objc_msgSend
Lloh19:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.12@PAGE
Lloh20:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.12@PAGEOFF]
	mov	x0, x20
	mov.16b	v0, v8
	bl	_objc_msgSend
Lloh21:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.14@PAGE
Lloh22:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.14@PAGEOFF]
	mov	x0, x20
	mov.16b	v0, v9
	bl	_objc_msgSend
Lloh23:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.15@PAGE
Lloh24:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.15@PAGEOFF]
	bl	_objc_alloc_init
	mov	x25, x0
Lloh25:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh26:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Lloh27:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.19@PAGE
Lloh28:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.19@PAGEOFF]
	mov	x1, x19
	mov	x2, x20
	mov	w4, #4096                       ; =0x1000
	bl	_objc_msgSend
Lloh29:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh30:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
	mov	x0, x25
	mov	x1, x19
	mov	x2, x20
	mov	w4, #1                          ; =0x1
	bl	_objc_msgSend
Lloh31:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.22@PAGE
Lloh32:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.22@PAGEOFF]
Lloh33:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh34:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
	str	x1, [sp, #88]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh35:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.26@PAGE
Lloh36:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.26@PAGEOFF]
	str	x1, [sp, #80]                   ; 8-byte Folded Spill
	mov	x0, x25
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
Lloh37:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh38:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	mov	x0, x25
	mov.16b	v0, v8
	bl	_objc_msgSend
Lloh39:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.30@PAGE
Lloh40:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.30@PAGEOFF]
	mov	x0, x25
	mov.16b	v0, v9
	bl	_objc_msgSend
Lloh41:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh42:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
	mov	x0, x25
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Lloh43:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.34@PAGE
Lloh44:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
	str	x1, [sp, #200]                  ; 8-byte Folded Spill
	mov	x0, x20
	mov	x2, x25
	bl	_objc_msgSend
Lloh45:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh46:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
	str	x1, [sp, #192]                  ; 8-byte Folded Spill
	mov	x0, x25
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh47:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.37@PAGE
Lloh48:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_.37@PAGEOFF]
	str	x8, [sp, #120]                  ; 8-byte Folded Spill
Lloh49:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh50:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
	str	x19, [sp, #168]                 ; 8-byte Folded Spill
	mov	x0, x25
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
	mov	x0, x20
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #136]                  ; 8-byte Folded Spill
Lloh51:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.41@PAGE
Lloh52:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.41@PAGEOFF]
	fmov	d0, #-15.00000000
	mov	x0, x23
	mov	x23, x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #128]                  ; 8-byte Folded Spill
	stur	x0, [x29, #-144]
Lloh53:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.43@PAGE
Lloh54:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.43@PAGEOFF]
	str	x19, [sp, #184]                 ; 8-byte Folded Spill
	mov	x0, x25
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
	mov	x0, x20
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
Lloh55:
	adrp	x8, lCPI0_0@PAGE
Lloh56:
	ldr	d0, [x8, lCPI0_0@PAGEOFF]
	mov	x0, x24
	mov	x1, x23
	str	x23, [sp, #152]                 ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x21, [sp, #112]                 ; 8-byte Folded Spill
	mov	x21, x0
	stur	x0, [x29, #-136]
Lloh57:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.45@PAGE
Lloh58:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.45@PAGEOFF]
	str	x24, [sp, #160]                 ; 8-byte Folded Spill
	mov	x0, x25
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	mov	x0, x20
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	fmov	d0, #-15.00000000
	mov	x0, x27
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	stur	x0, [x29, #-128]
Lloh59:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh60:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
	str	x23, [sp, #72]                  ; 8-byte Folded Spill
	mov	x0, x25
	str	x25, [sp, #96]                  ; 8-byte Folded Spill
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh61:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.49@PAGE
Lloh62:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.49@PAGEOFF]
	str	x1, [sp, #64]                   ; 8-byte Folded Spill
	mov	x0, x19
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	stur	x0, [x29, #-120]
Lloh63:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.50@PAGE
Lloh64:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.50@PAGEOFF]
Lloh65:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh66:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
	str	x1, [sp, #208]                  ; 8-byte Folded Spill
	sub	x2, x29, #144
	mov	w3, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh67:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.54@PAGE
Lloh68:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.54@PAGEOFF]
	str	x1, [sp, #176]                  ; 8-byte Folded Spill
	ldr	x0, [sp, #120]                  ; 8-byte Folded Reload
	mov	x2, x26
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #128]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #136]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_release
Lloh69:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh70:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
	mov	x0, x20
	mov	x2, x25
	bl	_objc_msgSend
Lloh71:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGE
Lloh72:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
	bl	_objc_opt_new
	mov	x25, x0
Lloh73:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.58@PAGE
Lloh74:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.58@PAGEOFF]
Lloh75:
	adrp	x8, _UIFontWeightRegular@GOTPAGE
Lloh76:
	ldr	x8, [x8, _UIFontWeightRegular@GOTPAGEOFF]
Lloh77:
	ldr	d8, [x8]
Lloh78:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.60@PAGE
Lloh79:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.60@PAGEOFF]
	str	x1, [sp, #144]                  ; 8-byte Folded Spill
	fmov	d0, #12.00000000
	mov.16b	v1, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh80:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.62@PAGE
Lloh81:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.62@PAGEOFF]
	str	x1, [sp, #128]                  ; 8-byte Folded Spill
	mov	x0, x25
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
Lloh82:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh83:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
	str	x1, [sp, #120]                  ; 8-byte Folded Spill
	mov	x0, x25
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	mov	x2, x25
	bl	_objc_msgSend
	mov	x0, x25
	ldr	x1, [sp, #192]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh84:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.37@PAGE
Lloh85:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_.37@PAGEOFF]
	str	x8, [sp, #16]                   ; 8-byte Folded Spill
	mov	x0, x25
	ldr	x19, [sp, #168]                 ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	mov	x0, x20
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	fmov	d0, #-15.00000000
	mov	x0, x22
	ldr	x24, [sp, #152]                 ; 8-byte Folded Reload
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
	stur	x0, [x29, #-176]
	mov	x0, x25
	ldr	x1, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Lloh86:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh87:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
	str	x1, [sp, #136]                  ; 8-byte Folded Spill
	mov	x8, #4632233691727265792        ; =0x4049000000000000
	fmov	d9, x8
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	stur	x0, [x29, #-168]
	mov	x0, x25
	ldr	x21, [sp, #160]                 ; 8-byte Folded Reload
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
	mov	x23, x0
	fmov	d0, #-15.00000000
	mov	x0, x22
	mov	x1, x24
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	stur	x0, [x29, #-160]
Lloh88:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.68@PAGE
Lloh89:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.68@PAGEOFF]
	mov	x0, x25
	str	x25, [sp, #56]                  ; 8-byte Folded Spill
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
	fmov	d0, #15.00000000
	mov	x0, x19
	mov	x1, x24
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	stur	x0, [x29, #-152]
Lloh90:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.50@PAGE
Lloh91:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.50@PAGEOFF]
	sub	x2, x29, #176
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	mov	w3, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	mov	x2, x26
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Lloh92:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.70@PAGE
Lloh93:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.70@PAGEOFF]
	mov	x0, x20
	mov	x2, x25
	bl	_objc_msgSend
Lloh94:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGE
Lloh95:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
	bl	_objc_opt_new
	mov	x25, x0
Lloh96:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.58@PAGE
Lloh97:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.58@PAGEOFF]
	fmov	d0, #12.00000000
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	mov.16b	v1, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x25
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	mov	x0, x25
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	mov	x2, x25
	bl	_objc_msgSend
	mov	x0, x25
	ldr	x1, [sp, #192]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh98:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.37@PAGE
Lloh99:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_.37@PAGEOFF]
	str	x8, [sp, #8]                    ; 8-byte Folded Spill
	mov	x0, x25
	ldr	x19, [sp, #168]                 ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	mov	x0, x20
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
	fmov	d0, #-15.00000000
	mov	x0, x21
	ldr	x26, [sp, #152]                 ; 8-byte Folded Reload
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
	stur	x0, [x29, #-208]
	mov	x0, x25
	ldr	x1, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
	ldr	x1, [sp, #136]                  ; 8-byte Folded Reload
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	stur	x0, [x29, #-200]
	mov	x0, x25
	ldr	x19, [sp, #160]                 ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	fmov	d0, #-15.00000000
	mov	x0, x22
	mov	x1, x26
	mov	x2, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	stur	x0, [x29, #-192]
Lloh100:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.72@PAGE
Lloh101:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.72@PAGEOFF]
	mov	x0, x25
	str	x25, [sp, #48]                  ; 8-byte Folded Spill
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	fmov	d0, #-15.00000000
	mov	x0, x24
	mov	x1, x26
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	stur	x0, [x29, #-184]
Lloh102:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.50@PAGE
Lloh103:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.50@PAGEOFF]
	sub	x2, x29, #208
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	mov	w3, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	mov	x2, x28
	bl	_objc_msgSend
	mov	x0, x28
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
Lloh104:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.74@PAGE
Lloh105:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.74@PAGEOFF]
	mov	x0, x20
	mov	x2, x25
	bl	_objc_msgSend
Lloh106:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGE
Lloh107:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGEOFF]
	bl	_objc_alloc_init
Lloh108:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh109:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
	mov	x22, x0
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.78@PAGE
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.78@PAGEOFF]
	bl	_objc_alloc
Lloh110:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.80@PAGE
Lloh111:
	ldr	x4, [x8, _OBJC_SELECTOR_REFERENCES_.80@PAGEOFF]
Lloh112:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh113:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
	mov	x1, x19
	mov	w2, #1                          ; =0x1
	mov	x3, x20
	bl	_objc_msgSend
	mov	x23, x0
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.78@PAGEOFF]
	bl	_objc_alloc
	mov	x1, x19
	mov	w2, #5                          ; =0x5
	mov	x3, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x24, x0
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.78@PAGEOFF]
	bl	_objc_alloc
Lloh114:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.84@PAGE
Lloh115:
	ldr	x4, [x8, _OBJC_SELECTOR_REFERENCES_.84@PAGEOFF]
	mov	x1, x19
	mov	x2, #0                          ; =0x0
	mov	x3, x20
	bl	_objc_msgSend
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
	stp	x23, x24, [x29, #-232]
	stur	x0, [x29, #-216]
Lloh116:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.50@PAGE
Lloh117:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.50@PAGEOFF]
	sub	x2, x29, #232
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	mov	w3, #3                          ; =0x3
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh118:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.86@PAGE
Lloh119:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.86@PAGEOFF]
	mov	x0, x22
	mov	x2, x19
	mov	w3, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
Lloh120:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.88@PAGE
Lloh121:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.88@PAGEOFF]
	mov	x0, x22
	str	x22, [sp, #16]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
Lloh122:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.89@PAGE
Lloh123:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.89@PAGEOFF]
	bl	_objc_opt_new
	mov	x24, x0
Lloh124:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.22@PAGE
Lloh125:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.22@PAGEOFF]
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	ldr	x1, [sp, #80]                   ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
Lloh126:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.91@PAGE
Lloh127:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.91@PAGEOFF]
	mov	x0, x24
	mov	w2, #8                          ; =0x8
	bl	_objc_msgSend
Lloh128:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.93@PAGE
Lloh129:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.93@PAGEOFF]
	mov	x0, x24
	mov	x2, x20
	bl	_objc_msgSend
Lloh130:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.58@PAGE
Lloh131:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.58@PAGEOFF]
	fmov	d0, #12.00000000
	ldr	x1, [sp, #144]                  ; 8-byte Folded Reload
	mov.16b	v1, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	mov	x0, x24
	ldr	x1, [sp, #128]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
	mov	x0, x24
	ldr	x1, [sp, #120]                  ; 8-byte Folded Reload
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Lloh132:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.95@PAGE
Lloh133:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.95@PAGEOFF]
	mov	x0, x24
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x20
	ldr	x1, [sp, #200]                  ; 8-byte Folded Reload
	mov	x2, x24
	bl	_objc_msgSend
	mov	x0, x24
	ldr	x1, [sp, #192]                  ; 8-byte Folded Reload
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh134:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.37@PAGE
Lloh135:
	ldr	x8, [x8, _OBJC_CLASSLIST_REFERENCES_$_.37@PAGEOFF]
	str	x8, [sp, #144]                  ; 8-byte Folded Spill
	mov	x0, x24
	ldr	x19, [sp, #168]                 ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
	mov	x0, x20
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x2, x0
	str	x0, [sp, #192]                  ; 8-byte Folded Spill
	fmov	d0, #-30.00000000
	mov	x0, x21
	ldr	x1, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #168]                  ; 8-byte Folded Spill
	str	x0, [sp, #232]
	mov	x0, x24
	ldr	x1, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #184]                  ; 8-byte Folded Spill
	ldr	x1, [sp, #136]                  ; 8-byte Folded Reload
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	str	x0, [sp, #240]
	mov	x0, x24
	ldr	x19, [sp, #160]                 ; 8-byte Folded Reload
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x20
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x26
	ldr	x27, [sp, #64]                  ; 8-byte Folded Reload
	mov	x1, x27
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp, #248]
	mov	x0, x24
	ldr	x21, [sp, #72]                  ; 8-byte Folded Reload
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x28
	mov	x1, x27
	mov	x2, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	str	x0, [sp, #256]
Lloh136:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.50@PAGE
Lloh137:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.50@PAGEOFF]
	add	x2, sp, #232
	ldr	x1, [sp, #208]                  ; 8-byte Folded Reload
	mov	w3, #4                          ; =0x4
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x21
	ldr	x21, [sp, #112]                 ; 8-byte Folded Reload
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	mov	x0, x28
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [sp, #184]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #168]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #192]                  ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	bl	_objc_release
Lloh138:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh139:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
	mov	x0, x20
	mov	x2, x24
	bl	_objc_msgSend
Lloh140:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.99@PAGE
Lloh141:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.99@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
Lloh142:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.100@PAGE
Lloh143:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.100@PAGEOFF]
Lloh144:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.102@PAGE
Lloh145:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.102@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh146:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.104@PAGE
Lloh147:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.104@PAGEOFF]
Lloh148:
	adrp	x8, _UIDeviceOrientationDidChangeNotification@GOTPAGE
Lloh149:
	ldr	x8, [x8, _UIDeviceOrientationDidChangeNotification@GOTPAGEOFF]
Lloh150:
	ldr	x4, [x8]
Lloh151:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.106@PAGE
Lloh152:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.106@PAGEOFF]
	mov	x2, x20
	mov	x5, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #96]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_release
LBB0_2:
	mov	x0, x21
	bl	_objc_release
	ldur	x8, [x29, #-112]
Lloh153:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh154:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh155:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB0_4
; %bb.3:
	mov	x0, x20
	add	sp, sp, #400
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #112              ; 16-byte Folded Reload
	retab
LBB0_4:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh5, Lloh6
	.loh AdrpLdr	Lloh3, Lloh4
	.loh AdrpLdrGotLdr	Lloh0, Lloh1, Lloh2
	.loh AdrpLdr	Lloh151, Lloh152
	.loh AdrpLdrGotLdr	Lloh148, Lloh149, Lloh150
	.loh AdrpAdrp	Lloh146, Lloh148
	.loh AdrpLdr	Lloh146, Lloh147
	.loh AdrpLdr	Lloh144, Lloh145
	.loh AdrpAdrp	Lloh142, Lloh144
	.loh AdrpLdr	Lloh142, Lloh143
	.loh AdrpLdr	Lloh140, Lloh141
	.loh AdrpLdr	Lloh138, Lloh139
	.loh AdrpLdr	Lloh136, Lloh137
	.loh AdrpLdr	Lloh134, Lloh135
	.loh AdrpLdr	Lloh132, Lloh133
	.loh AdrpLdr	Lloh130, Lloh131
	.loh AdrpLdr	Lloh128, Lloh129
	.loh AdrpLdr	Lloh126, Lloh127
	.loh AdrpLdr	Lloh124, Lloh125
	.loh AdrpLdr	Lloh122, Lloh123
	.loh AdrpLdr	Lloh120, Lloh121
	.loh AdrpLdr	Lloh118, Lloh119
	.loh AdrpLdr	Lloh116, Lloh117
	.loh AdrpLdr	Lloh114, Lloh115
	.loh AdrpLdr	Lloh112, Lloh113
	.loh AdrpAdrp	Lloh110, Lloh112
	.loh AdrpLdr	Lloh110, Lloh111
	.loh AdrpLdr	Lloh108, Lloh109
	.loh AdrpLdr	Lloh106, Lloh107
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
	.loh AdrpLdr	Lloh80, Lloh81
	.loh AdrpLdr	Lloh78, Lloh79
	.loh AdrpLdrGotLdr	Lloh75, Lloh76, Lloh77
	.loh AdrpAdrp	Lloh73, Lloh75
	.loh AdrpLdr	Lloh73, Lloh74
	.loh AdrpLdr	Lloh71, Lloh72
	.loh AdrpLdr	Lloh69, Lloh70
	.loh AdrpLdr	Lloh67, Lloh68
	.loh AdrpLdr	Lloh65, Lloh66
	.loh AdrpAdrp	Lloh63, Lloh65
	.loh AdrpLdr	Lloh63, Lloh64
	.loh AdrpLdr	Lloh61, Lloh62
	.loh AdrpLdr	Lloh59, Lloh60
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
	.loh AdrpAdrp	Lloh31, Lloh33
	.loh AdrpLdr	Lloh31, Lloh32
	.loh AdrpLdr	Lloh29, Lloh30
	.loh AdrpLdr	Lloh27, Lloh28
	.loh AdrpAdrp	Lloh25, Lloh27
	.loh AdrpLdr	Lloh25, Lloh26
	.loh AdrpLdr	Lloh23, Lloh24
	.loh AdrpLdr	Lloh21, Lloh22
	.loh AdrpLdr	Lloh19, Lloh20
	.loh AdrpLdr	Lloh17, Lloh18
	.loh AdrpLdr	Lloh15, Lloh16
	.loh AdrpLdr	Lloh13, Lloh14
	.loh AdrpLdr	Lloh11, Lloh12
	.loh AdrpLdr	Lloh9, Lloh10
	.loh AdrpAdrp	Lloh7, Lloh9
	.loh AdrpLdr	Lloh7, Lloh8
	.loh AdrpLdrGotLdr	Lloh153, Lloh154, Lloh155
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingControlsView _formatValue:]
"-[ARIEditingControlsView _formatValue:]": ; @"\01-[ARIEditingControlsView _formatValue:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #96
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -56
	.cfi_offset b9, -64
	mov.16b	v8, v0
	fcvt	d2, s0
	frintz	d0, d2
	fsub	d0, d2, d0
	movi.2d	v1, #0xffffffffffffffff
	fneg.2d	v1, v1
	bif.16b	v0, v2, v1
	fcmp	d0, #0.0
	b.eq	LBB1_4
; %bb.1:
	mov	x19, x0
	str	q2, [sp, #16]                   ; 16-byte Folded Spill
Lloh156:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh157:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh158:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.110@PAGE
Lloh159:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.110@PAGEOFF]
Lloh160:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh161:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	cbz	w0, LBB1_3
; %bb.2:
	mov	x0, x20
	bl	_objc_release
	b	LBB1_4
LBB1_3:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh162:
	adrp	x2, l__unnamed_cfstring_.113@PAGE
Lloh163:
	add	x2, x2, l__unnamed_cfstring_.113@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	ldr	q0, [sp, #16]                   ; 16-byte Folded Reload
	cbz	w21, LBB1_6
LBB1_4:
Lloh164:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.114@PAGE
Lloh165:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.114@PAGEOFF]
	fcvtzs	w8, s8
Lloh166:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.119@PAGE
Lloh167:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.119@PAGEOFF]
	str	x8, [sp]
Lloh168:
	adrp	x2, l__unnamed_cfstring_.117@PAGE
Lloh169:
	add	x2, x2, l__unnamed_cfstring_.117@PAGEOFF
LBB1_5:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	add	sp, sp, #96
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp0
	brk	#0xc471
Ltmp0:
	b	_objc_autoreleaseReturnValue
LBB1_6:
Lloh170:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.114@PAGE
Lloh171:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.114@PAGEOFF]
Lloh172:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.119@PAGE
Lloh173:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.119@PAGEOFF]
	str	d0, [sp]
Lloh174:
	adrp	x2, l__unnamed_cfstring_.122@PAGE
Lloh175:
	add	x2, x2, l__unnamed_cfstring_.122@PAGEOFF
	b	LBB1_5
	.loh AdrpAdd	Lloh160, Lloh161
	.loh AdrpLdr	Lloh158, Lloh159
	.loh AdrpLdr	Lloh156, Lloh157
	.loh AdrpAdd	Lloh162, Lloh163
	.loh AdrpAdd	Lloh168, Lloh169
	.loh AdrpLdr	Lloh166, Lloh167
	.loh AdrpLdr	Lloh164, Lloh165
	.loh AdrpAdd	Lloh174, Lloh175
	.loh AdrpLdr	Lloh172, Lloh173
	.loh AdrpAdrp	Lloh170, Lloh172
	.loh AdrpLdr	Lloh170, Lloh171
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingControlsView _adjustedKeyForCurrentOrientation]
"-[ARIEditingControlsView _adjustedKeyForCurrentOrientation]": ; @"\01-[ARIEditingControlsView _adjustedKeyForCurrentOrientation]"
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
Lloh176:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh177:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh178:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.124@PAGE
Lloh179:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.124@PAGEOFF]
	bl	_objc_msgSend
	sub	x22, x0, #1
Lloh180:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh181:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cmp	x22, #2
	b.lo	LBB2_6
; %bb.1:
Lloh182:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.126@PAGE
Lloh183:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.126@PAGEOFF]
Lloh184:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh185:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x23, x0
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	w23, LBB2_3
; %bb.2:
Lloh186:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh187:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Lloh188:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh189:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
Lloh190:
	adrp	x3, l__unnamed_cfstring_.113@PAGE
Lloh191:
	add	x3, x3, l__unnamed_cfstring_.113@PAGEOFF
	b	LBB2_5
LBB2_3:
Lloh192:
	adrp	x2, l__unnamed_cfstring_.113@PAGE
Lloh193:
	add	x2, x2, l__unnamed_cfstring_.113@PAGEOFF
	mov	x0, x19
	mov	x1, x22
	bl	_objc_msgSend
	mov	x22, x0
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	w22, LBB2_6
; %bb.4:
Lloh194:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh195:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
Lloh196:
	adrp	x2, l__unnamed_cfstring_.113@PAGE
Lloh197:
	add	x2, x2, l__unnamed_cfstring_.113@PAGEOFF
Lloh198:
	adrp	x3, l__unnamed_cfstring_@PAGE
Lloh199:
	add	x3, x3, l__unnamed_cfstring_@PAGEOFF
LBB2_5:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	x19, x20
LBB2_6:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1
	brk	#0xc471
Ltmp1:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh180, Lloh181
	.loh AdrpLdr	Lloh178, Lloh179
	.loh AdrpAdrp	Lloh176, Lloh178
	.loh AdrpLdr	Lloh176, Lloh177
	.loh AdrpAdd	Lloh184, Lloh185
	.loh AdrpLdr	Lloh182, Lloh183
	.loh AdrpAdd	Lloh190, Lloh191
	.loh AdrpAdd	Lloh188, Lloh189
	.loh AdrpLdr	Lloh186, Lloh187
	.loh AdrpAdd	Lloh192, Lloh193
	.loh AdrpAdd	Lloh198, Lloh199
	.loh AdrpAdd	Lloh196, Lloh197
	.loh AdrpLdr	Lloh194, Lloh195
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingControlsView setupForSettingKey:]
"-[ARIEditingControlsView setupForSettingKey:]": ; @"\01-[ARIEditingControlsView setupForSettingKey:]"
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
Lloh200:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh201:
	ldr	x20, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh202:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh203:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	mov	x0, x2
	bl	_objc_retain
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh204:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.4@PAGE
Lloh205:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.4@PAGEOFF]
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Lloh206:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh207:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov.16b	v8, v0
Lloh208:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh209:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov.16b	v9, v0
Lloh210:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh211:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
	mov	x0, x19
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh212:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.12@PAGE
Lloh213:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.12@PAGEOFF]
	mov	x0, x19
	mov.16b	v0, v8
	bl	_objc_msgSend
Lloh214:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.14@PAGE
Lloh215:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.14@PAGEOFF]
	mov	x0, x19
	mov.16b	v0, v9
	bl	_objc_msgSend
Lloh216:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.130@PAGE
Lloh217:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.130@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh218:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh219:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh220:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.30@PAGE
Lloh221:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.30@PAGEOFF]
	mov.16b	v0, v9
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
Lloh222:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.99@PAGE
Lloh223:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.99@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x0, x20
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
	.loh AdrpLdr	Lloh222, Lloh223
	.loh AdrpLdr	Lloh220, Lloh221
	.loh AdrpLdr	Lloh218, Lloh219
	.loh AdrpLdr	Lloh216, Lloh217
	.loh AdrpLdr	Lloh214, Lloh215
	.loh AdrpLdr	Lloh212, Lloh213
	.loh AdrpLdr	Lloh210, Lloh211
	.loh AdrpLdr	Lloh208, Lloh209
	.loh AdrpLdr	Lloh206, Lloh207
	.loh AdrpLdr	Lloh204, Lloh205
	.loh AdrpLdr	Lloh202, Lloh203
	.loh AdrpAdrp	Lloh200, Lloh202
	.loh AdrpLdr	Lloh200, Lloh201
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingControlsView updateCurrentText]
"-[ARIEditingControlsView updateCurrentText]": ; @"\01-[ARIEditingControlsView updateCurrentText]"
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
Lloh224:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh225:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh226:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh227:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh228:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.132@PAGE
Lloh229:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.132@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh230:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.133@PAGE
Lloh231:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.133@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh232:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.135@PAGE
Lloh233:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.135@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh234:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.137@PAGE
Lloh235:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.137@PAGEOFF]
	mov	x0, x21
	mov	x2, x22
	mov	x3, x23
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov	x0, x23
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
Lloh236:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.139@PAGE
Lloh237:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.139@PAGEOFF]
	mov	x0, x19
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh238:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.141@PAGE
Lloh239:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.141@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh240:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.143@PAGE
Lloh241:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.143@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #80               ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp3
	brk	#0xc471
Ltmp3:
	b	_objc_release
	.loh AdrpLdr	Lloh240, Lloh241
	.loh AdrpLdr	Lloh238, Lloh239
	.loh AdrpLdr	Lloh236, Lloh237
	.loh AdrpLdr	Lloh234, Lloh235
	.loh AdrpLdr	Lloh232, Lloh233
	.loh AdrpLdr	Lloh230, Lloh231
	.loh AdrpLdr	Lloh228, Lloh229
	.loh AdrpLdr	Lloh226, Lloh227
	.loh AdrpAdrp	Lloh224, Lloh226
	.loh AdrpLdr	Lloh224, Lloh225
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingControlsView updateSliderValue]
"-[ARIEditingControlsView updateSliderValue]": ; @"\01-[ARIEditingControlsView updateSliderValue]"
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
Lloh242:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh243:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh244:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh245:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh246:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.132@PAGE
Lloh247:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.132@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh248:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.133@PAGE
Lloh249:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.133@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh250:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.135@PAGE
Lloh251:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.135@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh252:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.137@PAGE
Lloh253:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.137@PAGEOFF]
	mov	x0, x21
	mov	x2, x22
	mov	x3, x23
	bl	_objc_msgSend
	mov.16b	v8, v0
	mov	x0, x23
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
Lloh254:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.130@PAGE
Lloh255:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.130@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh256:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.145@PAGE
Lloh257:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.145@PAGEOFF]
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
Lloh258:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh259:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
Lloh260:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.139@PAGE
Lloh261:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.139@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh262:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.147@PAGE
Lloh263:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.147@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh264:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.143@PAGE
Lloh265:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.143@PAGEOFF]
	mov	x1, x23
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
Lloh266:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh267:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh268:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.149@PAGE
Lloh269:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.149@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x1, x23
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
Lloh270:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.104@PAGE
Lloh271:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.104@PAGEOFF]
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
	b	_objc_msgSend
	.loh AdrpLdr	Lloh270, Lloh271
	.loh AdrpLdr	Lloh268, Lloh269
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
	.loh AdrpAdrp	Lloh242, Lloh244
	.loh AdrpLdr	Lloh242, Lloh243
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[ARIEditingControlsView sliderDidChange:event:]
lCPI6_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[ARIEditingControlsView sliderDidChange:event:]": ; @"\01-[ARIEditingControlsView sliderDidChange:event:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #160
	stp	d9, d8, [sp, #64]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	mov	x22, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh272:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.104@PAGE
Lloh273:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.104@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
Lloh274:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.151@PAGE
Lloh275:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.151@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov.16b	v8, v0
Lloh276:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh277:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh278:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh279:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh280:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.132@PAGE
Lloh281:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.132@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh282:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.133@PAGE
Lloh283:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.133@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh284:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.135@PAGE
Lloh285:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.135@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x24
	bl	_objc_release
Lloh286:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.137@PAGE
Lloh287:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.137@PAGEOFF]
	mov	x0, x20
	mov	x2, x21
	mov	x3, x23
	bl	_objc_msgSend
	fcmp	s0, s8
	b.eq	LBB6_3
; %bb.1:
Lloh288:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.152@PAGE
Lloh289:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.152@PAGEOFF]
Lloh290:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.154@PAGE
Lloh291:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.154@PAGEOFF]
	mov.16b	v0, v8
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh292:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.156@PAGE
Lloh293:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.156@PAGEOFF]
	mov	x0, x20
	mov	x2, x24
	mov	x3, x21
	mov	x4, x23
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
Lloh294:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.158@PAGE
Lloh295:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.158@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	tbnz	w0, #0, LBB6_3
; %bb.2:
Lloh296:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.160@PAGE
Lloh297:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.160@PAGEOFF]
	mov	x0, x22
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, #0                          ; =0x0
	mov	w1, #61568                      ; =0xf080
	movk	w1, #762, lsl #16
	bl	_dispatch_time
	mov	x24, x0
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	add	x8, sp, #8
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #8]
Lloh298:
	adrp	x9, lCPI6_0@PAGE
Lloh299:
	ldr	d0, [x9, lCPI6_0@PAGEOFF]
	str	d0, [sp, #16]
	add	x8, x8, #16
	adrp	x16, "___48-[ARIEditingControlsView sliderDidChange:event:]_block_invoke"@PAGE
	add	x16, x16, "___48-[ARIEditingControlsView sliderDidChange:event:]_block_invoke"@PAGEOFF
	pacia	x16, x8
Lloh300:
	adrp	x8, "___block_descriptor_56_e8_32s40s48s_e5_v8?0l"@PAGE
Lloh301:
	add	x8, x8, "___block_descriptor_56_e8_32s40s48s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #24]
	str	x22, [sp, #40]
	mov	x0, x20
	bl	_objc_retain
	str	x0, [sp, #48]
	mov	x0, x19
	bl	_objc_retain
	str	x0, [sp, #56]
	add	x0, sp, #8
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x24
	mov	x1, x25
	mov	x2, x22
	bl	_dispatch_after
	mov	x0, x22
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	ldr	x0, [sp, #56]
	bl	_objc_release
	ldr	x0, [sp, #48]
	bl	_objc_release
LBB6_3:
	mov	x0, x23
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #64]               ; 16-byte Folded Reload
	add	sp, sp, #160
	retab
	.loh AdrpLdr	Lloh286, Lloh287
	.loh AdrpLdr	Lloh284, Lloh285
	.loh AdrpLdr	Lloh282, Lloh283
	.loh AdrpLdr	Lloh280, Lloh281
	.loh AdrpLdr	Lloh278, Lloh279
	.loh AdrpAdrp	Lloh276, Lloh278
	.loh AdrpLdr	Lloh276, Lloh277
	.loh AdrpLdr	Lloh274, Lloh275
	.loh AdrpLdr	Lloh272, Lloh273
	.loh AdrpLdr	Lloh294, Lloh295
	.loh AdrpLdr	Lloh292, Lloh293
	.loh AdrpLdr	Lloh290, Lloh291
	.loh AdrpAdrp	Lloh288, Lloh290
	.loh AdrpLdr	Lloh288, Lloh289
	.loh AdrpAdd	Lloh300, Lloh301
	.loh AdrpLdr	Lloh298, Lloh299
	.loh AdrpLdr	Lloh296, Lloh297
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __48-[ARIEditingControlsView sliderDidChange:event:]_block_invoke
"___48-[ARIEditingControlsView sliderDidChange:event:]_block_invoke": ; @"__48-[ARIEditingControlsView sliderDidChange:event:]_block_invoke"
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
	ldr	x0, [x0, #32]
Lloh302:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.160@PAGE
Lloh303:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.160@PAGEOFF]
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh304:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.133@PAGE
Lloh305:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.133@PAGEOFF]
Lloh306:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh307:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh308:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.162@PAGE
Lloh309:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.162@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	ldr	x20, [x19, #40]
	cbz	x21, LBB7_2
; %bb.1:
	ldr	x0, [x19, #48]
Lloh310:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.164@PAGE
Lloh311:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.164@PAGEOFF]
	bl	_objc_msgSend
Lloh312:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.166@PAGE
Lloh313:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.166@PAGEOFF]
	eor	w2, w0, #0x1
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp5
	brk	#0xc471
Ltmp5:
	b	_objc_msgSend
LBB7_2:
Lloh314:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.168@PAGE
Lloh315:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.168@PAGEOFF]
	mov	x0, x20
	mov	w2, #1                          ; =0x1
	mov	w3, #1                          ; =0x1
	mov	w4, #0                          ; =0x0
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp6
	brk	#0xc471
Ltmp6:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh308, Lloh309
	.loh AdrpLdr	Lloh306, Lloh307
	.loh AdrpAdrp	Lloh304, Lloh306
	.loh AdrpLdr	Lloh304, Lloh305
	.loh AdrpLdr	Lloh302, Lloh303
	.loh AdrpLdr	Lloh312, Lloh313
	.loh AdrpLdr	Lloh310, Lloh311
	.loh AdrpLdr	Lloh314, Lloh315
	.cfi_endproc
                                        ; -- End function
	.private_extern	___copy_helper_block_e8_32s40s48s ; -- Begin function __copy_helper_block_e8_32s40s48s
	.globl	___copy_helper_block_e8_32s40s48s
	.weak_def_can_be_hidden	___copy_helper_block_e8_32s40s48s
	.p2align	2
___copy_helper_block_e8_32s40s48s:      ; @__copy_helper_block_e8_32s40s48s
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
	bl	_objc_retain
	ldr	x0, [x19, #48]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp7
	brk	#0xc471
Ltmp7:
	b	_objc_retain
	.cfi_endproc
                                        ; -- End function
	.private_extern	___destroy_helper_block_e8_32s40s48s ; -- Begin function __destroy_helper_block_e8_32s40s48s
	.globl	___destroy_helper_block_e8_32s40s48s
	.weak_def_can_be_hidden	___destroy_helper_block_e8_32s40s48s
	.p2align	2
___destroy_helper_block_e8_32s40s48s:   ; @__destroy_helper_block_e8_32s40s48s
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
	ldr	x0, [x0, #48]
	bl	_objc_release
	ldr	x0, [x19, #40]
	bl	_objc_release
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp8
	brk	#0xc471
Ltmp8:
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingControlsView sliderDidBegin:]
"-[ARIEditingControlsView sliderDidBegin:]": ; @"\01-[ARIEditingControlsView sliderDidBegin:]"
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
Lloh316:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh317:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh318:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh319:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh320:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.171@PAGE
Lloh321:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.171@PAGEOFF]
	bl	_objc_msgSend
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp9
	brk	#0xc471
Ltmp9:
	b	_objc_release
	.loh AdrpLdr	Lloh320, Lloh321
	.loh AdrpLdr	Lloh318, Lloh319
	.loh AdrpAdrp	Lloh316, Lloh318
	.loh AdrpLdr	Lloh316, Lloh317
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingControlsView textFieldShouldBeginEditing:]
"-[ARIEditingControlsView textFieldShouldBeginEditing:]": ; @"\01-[ARIEditingControlsView textFieldShouldBeginEditing:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh322:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh323:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh324:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.173@PAGE
Lloh325:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.173@PAGEOFF]
	bl	_objc_msgSend
	mov	w0, #1                          ; =0x1
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh324, Lloh325
	.loh AdrpAdrp	Lloh322, Lloh324
	.loh AdrpLdr	Lloh322, Lloh323
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingControlsView textFieldShouldReturn:]
"-[ARIEditingControlsView textFieldShouldReturn:]": ; @"\01-[ARIEditingControlsView textFieldShouldReturn:]"
	.cfi_startproc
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
	mov	x19, x0
Lloh326:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.141@PAGE
Lloh327:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.141@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh328:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.175@PAGE
Lloh329:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.175@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	cbz	x23, LBB12_4
; %bb.1:
Lloh330:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.176@PAGE
Lloh331:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.176@PAGEOFF]
	bl	_objc_alloc_init
	mov	x20, x0
Lloh332:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.178@PAGE
Lloh333:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.178@PAGEOFF]
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh334:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.180@PAGE
Lloh335:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.180@PAGEOFF]
	mov	x0, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	cbz	x21, LBB12_3
; %bb.2:
Lloh336:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh337:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh338:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh339:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh340:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.132@PAGE
Lloh341:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.132@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh342:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.133@PAGE
Lloh343:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.133@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh344:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.135@PAGE
Lloh345:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.135@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Lloh346:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.156@PAGE
Lloh347:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.156@PAGEOFF]
	mov	x0, x22
	mov	x2, x21
	mov	x3, x24
	mov	x4, x25
	bl	_objc_msgSend
	mov	x0, x25
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
Lloh348:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.166@PAGE
Lloh349:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.166@PAGEOFF]
	mov	x0, x22
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Lloh350:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.99@PAGE
Lloh351:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.99@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
LBB12_3:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
LBB12_4:
Lloh352:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.80@PAGE
Lloh353:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.80@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	w0, #1                          ; =0x1
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh328, Lloh329
	.loh AdrpLdr	Lloh326, Lloh327
	.loh AdrpLdr	Lloh334, Lloh335
	.loh AdrpLdr	Lloh332, Lloh333
	.loh AdrpLdr	Lloh330, Lloh331
	.loh AdrpLdr	Lloh350, Lloh351
	.loh AdrpLdr	Lloh348, Lloh349
	.loh AdrpLdr	Lloh346, Lloh347
	.loh AdrpLdr	Lloh344, Lloh345
	.loh AdrpLdr	Lloh342, Lloh343
	.loh AdrpLdr	Lloh340, Lloh341
	.loh AdrpLdr	Lloh338, Lloh339
	.loh AdrpAdrp	Lloh336, Lloh338
	.loh AdrpLdr	Lloh336, Lloh337
	.loh AdrpLdr	Lloh352, Lloh353
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingControlsView endTextEntry]
"-[ARIEditingControlsView endTextEntry]": ; @"\01-[ARIEditingControlsView endTextEntry]"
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
Lloh354:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.141@PAGE
Lloh355:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.141@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh356:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.182@PAGE
Lloh357:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.182@PAGEOFF]
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
Lloh358:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.104@PAGE
Lloh359:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.104@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
Lloh360:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh361:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh362:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.184@PAGE
Lloh363:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.184@PAGEOFF]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp10
	brk	#0xc471
Ltmp10:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh362, Lloh363
	.loh AdrpAdrp	Lloh360, Lloh362
	.loh AdrpLdr	Lloh360, Lloh361
	.loh AdrpLdr	Lloh358, Lloh359
	.loh AdrpLdr	Lloh356, Lloh357
	.loh AdrpLdr	Lloh354, Lloh355
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingControlsView removeFromSuperview]
"-[ARIEditingControlsView removeFromSuperview]": ; @"\01-[ARIEditingControlsView removeFromSuperview]"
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
Lloh364:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.80@PAGE
Lloh365:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.80@PAGEOFF]
	bl	_objc_msgSend
Lloh366:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGE
Lloh367:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGEOFF]
	stp	x19, x8, [sp]
Lloh368:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.186@PAGE
Lloh369:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.186@PAGEOFF]
	mov	x0, sp
	bl	_objc_msgSendSuper2
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	retab
	.loh AdrpLdr	Lloh368, Lloh369
	.loh AdrpLdr	Lloh366, Lloh367
	.loh AdrpLdr	Lloh364, Lloh365
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingControlsView currentValueTextEntry]
"-[ARIEditingControlsView currentValueTextEntry]": ; @"\01-[ARIEditingControlsView currentValueTextEntry]"
	.cfi_startproc
; %bb.0:
Lloh370:
	adrp	x8, _OBJC_IVAR_$_ARIEditingControlsView._currentValueTextEntry@PAGE
Lloh371:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingControlsView._currentValueTextEntry@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh370, Lloh371
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingControlsView setCurrentValueTextEntry:]
"-[ARIEditingControlsView setCurrentValueTextEntry:]": ; @"\01-[ARIEditingControlsView setCurrentValueTextEntry:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh372:
	adrp	x8, _OBJC_IVAR_$_ARIEditingControlsView._currentValueTextEntry@PAGE
Lloh373:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingControlsView._currentValueTextEntry@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh372, Lloh373
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingControlsView targetSetting]
"-[ARIEditingControlsView targetSetting]": ; @"\01-[ARIEditingControlsView targetSetting]"
	.cfi_startproc
; %bb.0:
Lloh374:
	adrp	x8, _OBJC_IVAR_$_ARIEditingControlsView._targetSetting@PAGE
Lloh375:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingControlsView._targetSetting@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh374, Lloh375
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingControlsView setTargetSetting:]
"-[ARIEditingControlsView setTargetSetting:]": ; @"\01-[ARIEditingControlsView setTargetSetting:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh376:
	adrp	x8, _OBJC_IVAR_$_ARIEditingControlsView._targetSetting@PAGE
Lloh377:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingControlsView._targetSetting@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh376, Lloh377
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingControlsView slider]
"-[ARIEditingControlsView slider]":     ; @"\01-[ARIEditingControlsView slider]"
	.cfi_startproc
; %bb.0:
Lloh378:
	adrp	x8, _OBJC_IVAR_$_ARIEditingControlsView._slider@PAGE
Lloh379:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingControlsView._slider@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh378, Lloh379
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingControlsView setSlider:]
"-[ARIEditingControlsView setSlider:]": ; @"\01-[ARIEditingControlsView setSlider:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh380:
	adrp	x8, _OBJC_IVAR_$_ARIEditingControlsView._slider@PAGE
Lloh381:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingControlsView._slider@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh380, Lloh381
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingControlsView lowerLabel]
"-[ARIEditingControlsView lowerLabel]": ; @"\01-[ARIEditingControlsView lowerLabel]"
	.cfi_startproc
; %bb.0:
Lloh382:
	adrp	x8, _OBJC_IVAR_$_ARIEditingControlsView._lowerLabel@PAGE
Lloh383:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingControlsView._lowerLabel@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh382, Lloh383
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingControlsView setLowerLabel:]
"-[ARIEditingControlsView setLowerLabel:]": ; @"\01-[ARIEditingControlsView setLowerLabel:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh384:
	adrp	x8, _OBJC_IVAR_$_ARIEditingControlsView._lowerLabel@PAGE
Lloh385:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingControlsView._lowerLabel@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh384, Lloh385
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingControlsView upperLabel]
"-[ARIEditingControlsView upperLabel]": ; @"\01-[ARIEditingControlsView upperLabel]"
	.cfi_startproc
; %bb.0:
Lloh386:
	adrp	x8, _OBJC_IVAR_$_ARIEditingControlsView._upperLabel@PAGE
Lloh387:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingControlsView._upperLabel@PAGEOFF]
	add	x8, x0, x8
	ldr	x0, [x8]
	ret
	.loh AdrpLdr	Lloh386, Lloh387
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingControlsView setUpperLabel:]
"-[ARIEditingControlsView setUpperLabel:]": ; @"\01-[ARIEditingControlsView setUpperLabel:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
Lloh388:
	adrp	x8, _OBJC_IVAR_$_ARIEditingControlsView._upperLabel@PAGE
Lloh389:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingControlsView._upperLabel@PAGEOFF]
	add	x0, x0, x8
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh388, Lloh389
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingControlsView lowerLimit]
"-[ARIEditingControlsView lowerLimit]": ; @"\01-[ARIEditingControlsView lowerLimit]"
	.cfi_startproc
; %bb.0:
Lloh390:
	adrp	x8, _OBJC_IVAR_$_ARIEditingControlsView._lowerLimit@PAGE
Lloh391:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingControlsView._lowerLimit@PAGEOFF]
	add	x8, x0, x8
	ldr	s0, [x8]
	ret
	.loh AdrpLdr	Lloh390, Lloh391
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingControlsView setLowerLimit:]
"-[ARIEditingControlsView setLowerLimit:]": ; @"\01-[ARIEditingControlsView setLowerLimit:]"
	.cfi_startproc
; %bb.0:
Lloh392:
	adrp	x8, _OBJC_IVAR_$_ARIEditingControlsView._lowerLimit@PAGE
Lloh393:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingControlsView._lowerLimit@PAGEOFF]
	add	x8, x0, x8
	str	s0, [x8]
	ret
	.loh AdrpLdr	Lloh392, Lloh393
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingControlsView upperLimit]
"-[ARIEditingControlsView upperLimit]": ; @"\01-[ARIEditingControlsView upperLimit]"
	.cfi_startproc
; %bb.0:
Lloh394:
	adrp	x8, _OBJC_IVAR_$_ARIEditingControlsView._upperLimit@PAGE
Lloh395:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingControlsView._upperLimit@PAGEOFF]
	add	x8, x0, x8
	ldr	s0, [x8]
	ret
	.loh AdrpLdr	Lloh394, Lloh395
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingControlsView setUpperLimit:]
"-[ARIEditingControlsView setUpperLimit:]": ; @"\01-[ARIEditingControlsView setUpperLimit:]"
	.cfi_startproc
; %bb.0:
Lloh396:
	adrp	x8, _OBJC_IVAR_$_ARIEditingControlsView._upperLimit@PAGE
Lloh397:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingControlsView._upperLimit@PAGEOFF]
	add	x8, x0, x8
	str	s0, [x8]
	ret
	.loh AdrpLdr	Lloh396, Lloh397
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingControlsView updatePending]
"-[ARIEditingControlsView updatePending]": ; @"\01-[ARIEditingControlsView updatePending]"
	.cfi_startproc
; %bb.0:
Lloh398:
	adrp	x8, _OBJC_IVAR_$_ARIEditingControlsView._updatePending@PAGE
Lloh399:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingControlsView._updatePending@PAGEOFF]
	add	x8, x0, x8
	ldrb	w0, [x8]
	ret
	.loh AdrpLdr	Lloh398, Lloh399
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingControlsView setUpdatePending:]
"-[ARIEditingControlsView setUpdatePending:]": ; @"\01-[ARIEditingControlsView setUpdatePending:]"
	.cfi_startproc
; %bb.0:
Lloh400:
	adrp	x8, _OBJC_IVAR_$_ARIEditingControlsView._updatePending@PAGE
Lloh401:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingControlsView._updatePending@PAGEOFF]
	add	x8, x0, x8
	strb	w2, [x8]
	ret
	.loh AdrpLdr	Lloh400, Lloh401
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditingControlsView .cxx_destruct]
"-[ARIEditingControlsView .cxx_destruct]": ; @"\01-[ARIEditingControlsView .cxx_destruct]"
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
Lloh402:
	adrp	x8, _OBJC_IVAR_$_ARIEditingControlsView._upperLabel@PAGE
Lloh403:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingControlsView._upperLabel@PAGEOFF]
	add	x0, x0, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh404:
	adrp	x8, _OBJC_IVAR_$_ARIEditingControlsView._lowerLabel@PAGE
Lloh405:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingControlsView._lowerLabel@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh406:
	adrp	x8, _OBJC_IVAR_$_ARIEditingControlsView._slider@PAGE
Lloh407:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingControlsView._slider@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh408:
	adrp	x8, _OBJC_IVAR_$_ARIEditingControlsView._targetSetting@PAGE
Lloh409:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingControlsView._targetSetting@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
Lloh410:
	adrp	x8, _OBJC_IVAR_$_ARIEditingControlsView._currentValueTextEntry@PAGE
Lloh411:
	ldrsw	x8, [x8, _OBJC_IVAR_$_ARIEditingControlsView._currentValueTextEntry@PAGEOFF]
	add	x0, x19, x8
	mov	x1, #0                          ; =0x0
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp11
	brk	#0xc471
Ltmp11:
	b	_objc_storeStrong
	.loh AdrpLdr	Lloh410, Lloh411
	.loh AdrpLdr	Lloh408, Lloh409
	.loh AdrpLdr	Lloh406, Lloh407
	.loh AdrpLdr	Lloh404, Lloh405
	.loh AdrpLdr	Lloh402, Lloh403
	.cfi_endproc
                                        ; -- End function
	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_ARIEditingControlsView ; @"OBJC_CLASS_$_ARIEditingControlsView"
	.p2align	3, 0x0
_OBJC_CLASS_$_ARIEditingControlsView:
	.quad	_OBJC_METACLASS_$_ARIEditingControlsView@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_ARIEditingControlsView@AUTH(da,25080,addr)

	.section	__DATA,__objc_superrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_SUP_REFS_$_"
l_OBJC_CLASSLIST_SUP_REFS_$_:
	.quad	_OBJC_CLASS_$_ARIEditingControlsView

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
	.asciz	"getSettingByKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.4
_OBJC_SELECTOR_REFERENCES_.4:
	.quad	l_OBJC_METH_VAR_NAME_.3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.5:                ; @OBJC_METH_VAR_NAME_.5
	.asciz	"lowerLimit"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.6
_OBJC_SELECTOR_REFERENCES_.6:
	.quad	l_OBJC_METH_VAR_NAME_.5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.7:                ; @OBJC_METH_VAR_NAME_.7
	.asciz	"upperLimit"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.8
_OBJC_SELECTOR_REFERENCES_.8:
	.quad	l_OBJC_METH_VAR_NAME_.7

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.9:                ; @OBJC_METH_VAR_NAME_.9
	.asciz	"setTargetSetting:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.10
_OBJC_SELECTOR_REFERENCES_.10:
	.quad	l_OBJC_METH_VAR_NAME_.9

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.11:               ; @OBJC_METH_VAR_NAME_.11
	.asciz	"setLowerLimit:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.12
_OBJC_SELECTOR_REFERENCES_.12:
	.quad	l_OBJC_METH_VAR_NAME_.11

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.13:               ; @OBJC_METH_VAR_NAME_.13
	.asciz	"setUpperLimit:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.14
_OBJC_SELECTOR_REFERENCES_.14:
	.quad	l_OBJC_METH_VAR_NAME_.13

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.15"
_OBJC_CLASSLIST_REFERENCES_$_.15:
	.quad	_OBJC_CLASS_$_UISlider

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.16:               ; @OBJC_METH_VAR_NAME_.16
	.asciz	"sliderDidChange:event:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.17
_OBJC_SELECTOR_REFERENCES_.17:
	.quad	l_OBJC_METH_VAR_NAME_.16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.18:               ; @OBJC_METH_VAR_NAME_.18
	.asciz	"addTarget:action:forControlEvents:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.19
_OBJC_SELECTOR_REFERENCES_.19:
	.quad	l_OBJC_METH_VAR_NAME_.18

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.20:               ; @OBJC_METH_VAR_NAME_.20
	.asciz	"sliderDidBegin:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.21
_OBJC_SELECTOR_REFERENCES_.21:
	.quad	l_OBJC_METH_VAR_NAME_.20

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.22"
_OBJC_CLASSLIST_REFERENCES_$_.22:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.23:               ; @OBJC_METH_VAR_NAME_.23
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.24
_OBJC_SELECTOR_REFERENCES_.24:
	.quad	l_OBJC_METH_VAR_NAME_.23

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.25:               ; @OBJC_METH_VAR_NAME_.25
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.26
_OBJC_SELECTOR_REFERENCES_.26:
	.quad	l_OBJC_METH_VAR_NAME_.25

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.27:               ; @OBJC_METH_VAR_NAME_.27
	.asciz	"setMinimumValue:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.28
_OBJC_SELECTOR_REFERENCES_.28:
	.quad	l_OBJC_METH_VAR_NAME_.27

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.29:               ; @OBJC_METH_VAR_NAME_.29
	.asciz	"setMaximumValue:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.30
_OBJC_SELECTOR_REFERENCES_.30:
	.quad	l_OBJC_METH_VAR_NAME_.29

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.31:               ; @OBJC_METH_VAR_NAME_.31
	.asciz	"setContinuous:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.32
_OBJC_SELECTOR_REFERENCES_.32:
	.quad	l_OBJC_METH_VAR_NAME_.31

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.33:               ; @OBJC_METH_VAR_NAME_.33
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.34
_OBJC_SELECTOR_REFERENCES_.34:
	.quad	l_OBJC_METH_VAR_NAME_.33

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.35:               ; @OBJC_METH_VAR_NAME_.35
	.asciz	"setTranslatesAutoresizingMaskIntoConstraints:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.36
_OBJC_SELECTOR_REFERENCES_.36:
	.quad	l_OBJC_METH_VAR_NAME_.35

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.37"
_OBJC_CLASSLIST_REFERENCES_$_.37:
	.quad	_OBJC_CLASS_$_NSLayoutConstraint

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.38:               ; @OBJC_METH_VAR_NAME_.38
	.asciz	"heightAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.39
_OBJC_SELECTOR_REFERENCES_.39:
	.quad	l_OBJC_METH_VAR_NAME_.38

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.40:               ; @OBJC_METH_VAR_NAME_.40
	.asciz	"constraintEqualToAnchor:constant:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.41
_OBJC_SELECTOR_REFERENCES_.41:
	.quad	l_OBJC_METH_VAR_NAME_.40

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.42:               ; @OBJC_METH_VAR_NAME_.42
	.asciz	"widthAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.43
_OBJC_SELECTOR_REFERENCES_.43:
	.quad	l_OBJC_METH_VAR_NAME_.42

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.44:               ; @OBJC_METH_VAR_NAME_.44
	.asciz	"bottomAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.45
_OBJC_SELECTOR_REFERENCES_.45:
	.quad	l_OBJC_METH_VAR_NAME_.44

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.46:               ; @OBJC_METH_VAR_NAME_.46
	.asciz	"centerXAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.47
_OBJC_SELECTOR_REFERENCES_.47:
	.quad	l_OBJC_METH_VAR_NAME_.46

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.48:               ; @OBJC_METH_VAR_NAME_.48
	.asciz	"constraintEqualToAnchor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.49
_OBJC_SELECTOR_REFERENCES_.49:
	.quad	l_OBJC_METH_VAR_NAME_.48

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.50"
_OBJC_CLASSLIST_REFERENCES_$_.50:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.51:               ; @OBJC_METH_VAR_NAME_.51
	.asciz	"arrayWithObjects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.52
_OBJC_SELECTOR_REFERENCES_.52:
	.quad	l_OBJC_METH_VAR_NAME_.51

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.53:               ; @OBJC_METH_VAR_NAME_.53
	.asciz	"activateConstraints:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.54
_OBJC_SELECTOR_REFERENCES_.54:
	.quad	l_OBJC_METH_VAR_NAME_.53

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.55:               ; @OBJC_METH_VAR_NAME_.55
	.asciz	"setSlider:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.56
_OBJC_SELECTOR_REFERENCES_.56:
	.quad	l_OBJC_METH_VAR_NAME_.55

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.57"
_OBJC_CLASSLIST_REFERENCES_$_.57:
	.quad	_OBJC_CLASS_$_UILabel

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.58"
_OBJC_CLASSLIST_REFERENCES_$_.58:
	.quad	_OBJC_CLASS_$_UIFont

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.59:               ; @OBJC_METH_VAR_NAME_.59
	.asciz	"systemFontOfSize:weight:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.60
_OBJC_SELECTOR_REFERENCES_.60:
	.quad	l_OBJC_METH_VAR_NAME_.59

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.61:               ; @OBJC_METH_VAR_NAME_.61
	.asciz	"setFont:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.62
_OBJC_SELECTOR_REFERENCES_.62:
	.quad	l_OBJC_METH_VAR_NAME_.61

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.63:               ; @OBJC_METH_VAR_NAME_.63
	.asciz	"setTextAlignment:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.64
_OBJC_SELECTOR_REFERENCES_.64:
	.quad	l_OBJC_METH_VAR_NAME_.63

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.65:               ; @OBJC_METH_VAR_NAME_.65
	.asciz	"constraintEqualToConstant:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.66
_OBJC_SELECTOR_REFERENCES_.66:
	.quad	l_OBJC_METH_VAR_NAME_.65

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.67:               ; @OBJC_METH_VAR_NAME_.67
	.asciz	"leadingAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.68
_OBJC_SELECTOR_REFERENCES_.68:
	.quad	l_OBJC_METH_VAR_NAME_.67

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.69:               ; @OBJC_METH_VAR_NAME_.69
	.asciz	"setLowerLabel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.70
_OBJC_SELECTOR_REFERENCES_.70:
	.quad	l_OBJC_METH_VAR_NAME_.69

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.71:               ; @OBJC_METH_VAR_NAME_.71
	.asciz	"trailingAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.72
_OBJC_SELECTOR_REFERENCES_.72:
	.quad	l_OBJC_METH_VAR_NAME_.71

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.73:               ; @OBJC_METH_VAR_NAME_.73
	.asciz	"setUpperLabel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.74
_OBJC_SELECTOR_REFERENCES_.74:
	.quad	l_OBJC_METH_VAR_NAME_.73

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.75"
_OBJC_CLASSLIST_REFERENCES_$_.75:
	.quad	_OBJC_CLASS_$_UIToolbar

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.76:               ; @OBJC_METH_VAR_NAME_.76
	.asciz	"setTranslucent:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.77
_OBJC_SELECTOR_REFERENCES_.77:
	.quad	l_OBJC_METH_VAR_NAME_.76

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.78"
_OBJC_CLASSLIST_REFERENCES_$_.78:
	.quad	_OBJC_CLASS_$_UIBarButtonItem

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.79:               ; @OBJC_METH_VAR_NAME_.79
	.asciz	"endTextEntry"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.80
_OBJC_SELECTOR_REFERENCES_.80:
	.quad	l_OBJC_METH_VAR_NAME_.79

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.81:               ; @OBJC_METH_VAR_NAME_.81
	.asciz	"initWithBarButtonSystemItem:target:action:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.82
_OBJC_SELECTOR_REFERENCES_.82:
	.quad	l_OBJC_METH_VAR_NAME_.81

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.83:               ; @OBJC_METH_VAR_NAME_.83
	.asciz	"textFieldShouldReturn:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.84
_OBJC_SELECTOR_REFERENCES_.84:
	.quad	l_OBJC_METH_VAR_NAME_.83

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.85:               ; @OBJC_METH_VAR_NAME_.85
	.asciz	"setItems:animated:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.86
_OBJC_SELECTOR_REFERENCES_.86:
	.quad	l_OBJC_METH_VAR_NAME_.85

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.87:               ; @OBJC_METH_VAR_NAME_.87
	.asciz	"sizeToFit"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.88
_OBJC_SELECTOR_REFERENCES_.88:
	.quad	l_OBJC_METH_VAR_NAME_.87

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.89"
_OBJC_CLASSLIST_REFERENCES_$_.89:
	.quad	_OBJC_CLASS_$_UITextField

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.90:               ; @OBJC_METH_VAR_NAME_.90
	.asciz	"setKeyboardType:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.91
_OBJC_SELECTOR_REFERENCES_.91:
	.quad	l_OBJC_METH_VAR_NAME_.90

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.92:               ; @OBJC_METH_VAR_NAME_.92
	.asciz	"setDelegate:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.93
_OBJC_SELECTOR_REFERENCES_.93:
	.quad	l_OBJC_METH_VAR_NAME_.92

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.94:               ; @OBJC_METH_VAR_NAME_.94
	.asciz	"setInputAccessoryView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.95
_OBJC_SELECTOR_REFERENCES_.95:
	.quad	l_OBJC_METH_VAR_NAME_.94

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.96:               ; @OBJC_METH_VAR_NAME_.96
	.asciz	"setCurrentValueTextEntry:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.97
_OBJC_SELECTOR_REFERENCES_.97:
	.quad	l_OBJC_METH_VAR_NAME_.96

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.98:               ; @OBJC_METH_VAR_NAME_.98
	.asciz	"updateSliderValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.99
_OBJC_SELECTOR_REFERENCES_.99:
	.quad	l_OBJC_METH_VAR_NAME_.98

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.100"
_OBJC_CLASSLIST_REFERENCES_$_.100:
	.quad	_OBJC_CLASS_$_NSNotificationCenter

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.101:              ; @OBJC_METH_VAR_NAME_.101
	.asciz	"defaultCenter"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.102
_OBJC_SELECTOR_REFERENCES_.102:
	.quad	l_OBJC_METH_VAR_NAME_.101

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.103:              ; @OBJC_METH_VAR_NAME_.103
	.asciz	"updateCurrentText"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.104
_OBJC_SELECTOR_REFERENCES_.104:
	.quad	l_OBJC_METH_VAR_NAME_.103

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.105:              ; @OBJC_METH_VAR_NAME_.105
	.asciz	"addObserver:selector:name:object:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.106
_OBJC_SELECTOR_REFERENCES_.106:
	.quad	l_OBJC_METH_VAR_NAME_.105

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.107:              ; @OBJC_METH_VAR_NAME_.107
	.asciz	"targetSetting"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.108
_OBJC_SELECTOR_REFERENCES_.108:
	.quad	l_OBJC_METH_VAR_NAME_.107

	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"rows"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.109:              ; @OBJC_METH_VAR_NAME_.109
	.asciz	"containsString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.110
_OBJC_SELECTOR_REFERENCES_.110:
	.quad	l_OBJC_METH_VAR_NAME_.109

	.section	__TEXT,__cstring,cstring_literals
l_.str.112:                             ; @.str.112
	.asciz	"columns"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.113
l__unnamed_cfstring_.113:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.112
	.quad	7                               ; 0x7

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.114"
_OBJC_CLASSLIST_REFERENCES_$_.114:
	.quad	_OBJC_CLASS_$_NSString

	.section	__TEXT,__cstring,cstring_literals
l_.str.116:                             ; @.str.116
	.asciz	"%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.117
l__unnamed_cfstring_.117:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.116
	.quad	2                               ; 0x2

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.118:              ; @OBJC_METH_VAR_NAME_.118
	.asciz	"stringWithFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.119
_OBJC_SELECTOR_REFERENCES_.119:
	.quad	l_OBJC_METH_VAR_NAME_.118

	.section	__TEXT,__cstring,cstring_literals
l_.str.121:                             ; @.str.121
	.asciz	"%.02f"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.122
l__unnamed_cfstring_.122:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.121
	.quad	5                               ; 0x5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.123:              ; @OBJC_METH_VAR_NAME_.123
	.asciz	"currentDeviceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.124
_OBJC_SELECTOR_REFERENCES_.124:
	.quad	l_OBJC_METH_VAR_NAME_.123

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.125:              ; @OBJC_METH_VAR_NAME_.125
	.asciz	"hasSuffix:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.126
_OBJC_SELECTOR_REFERENCES_.126:
	.quad	l_OBJC_METH_VAR_NAME_.125

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.127:              ; @OBJC_METH_VAR_NAME_.127
	.asciz	"stringByReplacingOccurrencesOfString:withString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.128
_OBJC_SELECTOR_REFERENCES_.128:
	.quad	l_OBJC_METH_VAR_NAME_.127

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.129:              ; @OBJC_METH_VAR_NAME_.129
	.asciz	"slider"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.130
_OBJC_SELECTOR_REFERENCES_.130:
	.quad	l_OBJC_METH_VAR_NAME_.129

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.131:              ; @OBJC_METH_VAR_NAME_.131
	.asciz	"_adjustedKeyForCurrentOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.132
_OBJC_SELECTOR_REFERENCES_.132:
	.quad	l_OBJC_METH_VAR_NAME_.131

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.133"
_OBJC_CLASSLIST_REFERENCES_$_.133:
	.quad	_OBJC_CLASS_$_ARIEditManager

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.134:              ; @OBJC_METH_VAR_NAME_.134
	.asciz	"currentIconListViewIfSinglePage"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.135
_OBJC_SELECTOR_REFERENCES_.135:
	.quad	l_OBJC_METH_VAR_NAME_.134

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.136:              ; @OBJC_METH_VAR_NAME_.136
	.asciz	"floatValueForKey:forListView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.137
_OBJC_SELECTOR_REFERENCES_.137:
	.quad	l_OBJC_METH_VAR_NAME_.136

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.138:              ; @OBJC_METH_VAR_NAME_.138
	.asciz	"_formatValue:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.139
_OBJC_SELECTOR_REFERENCES_.139:
	.quad	l_OBJC_METH_VAR_NAME_.138

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.140:              ; @OBJC_METH_VAR_NAME_.140
	.asciz	"currentValueTextEntry"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.141
_OBJC_SELECTOR_REFERENCES_.141:
	.quad	l_OBJC_METH_VAR_NAME_.140

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.142:              ; @OBJC_METH_VAR_NAME_.142
	.asciz	"setText:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.143
_OBJC_SELECTOR_REFERENCES_.143:
	.quad	l_OBJC_METH_VAR_NAME_.142

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.144:              ; @OBJC_METH_VAR_NAME_.144
	.asciz	"setValue:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.145
_OBJC_SELECTOR_REFERENCES_.145:
	.quad	l_OBJC_METH_VAR_NAME_.144

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.146:              ; @OBJC_METH_VAR_NAME_.146
	.asciz	"lowerLabel"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.147
_OBJC_SELECTOR_REFERENCES_.147:
	.quad	l_OBJC_METH_VAR_NAME_.146

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.148:              ; @OBJC_METH_VAR_NAME_.148
	.asciz	"upperLabel"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.149
_OBJC_SELECTOR_REFERENCES_.149:
	.quad	l_OBJC_METH_VAR_NAME_.148

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.150:              ; @OBJC_METH_VAR_NAME_.150
	.asciz	"value"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.151
_OBJC_SELECTOR_REFERENCES_.151:
	.quad	l_OBJC_METH_VAR_NAME_.150

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.152"
_OBJC_CLASSLIST_REFERENCES_$_.152:
	.quad	_OBJC_CLASS_$_NSNumber

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.153:              ; @OBJC_METH_VAR_NAME_.153
	.asciz	"numberWithFloat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.154
_OBJC_SELECTOR_REFERENCES_.154:
	.quad	l_OBJC_METH_VAR_NAME_.153

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.155:              ; @OBJC_METH_VAR_NAME_.155
	.asciz	"setValue:forKey:forListView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.156
_OBJC_SELECTOR_REFERENCES_.156:
	.quad	l_OBJC_METH_VAR_NAME_.155

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.157:              ; @OBJC_METH_VAR_NAME_.157
	.asciz	"updatePending"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.158
_OBJC_SELECTOR_REFERENCES_.158:
	.quad	l_OBJC_METH_VAR_NAME_.157

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.159:              ; @OBJC_METH_VAR_NAME_.159
	.asciz	"setUpdatePending:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.160
_OBJC_SELECTOR_REFERENCES_.160:
	.quad	l_OBJC_METH_VAR_NAME_.159

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.161:              ; @OBJC_METH_VAR_NAME_.161
	.asciz	"editingLocation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.162
_OBJC_SELECTOR_REFERENCES_.162:
	.quad	l_OBJC_METH_VAR_NAME_.161

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.163:              ; @OBJC_METH_VAR_NAME_.163
	.asciz	"isTracking"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.164
_OBJC_SELECTOR_REFERENCES_.164:
	.quad	l_OBJC_METH_VAR_NAME_.163

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.165:              ; @OBJC_METH_VAR_NAME_.165
	.asciz	"updateLayoutForEditing:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.166
_OBJC_SELECTOR_REFERENCES_.166:
	.quad	l_OBJC_METH_VAR_NAME_.165

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.167:              ; @OBJC_METH_VAR_NAME_.167
	.asciz	"updateLayoutForRoot:forDock:animated:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.168
_OBJC_SELECTOR_REFERENCES_.168:
	.quad	l_OBJC_METH_VAR_NAME_.167

	.section	__TEXT,__cstring,cstring_literals
l_.str.169:                             ; @.str.169
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_56_e8_32s40s48s_e5_v8?0l" ; @"__block_descriptor_56_e8_32s40s48s_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_56_e8_32s40s48s_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_56_e8_32s40s48s_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_56_e8_32s40s48s_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	56                              ; 0x38
	.quad	___copy_helper_block_e8_32s40s48s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s40s48s@AUTH(ia,0,addr)
	.quad	l_.str.169
	.quad	768                             ; 0x300

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.170:              ; @OBJC_METH_VAR_NAME_.170
	.asciz	"feedbackForButton"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.171
_OBJC_SELECTOR_REFERENCES_.171:
	.quad	l_OBJC_METH_VAR_NAME_.170

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.172:              ; @OBJC_METH_VAR_NAME_.172
	.asciz	"dismissFloatingDockIfPossible"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.173
_OBJC_SELECTOR_REFERENCES_.173:
	.quad	l_OBJC_METH_VAR_NAME_.172

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.174:              ; @OBJC_METH_VAR_NAME_.174
	.asciz	"text"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.175
_OBJC_SELECTOR_REFERENCES_.175:
	.quad	l_OBJC_METH_VAR_NAME_.174

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.176"
_OBJC_CLASSLIST_REFERENCES_$_.176:
	.quad	_OBJC_CLASS_$_NSNumberFormatter

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.177:              ; @OBJC_METH_VAR_NAME_.177
	.asciz	"setNumberStyle:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.178
_OBJC_SELECTOR_REFERENCES_.178:
	.quad	l_OBJC_METH_VAR_NAME_.177

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.179:              ; @OBJC_METH_VAR_NAME_.179
	.asciz	"numberFromString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.180
_OBJC_SELECTOR_REFERENCES_.180:
	.quad	l_OBJC_METH_VAR_NAME_.179

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.181:              ; @OBJC_METH_VAR_NAME_.181
	.asciz	"resignFirstResponder"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.182
_OBJC_SELECTOR_REFERENCES_.182:
	.quad	l_OBJC_METH_VAR_NAME_.181

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.183:              ; @OBJC_METH_VAR_NAME_.183
	.asciz	"presentFloatingDockIfPossible"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.184
_OBJC_SELECTOR_REFERENCES_.184:
	.quad	l_OBJC_METH_VAR_NAME_.183

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.185:              ; @OBJC_METH_VAR_NAME_.185
	.asciz	"removeFromSuperview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.186
_OBJC_SELECTOR_REFERENCES_.186:
	.quad	l_OBJC_METH_VAR_NAME_.185

	.private_extern	_OBJC_IVAR_$_ARIEditingControlsView._currentValueTextEntry ; @"OBJC_IVAR_$_ARIEditingControlsView._currentValueTextEntry"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIEditingControlsView._currentValueTextEntry
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditingControlsView._currentValueTextEntry:
	.long	24                              ; 0x18

	.private_extern	_OBJC_IVAR_$_ARIEditingControlsView._targetSetting ; @"OBJC_IVAR_$_ARIEditingControlsView._targetSetting"
	.globl	_OBJC_IVAR_$_ARIEditingControlsView._targetSetting
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditingControlsView._targetSetting:
	.long	32                              ; 0x20

	.private_extern	_OBJC_IVAR_$_ARIEditingControlsView._slider ; @"OBJC_IVAR_$_ARIEditingControlsView._slider"
	.globl	_OBJC_IVAR_$_ARIEditingControlsView._slider
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditingControlsView._slider:
	.long	40                              ; 0x28

	.private_extern	_OBJC_IVAR_$_ARIEditingControlsView._lowerLabel ; @"OBJC_IVAR_$_ARIEditingControlsView._lowerLabel"
	.globl	_OBJC_IVAR_$_ARIEditingControlsView._lowerLabel
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditingControlsView._lowerLabel:
	.long	48                              ; 0x30

	.private_extern	_OBJC_IVAR_$_ARIEditingControlsView._upperLabel ; @"OBJC_IVAR_$_ARIEditingControlsView._upperLabel"
	.globl	_OBJC_IVAR_$_ARIEditingControlsView._upperLabel
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditingControlsView._upperLabel:
	.long	56                              ; 0x38

	.private_extern	_OBJC_IVAR_$_ARIEditingControlsView._lowerLimit ; @"OBJC_IVAR_$_ARIEditingControlsView._lowerLimit"
	.globl	_OBJC_IVAR_$_ARIEditingControlsView._lowerLimit
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditingControlsView._lowerLimit:
	.long	12                              ; 0xc

	.private_extern	_OBJC_IVAR_$_ARIEditingControlsView._upperLimit ; @"OBJC_IVAR_$_ARIEditingControlsView._upperLimit"
	.globl	_OBJC_IVAR_$_ARIEditingControlsView._upperLimit
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditingControlsView._upperLimit:
	.long	16                              ; 0x10

	.private_extern	_OBJC_IVAR_$_ARIEditingControlsView._updatePending ; @"OBJC_IVAR_$_ARIEditingControlsView._updatePending"
	.globl	_OBJC_IVAR_$_ARIEditingControlsView._updatePending
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditingControlsView._updatePending:
	.long	8                               ; 0x8

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_:                     ; @OBJC_CLASS_NAME_
	.asciz	"ARIEditingControlsView"

l_OBJC_CLASS_NAME_.187:                 ; @OBJC_CLASS_NAME_.187
	.asciz	"UITextFieldDelegate"

l_OBJC_CLASS_NAME_.188:                 ; @OBJC_CLASS_NAME_.188
	.asciz	"NSObject"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.189:              ; @OBJC_METH_VAR_NAME_.189
	.asciz	"isEqual:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_:                  ; @OBJC_METH_VAR_TYPE_
	.asciz	"B24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.190:              ; @OBJC_METH_VAR_NAME_.190
	.asciz	"class"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.191:              ; @OBJC_METH_VAR_TYPE_.191
	.asciz	"#16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.192:              ; @OBJC_METH_VAR_NAME_.192
	.asciz	"self"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.193:              ; @OBJC_METH_VAR_TYPE_.193
	.asciz	"@16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.194:              ; @OBJC_METH_VAR_NAME_.194
	.asciz	"performSelector:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.195:              ; @OBJC_METH_VAR_TYPE_.195
	.asciz	"@24@0:8:16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.196:              ; @OBJC_METH_VAR_NAME_.196
	.asciz	"performSelector:withObject:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.197:              ; @OBJC_METH_VAR_TYPE_.197
	.asciz	"@32@0:8:16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.198:              ; @OBJC_METH_VAR_NAME_.198
	.asciz	"performSelector:withObject:withObject:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.199:              ; @OBJC_METH_VAR_TYPE_.199
	.asciz	"@40@0:8:16@24@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.200:              ; @OBJC_METH_VAR_NAME_.200
	.asciz	"isProxy"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.201:              ; @OBJC_METH_VAR_TYPE_.201
	.asciz	"B16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.202:              ; @OBJC_METH_VAR_NAME_.202
	.asciz	"isKindOfClass:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.203:              ; @OBJC_METH_VAR_TYPE_.203
	.asciz	"B24@0:8#16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.204:              ; @OBJC_METH_VAR_NAME_.204
	.asciz	"isMemberOfClass:"

l_OBJC_METH_VAR_NAME_.205:              ; @OBJC_METH_VAR_NAME_.205
	.asciz	"conformsToProtocol:"

l_OBJC_METH_VAR_NAME_.206:              ; @OBJC_METH_VAR_NAME_.206
	.asciz	"respondsToSelector:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.207:              ; @OBJC_METH_VAR_TYPE_.207
	.asciz	"B24@0:8:16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.208:              ; @OBJC_METH_VAR_NAME_.208
	.asciz	"retain"

l_OBJC_METH_VAR_NAME_.209:              ; @OBJC_METH_VAR_NAME_.209
	.asciz	"release"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.210:              ; @OBJC_METH_VAR_TYPE_.210
	.asciz	"Vv16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.211:              ; @OBJC_METH_VAR_NAME_.211
	.asciz	"autorelease"

l_OBJC_METH_VAR_NAME_.212:              ; @OBJC_METH_VAR_NAME_.212
	.asciz	"retainCount"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.213:              ; @OBJC_METH_VAR_TYPE_.213
	.asciz	"Q16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.214:              ; @OBJC_METH_VAR_NAME_.214
	.asciz	"zone"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.215:              ; @OBJC_METH_VAR_TYPE_.215
	.asciz	"^{_NSZone=}16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.216:              ; @OBJC_METH_VAR_NAME_.216
	.asciz	"hash"

l_OBJC_METH_VAR_NAME_.217:              ; @OBJC_METH_VAR_NAME_.217
	.asciz	"superclass"

l_OBJC_METH_VAR_NAME_.218:              ; @OBJC_METH_VAR_NAME_.218
	.asciz	"description"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_NSObject"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_NSObject:
	.long	24                              ; 0x18
	.long	19                              ; 0x13
	.quad	l_OBJC_METH_VAR_NAME_.189
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.190
	.quad	l_OBJC_METH_VAR_TYPE_.191
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.192
	.quad	l_OBJC_METH_VAR_TYPE_.193
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.194
	.quad	l_OBJC_METH_VAR_TYPE_.195
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.196
	.quad	l_OBJC_METH_VAR_TYPE_.197
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.198
	.quad	l_OBJC_METH_VAR_TYPE_.199
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.200
	.quad	l_OBJC_METH_VAR_TYPE_.201
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.202
	.quad	l_OBJC_METH_VAR_TYPE_.203
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.204
	.quad	l_OBJC_METH_VAR_TYPE_.203
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.205
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.206
	.quad	l_OBJC_METH_VAR_TYPE_.207
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.208
	.quad	l_OBJC_METH_VAR_TYPE_.193
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.209
	.quad	l_OBJC_METH_VAR_TYPE_.210
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.211
	.quad	l_OBJC_METH_VAR_TYPE_.193
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.212
	.quad	l_OBJC_METH_VAR_TYPE_.213
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.214
	.quad	l_OBJC_METH_VAR_TYPE_.215
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.216
	.quad	l_OBJC_METH_VAR_TYPE_.213
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.217
	.quad	l_OBJC_METH_VAR_TYPE_.191
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.218
	.quad	l_OBJC_METH_VAR_TYPE_.193
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.219:              ; @OBJC_METH_VAR_NAME_.219
	.asciz	"debugDescription"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_NSObject"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_NSObject:
	.long	24                              ; 0x18
	.long	1                               ; 0x1
	.quad	l_OBJC_METH_VAR_NAME_.219
	.quad	l_OBJC_METH_VAR_TYPE_.193
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_PROP_NAME_ATTR_:                 ; @OBJC_PROP_NAME_ATTR_
	.asciz	"hash"

l_OBJC_PROP_NAME_ATTR_.220:             ; @OBJC_PROP_NAME_ATTR_.220
	.asciz	"TQ,R"

l_OBJC_PROP_NAME_ATTR_.221:             ; @OBJC_PROP_NAME_ATTR_.221
	.asciz	"superclass"

l_OBJC_PROP_NAME_ATTR_.222:             ; @OBJC_PROP_NAME_ATTR_.222
	.asciz	"T#,R"

l_OBJC_PROP_NAME_ATTR_.223:             ; @OBJC_PROP_NAME_ATTR_.223
	.asciz	"description"

l_OBJC_PROP_NAME_ATTR_.224:             ; @OBJC_PROP_NAME_ATTR_.224
	.asciz	"T@\"NSString\",R,C"

l_OBJC_PROP_NAME_ATTR_.225:             ; @OBJC_PROP_NAME_ATTR_.225
	.asciz	"debugDescription"

l_OBJC_PROP_NAME_ATTR_.226:             ; @OBJC_PROP_NAME_ATTR_.226
	.asciz	"T@\"NSString\",?,R,C"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROP_LIST_NSObject"
__OBJC_$_PROP_LIST_NSObject:
	.long	16                              ; 0x10
	.long	4                               ; 0x4
	.quad	l_OBJC_PROP_NAME_ATTR_
	.quad	l_OBJC_PROP_NAME_ATTR_.220
	.quad	l_OBJC_PROP_NAME_ATTR_.221
	.quad	l_OBJC_PROP_NAME_ATTR_.222
	.quad	l_OBJC_PROP_NAME_ATTR_.223
	.quad	l_OBJC_PROP_NAME_ATTR_.224
	.quad	l_OBJC_PROP_NAME_ATTR_.225
	.quad	l_OBJC_PROP_NAME_ATTR_.226

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.227:              ; @OBJC_METH_VAR_TYPE_.227
	.asciz	"B24@0:8@\"Protocol\"16"

l_OBJC_METH_VAR_TYPE_.228:              ; @OBJC_METH_VAR_TYPE_.228
	.asciz	"@\"NSString\"16@0:8"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_METHOD_TYPES_NSObject"
__OBJC_$_PROTOCOL_METHOD_TYPES_NSObject:
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	l_OBJC_METH_VAR_TYPE_.191
	.quad	l_OBJC_METH_VAR_TYPE_.193
	.quad	l_OBJC_METH_VAR_TYPE_.195
	.quad	l_OBJC_METH_VAR_TYPE_.197
	.quad	l_OBJC_METH_VAR_TYPE_.199
	.quad	l_OBJC_METH_VAR_TYPE_.201
	.quad	l_OBJC_METH_VAR_TYPE_.203
	.quad	l_OBJC_METH_VAR_TYPE_.203
	.quad	l_OBJC_METH_VAR_TYPE_.227
	.quad	l_OBJC_METH_VAR_TYPE_.207
	.quad	l_OBJC_METH_VAR_TYPE_.193
	.quad	l_OBJC_METH_VAR_TYPE_.210
	.quad	l_OBJC_METH_VAR_TYPE_.193
	.quad	l_OBJC_METH_VAR_TYPE_.213
	.quad	l_OBJC_METH_VAR_TYPE_.215
	.quad	l_OBJC_METH_VAR_TYPE_.213
	.quad	l_OBJC_METH_VAR_TYPE_.191
	.quad	l_OBJC_METH_VAR_TYPE_.228
	.quad	l_OBJC_METH_VAR_TYPE_.228

	.private_extern	__OBJC_PROTOCOL_$_NSObject ; @"_OBJC_PROTOCOL_$_NSObject"
	.section	__DATA,__data
	.globl	__OBJC_PROTOCOL_$_NSObject
	.weak_definition	__OBJC_PROTOCOL_$_NSObject
	.p2align	3, 0x0
__OBJC_PROTOCOL_$_NSObject:
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.188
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
l_OBJC_METH_VAR_NAME_.229:              ; @OBJC_METH_VAR_NAME_.229
	.asciz	"textFieldShouldBeginEditing:"

l_OBJC_METH_VAR_NAME_.230:              ; @OBJC_METH_VAR_NAME_.230
	.asciz	"textFieldDidBeginEditing:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.231:              ; @OBJC_METH_VAR_TYPE_.231
	.asciz	"v24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.232:              ; @OBJC_METH_VAR_NAME_.232
	.asciz	"textFieldShouldEndEditing:"

l_OBJC_METH_VAR_NAME_.233:              ; @OBJC_METH_VAR_NAME_.233
	.asciz	"textFieldDidEndEditing:"

l_OBJC_METH_VAR_NAME_.234:              ; @OBJC_METH_VAR_NAME_.234
	.asciz	"textFieldDidEndEditing:reason:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.235:              ; @OBJC_METH_VAR_TYPE_.235
	.asciz	"v32@0:8@16q24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.236:              ; @OBJC_METH_VAR_NAME_.236
	.asciz	"textField:shouldChangeCharactersInRange:replacementString:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.237:              ; @OBJC_METH_VAR_TYPE_.237
	.asciz	"B48@0:8@16{_NSRange=QQ}24@40"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.238:              ; @OBJC_METH_VAR_NAME_.238
	.asciz	"textField:shouldChangeCharactersInRanges:replacementString:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.239:              ; @OBJC_METH_VAR_TYPE_.239
	.asciz	"B40@0:8@16@24@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.240:              ; @OBJC_METH_VAR_NAME_.240
	.asciz	"textFieldDidChangeSelection:"

l_OBJC_METH_VAR_NAME_.241:              ; @OBJC_METH_VAR_NAME_.241
	.asciz	"textFieldShouldClear:"

l_OBJC_METH_VAR_NAME_.242:              ; @OBJC_METH_VAR_NAME_.242
	.asciz	"textField:editMenuForCharactersInRange:suggestedActions:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.243:              ; @OBJC_METH_VAR_TYPE_.243
	.asciz	"@48@0:8@16{_NSRange=QQ}24@40"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.244:              ; @OBJC_METH_VAR_NAME_.244
	.asciz	"textField:editMenuForCharactersInRanges:suggestedActions:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.245:              ; @OBJC_METH_VAR_TYPE_.245
	.asciz	"@40@0:8@16@24@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.246:              ; @OBJC_METH_VAR_NAME_.246
	.asciz	"textField:willPresentEditMenuWithAnimator:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.247:              ; @OBJC_METH_VAR_TYPE_.247
	.asciz	"v32@0:8@16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.248:              ; @OBJC_METH_VAR_NAME_.248
	.asciz	"textField:willDismissEditMenuWithAnimator:"

l_OBJC_METH_VAR_NAME_.249:              ; @OBJC_METH_VAR_NAME_.249
	.asciz	"textField:insertInputSuggestion:"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UITextFieldDelegate"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UITextFieldDelegate:
	.long	24                              ; 0x18
	.long	15                              ; 0xf
	.quad	l_OBJC_METH_VAR_NAME_.229
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.230
	.quad	l_OBJC_METH_VAR_TYPE_.231
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.232
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.233
	.quad	l_OBJC_METH_VAR_TYPE_.231
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.234
	.quad	l_OBJC_METH_VAR_TYPE_.235
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.236
	.quad	l_OBJC_METH_VAR_TYPE_.237
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.238
	.quad	l_OBJC_METH_VAR_TYPE_.239
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.240
	.quad	l_OBJC_METH_VAR_TYPE_.231
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.241
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.83
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.242
	.quad	l_OBJC_METH_VAR_TYPE_.243
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.244
	.quad	l_OBJC_METH_VAR_TYPE_.245
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.246
	.quad	l_OBJC_METH_VAR_TYPE_.247
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.248
	.quad	l_OBJC_METH_VAR_TYPE_.247
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.249
	.quad	l_OBJC_METH_VAR_TYPE_.247
	.quad	0

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.250:              ; @OBJC_METH_VAR_TYPE_.250
	.asciz	"B24@0:8@\"UITextField\"16"

l_OBJC_METH_VAR_TYPE_.251:              ; @OBJC_METH_VAR_TYPE_.251
	.asciz	"v24@0:8@\"UITextField\"16"

l_OBJC_METH_VAR_TYPE_.252:              ; @OBJC_METH_VAR_TYPE_.252
	.asciz	"v32@0:8@\"UITextField\"16q24"

l_OBJC_METH_VAR_TYPE_.253:              ; @OBJC_METH_VAR_TYPE_.253
	.asciz	"B48@0:8@\"UITextField\"16{_NSRange=QQ}24@\"NSString\"40"

l_OBJC_METH_VAR_TYPE_.254:              ; @OBJC_METH_VAR_TYPE_.254
	.asciz	"B40@0:8@\"UITextField\"16@\"NSArray\"24@\"NSString\"32"

l_OBJC_METH_VAR_TYPE_.255:              ; @OBJC_METH_VAR_TYPE_.255
	.asciz	"@\"UIMenu\"48@0:8@\"UITextField\"16{_NSRange=QQ}24@\"NSArray\"40"

l_OBJC_METH_VAR_TYPE_.256:              ; @OBJC_METH_VAR_TYPE_.256
	.asciz	"@\"UIMenu\"40@0:8@\"UITextField\"16@\"NSArray\"24@\"NSArray\"32"

l_OBJC_METH_VAR_TYPE_.257:              ; @OBJC_METH_VAR_TYPE_.257
	.asciz	"v32@0:8@\"UITextField\"16@\"<UIEditMenuInteractionAnimating>\"24"

l_OBJC_METH_VAR_TYPE_.258:              ; @OBJC_METH_VAR_TYPE_.258
	.asciz	"v32@0:8@\"UITextField\"16@\"UIInputSuggestion\"24"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_METHOD_TYPES_UITextFieldDelegate"
__OBJC_$_PROTOCOL_METHOD_TYPES_UITextFieldDelegate:
	.quad	l_OBJC_METH_VAR_TYPE_.250
	.quad	l_OBJC_METH_VAR_TYPE_.251
	.quad	l_OBJC_METH_VAR_TYPE_.250
	.quad	l_OBJC_METH_VAR_TYPE_.251
	.quad	l_OBJC_METH_VAR_TYPE_.252
	.quad	l_OBJC_METH_VAR_TYPE_.253
	.quad	l_OBJC_METH_VAR_TYPE_.254
	.quad	l_OBJC_METH_VAR_TYPE_.251
	.quad	l_OBJC_METH_VAR_TYPE_.250
	.quad	l_OBJC_METH_VAR_TYPE_.250
	.quad	l_OBJC_METH_VAR_TYPE_.255
	.quad	l_OBJC_METH_VAR_TYPE_.256
	.quad	l_OBJC_METH_VAR_TYPE_.257
	.quad	l_OBJC_METH_VAR_TYPE_.257
	.quad	l_OBJC_METH_VAR_TYPE_.258

	.private_extern	__OBJC_PROTOCOL_$_UITextFieldDelegate ; @"_OBJC_PROTOCOL_$_UITextFieldDelegate"
	.section	__DATA,__data
	.globl	__OBJC_PROTOCOL_$_UITextFieldDelegate
	.weak_definition	__OBJC_PROTOCOL_$_UITextFieldDelegate
	.p2align	3, 0x0
__OBJC_PROTOCOL_$_UITextFieldDelegate:
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.187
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
	.p2align	3, 0x0                          ; @"_OBJC_CLASS_PROTOCOLS_$_ARIEditingControlsView"
__OBJC_CLASS_PROTOCOLS_$_ARIEditingControlsView:
	.quad	1                               ; 0x1
	.quad	__OBJC_PROTOCOL_$_UITextFieldDelegate
	.quad	0

	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_ARIEditingControlsView"
__OBJC_METACLASS_RO_$_ARIEditingControlsView:
	.long	389                             ; 0x185
	.long	40                              ; 0x28
	.long	40                              ; 0x28
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_
	.quad	0
	.quad	__OBJC_CLASS_PROTOCOLS_$_ARIEditingControlsView
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_METACLASS_$_ARIEditingControlsView ; @"OBJC_METACLASS_$_ARIEditingControlsView"
	.p2align	3, 0x0
_OBJC_METACLASS_$_ARIEditingControlsView:
	.quad	_OBJC_METACLASS_$_NSProxy@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_RLProxy@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_ARIEditingControlsView@AUTH(da,25080,addr)

	.section	__TEXT,__cstring,cstring_literals
l_OBJC_LAYOUT_BITMAP_:                  ; @OBJC_LAYOUT_BITMAP_
	.asciz	"%"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.259:              ; @OBJC_METH_VAR_NAME_.259
	.asciz	"initWithTargetSetting:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.260:              ; @OBJC_METH_VAR_TYPE_.260
	.asciz	"@24@0:8@16"

l_OBJC_METH_VAR_TYPE_.261:              ; @OBJC_METH_VAR_TYPE_.261
	.asciz	"@20@0:8f16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.262:              ; @OBJC_METH_VAR_NAME_.262
	.asciz	"setupForSettingKey:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.263:              ; @OBJC_METH_VAR_TYPE_.263
	.asciz	"v16@0:8"

l_OBJC_METH_VAR_TYPE_.264:              ; @OBJC_METH_VAR_TYPE_.264
	.asciz	"f16@0:8"

l_OBJC_METH_VAR_TYPE_.265:              ; @OBJC_METH_VAR_TYPE_.265
	.asciz	"v20@0:8f16"

l_OBJC_METH_VAR_TYPE_.266:              ; @OBJC_METH_VAR_TYPE_.266
	.asciz	"v20@0:8B16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.267:              ; @OBJC_METH_VAR_NAME_.267
	.asciz	".cxx_destruct"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_ARIEditingControlsView"
__OBJC_$_INSTANCE_METHODS_ARIEditingControlsView:
	.long	24                              ; 0x18
	.long	29                              ; 0x1d
	.quad	l_OBJC_METH_VAR_NAME_.259
	.quad	l_OBJC_METH_VAR_TYPE_.260
	.quad	"-[ARIEditingControlsView initWithTargetSetting:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.138
	.quad	l_OBJC_METH_VAR_TYPE_.261
	.quad	"-[ARIEditingControlsView _formatValue:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.131
	.quad	l_OBJC_METH_VAR_TYPE_.193
	.quad	"-[ARIEditingControlsView _adjustedKeyForCurrentOrientation]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.262
	.quad	l_OBJC_METH_VAR_TYPE_.231
	.quad	"-[ARIEditingControlsView setupForSettingKey:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.103
	.quad	l_OBJC_METH_VAR_TYPE_.263
	.quad	"-[ARIEditingControlsView updateCurrentText]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.98
	.quad	l_OBJC_METH_VAR_TYPE_.263
	.quad	"-[ARIEditingControlsView updateSliderValue]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.16
	.quad	l_OBJC_METH_VAR_TYPE_.247
	.quad	"-[ARIEditingControlsView sliderDidChange:event:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.20
	.quad	l_OBJC_METH_VAR_TYPE_.231
	.quad	"-[ARIEditingControlsView sliderDidBegin:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.229
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[ARIEditingControlsView textFieldShouldBeginEditing:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.83
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[ARIEditingControlsView textFieldShouldReturn:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.79
	.quad	l_OBJC_METH_VAR_TYPE_.263
	.quad	"-[ARIEditingControlsView endTextEntry]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.185
	.quad	l_OBJC_METH_VAR_TYPE_.263
	.quad	"-[ARIEditingControlsView removeFromSuperview]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.140
	.quad	l_OBJC_METH_VAR_TYPE_.193
	.quad	"-[ARIEditingControlsView currentValueTextEntry]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.96
	.quad	l_OBJC_METH_VAR_TYPE_.231
	.quad	"-[ARIEditingControlsView setCurrentValueTextEntry:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.107
	.quad	l_OBJC_METH_VAR_TYPE_.193
	.quad	"-[ARIEditingControlsView targetSetting]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.9
	.quad	l_OBJC_METH_VAR_TYPE_.231
	.quad	"-[ARIEditingControlsView setTargetSetting:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.129
	.quad	l_OBJC_METH_VAR_TYPE_.193
	.quad	"-[ARIEditingControlsView slider]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.55
	.quad	l_OBJC_METH_VAR_TYPE_.231
	.quad	"-[ARIEditingControlsView setSlider:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.146
	.quad	l_OBJC_METH_VAR_TYPE_.193
	.quad	"-[ARIEditingControlsView lowerLabel]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.69
	.quad	l_OBJC_METH_VAR_TYPE_.231
	.quad	"-[ARIEditingControlsView setLowerLabel:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.148
	.quad	l_OBJC_METH_VAR_TYPE_.193
	.quad	"-[ARIEditingControlsView upperLabel]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.73
	.quad	l_OBJC_METH_VAR_TYPE_.231
	.quad	"-[ARIEditingControlsView setUpperLabel:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.5
	.quad	l_OBJC_METH_VAR_TYPE_.264
	.quad	"-[ARIEditingControlsView lowerLimit]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.11
	.quad	l_OBJC_METH_VAR_TYPE_.265
	.quad	"-[ARIEditingControlsView setLowerLimit:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.7
	.quad	l_OBJC_METH_VAR_TYPE_.264
	.quad	"-[ARIEditingControlsView upperLimit]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.13
	.quad	l_OBJC_METH_VAR_TYPE_.265
	.quad	"-[ARIEditingControlsView setUpperLimit:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.157
	.quad	l_OBJC_METH_VAR_TYPE_.201
	.quad	"-[ARIEditingControlsView updatePending]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.159
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	"-[ARIEditingControlsView setUpdatePending:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.267
	.quad	l_OBJC_METH_VAR_TYPE_.263
	.quad	"-[ARIEditingControlsView .cxx_destruct]"@AUTH(ia,0,addr)

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.268:              ; @OBJC_METH_VAR_NAME_.268
	.asciz	"_updatePending"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.269:              ; @OBJC_METH_VAR_TYPE_.269
	.asciz	"B"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.270:              ; @OBJC_METH_VAR_NAME_.270
	.asciz	"_lowerLimit"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.271:              ; @OBJC_METH_VAR_TYPE_.271
	.asciz	"f"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.272:              ; @OBJC_METH_VAR_NAME_.272
	.asciz	"_upperLimit"

l_OBJC_METH_VAR_NAME_.273:              ; @OBJC_METH_VAR_NAME_.273
	.asciz	"_currentValueTextEntry"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.274:              ; @OBJC_METH_VAR_TYPE_.274
	.asciz	"@\"UITextField\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.275:              ; @OBJC_METH_VAR_NAME_.275
	.asciz	"_targetSetting"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.276:              ; @OBJC_METH_VAR_TYPE_.276
	.asciz	"@\"NSString\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.277:              ; @OBJC_METH_VAR_NAME_.277
	.asciz	"_slider"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.278:              ; @OBJC_METH_VAR_TYPE_.278
	.asciz	"@\"UISlider\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.279:              ; @OBJC_METH_VAR_NAME_.279
	.asciz	"_lowerLabel"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.280:              ; @OBJC_METH_VAR_TYPE_.280
	.asciz	"@\"UILabel\""

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.281:              ; @OBJC_METH_VAR_NAME_.281
	.asciz	"_upperLabel"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_VARIABLES_ARIEditingControlsView"
__OBJC_$_INSTANCE_VARIABLES_ARIEditingControlsView:
	.long	32                              ; 0x20
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIEditingControlsView._updatePending
	.quad	l_OBJC_METH_VAR_NAME_.268
	.quad	l_OBJC_METH_VAR_TYPE_.269
	.long	0                               ; 0x0
	.long	1                               ; 0x1
	.quad	_OBJC_IVAR_$_ARIEditingControlsView._lowerLimit
	.quad	l_OBJC_METH_VAR_NAME_.270
	.quad	l_OBJC_METH_VAR_TYPE_.271
	.long	2                               ; 0x2
	.long	4                               ; 0x4
	.quad	_OBJC_IVAR_$_ARIEditingControlsView._upperLimit
	.quad	l_OBJC_METH_VAR_NAME_.272
	.quad	l_OBJC_METH_VAR_TYPE_.271
	.long	2                               ; 0x2
	.long	4                               ; 0x4
	.quad	_OBJC_IVAR_$_ARIEditingControlsView._currentValueTextEntry
	.quad	l_OBJC_METH_VAR_NAME_.273
	.quad	l_OBJC_METH_VAR_TYPE_.274
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIEditingControlsView._targetSetting
	.quad	l_OBJC_METH_VAR_NAME_.275
	.quad	l_OBJC_METH_VAR_TYPE_.276
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIEditingControlsView._slider
	.quad	l_OBJC_METH_VAR_NAME_.277
	.quad	l_OBJC_METH_VAR_TYPE_.278
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIEditingControlsView._lowerLabel
	.quad	l_OBJC_METH_VAR_NAME_.279
	.quad	l_OBJC_METH_VAR_TYPE_.280
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIEditingControlsView._upperLabel
	.quad	l_OBJC_METH_VAR_NAME_.281
	.quad	l_OBJC_METH_VAR_TYPE_.280
	.long	3                               ; 0x3
	.long	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_PROP_NAME_ATTR_.282:             ; @OBJC_PROP_NAME_ATTR_.282
	.asciz	"currentValueTextEntry"

l_OBJC_PROP_NAME_ATTR_.283:             ; @OBJC_PROP_NAME_ATTR_.283
	.asciz	"T@\"UITextField\",&,N,V_currentValueTextEntry"

l_OBJC_PROP_NAME_ATTR_.284:             ; @OBJC_PROP_NAME_ATTR_.284
	.asciz	"targetSetting"

l_OBJC_PROP_NAME_ATTR_.285:             ; @OBJC_PROP_NAME_ATTR_.285
	.asciz	"T@\"NSString\",&,N,V_targetSetting"

l_OBJC_PROP_NAME_ATTR_.286:             ; @OBJC_PROP_NAME_ATTR_.286
	.asciz	"slider"

l_OBJC_PROP_NAME_ATTR_.287:             ; @OBJC_PROP_NAME_ATTR_.287
	.asciz	"T@\"UISlider\",&,N,V_slider"

l_OBJC_PROP_NAME_ATTR_.288:             ; @OBJC_PROP_NAME_ATTR_.288
	.asciz	"lowerLabel"

l_OBJC_PROP_NAME_ATTR_.289:             ; @OBJC_PROP_NAME_ATTR_.289
	.asciz	"T@\"UILabel\",&,N,V_lowerLabel"

l_OBJC_PROP_NAME_ATTR_.290:             ; @OBJC_PROP_NAME_ATTR_.290
	.asciz	"upperLabel"

l_OBJC_PROP_NAME_ATTR_.291:             ; @OBJC_PROP_NAME_ATTR_.291
	.asciz	"T@\"UILabel\",&,N,V_upperLabel"

l_OBJC_PROP_NAME_ATTR_.292:             ; @OBJC_PROP_NAME_ATTR_.292
	.asciz	"lowerLimit"

l_OBJC_PROP_NAME_ATTR_.293:             ; @OBJC_PROP_NAME_ATTR_.293
	.asciz	"Tf,N,V_lowerLimit"

l_OBJC_PROP_NAME_ATTR_.294:             ; @OBJC_PROP_NAME_ATTR_.294
	.asciz	"upperLimit"

l_OBJC_PROP_NAME_ATTR_.295:             ; @OBJC_PROP_NAME_ATTR_.295
	.asciz	"Tf,N,V_upperLimit"

l_OBJC_PROP_NAME_ATTR_.296:             ; @OBJC_PROP_NAME_ATTR_.296
	.asciz	"updatePending"

l_OBJC_PROP_NAME_ATTR_.297:             ; @OBJC_PROP_NAME_ATTR_.297
	.asciz	"TB,N,V_updatePending"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROP_LIST_ARIEditingControlsView"
__OBJC_$_PROP_LIST_ARIEditingControlsView:
	.long	16                              ; 0x10
	.long	12                              ; 0xc
	.quad	l_OBJC_PROP_NAME_ATTR_.282
	.quad	l_OBJC_PROP_NAME_ATTR_.283
	.quad	l_OBJC_PROP_NAME_ATTR_.284
	.quad	l_OBJC_PROP_NAME_ATTR_.285
	.quad	l_OBJC_PROP_NAME_ATTR_.286
	.quad	l_OBJC_PROP_NAME_ATTR_.287
	.quad	l_OBJC_PROP_NAME_ATTR_.288
	.quad	l_OBJC_PROP_NAME_ATTR_.289
	.quad	l_OBJC_PROP_NAME_ATTR_.290
	.quad	l_OBJC_PROP_NAME_ATTR_.291
	.quad	l_OBJC_PROP_NAME_ATTR_.292
	.quad	l_OBJC_PROP_NAME_ATTR_.293
	.quad	l_OBJC_PROP_NAME_ATTR_.294
	.quad	l_OBJC_PROP_NAME_ATTR_.295
	.quad	l_OBJC_PROP_NAME_ATTR_.296
	.quad	l_OBJC_PROP_NAME_ATTR_.297
	.quad	l_OBJC_PROP_NAME_ATTR_
	.quad	l_OBJC_PROP_NAME_ATTR_.220
	.quad	l_OBJC_PROP_NAME_ATTR_.221
	.quad	l_OBJC_PROP_NAME_ATTR_.222
	.quad	l_OBJC_PROP_NAME_ATTR_.223
	.quad	l_OBJC_PROP_NAME_ATTR_.224
	.quad	l_OBJC_PROP_NAME_ATTR_.225
	.quad	l_OBJC_PROP_NAME_ATTR_.226

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_ARIEditingControlsView"
__OBJC_CLASS_RO_$_ARIEditingControlsView:
	.long	388                             ; 0x184
	.long	8                               ; 0x8
	.long	64                              ; 0x40
	.space	4
	.quad	l_OBJC_LAYOUT_BITMAP_
	.quad	l_OBJC_CLASS_NAME_
	.quad	__OBJC_$_INSTANCE_METHODS_ARIEditingControlsView@AUTH(da,49936,addr)
	.quad	__OBJC_CLASS_PROTOCOLS_$_ARIEditingControlsView
	.quad	__OBJC_$_INSTANCE_VARIABLES_ARIEditingControlsView
	.quad	0
	.quad	__OBJC_$_PROP_LIST_ARIEditingControlsView

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_ARIEditingControlsView

	.no_dead_strip	__OBJC_LABEL_PROTOCOL_$_NSObject
	.no_dead_strip	__OBJC_LABEL_PROTOCOL_$_UITextFieldDelegate
	.no_dead_strip	__OBJC_PROTOCOL_$_NSObject
	.no_dead_strip	__OBJC_PROTOCOL_$_UITextFieldDelegate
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
	.asciz	"ARIEditingControlsView"
l_rl_sn_0:
	.asciz	"UIView"
	.section	__DATA,__rl_classes,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_cn_0
	.quad	l_rl_sn_0
	.quad	_OBJC_CLASS_$_ARIEditingControlsView
.subsections_via_symbols
