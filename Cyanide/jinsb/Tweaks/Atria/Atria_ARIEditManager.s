	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function +[ARIEditManager sharedInstance]
lCPI0_0:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"+[ARIEditManager sharedInstance]":     ; @"\01+[ARIEditManager sharedInstance]"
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
	adrp	x16, "___32+[ARIEditManager sharedInstance]_block_invoke"@PAGE
	add	x16, x16, "___32+[ARIEditManager sharedInstance]_block_invoke"@PAGEOFF
	pacia	x16, x8
Lloh2:
	adrp	x8, "___block_descriptor_40_e5_v8?0l"@PAGE
Lloh3:
	add	x8, x8, "___block_descriptor_40_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #24]
	str	x0, [sp, #40]
Lloh4:
	adrp	x8, _sharedInstance.token@PAGE
Lloh5:
	ldr	x8, [x8, _sharedInstance.token@PAGEOFF]
	cmn	x8, #1
	b.ne	LBB0_3
; %bb.1:
	; InlineAsm Start
	; InlineAsm End
LBB0_2:
Lloh6:
	adrp	x8, _sharedInstance.manager@PAGE
Lloh7:
	ldr	x0, [x8, _sharedInstance.manager@PAGEOFF]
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
	adrp	x0, _sharedInstance.token@PAGE
Lloh9:
	add	x0, x0, _sharedInstance.token@PAGEOFF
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
	.p2align	2                               ; -- Begin function __32+[ARIEditManager sharedInstance]_block_invoke
"___32+[ARIEditManager sharedInstance]_block_invoke": ; @"__32+[ARIEditManager sharedInstance]_block_invoke"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	ldr	x0, [x0, #32]
	bl	_objc_alloc_init
	adrp	x9, _sharedInstance.manager@PAGE
	ldr	x8, [x9, _sharedInstance.manager@PAGEOFF]
	str	x0, [x9, _sharedInstance.manager@PAGEOFF]
	mov	x0, x8
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp1
	brk	#0xc471
Ltmp1:
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[ARIEditManager toggleEditView:withTargetLocation:]
lCPI2_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
lCPI2_1:
	.quad	0x3fc3333340000000              ; double 0.15000000596046448
lCPI2_2:
	.quad	0x3fc99999a0000000              ; double 0.20000000298023224
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[ARIEditManager toggleEditView:withTargetLocation:]": ; @"\01-[ARIEditManager toggleEditView:withTargetLocation:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #400
	stp	d9, d8, [sp, #288]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #304]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #320]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #336]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #352]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #368]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #384]            ; 16-byte Folded Spill
	add	x29, sp, #384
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
	mov	x21, x3
	mov	x22, x2
	mov	x20, x0
Lloh10:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh11:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh12:
	ldr	x8, [x8]
	stur	x8, [x29, #-112]
	mov	x0, x3
	bl	_objc_retain
	mov	x19, x0
	ldrb	w8, [x20, #8]
	cbz	w22, LBB2_6
; %bb.1:
	tbnz	w8, #0, LBB2_14
; %bb.2:
	mov	w8, #1                          ; =0x1
	strb	w8, [x20, #8]
	add	x0, x20, #16
	mov	x1, x21
	bl	_objc_storeStrong
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh13:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh14:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh15:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh16:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Lloh17:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.4@PAGE
Lloh18:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.4@PAGEOFF]
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	bl	_objc_release
	cbz	x24, LBB2_10
; %bb.3:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh19:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh20:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x20, #24]
	str	x0, [x20, #24]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
Lloh21:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.9@PAGE
Lloh22:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.9@PAGEOFF]
Lloh23:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh24:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
	mov	x0, x19
	mov	x1, x24
	bl	_objc_msgSend
	tbnz	w0, #0, LBB2_5
; %bb.4:
Lloh25:
	adrp	x2, l__unnamed_cfstring_.12@PAGE
Lloh26:
	add	x2, x2, l__unnamed_cfstring_.12@PAGEOFF
	mov	x0, x19
	mov	x1, x24
	bl	_objc_msgSend
	tbz	w0, #0, LBB2_11
LBB2_5:
	strb	wzr, [x20, #10]
	b	LBB2_12
LBB2_6:
	cbz	w8, LBB2_14
; %bb.7:
	strb	wzr, [x20, #8]
	ldr	x0, [x20, #16]
	str	xzr, [x20, #16]
	bl	_objc_release
	ldrb	w8, [x20, #9]
	cmp	w8, #1
	b.ne	LBB2_9
; %bb.8:
Lloh27:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh28:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh29:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh30:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh31:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.46@PAGE
Lloh32:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.46@PAGEOFF]
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	strb	wzr, [x20, #9]
LBB2_9:
Lloh33:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.34@PAGE
Lloh34:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.34@PAGEOFF]
	add	x8, sp, #40
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #40]
Lloh35:
	adrp	x9, lCPI2_0@PAGE
Lloh36:
	ldr	d0, [x9, lCPI2_0@PAGEOFF]
	str	d0, [sp, #48]
	add	x8, x8, #16
	adrp	x16, "___52-[ARIEditManager toggleEditView:withTargetLocation:]_block_invoke.47"@PAGE
	add	x16, x16, "___52-[ARIEditManager toggleEditView:withTargetLocation:]_block_invoke.47"@PAGEOFF
	pacia	x16, x8
Lloh37:
	adrp	x8, "___block_descriptor_40_e8_32s_e5_v8?0l"@PAGE
Lloh38:
	add	x8, x8, "___block_descriptor_40_e8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #56]
	str	x20, [sp, #72]
	mov	x8, sp
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp]
	str	d0, [sp, #8]
	add	x8, x8, #16
	adrp	x16, "___52-[ARIEditManager toggleEditView:withTargetLocation:]_block_invoke_2"@PAGE
	add	x16, x16, "___52-[ARIEditManager toggleEditView:withTargetLocation:]_block_invoke_2"@PAGEOFF
	pacia	x16, x8
Lloh39:
	adrp	x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGE
Lloh40:
	add	x8, x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGEOFF
	stp	x16, x8, [sp, #16]
	str	x20, [sp, #32]
Lloh41:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh42:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
Lloh43:
	adrp	x8, lCPI2_1@PAGE
Lloh44:
	ldr	d0, [x8, lCPI2_1@PAGEOFF]
	movi.2d	v1, #0000000000000000
	add	x3, sp, #40
	mov	x4, sp
	mov	w2, #65536                      ; =0x10000
	bl	_objc_msgSend
	b	LBB2_14
LBB2_10:
	strb	wzr, [x20, #8]
	ldr	x0, [x20, #16]
	str	xzr, [x20, #16]
	b	LBB2_13
LBB2_11:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	ldr	x2, [x20, #24]
Lloh45:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.14@PAGE
Lloh46:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.14@PAGEOFF]
	bl	_objc_msgSend
	strb	w0, [x20, #10]
	mov	x0, x23
	bl	_objc_release
LBB2_12:
Lloh47:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.15@PAGE
Lloh48:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.15@PAGEOFF]
	bl	_objc_alloc
Lloh49:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh50:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x23, x0
Lloh51:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.19@PAGE
Lloh52:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.19@PAGEOFF]
	movi.2d	v0, #0000000000000000
	bl	_objc_msgSend
	sub	x8, x29, #168
	fmov	d0, #0.25000000
	fmov	d1, #0.25000000
	bl	_CGAffineTransformMakeScale
	ldur	q0, [x29, #-168]
	ldur	q1, [x29, #-152]
	stp	q0, q1, [sp, #160]
	ldur	q0, [x29, #-136]
	str	q0, [sp, #192]
Lloh53:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh54:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
	add	x2, sp, #160
	mov	x0, x23
	bl	_objc_msgSend
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh55:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.23@PAGE
Lloh56:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.23@PAGEOFF]
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
Lloh57:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.24@PAGE
Lloh58:
	ldr	x25, [x8, _OBJC_CLASSLIST_REFERENCES_$_.24@PAGEOFF]
Lloh59:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.26@PAGE
Lloh60:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.26@PAGEOFF]
	mov	x0, x23
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh61:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh62:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	mov	x0, x24
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x27, x0
	stur	x0, [x29, #-120]
Lloh63:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.29@PAGE
Lloh64:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.29@PAGEOFF]
Lloh65:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.31@PAGE
Lloh66:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.31@PAGEOFF]
	sub	x2, x29, #120
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x28, x0
Lloh67:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.33@PAGE
Lloh68:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.33@PAGEOFF]
	mov	x0, x25
	mov	x2, x28
	bl	_objc_msgSend
	mov	x0, x28
	bl	_objc_release
	mov	x0, x27
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
Lloh69:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.34@PAGE
Lloh70:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.34@PAGEOFF]
	add	x8, sp, #120
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #120]
Lloh71:
	adrp	x9, lCPI2_0@PAGE
Lloh72:
	ldr	d8, [x9, lCPI2_0@PAGEOFF]
	str	d8, [sp, #128]
	add	x8, x8, #16
	adrp	x16, "___52-[ARIEditManager toggleEditView:withTargetLocation:]_block_invoke"@PAGE
	add	x16, x16, "___52-[ARIEditManager toggleEditView:withTargetLocation:]_block_invoke"@PAGEOFF
	pacia	x16, x8
Lloh73:
	adrp	x8, "___block_descriptor_40_e8_32s_e5_v8?0l"@PAGE
Lloh74:
	add	x8, x8, "___block_descriptor_40_e8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #136]
	mov	x0, x23
	bl	_objc_retain
	str	x0, [sp, #152]
	add	x8, sp, #80
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #80]
	str	d8, [sp, #88]
	add	x8, x8, #16
	adrp	x16, "___52-[ARIEditManager toggleEditView:withTargetLocation:]_block_invoke.35"@PAGE
	add	x16, x16, "___52-[ARIEditManager toggleEditView:withTargetLocation:]_block_invoke.35"@PAGEOFF
	pacia	x16, x8
Lloh75:
	adrp	x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGE
Lloh76:
	add	x8, x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGEOFF
	stp	x16, x8, [sp, #96]
	str	x0, [sp, #112]
Lloh77:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh78:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
	bl	_objc_retain
	mov	x24, x0
Lloh79:
	adrp	x8, lCPI2_2@PAGE
Lloh80:
	ldr	d0, [x8, lCPI2_2@PAGEOFF]
	fmov	d1, #0.25000000
	add	x3, sp, #120
	add	x4, sp, #80
	mov	x0, x22
	mov	x1, x23
	mov	w2, #131072                     ; =0x20000
	bl	_objc_msgSend
Lloh81:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.44@PAGE
Lloh82:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.44@PAGEOFF]
	mov	x0, x20
	mov	x2, x24
	bl	_objc_msgSend
	ldr	x0, [sp, #112]
	bl	_objc_release
	ldr	x0, [sp, #152]
	bl	_objc_release
	mov	x0, x24
LBB2_13:
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
LBB2_14:
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-112]
Lloh83:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh84:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh85:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB2_16
; %bb.15:
	ldp	x29, x30, [sp, #384]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #368]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #352]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #336]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #320]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #304]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #288]              ; 16-byte Folded Reload
	add	sp, sp, #400
	retab
LBB2_16:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh10, Lloh11, Lloh12
	.loh AdrpLdr	Lloh17, Lloh18
	.loh AdrpLdr	Lloh15, Lloh16
	.loh AdrpLdr	Lloh13, Lloh14
	.loh AdrpAdd	Lloh23, Lloh24
	.loh AdrpLdr	Lloh21, Lloh22
	.loh AdrpLdr	Lloh19, Lloh20
	.loh AdrpAdd	Lloh25, Lloh26
	.loh AdrpLdr	Lloh31, Lloh32
	.loh AdrpLdr	Lloh29, Lloh30
	.loh AdrpAdrp	Lloh27, Lloh29
	.loh AdrpLdr	Lloh27, Lloh28
	.loh AdrpLdr	Lloh43, Lloh44
	.loh AdrpAdrp	Lloh41, Lloh43
	.loh AdrpLdr	Lloh41, Lloh42
	.loh AdrpAdd	Lloh39, Lloh40
	.loh AdrpAdd	Lloh37, Lloh38
	.loh AdrpLdr	Lloh35, Lloh36
	.loh AdrpLdr	Lloh33, Lloh34
	.loh AdrpLdr	Lloh45, Lloh46
	.loh AdrpLdr	Lloh81, Lloh82
	.loh AdrpLdr	Lloh79, Lloh80
	.loh AdrpLdr	Lloh77, Lloh78
	.loh AdrpAdd	Lloh75, Lloh76
	.loh AdrpAdd	Lloh73, Lloh74
	.loh AdrpLdr	Lloh71, Lloh72
	.loh AdrpLdr	Lloh69, Lloh70
	.loh AdrpLdr	Lloh67, Lloh68
	.loh AdrpLdr	Lloh65, Lloh66
	.loh AdrpAdrp	Lloh63, Lloh65
	.loh AdrpLdr	Lloh63, Lloh64
	.loh AdrpLdr	Lloh61, Lloh62
	.loh AdrpLdr	Lloh59, Lloh60
	.loh AdrpAdrp	Lloh57, Lloh59
	.loh AdrpLdr	Lloh57, Lloh58
	.loh AdrpLdr	Lloh55, Lloh56
	.loh AdrpLdr	Lloh53, Lloh54
	.loh AdrpLdr	Lloh51, Lloh52
	.loh AdrpLdr	Lloh49, Lloh50
	.loh AdrpLdr	Lloh47, Lloh48
	.loh AdrpLdrGotLdr	Lloh83, Lloh84, Lloh85
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __52-[ARIEditManager toggleEditView:withTargetLocation:]_block_invoke
"___52-[ARIEditManager toggleEditView:withTargetLocation:]_block_invoke": ; @"__52-[ARIEditManager toggleEditView:withTargetLocation:]_block_invoke"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #128
	stp	x20, x19, [sp, #96]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
	add	x29, sp, #112
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
	ldr	x0, [x0, #32]
Lloh86:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.19@PAGE
Lloh87:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.19@PAGEOFF]
	fmov	d0, #1.00000000
	bl	_objc_msgSend
	add	x8, sp, #48
	fmov	d0, #1.00000000
	fmov	d1, #1.00000000
	bl	_CGAffineTransformMakeScale
	ldr	x0, [x19, #32]
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
Lloh88:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh89:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
	mov	x2, sp
	bl	_objc_msgSend
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	add	sp, sp, #128
	retab
	.loh AdrpLdr	Lloh88, Lloh89
	.loh AdrpLdr	Lloh86, Lloh87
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
	.p2align	2                               ; -- Begin function __52-[ARIEditManager toggleEditView:withTargetLocation:]_block_invoke.35
"___52-[ARIEditManager toggleEditView:withTargetLocation:]_block_invoke.35": ; @"__52-[ARIEditManager toggleEditView:withTargetLocation:]_block_invoke.35"
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #32]
Lloh90:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.37@PAGE
Lloh91:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.37@PAGEOFF]
	mov	x2, #0                          ; =0x0
	b	_objc_msgSend
	.loh AdrpLdr	Lloh90, Lloh91
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function __52-[ARIEditManager toggleEditView:withTargetLocation:]_block_invoke.47
lCPI7_0:
	.quad	0x3fc99999a0000000              ; double 0.20000000298023224
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"___52-[ARIEditManager toggleEditView:withTargetLocation:]_block_invoke.47": ; @"__52-[ARIEditManager toggleEditView:withTargetLocation:]_block_invoke.47"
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
	ldr	x0, [x0, #32]
Lloh92:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.49@PAGE
Lloh93:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.49@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh94:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.19@PAGE
Lloh95:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.19@PAGEOFF]
	movi.2d	v0, #0000000000000000
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
Lloh96:
	adrp	x8, lCPI7_0@PAGE
Lloh97:
	ldr	d0, [x8, lCPI7_0@PAGEOFF]
	add	x8, sp, #48
	mov.16b	v1, v0
	bl	_CGAffineTransformMakeScale
	ldr	x0, [x19, #32]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldp	q0, q1, [sp, #48]
	stp	q0, q1, [sp]
	ldr	q0, [sp, #80]
	str	q0, [sp, #32]
Lloh98:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh99:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
	mov	x2, sp
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	add	sp, sp, #144
	retab
	.loh AdrpLdr	Lloh98, Lloh99
	.loh AdrpLdr	Lloh96, Lloh97
	.loh AdrpLdr	Lloh94, Lloh95
	.loh AdrpLdr	Lloh92, Lloh93
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __52-[ARIEditManager toggleEditView:withTargetLocation:]_block_invoke_2
"___52-[ARIEditManager toggleEditView:withTargetLocation:]_block_invoke_2": ; @"__52-[ARIEditManager toggleEditView:withTargetLocation:]_block_invoke_2"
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
Lloh100:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.49@PAGE
Lloh101:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.49@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh102:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh103:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x19, #32]
Lloh104:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.44@PAGE
Lloh105:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.44@PAGEOFF]
	mov	x2, #0                          ; =0x0
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp2
	brk	#0xc471
Ltmp2:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh104, Lloh105
	.loh AdrpLdr	Lloh102, Lloh103
	.loh AdrpLdr	Lloh100, Lloh101
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditManager setDockLayoutQueued]
"-[ARIEditManager setDockLayoutQueued]": ; @"\01-[ARIEditManager setDockLayoutQueued]"
	.cfi_startproc
; %bb.0:
	mov	w8, #1                          ; =0x1
	strb	w8, [x0, #9]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditManager presentEditAlert]
"-[ARIEditManager presentEditAlert]":   ; @"\01-[ARIEditManager presentEditAlert]"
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
	mov	x22, x0
	adrp	x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh106:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh107:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh108:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.52@PAGE
Lloh109:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.52@PAGEOFF]
Lloh110:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.60@PAGE
Lloh111:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.60@PAGEOFF]
Lloh112:
	adrp	x2, l__unnamed_cfstring_.55@PAGE
Lloh113:
	add	x2, x2, l__unnamed_cfstring_.55@PAGEOFF
Lloh114:
	adrp	x3, l__unnamed_cfstring_.58@PAGE
Lloh115:
	add	x3, x3, l__unnamed_cfstring_.58@PAGEOFF
	mov	w4, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh116:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.68@PAGE
Lloh117:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.68@PAGEOFF]
Lloh118:
	adrp	x2, l__unnamed_cfstring_.63@PAGE
Lloh119:
	add	x2, x2, l__unnamed_cfstring_.63@PAGEOFF
Lloh120:
	adrp	x3, l__unnamed_cfstring_.66@PAGE
Lloh121:
	add	x3, x3, l__unnamed_cfstring_.66@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Lloh122:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.70@PAGE
Lloh123:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.70@PAGEOFF]
	mov	x0, x20
	mov	x1, x23
	mov	x2, x25
	bl	_objc_msgSend
	mov	x0, x25
	bl	_objc_release
Lloh124:
	adrp	x2, l__unnamed_cfstring_.73@PAGE
Lloh125:
	add	x2, x2, l__unnamed_cfstring_.73@PAGEOFF
Lloh126:
	adrp	x3, l__unnamed_cfstring_@PAGE
Lloh127:
	add	x3, x3, l__unnamed_cfstring_@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x20
	mov	x1, x23
	mov	x2, x25
	bl	_objc_msgSend
	mov	x0, x25
	bl	_objc_release
Lloh128:
	adrp	x2, l__unnamed_cfstring_.76@PAGE
Lloh129:
	add	x2, x2, l__unnamed_cfstring_.76@PAGEOFF
Lloh130:
	adrp	x3, l__unnamed_cfstring_.79@PAGE
Lloh131:
	add	x3, x3, l__unnamed_cfstring_.79@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x20
	mov	x1, x23
	mov	x2, x25
	bl	_objc_msgSend
	mov	x0, x25
	bl	_objc_release
Lloh132:
	adrp	x2, l__unnamed_cfstring_.82@PAGE
Lloh133:
	add	x2, x2, l__unnamed_cfstring_.82@PAGEOFF
Lloh134:
	adrp	x3, l__unnamed_cfstring_.12@PAGE
Lloh135:
	add	x3, x3, l__unnamed_cfstring_.12@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	mov	x0, x20
	mov	x1, x23
	mov	x2, x25
	bl	_objc_msgSend
	mov	x0, x25
	bl	_objc_release
Lloh136:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh137:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
Lloh138:
	adrp	x2, l__unnamed_cfstring_.85@PAGE
Lloh139:
	add	x2, x2, l__unnamed_cfstring_.85@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
	cbz	w0, LBB10_2
; %bb.1:
Lloh140:
	adrp	x2, l__unnamed_cfstring_.90@PAGE
Lloh141:
	add	x2, x2, l__unnamed_cfstring_.90@PAGEOFF
Lloh142:
	adrp	x3, l__unnamed_cfstring_.93@PAGE
Lloh143:
	add	x3, x3, l__unnamed_cfstring_.93@PAGEOFF
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
LBB10_2:
Lloh144:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.94@PAGE
Lloh145:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.94@PAGEOFF]
Lloh146:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.100@PAGE
Lloh147:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.100@PAGEOFF]
Lloh148:
	adrp	x2, l__unnamed_cfstring_.97@PAGE
Lloh149:
	add	x2, x2, l__unnamed_cfstring_.97@PAGEOFF
Lloh150:
	adrp	x4, ___block_literal_global@PAGE
Lloh151:
	add	x4, x4, ___block_literal_global@PAGEOFF
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x23
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh152:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh153:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh154:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.102@PAGE
Lloh155:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.102@PAGEOFF]
	mov	x2, x20
	mov	w3, #1                          ; =0x1
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp3
	brk	#0xc471
Ltmp3:
	b	_objc_release
	.loh AdrpAdd	Lloh138, Lloh139
	.loh AdrpLdr	Lloh136, Lloh137
	.loh AdrpAdd	Lloh134, Lloh135
	.loh AdrpAdd	Lloh132, Lloh133
	.loh AdrpAdd	Lloh130, Lloh131
	.loh AdrpAdd	Lloh128, Lloh129
	.loh AdrpAdd	Lloh126, Lloh127
	.loh AdrpAdd	Lloh124, Lloh125
	.loh AdrpLdr	Lloh122, Lloh123
	.loh AdrpAdd	Lloh120, Lloh121
	.loh AdrpAdd	Lloh118, Lloh119
	.loh AdrpLdr	Lloh116, Lloh117
	.loh AdrpAdd	Lloh114, Lloh115
	.loh AdrpAdd	Lloh112, Lloh113
	.loh AdrpLdr	Lloh110, Lloh111
	.loh AdrpAdrp	Lloh108, Lloh110
	.loh AdrpLdr	Lloh108, Lloh109
	.loh AdrpLdr	Lloh106, Lloh107
	.loh AdrpAdd	Lloh142, Lloh143
	.loh AdrpAdd	Lloh140, Lloh141
	.loh AdrpLdr	Lloh154, Lloh155
	.loh AdrpLdr	Lloh152, Lloh153
	.loh AdrpAdd	Lloh150, Lloh151
	.loh AdrpAdd	Lloh148, Lloh149
	.loh AdrpLdr	Lloh146, Lloh147
	.loh AdrpAdrp	Lloh144, Lloh146
	.loh AdrpLdr	Lloh144, Lloh145
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __34-[ARIEditManager presentEditAlert]_block_invoke
"___34-[ARIEditManager presentEditAlert]_block_invoke": ; @"__34-[ARIEditManager presentEditAlert]_block_invoke"
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[ARIEditManager _createEditAlertAction:editLocation:]
lCPI12_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[ARIEditManager _createEditAlertAction:editLocation:]": ; @"\01-[ARIEditManager _createEditAlertAction:editLocation:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #96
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
	mov	x19, x2
	mov	x20, x0
	mov	x0, x3
	bl	_objc_retain
Lloh156:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.94@PAGE
Lloh157:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_.94@PAGEOFF]
	mov	x8, sp
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp]
Lloh158:
	adrp	x9, lCPI12_0@PAGE
Lloh159:
	ldr	d0, [x9, lCPI12_0@PAGEOFF]
	str	d0, [sp, #8]
	add	x8, x8, #16
	adrp	x16, "___54-[ARIEditManager _createEditAlertAction:editLocation:]_block_invoke"@PAGE
	add	x16, x16, "___54-[ARIEditManager _createEditAlertAction:editLocation:]_block_invoke"@PAGEOFF
	pacia	x16, x8
Lloh160:
	adrp	x8, "___block_descriptor_48_e8_32s40s_e23_v16?0\"UIAlertAction\"8l"@PAGE
Lloh161:
	add	x8, x8, "___block_descriptor_48_e8_32s40s_e23_v16?0\"UIAlertAction\"8l"@PAGEOFF
	stp	x16, x8, [sp, #16]
	stp	x20, x0, [sp, #32]
Lloh162:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.100@PAGE
Lloh163:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.100@PAGEOFF]
	bl	_objc_retain
	mov	x22, x0
	mov	x4, sp
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [sp, #40]
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #96
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp4
	brk	#0xc471
Ltmp4:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh162, Lloh163
	.loh AdrpAdd	Lloh160, Lloh161
	.loh AdrpLdr	Lloh158, Lloh159
	.loh AdrpLdr	Lloh156, Lloh157
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __54-[ARIEditManager _createEditAlertAction:editLocation:]_block_invoke
"___54-[ARIEditManager _createEditAlertAction:editLocation:]_block_invoke": ; @"__54-[ARIEditManager _createEditAlertAction:editLocation:]_block_invoke"
	.cfi_startproc
; %bb.0:
	ldp	x8, x3, [x0, #32]
Lloh164:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.104@PAGE
Lloh165:
	ldr	x1, [x9, _OBJC_SELECTOR_REFERENCES_.104@PAGEOFF]
	mov	x0, x8
	mov	w2, #1                          ; =0x1
	b	_objc_msgSend
	.loh AdrpLdr	Lloh164, Lloh165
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
	tbz	x16, #62, Ltmp5
	brk	#0xc471
Ltmp5:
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
	tbz	x16, #62, Ltmp6
	brk	#0xc471
Ltmp6:
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditManager currentValidSettings]
"-[ARIEditManager currentValidSettings]": ; @"\01-[ARIEditManager currentValidSettings]"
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
Lloh166:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.49@PAGE
Lloh167:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.49@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh168:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.106@PAGE
Lloh169:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.106@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp7
	brk	#0xc471
Ltmp7:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh168, Lloh169
	.loh AdrpLdr	Lloh166, Lloh167
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditManager toggleSingleListMode]
"-[ARIEditManager toggleSingleListMode]": ; @"\01-[ARIEditManager toggleSingleListMode]"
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
	ldrb	w8, [x0, #10]
	eor	w9, w8, #0x1
	strb	w9, [x0, #10]
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	adrp	x24, _OBJC_SELECTOR_REFERENCES_@PAGE
	tbnz	w8, #0, LBB17_5
; %bb.1:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x20, [x24, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh170:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh171:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldr	x8, [x19, #24]
	str	x0, [x19, #24]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	ldrb	w8, [x19, #10]
	cmp	w8, #1
	b.ne	LBB17_5
; %bb.2:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	ldr	x2, [x19, #24]
Lloh172:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.14@PAGE
Lloh173:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.14@PAGEOFF]
	bl	_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
	tbz	w22, #0, LBB17_7
; %bb.3:
	ldrb	w8, [x19, #10]
	tbz	w8, #0, LBB17_5
; %bb.4:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	retab
LBB17_5:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	ldr	x1, [x24, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x19, #24]
Lloh174:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.110@PAGE
Lloh175:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.110@PAGEOFF]
LBB17_6:
	bl	_objc_msgSend
	mov	x0, x20
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp8
	brk	#0xc471
Ltmp8:
	b	_objc_release
LBB17_7:
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	ldr	x2, [x19, #24]
Lloh176:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh177:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
	b	LBB17_6
	.loh AdrpLdr	Lloh170, Lloh171
	.loh AdrpLdr	Lloh172, Lloh173
	.loh AdrpLdr	Lloh174, Lloh175
	.loh AdrpLdr	Lloh176, Lloh177
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditManager currentIconListViewIfSinglePage]
"-[ARIEditManager currentIconListViewIfSinglePage]": ; @"\01-[ARIEditManager currentIconListViewIfSinglePage]"
	.cfi_startproc
; %bb.0:
	ldrb	w8, [x0, #10]
	cmp	w8, #1
	b.ne	LBB18_2
; %bb.1:
	ldr	x0, [x0, #24]
	b	_objc_retainAutoreleaseReturnValue
LBB18_2:
	mov	x0, #0                          ; =0x0
	b	_objc_retainAutoreleaseReturnValue
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditManager collectionView:cellForItemAtIndexPath:]
"-[ARIEditManager collectionView:cellForItemAtIndexPath:]": ; @"\01-[ARIEditManager collectionView:cellForItemAtIndexPath:]"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #96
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
	mov	x19, x2
	mov	x20, x0
Lloh178:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.115@PAGE
Lloh179:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.115@PAGEOFF]
	mov	x0, x3
	bl	_objc_retain
	mov	x22, x0
Lloh180:
	adrp	x2, l__unnamed_cfstring_.113@PAGE
Lloh181:
	add	x2, x2, l__unnamed_cfstring_.113@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	mov	x3, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh182:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.49@PAGE
Lloh183:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.49@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh184:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.106@PAGE
Lloh185:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.106@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh186:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh187:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
Lloh188:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.119@PAGE
Lloh189:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.119@PAGEOFF]
	mov	x0, x23
	mov	x1, x22
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x23
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
Lloh190:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh191:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh192:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh193:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh194:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.121@PAGE
Lloh195:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.121@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh196:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.123@PAGE
Lloh197:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.123@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh198:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.125@PAGE
Lloh199:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.125@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
Lloh200:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.127@PAGE
Lloh201:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.127@PAGEOFF]
	mov	x2, x24
	bl	_objc_msgSend
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
Lloh202:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.132@PAGE
Lloh203:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.132@PAGEOFF]
Lloh204:
	adrp	x2, l__unnamed_cfstring_.130@PAGE
Lloh205:
	add	x2, x2, l__unnamed_cfstring_.130@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh206:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.134@PAGE
Lloh207:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.134@PAGEOFF]
	bl	_objc_msgSend
	cmp	x0, #2
	b.lo	LBB19_2
; %bb.1:
	mov	x0, x21
	mov	x1, x22
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh208:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh209:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Lloh210:
	adrp	x2, l__unnamed_cfstring_.130@PAGE
Lloh211:
	add	x2, x2, l__unnamed_cfstring_.130@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh212:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.141@PAGE
Lloh213:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.141@PAGEOFF]
Lloh214:
	adrp	x3, l__unnamed_cfstring_.139@PAGE
Lloh215:
	add	x3, x3, l__unnamed_cfstring_.139@PAGEOFF
	mov	x0, x20
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x20
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x20, x24
LBB19_2:
Lloh216:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.142@PAGE
Lloh217:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.142@PAGEOFF]
Lloh218:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.147@PAGE
Lloh219:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.147@PAGEOFF]
	str	x20, [sp]
Lloh220:
	adrp	x2, l__unnamed_cfstring_.145@PAGE
Lloh221:
	add	x2, x2, l__unnamed_cfstring_.145@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	adrp	x26, _OBJC_CLASSLIST_REFERENCES_$_.148@PAGE
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.148@PAGEOFF]
Lloh222:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.150@PAGE
Lloh223:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.150@PAGEOFF]
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh224:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.152@PAGE
Lloh225:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.152@PAGEOFF]
	mov	w2, #2                          ; =0x2
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x25, x0
	cbnz	x0, LBB19_4
; %bb.3:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_.148@PAGEOFF]
Lloh226:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.157@PAGE
Lloh227:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.157@PAGEOFF]
Lloh228:
	adrp	x2, l__unnamed_cfstring_.155@PAGE
Lloh229:
	add	x2, x2, l__unnamed_cfstring_.155@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
LBB19_4:
Lloh230:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.159@PAGE
Lloh231:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.159@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
Lloh232:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.161@PAGE
Lloh233:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.161@PAGEOFF]
	mov	x2, x25
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
	cbnz	x24, LBB19_6
; %bb.5:
	mov	x0, x25
	bl	_objc_release
LBB19_6:
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #96
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp9
	brk	#0xc471
Ltmp9:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh206, Lloh207
	.loh AdrpAdd	Lloh204, Lloh205
	.loh AdrpLdr	Lloh202, Lloh203
	.loh AdrpLdr	Lloh200, Lloh201
	.loh AdrpLdr	Lloh198, Lloh199
	.loh AdrpLdr	Lloh196, Lloh197
	.loh AdrpLdr	Lloh194, Lloh195
	.loh AdrpLdr	Lloh192, Lloh193
	.loh AdrpAdrp	Lloh190, Lloh192
	.loh AdrpLdr	Lloh190, Lloh191
	.loh AdrpLdr	Lloh188, Lloh189
	.loh AdrpLdr	Lloh186, Lloh187
	.loh AdrpLdr	Lloh184, Lloh185
	.loh AdrpLdr	Lloh182, Lloh183
	.loh AdrpAdd	Lloh180, Lloh181
	.loh AdrpLdr	Lloh178, Lloh179
	.loh AdrpAdd	Lloh214, Lloh215
	.loh AdrpLdr	Lloh212, Lloh213
	.loh AdrpAdd	Lloh210, Lloh211
	.loh AdrpLdr	Lloh208, Lloh209
	.loh AdrpLdr	Lloh224, Lloh225
	.loh AdrpLdr	Lloh222, Lloh223
	.loh AdrpAdd	Lloh220, Lloh221
	.loh AdrpLdr	Lloh218, Lloh219
	.loh AdrpAdrp	Lloh216, Lloh218
	.loh AdrpLdr	Lloh216, Lloh217
	.loh AdrpAdd	Lloh228, Lloh229
	.loh AdrpLdr	Lloh226, Lloh227
	.loh AdrpLdr	Lloh232, Lloh233
	.loh AdrpLdr	Lloh230, Lloh231
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditManager collectionView:numberOfItemsInSection:]
"-[ARIEditManager collectionView:numberOfItemsInSection:]": ; @"\01-[ARIEditManager collectionView:numberOfItemsInSection:]"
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
Lloh234:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.49@PAGE
Lloh235:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.49@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh236:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.106@PAGE
Lloh237:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.106@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh238:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.134@PAGE
Lloh239:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.134@PAGEOFF]
	bl	_objc_msgSend
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh238, Lloh239
	.loh AdrpLdr	Lloh236, Lloh237
	.loh AdrpLdr	Lloh234, Lloh235
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditManager collectionView:didSelectItemAtIndexPath:]
"-[ARIEditManager collectionView:didSelectItemAtIndexPath:]": ; @"\01-[ARIEditManager collectionView:didSelectItemAtIndexPath:]"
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
Lloh240:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.49@PAGE
Lloh241:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.49@PAGEOFF]
	mov	x0, x3
	bl	_objc_retain
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh242:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.106@PAGE
Lloh243:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.106@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh244:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh245:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	mov	x24, x0
	mov	x0, x21
	bl	_objc_release
Lloh246:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.119@PAGE
Lloh247:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.119@PAGEOFF]
	mov	x0, x23
	mov	x2, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh248:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.163@PAGE
Lloh249:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.163@PAGEOFF]
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh250:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.37@PAGE
Lloh251:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.37@PAGEOFF]
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp10
	brk	#0xc471
Ltmp10:
	b	_objc_release
	.loh AdrpLdr	Lloh250, Lloh251
	.loh AdrpLdr	Lloh248, Lloh249
	.loh AdrpLdr	Lloh246, Lloh247
	.loh AdrpLdr	Lloh244, Lloh245
	.loh AdrpLdr	Lloh242, Lloh243
	.loh AdrpLdr	Lloh240, Lloh241
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function -[ARIEditManager collectionView:layout:sizeForItemAtIndexPath:]
lCPI22_0:
	.quad	0x4050400000000000              ; double 65
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
"-[ARIEditManager collectionView:layout:sizeForItemAtIndexPath:]": ; @"\01-[ARIEditManager collectionView:layout:sizeForItemAtIndexPath:]"
	.cfi_startproc
; %bb.0:
Lloh252:
	adrp	x8, lCPI22_0@PAGE
Lloh253:
	ldr	d0, [x8, lCPI22_0@PAGEOFF]
	mov.16b	v1, v0
	ret
	.loh AdrpLdr	Lloh252, Lloh253
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditManager collectionView:layout:insetForSectionAtIndex:]
"-[ARIEditManager collectionView:layout:insetForSectionAtIndex:]": ; @"\01-[ARIEditManager collectionView:layout:insetForSectionAtIndex:]"
	.cfi_startproc
; %bb.0:
	fmov	d0, #5.00000000
	fmov	d1, #10.00000000
	fmov	d2, #10.00000000
	fmov	d3, #10.00000000
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditManager isEditing]
"-[ARIEditManager isEditing]":          ; @"\01-[ARIEditManager isEditing]"
	.cfi_startproc
; %bb.0:
	ldrb	w0, [x0, #8]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditManager singleListMode]
"-[ARIEditManager singleListMode]":     ; @"\01-[ARIEditManager singleListMode]"
	.cfi_startproc
; %bb.0:
	ldrb	w0, [x0, #10]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditManager editingLocation]
"-[ARIEditManager editingLocation]":    ; @"\01-[ARIEditManager editingLocation]"
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #16]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditManager editView]
"-[ARIEditManager editView]":           ; @"\01-[ARIEditManager editView]"
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #32]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditManager setEditView:]
"-[ARIEditManager setEditView:]":       ; @"\01-[ARIEditManager setEditView:]"
	.cfi_startproc
; %bb.0:
	mov	x1, x2
	add	x0, x0, #32
	b	_objc_storeStrong
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIEditManager .cxx_destruct]
"-[ARIEditManager .cxx_destruct]":      ; @"\01-[ARIEditManager .cxx_destruct]"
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
	add	x0, x0, #32
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
	add	x0, x19, #24
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
	add	x0, x19, #16
	mov	x1, #0                          ; =0x0
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp11
	brk	#0xc471
Ltmp11:
	b	_objc_storeStrong
	.cfi_endproc
                                        ; -- End function
.zerofill __DATA,__bss,_sharedInstance.token,8,3 ; @sharedInstance.token
.zerofill __DATA,__bss,_sharedInstance.manager,8,3 ; @sharedInstance.manager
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
	.quad	_OBJC_CLASS_$_ARITweakManager

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_:                  ; @OBJC_METH_VAR_NAME_
	.asciz	"sharedInstance"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1:                ; @OBJC_METH_VAR_NAME_.1
	.asciz	"homeScreenViewController"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.2
_OBJC_SELECTOR_REFERENCES_.2:
	.quad	l_OBJC_METH_VAR_NAME_.1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.3:                ; @OBJC_METH_VAR_NAME_.3
	.asciz	"view"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.4
_OBJC_SELECTOR_REFERENCES_.4:
	.quad	l_OBJC_METH_VAR_NAME_.3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.5:                ; @OBJC_METH_VAR_NAME_.5
	.asciz	"currentListView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.6
_OBJC_SELECTOR_REFERENCES_.6:
	.quad	l_OBJC_METH_VAR_NAME_.5

	.section	__TEXT,__cstring,cstring_literals
l_.str.7:                               ; @.str.7
	.asciz	"dock"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.7
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.8:                ; @OBJC_METH_VAR_NAME_.8
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.9
_OBJC_SELECTOR_REFERENCES_.9:
	.quad	l_OBJC_METH_VAR_NAME_.8

	.section	__TEXT,__cstring,cstring_literals
l_.str.11:                              ; @.str.11
	.asciz	"pagedot"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.12
l__unnamed_cfstring_.12:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.11
	.quad	7                               ; 0x7

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.13:               ; @OBJC_METH_VAR_NAME_.13
	.asciz	"doesCustomConfigForListViewExist:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.14
_OBJC_SELECTOR_REFERENCES_.14:
	.quad	l_OBJC_METH_VAR_NAME_.13

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.15"
_OBJC_CLASSLIST_REFERENCES_$_.15:
	.quad	_OBJC_CLASS_$_ARIEditingMainView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.16:               ; @OBJC_METH_VAR_NAME_.16
	.asciz	"initWithTarget:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.17
_OBJC_SELECTOR_REFERENCES_.17:
	.quad	l_OBJC_METH_VAR_NAME_.16

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.18:               ; @OBJC_METH_VAR_NAME_.18
	.asciz	"setAlpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.19
_OBJC_SELECTOR_REFERENCES_.19:
	.quad	l_OBJC_METH_VAR_NAME_.18

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.20:               ; @OBJC_METH_VAR_NAME_.20
	.asciz	"setTransform:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.21
_OBJC_SELECTOR_REFERENCES_.21:
	.quad	l_OBJC_METH_VAR_NAME_.20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.22:               ; @OBJC_METH_VAR_NAME_.22
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.23
_OBJC_SELECTOR_REFERENCES_.23:
	.quad	l_OBJC_METH_VAR_NAME_.22

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.24"
_OBJC_CLASSLIST_REFERENCES_$_.24:
	.quad	_OBJC_CLASS_$_NSLayoutConstraint

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.25:               ; @OBJC_METH_VAR_NAME_.25
	.asciz	"centerXAnchor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.26
_OBJC_SELECTOR_REFERENCES_.26:
	.quad	l_OBJC_METH_VAR_NAME_.25

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.27:               ; @OBJC_METH_VAR_NAME_.27
	.asciz	"constraintEqualToAnchor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.28
_OBJC_SELECTOR_REFERENCES_.28:
	.quad	l_OBJC_METH_VAR_NAME_.27

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.29"
_OBJC_CLASSLIST_REFERENCES_$_.29:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.30:               ; @OBJC_METH_VAR_NAME_.30
	.asciz	"arrayWithObjects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.31
_OBJC_SELECTOR_REFERENCES_.31:
	.quad	l_OBJC_METH_VAR_NAME_.30

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.32:               ; @OBJC_METH_VAR_NAME_.32
	.asciz	"activateConstraints:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.33
_OBJC_SELECTOR_REFERENCES_.33:
	.quad	l_OBJC_METH_VAR_NAME_.32

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.34"
_OBJC_CLASSLIST_REFERENCES_$_.34:
	.quad	_OBJC_CLASS_$_UIView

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
	.quad	l_.str
	.quad	256                             ; 0x100

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.36:               ; @OBJC_METH_VAR_NAME_.36
	.asciz	"toggleOptionsView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.37
_OBJC_SELECTOR_REFERENCES_.37:
	.quad	l_OBJC_METH_VAR_NAME_.36

	.section	__TEXT,__cstring,cstring_literals
l_.str.38:                              ; @.str.38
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
	.quad	l_.str.38
	.quad	256                             ; 0x100

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.41:               ; @OBJC_METH_VAR_NAME_.41
	.asciz	"animateWithDuration:delay:options:animations:completion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.42
_OBJC_SELECTOR_REFERENCES_.42:
	.quad	l_OBJC_METH_VAR_NAME_.41

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.43:               ; @OBJC_METH_VAR_NAME_.43
	.asciz	"setEditView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.44
_OBJC_SELECTOR_REFERENCES_.44:
	.quad	l_OBJC_METH_VAR_NAME_.43

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.45:               ; @OBJC_METH_VAR_NAME_.45
	.asciz	"relayoutEntireIconModel"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.46
_OBJC_SELECTOR_REFERENCES_.46:
	.quad	l_OBJC_METH_VAR_NAME_.45

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.48:               ; @OBJC_METH_VAR_NAME_.48
	.asciz	"editView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.49
_OBJC_SELECTOR_REFERENCES_.49:
	.quad	l_OBJC_METH_VAR_NAME_.48

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.50:               ; @OBJC_METH_VAR_NAME_.50
	.asciz	"removeFromSuperview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.51
_OBJC_SELECTOR_REFERENCES_.51:
	.quad	l_OBJC_METH_VAR_NAME_.50

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.52"
_OBJC_CLASSLIST_REFERENCES_$_.52:
	.quad	_OBJC_CLASS_$_UIAlertController

	.section	__TEXT,__cstring,cstring_literals
l_.str.54:                              ; @.str.54
	.asciz	"Atria"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.55
l__unnamed_cfstring_.55:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.54
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.57:                              ; @.str.57
	.asciz	"What would you like to edit?"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.58
l__unnamed_cfstring_.58:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.57
	.quad	28                              ; 0x1c

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.59:               ; @OBJC_METH_VAR_NAME_.59
	.asciz	"alertControllerWithTitle:message:preferredStyle:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.60
_OBJC_SELECTOR_REFERENCES_.60:
	.quad	l_OBJC_METH_VAR_NAME_.59

	.section	__TEXT,__cstring,cstring_literals
l_.str.62:                              ; @.str.62
	.asciz	"Homescreen Pages"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.63
l__unnamed_cfstring_.63:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.62
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.65:                              ; @.str.65
	.asciz	"hs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.66
l__unnamed_cfstring_.66:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.65
	.quad	2                               ; 0x2

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.67:               ; @OBJC_METH_VAR_NAME_.67
	.asciz	"_createEditAlertAction:editLocation:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.68
_OBJC_SELECTOR_REFERENCES_.68:
	.quad	l_OBJC_METH_VAR_NAME_.67

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.69:               ; @OBJC_METH_VAR_NAME_.69
	.asciz	"addAction:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.70
_OBJC_SELECTOR_REFERENCES_.70:
	.quad	l_OBJC_METH_VAR_NAME_.69

	.section	__TEXT,__cstring,cstring_literals
l_.str.72:                              ; @.str.72
	.asciz	"Dock"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.73
l__unnamed_cfstring_.73:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.72
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.75:                              ; @.str.75
	.asciz	"Page Labels"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.76
l__unnamed_cfstring_.76:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.75
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.78:                              ; @.str.78
	.asciz	"label"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.79
l__unnamed_cfstring_.79:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.78
	.quad	5                               ; 0x5

	.section	__TEXT,__cstring,cstring_literals
l_.str.81:                              ; @.str.81
	.asciz	"Page Dots"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.82
l__unnamed_cfstring_.82:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.81
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.84:                              ; @.str.84
	.asciz	"showBackground"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.85
l__unnamed_cfstring_.85:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.84
	.quad	14                              ; 0xe

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.86:               ; @OBJC_METH_VAR_NAME_.86
	.asciz	"boolValueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.87
_OBJC_SELECTOR_REFERENCES_.87:
	.quad	l_OBJC_METH_VAR_NAME_.86

	.section	__TEXT,__cstring,cstring_literals
l_.str.89:                              ; @.str.89
	.asciz	"Background Blur"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.90
l__unnamed_cfstring_.90:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.89
	.quad	15                              ; 0xf

	.section	__TEXT,__cstring,cstring_literals
l_.str.92:                              ; @.str.92
	.asciz	"blur"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.93
l__unnamed_cfstring_.93:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.92
	.quad	4                               ; 0x4

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.94"
_OBJC_CLASSLIST_REFERENCES_$_.94:
	.quad	_OBJC_CLASS_$_UIAlertAction

	.section	__TEXT,__cstring,cstring_literals
l_.str.96:                              ; @.str.96
	.asciz	"Cancel"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.97
l__unnamed_cfstring_.97:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.96
	.quad	6                               ; 0x6

	.section	__TEXT,__cstring,cstring_literals
l_.str.98:                              ; @.str.98
	.asciz	"v16@?0@\"UIAlertAction\"8"

	.private_extern	"___block_descriptor_32_e23_v16?0\"UIAlertAction\"8l" ; @"__block_descriptor_32_e23_v16\01?0\01\22UIAlertAction\228l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e23_v16?0\"UIAlertAction\"8l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e23_v16?0\"UIAlertAction\"8l"
	.p2align	3, 0x0
"___block_descriptor_32_e23_v16?0\"UIAlertAction\"8l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.98
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	"___34-[ARIEditManager presentEditAlert]_block_invoke"@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e23_v16?0\"UIAlertAction\"8l"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.99:               ; @OBJC_METH_VAR_NAME_.99
	.asciz	"actionWithTitle:style:handler:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.100
_OBJC_SELECTOR_REFERENCES_.100:
	.quad	l_OBJC_METH_VAR_NAME_.99

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.101:              ; @OBJC_METH_VAR_NAME_.101
	.asciz	"presentViewController:animated:completion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.102
_OBJC_SELECTOR_REFERENCES_.102:
	.quad	l_OBJC_METH_VAR_NAME_.101

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.103:              ; @OBJC_METH_VAR_NAME_.103
	.asciz	"toggleEditView:withTargetLocation:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.104
_OBJC_SELECTOR_REFERENCES_.104:
	.quad	l_OBJC_METH_VAR_NAME_.103

	.private_extern	"___block_descriptor_48_e8_32s40s_e23_v16?0\"UIAlertAction\"8l" ; @"__block_descriptor_48_e8_32s40s_e23_v16\01?0\01\22UIAlertAction\228l"
	.section	__DATA,__const
	.globl	"___block_descriptor_48_e8_32s40s_e23_v16?0\"UIAlertAction\"8l"
	.weak_def_can_be_hidden	"___block_descriptor_48_e8_32s40s_e23_v16?0\"UIAlertAction\"8l"
	.p2align	3, 0x0
"___block_descriptor_48_e8_32s40s_e23_v16?0\"UIAlertAction\"8l":
	.quad	0                               ; 0x0
	.quad	48                              ; 0x30
	.quad	___copy_helper_block_e8_32s40s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s40s@AUTH(ia,0,addr)
	.quad	l_.str.98
	.quad	512                             ; 0x200

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.105:              ; @OBJC_METH_VAR_NAME_.105
	.asciz	"validsettingsForTarget"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.106
_OBJC_SELECTOR_REFERENCES_.106:
	.quad	l_OBJC_METH_VAR_NAME_.105

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.107:              ; @OBJC_METH_VAR_NAME_.107
	.asciz	"createCustomForListView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.108
_OBJC_SELECTOR_REFERENCES_.108:
	.quad	l_OBJC_METH_VAR_NAME_.107

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.109:              ; @OBJC_METH_VAR_NAME_.109
	.asciz	"deleteCustomForListView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.110
_OBJC_SELECTOR_REFERENCES_.110:
	.quad	l_OBJC_METH_VAR_NAME_.109

	.section	__TEXT,__cstring,cstring_literals
l_.str.112:                             ; @.str.112
	.asciz	"EditCell"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.113
l__unnamed_cfstring_.113:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.112
	.quad	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.114:              ; @OBJC_METH_VAR_NAME_.114
	.asciz	"dequeueReusableCellWithReuseIdentifier:forIndexPath:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.115
_OBJC_SELECTOR_REFERENCES_.115:
	.quad	l_OBJC_METH_VAR_NAME_.114

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.116:              ; @OBJC_METH_VAR_NAME_.116
	.asciz	"row"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.117
_OBJC_SELECTOR_REFERENCES_.117:
	.quad	l_OBJC_METH_VAR_NAME_.116

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.118:              ; @OBJC_METH_VAR_NAME_.118
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.119
_OBJC_SELECTOR_REFERENCES_.119:
	.quad	l_OBJC_METH_VAR_NAME_.118

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.120:              ; @OBJC_METH_VAR_NAME_.120
	.asciz	"getSettingByKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.121
_OBJC_SELECTOR_REFERENCES_.121:
	.quad	l_OBJC_METH_VAR_NAME_.120

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.122:              ; @OBJC_METH_VAR_NAME_.122
	.asciz	"translation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.123
_OBJC_SELECTOR_REFERENCES_.123:
	.quad	l_OBJC_METH_VAR_NAME_.122

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.124:              ; @OBJC_METH_VAR_NAME_.124
	.asciz	"opLabel"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.125
_OBJC_SELECTOR_REFERENCES_.125:
	.quad	l_OBJC_METH_VAR_NAME_.124

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.126:              ; @OBJC_METH_VAR_NAME_.126
	.asciz	"setText:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.127
_OBJC_SELECTOR_REFERENCES_.127:
	.quad	l_OBJC_METH_VAR_NAME_.126

	.section	__TEXT,__cstring,cstring_literals
l_.str.129:                             ; @.str.129
	.asciz	"_"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.130
l__unnamed_cfstring_.130:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.129
	.quad	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.131:              ; @OBJC_METH_VAR_NAME_.131
	.asciz	"componentsSeparatedByString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.132
_OBJC_SELECTOR_REFERENCES_.132:
	.quad	l_OBJC_METH_VAR_NAME_.131

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.133:              ; @OBJC_METH_VAR_NAME_.133
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.134
_OBJC_SELECTOR_REFERENCES_.134:
	.quad	l_OBJC_METH_VAR_NAME_.133

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.135:              ; @OBJC_METH_VAR_NAME_.135
	.asciz	"stringByAppendingString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.136
_OBJC_SELECTOR_REFERENCES_.136:
	.quad	l_OBJC_METH_VAR_NAME_.135

	.section	__TEXT,__cstring,cstring_literals
l_.str.138:                             ; @.str.138
	.space	1

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.139
l__unnamed_cfstring_.139:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.138
	.quad	0                               ; 0x0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.140:              ; @OBJC_METH_VAR_NAME_.140
	.asciz	"stringByReplacingOccurrencesOfString:withString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.141
_OBJC_SELECTOR_REFERENCES_.141:
	.quad	l_OBJC_METH_VAR_NAME_.140

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.142"
_OBJC_CLASSLIST_REFERENCES_$_.142:
	.quad	_OBJC_CLASS_$_NSString

	.section	__TEXT,__cstring,cstring_literals
l_.str.144:                             ; @.str.144
	.asciz	"/var/jb/Library/PreferenceBundles/AtriaPrefs.bundle/Editor/%@.png"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.145
l__unnamed_cfstring_.145:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.144
	.quad	65                              ; 0x41

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.146:              ; @OBJC_METH_VAR_NAME_.146
	.asciz	"stringWithFormat:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.147
_OBJC_SELECTOR_REFERENCES_.147:
	.quad	l_OBJC_METH_VAR_NAME_.146

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.148"
_OBJC_CLASSLIST_REFERENCES_$_.148:
	.quad	_OBJC_CLASS_$_UIImage

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.149:              ; @OBJC_METH_VAR_NAME_.149
	.asciz	"imageWithContentsOfFile:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.150
_OBJC_SELECTOR_REFERENCES_.150:
	.quad	l_OBJC_METH_VAR_NAME_.149

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.151:              ; @OBJC_METH_VAR_NAME_.151
	.asciz	"imageWithRenderingMode:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.152
_OBJC_SELECTOR_REFERENCES_.152:
	.quad	l_OBJC_METH_VAR_NAME_.151

	.section	__TEXT,__cstring,cstring_literals
l_.str.154:                             ; @.str.154
	.asciz	"gear"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.155
l__unnamed_cfstring_.155:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.154
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.156:              ; @OBJC_METH_VAR_NAME_.156
	.asciz	"systemImageNamed:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.157
_OBJC_SELECTOR_REFERENCES_.157:
	.quad	l_OBJC_METH_VAR_NAME_.156

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.158:              ; @OBJC_METH_VAR_NAME_.158
	.asciz	"img"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.159
_OBJC_SELECTOR_REFERENCES_.159:
	.quad	l_OBJC_METH_VAR_NAME_.158

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.160:              ; @OBJC_METH_VAR_NAME_.160
	.asciz	"setImage:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.161
_OBJC_SELECTOR_REFERENCES_.161:
	.quad	l_OBJC_METH_VAR_NAME_.160

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.162:              ; @OBJC_METH_VAR_NAME_.162
	.asciz	"setupForSettingKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.163
_OBJC_SELECTOR_REFERENCES_.163:
	.quad	l_OBJC_METH_VAR_NAME_.162

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_:                     ; @OBJC_CLASS_NAME_
	.asciz	"ARIEditManager"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_:                  ; @OBJC_METH_VAR_TYPE_
	.asciz	"@16@0:8"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_CLASS_METHODS_ARIEditManager"
__OBJC_$_CLASS_METHODS_ARIEditManager:
	.long	24                              ; 0x18
	.long	1                               ; 0x1
	.quad	l_OBJC_METH_VAR_NAME_
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"+[ARIEditManager sharedInstance]"@AUTH(ia,0,addr)

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_.164:                 ; @OBJC_CLASS_NAME_.164
	.asciz	"UICollectionViewDelegate"

l_OBJC_CLASS_NAME_.165:                 ; @OBJC_CLASS_NAME_.165
	.asciz	"UIScrollViewDelegate"

l_OBJC_CLASS_NAME_.166:                 ; @OBJC_CLASS_NAME_.166
	.asciz	"NSObject"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.167:              ; @OBJC_METH_VAR_NAME_.167
	.asciz	"isEqual:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.168:              ; @OBJC_METH_VAR_TYPE_.168
	.asciz	"B24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.169:              ; @OBJC_METH_VAR_NAME_.169
	.asciz	"class"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.170:              ; @OBJC_METH_VAR_TYPE_.170
	.asciz	"#16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.171:              ; @OBJC_METH_VAR_NAME_.171
	.asciz	"self"

l_OBJC_METH_VAR_NAME_.172:              ; @OBJC_METH_VAR_NAME_.172
	.asciz	"performSelector:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.173:              ; @OBJC_METH_VAR_TYPE_.173
	.asciz	"@24@0:8:16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.174:              ; @OBJC_METH_VAR_NAME_.174
	.asciz	"performSelector:withObject:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.175:              ; @OBJC_METH_VAR_TYPE_.175
	.asciz	"@32@0:8:16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.176:              ; @OBJC_METH_VAR_NAME_.176
	.asciz	"performSelector:withObject:withObject:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.177:              ; @OBJC_METH_VAR_TYPE_.177
	.asciz	"@40@0:8:16@24@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.178:              ; @OBJC_METH_VAR_NAME_.178
	.asciz	"isProxy"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.179:              ; @OBJC_METH_VAR_TYPE_.179
	.asciz	"B16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.180:              ; @OBJC_METH_VAR_NAME_.180
	.asciz	"isKindOfClass:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.181:              ; @OBJC_METH_VAR_TYPE_.181
	.asciz	"B24@0:8#16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.182:              ; @OBJC_METH_VAR_NAME_.182
	.asciz	"isMemberOfClass:"

l_OBJC_METH_VAR_NAME_.183:              ; @OBJC_METH_VAR_NAME_.183
	.asciz	"conformsToProtocol:"

l_OBJC_METH_VAR_NAME_.184:              ; @OBJC_METH_VAR_NAME_.184
	.asciz	"respondsToSelector:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.185:              ; @OBJC_METH_VAR_TYPE_.185
	.asciz	"B24@0:8:16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.186:              ; @OBJC_METH_VAR_NAME_.186
	.asciz	"retain"

l_OBJC_METH_VAR_NAME_.187:              ; @OBJC_METH_VAR_NAME_.187
	.asciz	"release"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.188:              ; @OBJC_METH_VAR_TYPE_.188
	.asciz	"Vv16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.189:              ; @OBJC_METH_VAR_NAME_.189
	.asciz	"autorelease"

l_OBJC_METH_VAR_NAME_.190:              ; @OBJC_METH_VAR_NAME_.190
	.asciz	"retainCount"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.191:              ; @OBJC_METH_VAR_TYPE_.191
	.asciz	"Q16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.192:              ; @OBJC_METH_VAR_NAME_.192
	.asciz	"zone"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.193:              ; @OBJC_METH_VAR_TYPE_.193
	.asciz	"^{_NSZone=}16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.194:              ; @OBJC_METH_VAR_NAME_.194
	.asciz	"hash"

l_OBJC_METH_VAR_NAME_.195:              ; @OBJC_METH_VAR_NAME_.195
	.asciz	"superclass"

l_OBJC_METH_VAR_NAME_.196:              ; @OBJC_METH_VAR_NAME_.196
	.asciz	"description"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_NSObject"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_NSObject:
	.long	24                              ; 0x18
	.long	19                              ; 0x13
	.quad	l_OBJC_METH_VAR_NAME_.167
	.quad	l_OBJC_METH_VAR_TYPE_.168
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.169
	.quad	l_OBJC_METH_VAR_TYPE_.170
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.171
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.172
	.quad	l_OBJC_METH_VAR_TYPE_.173
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.174
	.quad	l_OBJC_METH_VAR_TYPE_.175
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.176
	.quad	l_OBJC_METH_VAR_TYPE_.177
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.178
	.quad	l_OBJC_METH_VAR_TYPE_.179
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.180
	.quad	l_OBJC_METH_VAR_TYPE_.181
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.182
	.quad	l_OBJC_METH_VAR_TYPE_.181
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.183
	.quad	l_OBJC_METH_VAR_TYPE_.168
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.184
	.quad	l_OBJC_METH_VAR_TYPE_.185
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.186
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.187
	.quad	l_OBJC_METH_VAR_TYPE_.188
	.quad	0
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
	.quad	l_OBJC_METH_VAR_TYPE_.191
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.195
	.quad	l_OBJC_METH_VAR_TYPE_.170
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.196
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.197:              ; @OBJC_METH_VAR_NAME_.197
	.asciz	"debugDescription"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_NSObject"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_NSObject:
	.long	24                              ; 0x18
	.long	1                               ; 0x1
	.quad	l_OBJC_METH_VAR_NAME_.197
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_PROP_NAME_ATTR_:                 ; @OBJC_PROP_NAME_ATTR_
	.asciz	"hash"

l_OBJC_PROP_NAME_ATTR_.198:             ; @OBJC_PROP_NAME_ATTR_.198
	.asciz	"TQ,R"

l_OBJC_PROP_NAME_ATTR_.199:             ; @OBJC_PROP_NAME_ATTR_.199
	.asciz	"superclass"

l_OBJC_PROP_NAME_ATTR_.200:             ; @OBJC_PROP_NAME_ATTR_.200
	.asciz	"T#,R"

l_OBJC_PROP_NAME_ATTR_.201:             ; @OBJC_PROP_NAME_ATTR_.201
	.asciz	"description"

l_OBJC_PROP_NAME_ATTR_.202:             ; @OBJC_PROP_NAME_ATTR_.202
	.asciz	"T@\"NSString\",R,C"

l_OBJC_PROP_NAME_ATTR_.203:             ; @OBJC_PROP_NAME_ATTR_.203
	.asciz	"debugDescription"

l_OBJC_PROP_NAME_ATTR_.204:             ; @OBJC_PROP_NAME_ATTR_.204
	.asciz	"T@\"NSString\",?,R,C"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROP_LIST_NSObject"
__OBJC_$_PROP_LIST_NSObject:
	.long	16                              ; 0x10
	.long	4                               ; 0x4
	.quad	l_OBJC_PROP_NAME_ATTR_
	.quad	l_OBJC_PROP_NAME_ATTR_.198
	.quad	l_OBJC_PROP_NAME_ATTR_.199
	.quad	l_OBJC_PROP_NAME_ATTR_.200
	.quad	l_OBJC_PROP_NAME_ATTR_.201
	.quad	l_OBJC_PROP_NAME_ATTR_.202
	.quad	l_OBJC_PROP_NAME_ATTR_.203
	.quad	l_OBJC_PROP_NAME_ATTR_.204

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.205:              ; @OBJC_METH_VAR_TYPE_.205
	.asciz	"B24@0:8@\"Protocol\"16"

l_OBJC_METH_VAR_TYPE_.206:              ; @OBJC_METH_VAR_TYPE_.206
	.asciz	"@\"NSString\"16@0:8"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_METHOD_TYPES_NSObject"
__OBJC_$_PROTOCOL_METHOD_TYPES_NSObject:
	.quad	l_OBJC_METH_VAR_TYPE_.168
	.quad	l_OBJC_METH_VAR_TYPE_.170
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	l_OBJC_METH_VAR_TYPE_.173
	.quad	l_OBJC_METH_VAR_TYPE_.175
	.quad	l_OBJC_METH_VAR_TYPE_.177
	.quad	l_OBJC_METH_VAR_TYPE_.179
	.quad	l_OBJC_METH_VAR_TYPE_.181
	.quad	l_OBJC_METH_VAR_TYPE_.181
	.quad	l_OBJC_METH_VAR_TYPE_.205
	.quad	l_OBJC_METH_VAR_TYPE_.185
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	l_OBJC_METH_VAR_TYPE_.188
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	l_OBJC_METH_VAR_TYPE_.191
	.quad	l_OBJC_METH_VAR_TYPE_.193
	.quad	l_OBJC_METH_VAR_TYPE_.191
	.quad	l_OBJC_METH_VAR_TYPE_.170
	.quad	l_OBJC_METH_VAR_TYPE_.206
	.quad	l_OBJC_METH_VAR_TYPE_.206

	.private_extern	__OBJC_PROTOCOL_$_NSObject ; @"_OBJC_PROTOCOL_$_NSObject"
	.section	__DATA,__data
	.globl	__OBJC_PROTOCOL_$_NSObject
	.weak_definition	__OBJC_PROTOCOL_$_NSObject
	.p2align	3, 0x0
__OBJC_PROTOCOL_$_NSObject:
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.166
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
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_REFS_UIScrollViewDelegate"
__OBJC_$_PROTOCOL_REFS_UIScrollViewDelegate:
	.quad	1                               ; 0x1
	.quad	__OBJC_PROTOCOL_$_NSObject
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.207:              ; @OBJC_METH_VAR_NAME_.207
	.asciz	"scrollViewDidScroll:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.208:              ; @OBJC_METH_VAR_TYPE_.208
	.asciz	"v24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.209:              ; @OBJC_METH_VAR_NAME_.209
	.asciz	"scrollViewDidZoom:"

l_OBJC_METH_VAR_NAME_.210:              ; @OBJC_METH_VAR_NAME_.210
	.asciz	"scrollViewWillBeginDragging:"

l_OBJC_METH_VAR_NAME_.211:              ; @OBJC_METH_VAR_NAME_.211
	.asciz	"scrollViewWillEndDragging:withVelocity:targetContentOffset:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.212:              ; @OBJC_METH_VAR_TYPE_.212
	.asciz	"v48@0:8@16{CGPoint=dd}24N^{CGPoint=dd}40"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.213:              ; @OBJC_METH_VAR_NAME_.213
	.asciz	"scrollViewDidEndDragging:willDecelerate:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.214:              ; @OBJC_METH_VAR_TYPE_.214
	.asciz	"v28@0:8@16B24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.215:              ; @OBJC_METH_VAR_NAME_.215
	.asciz	"scrollViewWillBeginDecelerating:"

l_OBJC_METH_VAR_NAME_.216:              ; @OBJC_METH_VAR_NAME_.216
	.asciz	"scrollViewDidEndDecelerating:"

l_OBJC_METH_VAR_NAME_.217:              ; @OBJC_METH_VAR_NAME_.217
	.asciz	"scrollViewDidEndScrollingAnimation:"

l_OBJC_METH_VAR_NAME_.218:              ; @OBJC_METH_VAR_NAME_.218
	.asciz	"viewForZoomingInScrollView:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.219:              ; @OBJC_METH_VAR_TYPE_.219
	.asciz	"@24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.220:              ; @OBJC_METH_VAR_NAME_.220
	.asciz	"scrollViewWillBeginZooming:withView:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.221:              ; @OBJC_METH_VAR_TYPE_.221
	.asciz	"v32@0:8@16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.222:              ; @OBJC_METH_VAR_NAME_.222
	.asciz	"scrollViewDidEndZooming:withView:atScale:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.223:              ; @OBJC_METH_VAR_TYPE_.223
	.asciz	"v40@0:8@16@24d32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.224:              ; @OBJC_METH_VAR_NAME_.224
	.asciz	"scrollViewShouldScrollToTop:"

l_OBJC_METH_VAR_NAME_.225:              ; @OBJC_METH_VAR_NAME_.225
	.asciz	"scrollViewDidScrollToTop:"

l_OBJC_METH_VAR_NAME_.226:              ; @OBJC_METH_VAR_NAME_.226
	.asciz	"scrollViewDidChangeAdjustedContentInset:"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UIScrollViewDelegate"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UIScrollViewDelegate:
	.long	24                              ; 0x18
	.long	14                              ; 0xe
	.quad	l_OBJC_METH_VAR_NAME_.207
	.quad	l_OBJC_METH_VAR_TYPE_.208
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.209
	.quad	l_OBJC_METH_VAR_TYPE_.208
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.210
	.quad	l_OBJC_METH_VAR_TYPE_.208
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.211
	.quad	l_OBJC_METH_VAR_TYPE_.212
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.213
	.quad	l_OBJC_METH_VAR_TYPE_.214
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.215
	.quad	l_OBJC_METH_VAR_TYPE_.208
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.216
	.quad	l_OBJC_METH_VAR_TYPE_.208
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.217
	.quad	l_OBJC_METH_VAR_TYPE_.208
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.218
	.quad	l_OBJC_METH_VAR_TYPE_.219
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.220
	.quad	l_OBJC_METH_VAR_TYPE_.221
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.222
	.quad	l_OBJC_METH_VAR_TYPE_.223
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.224
	.quad	l_OBJC_METH_VAR_TYPE_.168
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.225
	.quad	l_OBJC_METH_VAR_TYPE_.208
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.226
	.quad	l_OBJC_METH_VAR_TYPE_.208
	.quad	0

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.227:              ; @OBJC_METH_VAR_TYPE_.227
	.asciz	"v24@0:8@\"UIScrollView\"16"

l_OBJC_METH_VAR_TYPE_.228:              ; @OBJC_METH_VAR_TYPE_.228
	.asciz	"v48@0:8@\"UIScrollView\"16{CGPoint=dd}24N^{CGPoint=dd}40"

l_OBJC_METH_VAR_TYPE_.229:              ; @OBJC_METH_VAR_TYPE_.229
	.asciz	"v28@0:8@\"UIScrollView\"16B24"

l_OBJC_METH_VAR_TYPE_.230:              ; @OBJC_METH_VAR_TYPE_.230
	.asciz	"@\"UIView\"24@0:8@\"UIScrollView\"16"

l_OBJC_METH_VAR_TYPE_.231:              ; @OBJC_METH_VAR_TYPE_.231
	.asciz	"v32@0:8@\"UIScrollView\"16@\"UIView\"24"

l_OBJC_METH_VAR_TYPE_.232:              ; @OBJC_METH_VAR_TYPE_.232
	.asciz	"v40@0:8@\"UIScrollView\"16@\"UIView\"24d32"

l_OBJC_METH_VAR_TYPE_.233:              ; @OBJC_METH_VAR_TYPE_.233
	.asciz	"B24@0:8@\"UIScrollView\"16"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_METHOD_TYPES_UIScrollViewDelegate"
__OBJC_$_PROTOCOL_METHOD_TYPES_UIScrollViewDelegate:
	.quad	l_OBJC_METH_VAR_TYPE_.227
	.quad	l_OBJC_METH_VAR_TYPE_.227
	.quad	l_OBJC_METH_VAR_TYPE_.227
	.quad	l_OBJC_METH_VAR_TYPE_.228
	.quad	l_OBJC_METH_VAR_TYPE_.229
	.quad	l_OBJC_METH_VAR_TYPE_.227
	.quad	l_OBJC_METH_VAR_TYPE_.227
	.quad	l_OBJC_METH_VAR_TYPE_.227
	.quad	l_OBJC_METH_VAR_TYPE_.230
	.quad	l_OBJC_METH_VAR_TYPE_.231
	.quad	l_OBJC_METH_VAR_TYPE_.232
	.quad	l_OBJC_METH_VAR_TYPE_.233
	.quad	l_OBJC_METH_VAR_TYPE_.227
	.quad	l_OBJC_METH_VAR_TYPE_.227

	.private_extern	__OBJC_PROTOCOL_$_UIScrollViewDelegate ; @"_OBJC_PROTOCOL_$_UIScrollViewDelegate"
	.section	__DATA,__data
	.globl	__OBJC_PROTOCOL_$_UIScrollViewDelegate
	.weak_definition	__OBJC_PROTOCOL_$_UIScrollViewDelegate
	.p2align	3, 0x0
__OBJC_PROTOCOL_$_UIScrollViewDelegate:
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.165
	.quad	__OBJC_$_PROTOCOL_REFS_UIScrollViewDelegate
	.quad	0
	.quad	0
	.quad	__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UIScrollViewDelegate
	.quad	0
	.quad	0
	.long	96                              ; 0x60
	.long	0                               ; 0x0
	.quad	__OBJC_$_PROTOCOL_METHOD_TYPES_UIScrollViewDelegate
	.quad	0
	.quad	0

	.private_extern	__OBJC_LABEL_PROTOCOL_$_UIScrollViewDelegate ; @"_OBJC_LABEL_PROTOCOL_$_UIScrollViewDelegate"
	.section	__DATA,__objc_protolist,coalesced,no_dead_strip
	.globl	__OBJC_LABEL_PROTOCOL_$_UIScrollViewDelegate
	.weak_definition	__OBJC_LABEL_PROTOCOL_$_UIScrollViewDelegate
	.p2align	3, 0x0
__OBJC_LABEL_PROTOCOL_$_UIScrollViewDelegate:
	.quad	__OBJC_PROTOCOL_$_UIScrollViewDelegate

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_REFS_UICollectionViewDelegate"
__OBJC_$_PROTOCOL_REFS_UICollectionViewDelegate:
	.quad	1                               ; 0x1
	.quad	__OBJC_PROTOCOL_$_UIScrollViewDelegate
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.234:              ; @OBJC_METH_VAR_NAME_.234
	.asciz	"collectionView:shouldHighlightItemAtIndexPath:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.235:              ; @OBJC_METH_VAR_TYPE_.235
	.asciz	"B32@0:8@16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.236:              ; @OBJC_METH_VAR_NAME_.236
	.asciz	"collectionView:didHighlightItemAtIndexPath:"

l_OBJC_METH_VAR_NAME_.237:              ; @OBJC_METH_VAR_NAME_.237
	.asciz	"collectionView:didUnhighlightItemAtIndexPath:"

l_OBJC_METH_VAR_NAME_.238:              ; @OBJC_METH_VAR_NAME_.238
	.asciz	"collectionView:shouldSelectItemAtIndexPath:"

l_OBJC_METH_VAR_NAME_.239:              ; @OBJC_METH_VAR_NAME_.239
	.asciz	"collectionView:shouldDeselectItemAtIndexPath:"

l_OBJC_METH_VAR_NAME_.240:              ; @OBJC_METH_VAR_NAME_.240
	.asciz	"collectionView:didSelectItemAtIndexPath:"

l_OBJC_METH_VAR_NAME_.241:              ; @OBJC_METH_VAR_NAME_.241
	.asciz	"collectionView:didDeselectItemAtIndexPath:"

l_OBJC_METH_VAR_NAME_.242:              ; @OBJC_METH_VAR_NAME_.242
	.asciz	"collectionView:canPerformPrimaryActionForItemAtIndexPath:"

l_OBJC_METH_VAR_NAME_.243:              ; @OBJC_METH_VAR_NAME_.243
	.asciz	"collectionView:performPrimaryActionForItemAtIndexPath:"

l_OBJC_METH_VAR_NAME_.244:              ; @OBJC_METH_VAR_NAME_.244
	.asciz	"collectionView:willDisplayCell:forItemAtIndexPath:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.245:              ; @OBJC_METH_VAR_TYPE_.245
	.asciz	"v40@0:8@16@24@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.246:              ; @OBJC_METH_VAR_NAME_.246
	.asciz	"collectionView:willDisplaySupplementaryView:forElementKind:atIndexPath:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.247:              ; @OBJC_METH_VAR_TYPE_.247
	.asciz	"v48@0:8@16@24@32@40"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.248:              ; @OBJC_METH_VAR_NAME_.248
	.asciz	"collectionView:didEndDisplayingCell:forItemAtIndexPath:"

l_OBJC_METH_VAR_NAME_.249:              ; @OBJC_METH_VAR_NAME_.249
	.asciz	"collectionView:didEndDisplayingSupplementaryView:forElementOfKind:atIndexPath:"

l_OBJC_METH_VAR_NAME_.250:              ; @OBJC_METH_VAR_NAME_.250
	.asciz	"collectionView:shouldShowMenuForItemAtIndexPath:"

l_OBJC_METH_VAR_NAME_.251:              ; @OBJC_METH_VAR_NAME_.251
	.asciz	"collectionView:canPerformAction:forItemAtIndexPath:withSender:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.252:              ; @OBJC_METH_VAR_TYPE_.252
	.asciz	"B48@0:8@16:24@32@40"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.253:              ; @OBJC_METH_VAR_NAME_.253
	.asciz	"collectionView:performAction:forItemAtIndexPath:withSender:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.254:              ; @OBJC_METH_VAR_TYPE_.254
	.asciz	"v48@0:8@16:24@32@40"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.255:              ; @OBJC_METH_VAR_NAME_.255
	.asciz	"collectionView:transitionLayoutForOldLayout:newLayout:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.256:              ; @OBJC_METH_VAR_TYPE_.256
	.asciz	"@40@0:8@16@24@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.257:              ; @OBJC_METH_VAR_NAME_.257
	.asciz	"collectionView:canFocusItemAtIndexPath:"

l_OBJC_METH_VAR_NAME_.258:              ; @OBJC_METH_VAR_NAME_.258
	.asciz	"collectionView:shouldUpdateFocusInContext:"

l_OBJC_METH_VAR_NAME_.259:              ; @OBJC_METH_VAR_NAME_.259
	.asciz	"collectionView:didUpdateFocusInContext:withAnimationCoordinator:"

l_OBJC_METH_VAR_NAME_.260:              ; @OBJC_METH_VAR_NAME_.260
	.asciz	"indexPathForPreferredFocusedViewInCollectionView:"

l_OBJC_METH_VAR_NAME_.261:              ; @OBJC_METH_VAR_NAME_.261
	.asciz	"collectionView:selectionFollowsFocusForItemAtIndexPath:"

l_OBJC_METH_VAR_NAME_.262:              ; @OBJC_METH_VAR_NAME_.262
	.asciz	"collectionView:targetIndexPathForMoveOfItemFromOriginalIndexPath:atCurrentIndexPath:toProposedIndexPath:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.263:              ; @OBJC_METH_VAR_TYPE_.263
	.asciz	"@48@0:8@16@24@32@40"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.264:              ; @OBJC_METH_VAR_NAME_.264
	.asciz	"collectionView:targetIndexPathForMoveFromItemAtIndexPath:toProposedIndexPath:"

l_OBJC_METH_VAR_NAME_.265:              ; @OBJC_METH_VAR_NAME_.265
	.asciz	"collectionView:targetContentOffsetForProposedContentOffset:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.266:              ; @OBJC_METH_VAR_TYPE_.266
	.asciz	"{CGPoint=dd}40@0:8@16{CGPoint=dd}24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.267:              ; @OBJC_METH_VAR_NAME_.267
	.asciz	"collectionView:canEditItemAtIndexPath:"

l_OBJC_METH_VAR_NAME_.268:              ; @OBJC_METH_VAR_NAME_.268
	.asciz	"collectionView:shouldSpringLoadItemAtIndexPath:withContext:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.269:              ; @OBJC_METH_VAR_TYPE_.269
	.asciz	"B40@0:8@16@24@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.270:              ; @OBJC_METH_VAR_NAME_.270
	.asciz	"collectionView:shouldBeginMultipleSelectionInteractionAtIndexPath:"

l_OBJC_METH_VAR_NAME_.271:              ; @OBJC_METH_VAR_NAME_.271
	.asciz	"collectionView:didBeginMultipleSelectionInteractionAtIndexPath:"

l_OBJC_METH_VAR_NAME_.272:              ; @OBJC_METH_VAR_NAME_.272
	.asciz	"collectionViewDidEndMultipleSelectionInteraction:"

l_OBJC_METH_VAR_NAME_.273:              ; @OBJC_METH_VAR_NAME_.273
	.asciz	"collectionView:contextMenuConfigurationForItemsAtIndexPaths:point:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.274:              ; @OBJC_METH_VAR_TYPE_.274
	.asciz	"@48@0:8@16@24{CGPoint=dd}32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.275:              ; @OBJC_METH_VAR_NAME_.275
	.asciz	"collectionView:contextMenuConfiguration:highlightPreviewForItemAtIndexPath:"

l_OBJC_METH_VAR_NAME_.276:              ; @OBJC_METH_VAR_NAME_.276
	.asciz	"collectionView:contextMenuConfiguration:dismissalPreviewForItemAtIndexPath:"

l_OBJC_METH_VAR_NAME_.277:              ; @OBJC_METH_VAR_NAME_.277
	.asciz	"collectionView:willPerformPreviewActionForMenuWithConfiguration:animator:"

l_OBJC_METH_VAR_NAME_.278:              ; @OBJC_METH_VAR_NAME_.278
	.asciz	"collectionView:willDisplayContextMenuWithConfiguration:animator:"

l_OBJC_METH_VAR_NAME_.279:              ; @OBJC_METH_VAR_NAME_.279
	.asciz	"collectionView:willEndContextMenuInteractionWithConfiguration:animator:"

l_OBJC_METH_VAR_NAME_.280:              ; @OBJC_METH_VAR_NAME_.280
	.asciz	"collectionView:sceneActivationConfigurationForItemAtIndexPath:point:"

l_OBJC_METH_VAR_NAME_.281:              ; @OBJC_METH_VAR_NAME_.281
	.asciz	"collectionView:contextMenuConfigurationForItemAtIndexPath:point:"

l_OBJC_METH_VAR_NAME_.282:              ; @OBJC_METH_VAR_NAME_.282
	.asciz	"collectionView:previewForHighlightingContextMenuWithConfiguration:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.283:              ; @OBJC_METH_VAR_TYPE_.283
	.asciz	"@32@0:8@16@24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.284:              ; @OBJC_METH_VAR_NAME_.284
	.asciz	"collectionView:previewForDismissingContextMenuWithConfiguration:"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UICollectionViewDelegate"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UICollectionViewDelegate:
	.long	24                              ; 0x18
	.long	40                              ; 0x28
	.quad	l_OBJC_METH_VAR_NAME_.234
	.quad	l_OBJC_METH_VAR_TYPE_.235
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.236
	.quad	l_OBJC_METH_VAR_TYPE_.221
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.237
	.quad	l_OBJC_METH_VAR_TYPE_.221
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.238
	.quad	l_OBJC_METH_VAR_TYPE_.235
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.239
	.quad	l_OBJC_METH_VAR_TYPE_.235
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.240
	.quad	l_OBJC_METH_VAR_TYPE_.221
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.241
	.quad	l_OBJC_METH_VAR_TYPE_.221
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.242
	.quad	l_OBJC_METH_VAR_TYPE_.235
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.243
	.quad	l_OBJC_METH_VAR_TYPE_.221
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.244
	.quad	l_OBJC_METH_VAR_TYPE_.245
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.246
	.quad	l_OBJC_METH_VAR_TYPE_.247
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.248
	.quad	l_OBJC_METH_VAR_TYPE_.245
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.249
	.quad	l_OBJC_METH_VAR_TYPE_.247
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.250
	.quad	l_OBJC_METH_VAR_TYPE_.235
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.251
	.quad	l_OBJC_METH_VAR_TYPE_.252
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.253
	.quad	l_OBJC_METH_VAR_TYPE_.254
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.255
	.quad	l_OBJC_METH_VAR_TYPE_.256
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.257
	.quad	l_OBJC_METH_VAR_TYPE_.235
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.258
	.quad	l_OBJC_METH_VAR_TYPE_.235
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.259
	.quad	l_OBJC_METH_VAR_TYPE_.245
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.260
	.quad	l_OBJC_METH_VAR_TYPE_.219
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.261
	.quad	l_OBJC_METH_VAR_TYPE_.235
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.262
	.quad	l_OBJC_METH_VAR_TYPE_.263
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.264
	.quad	l_OBJC_METH_VAR_TYPE_.256
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.265
	.quad	l_OBJC_METH_VAR_TYPE_.266
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.267
	.quad	l_OBJC_METH_VAR_TYPE_.235
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.268
	.quad	l_OBJC_METH_VAR_TYPE_.269
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.270
	.quad	l_OBJC_METH_VAR_TYPE_.235
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.271
	.quad	l_OBJC_METH_VAR_TYPE_.221
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.272
	.quad	l_OBJC_METH_VAR_TYPE_.208
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.273
	.quad	l_OBJC_METH_VAR_TYPE_.274
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.275
	.quad	l_OBJC_METH_VAR_TYPE_.256
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.276
	.quad	l_OBJC_METH_VAR_TYPE_.256
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.277
	.quad	l_OBJC_METH_VAR_TYPE_.245
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.278
	.quad	l_OBJC_METH_VAR_TYPE_.245
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.279
	.quad	l_OBJC_METH_VAR_TYPE_.245
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.280
	.quad	l_OBJC_METH_VAR_TYPE_.274
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.281
	.quad	l_OBJC_METH_VAR_TYPE_.274
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.282
	.quad	l_OBJC_METH_VAR_TYPE_.283
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.284
	.quad	l_OBJC_METH_VAR_TYPE_.283
	.quad	0

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.285:              ; @OBJC_METH_VAR_TYPE_.285
	.asciz	"B32@0:8@\"UICollectionView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.286:              ; @OBJC_METH_VAR_TYPE_.286
	.asciz	"v32@0:8@\"UICollectionView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.287:              ; @OBJC_METH_VAR_TYPE_.287
	.asciz	"v40@0:8@\"UICollectionView\"16@\"UICollectionViewCell\"24@\"NSIndexPath\"32"

l_OBJC_METH_VAR_TYPE_.288:              ; @OBJC_METH_VAR_TYPE_.288
	.asciz	"v48@0:8@\"UICollectionView\"16@\"UICollectionReusableView\"24@\"NSString\"32@\"NSIndexPath\"40"

l_OBJC_METH_VAR_TYPE_.289:              ; @OBJC_METH_VAR_TYPE_.289
	.asciz	"B48@0:8@\"UICollectionView\"16:24@\"NSIndexPath\"32@40"

l_OBJC_METH_VAR_TYPE_.290:              ; @OBJC_METH_VAR_TYPE_.290
	.asciz	"v48@0:8@\"UICollectionView\"16:24@\"NSIndexPath\"32@40"

l_OBJC_METH_VAR_TYPE_.291:              ; @OBJC_METH_VAR_TYPE_.291
	.asciz	"@\"UICollectionViewTransitionLayout\"40@0:8@\"UICollectionView\"16@\"UICollectionViewLayout\"24@\"UICollectionViewLayout\"32"

l_OBJC_METH_VAR_TYPE_.292:              ; @OBJC_METH_VAR_TYPE_.292
	.asciz	"B32@0:8@\"UICollectionView\"16@\"UICollectionViewFocusUpdateContext\"24"

l_OBJC_METH_VAR_TYPE_.293:              ; @OBJC_METH_VAR_TYPE_.293
	.asciz	"v40@0:8@\"UICollectionView\"16@\"UICollectionViewFocusUpdateContext\"24@\"UIFocusAnimationCoordinator\"32"

l_OBJC_METH_VAR_TYPE_.294:              ; @OBJC_METH_VAR_TYPE_.294
	.asciz	"@\"NSIndexPath\"24@0:8@\"UICollectionView\"16"

l_OBJC_METH_VAR_TYPE_.295:              ; @OBJC_METH_VAR_TYPE_.295
	.asciz	"@\"NSIndexPath\"48@0:8@\"UICollectionView\"16@\"NSIndexPath\"24@\"NSIndexPath\"32@\"NSIndexPath\"40"

l_OBJC_METH_VAR_TYPE_.296:              ; @OBJC_METH_VAR_TYPE_.296
	.asciz	"@\"NSIndexPath\"40@0:8@\"UICollectionView\"16@\"NSIndexPath\"24@\"NSIndexPath\"32"

l_OBJC_METH_VAR_TYPE_.297:              ; @OBJC_METH_VAR_TYPE_.297
	.asciz	"{CGPoint=dd}40@0:8@\"UICollectionView\"16{CGPoint=dd}24"

l_OBJC_METH_VAR_TYPE_.298:              ; @OBJC_METH_VAR_TYPE_.298
	.asciz	"B40@0:8@\"UICollectionView\"16@\"NSIndexPath\"24@\"<UISpringLoadedInteractionContext>\"32"

l_OBJC_METH_VAR_TYPE_.299:              ; @OBJC_METH_VAR_TYPE_.299
	.asciz	"v24@0:8@\"UICollectionView\"16"

l_OBJC_METH_VAR_TYPE_.300:              ; @OBJC_METH_VAR_TYPE_.300
	.asciz	"@\"UIContextMenuConfiguration\"48@0:8@\"UICollectionView\"16@\"NSArray\"24{CGPoint=dd}32"

l_OBJC_METH_VAR_TYPE_.301:              ; @OBJC_METH_VAR_TYPE_.301
	.asciz	"@\"UITargetedPreview\"40@0:8@\"UICollectionView\"16@\"UIContextMenuConfiguration\"24@\"NSIndexPath\"32"

l_OBJC_METH_VAR_TYPE_.302:              ; @OBJC_METH_VAR_TYPE_.302
	.asciz	"v40@0:8@\"UICollectionView\"16@\"UIContextMenuConfiguration\"24@\"<UIContextMenuInteractionCommitAnimating>\"32"

l_OBJC_METH_VAR_TYPE_.303:              ; @OBJC_METH_VAR_TYPE_.303
	.asciz	"v40@0:8@\"UICollectionView\"16@\"UIContextMenuConfiguration\"24@\"<UIContextMenuInteractionAnimating>\"32"

l_OBJC_METH_VAR_TYPE_.304:              ; @OBJC_METH_VAR_TYPE_.304
	.asciz	"@\"UIWindowSceneActivationConfiguration\"48@0:8@\"UICollectionView\"16@\"NSIndexPath\"24{CGPoint=dd}32"

l_OBJC_METH_VAR_TYPE_.305:              ; @OBJC_METH_VAR_TYPE_.305
	.asciz	"@\"UIContextMenuConfiguration\"48@0:8@\"UICollectionView\"16@\"NSIndexPath\"24{CGPoint=dd}32"

l_OBJC_METH_VAR_TYPE_.306:              ; @OBJC_METH_VAR_TYPE_.306
	.asciz	"@\"UITargetedPreview\"32@0:8@\"UICollectionView\"16@\"UIContextMenuConfiguration\"24"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_METHOD_TYPES_UICollectionViewDelegate"
__OBJC_$_PROTOCOL_METHOD_TYPES_UICollectionViewDelegate:
	.quad	l_OBJC_METH_VAR_TYPE_.285
	.quad	l_OBJC_METH_VAR_TYPE_.286
	.quad	l_OBJC_METH_VAR_TYPE_.286
	.quad	l_OBJC_METH_VAR_TYPE_.285
	.quad	l_OBJC_METH_VAR_TYPE_.285
	.quad	l_OBJC_METH_VAR_TYPE_.286
	.quad	l_OBJC_METH_VAR_TYPE_.286
	.quad	l_OBJC_METH_VAR_TYPE_.285
	.quad	l_OBJC_METH_VAR_TYPE_.286
	.quad	l_OBJC_METH_VAR_TYPE_.287
	.quad	l_OBJC_METH_VAR_TYPE_.288
	.quad	l_OBJC_METH_VAR_TYPE_.287
	.quad	l_OBJC_METH_VAR_TYPE_.288
	.quad	l_OBJC_METH_VAR_TYPE_.285
	.quad	l_OBJC_METH_VAR_TYPE_.289
	.quad	l_OBJC_METH_VAR_TYPE_.290
	.quad	l_OBJC_METH_VAR_TYPE_.291
	.quad	l_OBJC_METH_VAR_TYPE_.285
	.quad	l_OBJC_METH_VAR_TYPE_.292
	.quad	l_OBJC_METH_VAR_TYPE_.293
	.quad	l_OBJC_METH_VAR_TYPE_.294
	.quad	l_OBJC_METH_VAR_TYPE_.285
	.quad	l_OBJC_METH_VAR_TYPE_.295
	.quad	l_OBJC_METH_VAR_TYPE_.296
	.quad	l_OBJC_METH_VAR_TYPE_.297
	.quad	l_OBJC_METH_VAR_TYPE_.285
	.quad	l_OBJC_METH_VAR_TYPE_.298
	.quad	l_OBJC_METH_VAR_TYPE_.285
	.quad	l_OBJC_METH_VAR_TYPE_.286
	.quad	l_OBJC_METH_VAR_TYPE_.299
	.quad	l_OBJC_METH_VAR_TYPE_.300
	.quad	l_OBJC_METH_VAR_TYPE_.301
	.quad	l_OBJC_METH_VAR_TYPE_.301
	.quad	l_OBJC_METH_VAR_TYPE_.302
	.quad	l_OBJC_METH_VAR_TYPE_.303
	.quad	l_OBJC_METH_VAR_TYPE_.303
	.quad	l_OBJC_METH_VAR_TYPE_.304
	.quad	l_OBJC_METH_VAR_TYPE_.305
	.quad	l_OBJC_METH_VAR_TYPE_.306
	.quad	l_OBJC_METH_VAR_TYPE_.306

	.private_extern	__OBJC_PROTOCOL_$_UICollectionViewDelegate ; @"_OBJC_PROTOCOL_$_UICollectionViewDelegate"
	.section	__DATA,__data
	.globl	__OBJC_PROTOCOL_$_UICollectionViewDelegate
	.weak_definition	__OBJC_PROTOCOL_$_UICollectionViewDelegate
	.p2align	3, 0x0
__OBJC_PROTOCOL_$_UICollectionViewDelegate:
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.164
	.quad	__OBJC_$_PROTOCOL_REFS_UICollectionViewDelegate
	.quad	0
	.quad	0
	.quad	__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UICollectionViewDelegate
	.quad	0
	.quad	0
	.long	96                              ; 0x60
	.long	0                               ; 0x0
	.quad	__OBJC_$_PROTOCOL_METHOD_TYPES_UICollectionViewDelegate
	.quad	0
	.quad	0

	.private_extern	__OBJC_LABEL_PROTOCOL_$_UICollectionViewDelegate ; @"_OBJC_LABEL_PROTOCOL_$_UICollectionViewDelegate"
	.section	__DATA,__objc_protolist,coalesced,no_dead_strip
	.globl	__OBJC_LABEL_PROTOCOL_$_UICollectionViewDelegate
	.weak_definition	__OBJC_LABEL_PROTOCOL_$_UICollectionViewDelegate
	.p2align	3, 0x0
__OBJC_LABEL_PROTOCOL_$_UICollectionViewDelegate:
	.quad	__OBJC_PROTOCOL_$_UICollectionViewDelegate

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_.307:                 ; @OBJC_CLASS_NAME_.307
	.asciz	"UICollectionViewDataSource"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_REFS_UICollectionViewDataSource"
__OBJC_$_PROTOCOL_REFS_UICollectionViewDataSource:
	.quad	1                               ; 0x1
	.quad	__OBJC_PROTOCOL_$_NSObject
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.308:              ; @OBJC_METH_VAR_NAME_.308
	.asciz	"collectionView:numberOfItemsInSection:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.309:              ; @OBJC_METH_VAR_TYPE_.309
	.asciz	"q32@0:8@16q24"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.310:              ; @OBJC_METH_VAR_NAME_.310
	.asciz	"collectionView:cellForItemAtIndexPath:"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_UICollectionViewDataSource"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_UICollectionViewDataSource:
	.long	24                              ; 0x18
	.long	2                               ; 0x2
	.quad	l_OBJC_METH_VAR_NAME_.308
	.quad	l_OBJC_METH_VAR_TYPE_.309
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.310
	.quad	l_OBJC_METH_VAR_TYPE_.283
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.311:              ; @OBJC_METH_VAR_NAME_.311
	.asciz	"numberOfSectionsInCollectionView:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.312:              ; @OBJC_METH_VAR_TYPE_.312
	.asciz	"q24@0:8@16"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.313:              ; @OBJC_METH_VAR_NAME_.313
	.asciz	"collectionView:viewForSupplementaryElementOfKind:atIndexPath:"

l_OBJC_METH_VAR_NAME_.314:              ; @OBJC_METH_VAR_NAME_.314
	.asciz	"collectionView:canMoveItemAtIndexPath:"

l_OBJC_METH_VAR_NAME_.315:              ; @OBJC_METH_VAR_NAME_.315
	.asciz	"collectionView:moveItemAtIndexPath:toIndexPath:"

l_OBJC_METH_VAR_NAME_.316:              ; @OBJC_METH_VAR_NAME_.316
	.asciz	"indexTitlesForCollectionView:"

l_OBJC_METH_VAR_NAME_.317:              ; @OBJC_METH_VAR_NAME_.317
	.asciz	"collectionView:indexPathForIndexTitle:atIndex:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.318:              ; @OBJC_METH_VAR_TYPE_.318
	.asciz	"@40@0:8@16@24q32"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UICollectionViewDataSource"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UICollectionViewDataSource:
	.long	24                              ; 0x18
	.long	6                               ; 0x6
	.quad	l_OBJC_METH_VAR_NAME_.311
	.quad	l_OBJC_METH_VAR_TYPE_.312
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.313
	.quad	l_OBJC_METH_VAR_TYPE_.256
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.314
	.quad	l_OBJC_METH_VAR_TYPE_.235
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.315
	.quad	l_OBJC_METH_VAR_TYPE_.245
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.316
	.quad	l_OBJC_METH_VAR_TYPE_.219
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.317
	.quad	l_OBJC_METH_VAR_TYPE_.318
	.quad	0

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.319:              ; @OBJC_METH_VAR_TYPE_.319
	.asciz	"q32@0:8@\"UICollectionView\"16q24"

l_OBJC_METH_VAR_TYPE_.320:              ; @OBJC_METH_VAR_TYPE_.320
	.asciz	"@\"UICollectionViewCell\"32@0:8@\"UICollectionView\"16@\"NSIndexPath\"24"

l_OBJC_METH_VAR_TYPE_.321:              ; @OBJC_METH_VAR_TYPE_.321
	.asciz	"q24@0:8@\"UICollectionView\"16"

l_OBJC_METH_VAR_TYPE_.322:              ; @OBJC_METH_VAR_TYPE_.322
	.asciz	"@\"UICollectionReusableView\"40@0:8@\"UICollectionView\"16@\"NSString\"24@\"NSIndexPath\"32"

l_OBJC_METH_VAR_TYPE_.323:              ; @OBJC_METH_VAR_TYPE_.323
	.asciz	"v40@0:8@\"UICollectionView\"16@\"NSIndexPath\"24@\"NSIndexPath\"32"

l_OBJC_METH_VAR_TYPE_.324:              ; @OBJC_METH_VAR_TYPE_.324
	.asciz	"@\"NSArray\"24@0:8@\"UICollectionView\"16"

l_OBJC_METH_VAR_TYPE_.325:              ; @OBJC_METH_VAR_TYPE_.325
	.asciz	"@\"NSIndexPath\"40@0:8@\"UICollectionView\"16@\"NSString\"24q32"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_METHOD_TYPES_UICollectionViewDataSource"
__OBJC_$_PROTOCOL_METHOD_TYPES_UICollectionViewDataSource:
	.quad	l_OBJC_METH_VAR_TYPE_.319
	.quad	l_OBJC_METH_VAR_TYPE_.320
	.quad	l_OBJC_METH_VAR_TYPE_.321
	.quad	l_OBJC_METH_VAR_TYPE_.322
	.quad	l_OBJC_METH_VAR_TYPE_.285
	.quad	l_OBJC_METH_VAR_TYPE_.323
	.quad	l_OBJC_METH_VAR_TYPE_.324
	.quad	l_OBJC_METH_VAR_TYPE_.325

	.private_extern	__OBJC_PROTOCOL_$_UICollectionViewDataSource ; @"_OBJC_PROTOCOL_$_UICollectionViewDataSource"
	.section	__DATA,__data
	.globl	__OBJC_PROTOCOL_$_UICollectionViewDataSource
	.weak_definition	__OBJC_PROTOCOL_$_UICollectionViewDataSource
	.p2align	3, 0x0
__OBJC_PROTOCOL_$_UICollectionViewDataSource:
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.307
	.quad	__OBJC_$_PROTOCOL_REFS_UICollectionViewDataSource
	.quad	__OBJC_$_PROTOCOL_INSTANCE_METHODS_UICollectionViewDataSource
	.quad	0
	.quad	__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UICollectionViewDataSource
	.quad	0
	.quad	0
	.long	96                              ; 0x60
	.long	0                               ; 0x0
	.quad	__OBJC_$_PROTOCOL_METHOD_TYPES_UICollectionViewDataSource
	.quad	0
	.quad	0

	.private_extern	__OBJC_LABEL_PROTOCOL_$_UICollectionViewDataSource ; @"_OBJC_LABEL_PROTOCOL_$_UICollectionViewDataSource"
	.section	__DATA,__objc_protolist,coalesced,no_dead_strip
	.globl	__OBJC_LABEL_PROTOCOL_$_UICollectionViewDataSource
	.weak_definition	__OBJC_LABEL_PROTOCOL_$_UICollectionViewDataSource
	.p2align	3, 0x0
__OBJC_LABEL_PROTOCOL_$_UICollectionViewDataSource:
	.quad	__OBJC_PROTOCOL_$_UICollectionViewDataSource

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_.326:                 ; @OBJC_CLASS_NAME_.326
	.asciz	"UICollectionViewDelegateFlowLayout"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_REFS_UICollectionViewDelegateFlowLayout"
__OBJC_$_PROTOCOL_REFS_UICollectionViewDelegateFlowLayout:
	.quad	1                               ; 0x1
	.quad	__OBJC_PROTOCOL_$_UICollectionViewDelegate
	.quad	0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.327:              ; @OBJC_METH_VAR_NAME_.327
	.asciz	"collectionView:layout:sizeForItemAtIndexPath:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.328:              ; @OBJC_METH_VAR_TYPE_.328
	.asciz	"{CGSize=dd}40@0:8@16@24@32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.329:              ; @OBJC_METH_VAR_NAME_.329
	.asciz	"collectionView:layout:insetForSectionAtIndex:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.330:              ; @OBJC_METH_VAR_TYPE_.330
	.asciz	"{UIEdgeInsets=dddd}40@0:8@16@24q32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.331:              ; @OBJC_METH_VAR_NAME_.331
	.asciz	"collectionView:layout:minimumLineSpacingForSectionAtIndex:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.332:              ; @OBJC_METH_VAR_TYPE_.332
	.asciz	"d40@0:8@16@24q32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.333:              ; @OBJC_METH_VAR_NAME_.333
	.asciz	"collectionView:layout:minimumInteritemSpacingForSectionAtIndex:"

l_OBJC_METH_VAR_NAME_.334:              ; @OBJC_METH_VAR_NAME_.334
	.asciz	"collectionView:layout:referenceSizeForHeaderInSection:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.335:              ; @OBJC_METH_VAR_TYPE_.335
	.asciz	"{CGSize=dd}40@0:8@16@24q32"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.336:              ; @OBJC_METH_VAR_NAME_.336
	.asciz	"collectionView:layout:referenceSizeForFooterInSection:"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UICollectionViewDelegateFlowLayout"
__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UICollectionViewDelegateFlowLayout:
	.long	24                              ; 0x18
	.long	6                               ; 0x6
	.quad	l_OBJC_METH_VAR_NAME_.327
	.quad	l_OBJC_METH_VAR_TYPE_.328
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.329
	.quad	l_OBJC_METH_VAR_TYPE_.330
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.331
	.quad	l_OBJC_METH_VAR_TYPE_.332
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.333
	.quad	l_OBJC_METH_VAR_TYPE_.332
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.334
	.quad	l_OBJC_METH_VAR_TYPE_.335
	.quad	0
	.quad	l_OBJC_METH_VAR_NAME_.336
	.quad	l_OBJC_METH_VAR_TYPE_.335
	.quad	0

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.337:              ; @OBJC_METH_VAR_TYPE_.337
	.asciz	"{CGSize=dd}40@0:8@\"UICollectionView\"16@\"UICollectionViewLayout\"24@\"NSIndexPath\"32"

l_OBJC_METH_VAR_TYPE_.338:              ; @OBJC_METH_VAR_TYPE_.338
	.asciz	"{UIEdgeInsets=dddd}40@0:8@\"UICollectionView\"16@\"UICollectionViewLayout\"24q32"

l_OBJC_METH_VAR_TYPE_.339:              ; @OBJC_METH_VAR_TYPE_.339
	.asciz	"d40@0:8@\"UICollectionView\"16@\"UICollectionViewLayout\"24q32"

l_OBJC_METH_VAR_TYPE_.340:              ; @OBJC_METH_VAR_TYPE_.340
	.asciz	"{CGSize=dd}40@0:8@\"UICollectionView\"16@\"UICollectionViewLayout\"24q32"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROTOCOL_METHOD_TYPES_UICollectionViewDelegateFlowLayout"
__OBJC_$_PROTOCOL_METHOD_TYPES_UICollectionViewDelegateFlowLayout:
	.quad	l_OBJC_METH_VAR_TYPE_.337
	.quad	l_OBJC_METH_VAR_TYPE_.338
	.quad	l_OBJC_METH_VAR_TYPE_.339
	.quad	l_OBJC_METH_VAR_TYPE_.339
	.quad	l_OBJC_METH_VAR_TYPE_.340
	.quad	l_OBJC_METH_VAR_TYPE_.340

	.private_extern	__OBJC_PROTOCOL_$_UICollectionViewDelegateFlowLayout ; @"_OBJC_PROTOCOL_$_UICollectionViewDelegateFlowLayout"
	.section	__DATA,__data
	.globl	__OBJC_PROTOCOL_$_UICollectionViewDelegateFlowLayout
	.weak_definition	__OBJC_PROTOCOL_$_UICollectionViewDelegateFlowLayout
	.p2align	3, 0x0
__OBJC_PROTOCOL_$_UICollectionViewDelegateFlowLayout:
	.quad	0
	.quad	l_OBJC_CLASS_NAME_.326
	.quad	__OBJC_$_PROTOCOL_REFS_UICollectionViewDelegateFlowLayout
	.quad	0
	.quad	0
	.quad	__OBJC_$_PROTOCOL_INSTANCE_METHODS_OPT_UICollectionViewDelegateFlowLayout
	.quad	0
	.quad	0
	.long	96                              ; 0x60
	.long	0                               ; 0x0
	.quad	__OBJC_$_PROTOCOL_METHOD_TYPES_UICollectionViewDelegateFlowLayout
	.quad	0
	.quad	0

	.private_extern	__OBJC_LABEL_PROTOCOL_$_UICollectionViewDelegateFlowLayout ; @"_OBJC_LABEL_PROTOCOL_$_UICollectionViewDelegateFlowLayout"
	.section	__DATA,__objc_protolist,coalesced,no_dead_strip
	.globl	__OBJC_LABEL_PROTOCOL_$_UICollectionViewDelegateFlowLayout
	.weak_definition	__OBJC_LABEL_PROTOCOL_$_UICollectionViewDelegateFlowLayout
	.p2align	3, 0x0
__OBJC_LABEL_PROTOCOL_$_UICollectionViewDelegateFlowLayout:
	.quad	__OBJC_PROTOCOL_$_UICollectionViewDelegateFlowLayout

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_CLASS_PROTOCOLS_$_ARIEditManager"
__OBJC_CLASS_PROTOCOLS_$_ARIEditManager:
	.quad	3                               ; 0x3
	.quad	__OBJC_PROTOCOL_$_UICollectionViewDelegate
	.quad	__OBJC_PROTOCOL_$_UICollectionViewDataSource
	.quad	__OBJC_PROTOCOL_$_UICollectionViewDelegateFlowLayout
	.quad	0

	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_ARIEditManager"
__OBJC_METACLASS_RO_$_ARIEditManager:
	.long	389                             ; 0x185
	.long	40                              ; 0x28
	.long	40                              ; 0x28
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_
	.quad	__OBJC_$_CLASS_METHODS_ARIEditManager@AUTH(da,49936,addr)
	.quad	__OBJC_CLASS_PROTOCOLS_$_ARIEditManager
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_METACLASS_$_ARIEditManager ; @"OBJC_METACLASS_$_ARIEditManager"
	.p2align	3, 0x0
_OBJC_METACLASS_$_ARIEditManager:
	.quad	_OBJC_METACLASS_$_NSObject@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_NSObject@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_ARIEditManager@AUTH(da,25080,addr)

	.section	__TEXT,__cstring,cstring_literals
l_OBJC_LAYOUT_BITMAP_.342:              ; @OBJC_LAYOUT_BITMAP_.342
	.asciz	"\023"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.343:              ; @OBJC_METH_VAR_TYPE_.343
	.asciz	"v28@0:8B16@20"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.344:              ; @OBJC_METH_VAR_NAME_.344
	.asciz	"setDockLayoutQueued"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.345:              ; @OBJC_METH_VAR_TYPE_.345
	.asciz	"v16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.346:              ; @OBJC_METH_VAR_NAME_.346
	.asciz	"presentEditAlert"

l_OBJC_METH_VAR_NAME_.347:              ; @OBJC_METH_VAR_NAME_.347
	.asciz	"currentValidSettings"

l_OBJC_METH_VAR_NAME_.348:              ; @OBJC_METH_VAR_NAME_.348
	.asciz	"toggleSingleListMode"

l_OBJC_METH_VAR_NAME_.349:              ; @OBJC_METH_VAR_NAME_.349
	.asciz	"currentIconListViewIfSinglePage"

l_OBJC_METH_VAR_NAME_.350:              ; @OBJC_METH_VAR_NAME_.350
	.asciz	"isEditing"

l_OBJC_METH_VAR_NAME_.351:              ; @OBJC_METH_VAR_NAME_.351
	.asciz	"singleListMode"

l_OBJC_METH_VAR_NAME_.352:              ; @OBJC_METH_VAR_NAME_.352
	.asciz	"editingLocation"

l_OBJC_METH_VAR_NAME_.353:              ; @OBJC_METH_VAR_NAME_.353
	.asciz	".cxx_destruct"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_ARIEditManager"
__OBJC_$_INSTANCE_METHODS_ARIEditManager:
	.long	24                              ; 0x18
	.long	18                              ; 0x12
	.quad	l_OBJC_METH_VAR_NAME_.103
	.quad	l_OBJC_METH_VAR_TYPE_.343
	.quad	"-[ARIEditManager toggleEditView:withTargetLocation:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.344
	.quad	l_OBJC_METH_VAR_TYPE_.345
	.quad	"-[ARIEditManager setDockLayoutQueued]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.346
	.quad	l_OBJC_METH_VAR_TYPE_.345
	.quad	"-[ARIEditManager presentEditAlert]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.67
	.quad	l_OBJC_METH_VAR_TYPE_.283
	.quad	"-[ARIEditManager _createEditAlertAction:editLocation:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.347
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[ARIEditManager currentValidSettings]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.348
	.quad	l_OBJC_METH_VAR_TYPE_.345
	.quad	"-[ARIEditManager toggleSingleListMode]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.349
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[ARIEditManager currentIconListViewIfSinglePage]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.310
	.quad	l_OBJC_METH_VAR_TYPE_.283
	.quad	"-[ARIEditManager collectionView:cellForItemAtIndexPath:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.308
	.quad	l_OBJC_METH_VAR_TYPE_.309
	.quad	"-[ARIEditManager collectionView:numberOfItemsInSection:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.240
	.quad	l_OBJC_METH_VAR_TYPE_.221
	.quad	"-[ARIEditManager collectionView:didSelectItemAtIndexPath:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.327
	.quad	l_OBJC_METH_VAR_TYPE_.328
	.quad	"-[ARIEditManager collectionView:layout:sizeForItemAtIndexPath:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.329
	.quad	l_OBJC_METH_VAR_TYPE_.330
	.quad	"-[ARIEditManager collectionView:layout:insetForSectionAtIndex:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.350
	.quad	l_OBJC_METH_VAR_TYPE_.179
	.quad	"-[ARIEditManager isEditing]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.351
	.quad	l_OBJC_METH_VAR_TYPE_.179
	.quad	"-[ARIEditManager singleListMode]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.352
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[ARIEditManager editingLocation]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.48
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[ARIEditManager editView]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.43
	.quad	l_OBJC_METH_VAR_TYPE_.208
	.quad	"-[ARIEditManager setEditView:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.353
	.quad	l_OBJC_METH_VAR_TYPE_.345
	.quad	"-[ARIEditManager .cxx_destruct]"@AUTH(ia,0,addr)

	.private_extern	_OBJC_IVAR_$_ARIEditManager._isEditing ; @"OBJC_IVAR_$_ARIEditManager._isEditing"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIEditManager._isEditing
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditManager._isEditing:
	.long	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.354:              ; @OBJC_METH_VAR_NAME_.354
	.asciz	"_isEditing"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.355:              ; @OBJC_METH_VAR_TYPE_.355
	.asciz	"B"

	.private_extern	_OBJC_IVAR_$_ARIEditManager._queueDockLayout ; @"OBJC_IVAR_$_ARIEditManager._queueDockLayout"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIEditManager._queueDockLayout
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditManager._queueDockLayout:
	.long	9                               ; 0x9

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.356:              ; @OBJC_METH_VAR_NAME_.356
	.asciz	"_queueDockLayout"

	.private_extern	_OBJC_IVAR_$_ARIEditManager._singleList ; @"OBJC_IVAR_$_ARIEditManager._singleList"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIEditManager._singleList
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditManager._singleList:
	.long	10                              ; 0xa

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.357:              ; @OBJC_METH_VAR_NAME_.357
	.asciz	"_singleList"

	.private_extern	_OBJC_IVAR_$_ARIEditManager._editingLocation ; @"OBJC_IVAR_$_ARIEditManager._editingLocation"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIEditManager._editingLocation
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditManager._editingLocation:
	.long	16                              ; 0x10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.358:              ; @OBJC_METH_VAR_NAME_.358
	.asciz	"_editingLocation"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.359:              ; @OBJC_METH_VAR_TYPE_.359
	.asciz	"@\"NSString\""

	.private_extern	_OBJC_IVAR_$_ARIEditManager._current ; @"OBJC_IVAR_$_ARIEditManager._current"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIEditManager._current
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditManager._current:
	.long	24                              ; 0x18

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.360:              ; @OBJC_METH_VAR_NAME_.360
	.asciz	"_current"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.361:              ; @OBJC_METH_VAR_TYPE_.361
	.asciz	"@\"SBIconListView\""

	.private_extern	_OBJC_IVAR_$_ARIEditManager._editView ; @"OBJC_IVAR_$_ARIEditManager._editView"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIEditManager._editView
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIEditManager._editView:
	.long	32                              ; 0x20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.362:              ; @OBJC_METH_VAR_NAME_.362
	.asciz	"_editView"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.363:              ; @OBJC_METH_VAR_TYPE_.363
	.asciz	"@\"ARIEditingMainView\""

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_VARIABLES_ARIEditManager"
__OBJC_$_INSTANCE_VARIABLES_ARIEditManager:
	.long	32                              ; 0x20
	.long	6                               ; 0x6
	.quad	_OBJC_IVAR_$_ARIEditManager._isEditing
	.quad	l_OBJC_METH_VAR_NAME_.354
	.quad	l_OBJC_METH_VAR_TYPE_.355
	.long	0                               ; 0x0
	.long	1                               ; 0x1
	.quad	_OBJC_IVAR_$_ARIEditManager._queueDockLayout
	.quad	l_OBJC_METH_VAR_NAME_.356
	.quad	l_OBJC_METH_VAR_TYPE_.355
	.long	0                               ; 0x0
	.long	1                               ; 0x1
	.quad	_OBJC_IVAR_$_ARIEditManager._singleList
	.quad	l_OBJC_METH_VAR_NAME_.357
	.quad	l_OBJC_METH_VAR_TYPE_.355
	.long	0                               ; 0x0
	.long	1                               ; 0x1
	.quad	_OBJC_IVAR_$_ARIEditManager._editingLocation
	.quad	l_OBJC_METH_VAR_NAME_.358
	.quad	l_OBJC_METH_VAR_TYPE_.359
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIEditManager._current
	.quad	l_OBJC_METH_VAR_NAME_.360
	.quad	l_OBJC_METH_VAR_TYPE_.361
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIEditManager._editView
	.quad	l_OBJC_METH_VAR_NAME_.362
	.quad	l_OBJC_METH_VAR_TYPE_.363
	.long	3                               ; 0x3
	.long	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_PROP_NAME_ATTR_.364:             ; @OBJC_PROP_NAME_ATTR_.364
	.asciz	"editView"

l_OBJC_PROP_NAME_ATTR_.365:             ; @OBJC_PROP_NAME_ATTR_.365
	.asciz	"T@\"ARIEditingMainView\",&,N,V_editView"

l_OBJC_PROP_NAME_ATTR_.366:             ; @OBJC_PROP_NAME_ATTR_.366
	.asciz	"isEditing"

l_OBJC_PROP_NAME_ATTR_.367:             ; @OBJC_PROP_NAME_ATTR_.367
	.asciz	"TB,R,N,V_isEditing"

l_OBJC_PROP_NAME_ATTR_.368:             ; @OBJC_PROP_NAME_ATTR_.368
	.asciz	"editingLocation"

l_OBJC_PROP_NAME_ATTR_.369:             ; @OBJC_PROP_NAME_ATTR_.369
	.asciz	"T@\"NSString\",R,N,V_editingLocation"

l_OBJC_PROP_NAME_ATTR_.370:             ; @OBJC_PROP_NAME_ATTR_.370
	.asciz	"singleListMode"

l_OBJC_PROP_NAME_ATTR_.371:             ; @OBJC_PROP_NAME_ATTR_.371
	.asciz	"TB,R,N,V_singleList"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROP_LIST_ARIEditManager"
__OBJC_$_PROP_LIST_ARIEditManager:
	.long	16                              ; 0x10
	.long	8                               ; 0x8
	.quad	l_OBJC_PROP_NAME_ATTR_.364
	.quad	l_OBJC_PROP_NAME_ATTR_.365
	.quad	l_OBJC_PROP_NAME_ATTR_.366
	.quad	l_OBJC_PROP_NAME_ATTR_.367
	.quad	l_OBJC_PROP_NAME_ATTR_.368
	.quad	l_OBJC_PROP_NAME_ATTR_.369
	.quad	l_OBJC_PROP_NAME_ATTR_.370
	.quad	l_OBJC_PROP_NAME_ATTR_.371
	.quad	l_OBJC_PROP_NAME_ATTR_
	.quad	l_OBJC_PROP_NAME_ATTR_.198
	.quad	l_OBJC_PROP_NAME_ATTR_.199
	.quad	l_OBJC_PROP_NAME_ATTR_.200
	.quad	l_OBJC_PROP_NAME_ATTR_.201
	.quad	l_OBJC_PROP_NAME_ATTR_.202
	.quad	l_OBJC_PROP_NAME_ATTR_.203
	.quad	l_OBJC_PROP_NAME_ATTR_.204

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_ARIEditManager"
__OBJC_CLASS_RO_$_ARIEditManager:
	.long	388                             ; 0x184
	.long	8                               ; 0x8
	.long	40                              ; 0x28
	.space	4
	.quad	l_OBJC_LAYOUT_BITMAP_.342
	.quad	l_OBJC_CLASS_NAME_
	.quad	__OBJC_$_INSTANCE_METHODS_ARIEditManager@AUTH(da,49936,addr)
	.quad	__OBJC_CLASS_PROTOCOLS_$_ARIEditManager
	.quad	__OBJC_$_INSTANCE_VARIABLES_ARIEditManager
	.quad	0
	.quad	__OBJC_$_PROP_LIST_ARIEditManager

	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_ARIEditManager    ; @"OBJC_CLASS_$_ARIEditManager"
	.p2align	3, 0x0
_OBJC_CLASS_$_ARIEditManager:
	.quad	_OBJC_METACLASS_$_ARIEditManager@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_NSObject@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_ARIEditManager@AUTH(da,25080,addr)

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_ARIEditManager

	.no_dead_strip	__OBJC_LABEL_PROTOCOL_$_NSObject
	.no_dead_strip	__OBJC_LABEL_PROTOCOL_$_UICollectionViewDataSource
	.no_dead_strip	__OBJC_LABEL_PROTOCOL_$_UICollectionViewDelegate
	.no_dead_strip	__OBJC_LABEL_PROTOCOL_$_UICollectionViewDelegateFlowLayout
	.no_dead_strip	__OBJC_LABEL_PROTOCOL_$_UIScrollViewDelegate
	.no_dead_strip	__OBJC_PROTOCOL_$_NSObject
	.no_dead_strip	__OBJC_PROTOCOL_$_UICollectionViewDataSource
	.no_dead_strip	__OBJC_PROTOCOL_$_UICollectionViewDelegate
	.no_dead_strip	__OBJC_PROTOCOL_$_UICollectionViewDelegateFlowLayout
	.no_dead_strip	__OBJC_PROTOCOL_$_UIScrollViewDelegate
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
	.asciz	"ARIEditManager"
l_rl_sn_0:
	.asciz	"NSObject"
	.section	__DATA,__rl_classes,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_cn_0
	.quad	l_rl_sn_0
	.quad	_OBJC_CLASS_$_ARIEditManager
.subsections_via_symbols
