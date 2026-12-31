	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
                                        ; Start of file scope inline assembly


                                        ; End of file scope inline assembly
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function _logosLocalCtor_a8ff4d33
lCPI0_0:
	.byte	118                             ; 0x76
	.byte	64                              ; 0x40
	.byte	58                              ; 0x3a
	.byte	64                              ; 0x40
	.space	1
	.space	1
	.space	1
	.space	1
lCPI0_1:
	.byte	118                             ; 0x76
	.byte	64                              ; 0x40
	.byte	58                              ; 0x3a
	.byte	113                             ; 0x71
	.space	1
	.space	1
	.space	1
	.space	1
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__logosLocalCtor_a8ff4d33:              ; @_logosLocalCtor_a8ff4d33
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	sub	sp, sp, #1056
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
Lloh0:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2:
	ldr	x8, [x8]
	stur	x8, [x29, #-40]
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh3:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh4:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	adrp	x9, _dmStockInsets@PAGE
	ldr	x8, [x9, _dmStockInsets@PAGEOFF]
	str	x0, [x9, _dmStockInsets@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	adrp	x9, _dmStrips@PAGE
	ldr	x8, [x9, _dmStrips@PAGEOFF]
	str	x0, [x9, _dmStrips@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh5:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh6:
	ldr	x0, [x0, __dispatch_source_type_timer@GOTPAGEOFF]
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, x19
	bl	_dispatch_source_create
	adrp	x21, _dmTimer@PAGE
	ldr	x8, [x21, _dmTimer@PAGEOFF]
	str	x0, [x21, _dmTimer@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldr	x19, [x21, _dmTimer@PAGEOFF]
	mov	x0, #0                          ; =0x0
	mov	w1, #37888                      ; =0x9400
	movk	w1, #30517, lsl #16
	bl	_dispatch_time
	mov	x1, x0
	mov	x0, x19
	mov	w2, #10240                      ; =0x2800
	movk	w2, #61035, lsl #16
	mov	w3, #51712                      ; =0xca00
	movk	w3, #15258, lsl #16
	bl	_dispatch_source_set_timer
	ldr	x19, [x21, _dmTimer@PAGEOFF]
Lloh7:
	adrp	x0, ___block_literal_global@PAGE
Lloh8:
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
	ldr	x0, [x21, _dmTimer@PAGEOFF]
	bl	_dispatch_resume
Lloh9:
	adrp	x0, l_.str.1@PAGE
Lloh10:
	add	x0, x0, l_.str.1@PAGEOFF
Lloh11:
	adrp	x1, ___block_literal_global.3@PAGE
Lloh12:
	add	x1, x1, ___block_literal_global.3@PAGEOFF
	bl	_rl_pref_changed
Lloh13:
	adrp	x0, l_.str.4@PAGE
Lloh14:
	add	x0, x0, l_.str.4@PAGEOFF
	bl	_rl_getClass
	mov	x19, x0
Lloh15:
	adrp	x8, lCPI0_0@PAGE
Lloh16:
	ldr	d0, [x8, lCPI0_0@PAGEOFF]
	str	q0, [sp]                        ; 16-byte Folded Spill
	str	s0, [sp, #24]
	strb	wzr, [sp, #28]
Lloh17:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh18:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
	adrp	x16, __logos_method$_ungrouped$UIWindow$dm_reachTapped$@PAGE
	add	x16, x16, __logos_method$_ungrouped$UIWindow$dm_reachTapped$@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #24
	bl	_rl_class_addMethod
	ldr	q0, [sp]                        ; 16-byte Folded Reload
	str	s0, [sp, #24]
	strb	wzr, [sp, #28]
Lloh19:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.9@PAGE
Lloh20:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.9@PAGEOFF]
	adrp	x16, __logos_method$_ungrouped$UIWindow$dm_reachEdgeTapped$@PAGE
	add	x16, x16, __logos_method$_ungrouped$UIWindow$dm_reachEdgeTapped$@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #24
	mov	x0, x19
	bl	_rl_class_addMethod
Lloh21:
	adrp	x8, lCPI0_1@PAGE
Lloh22:
	ldr	d0, [x8, lCPI0_1@PAGEOFF]
	str	s0, [sp, #24]
	strb	wzr, [sp, #28]
Lloh23:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.12@PAGE
Lloh24:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.12@PAGEOFF]
	adrp	x16, __logos_method$_ungrouped$UIWindow$dm_reachGo$@PAGE
	add	x16, x16, __logos_method$_ungrouped$UIWindow$dm_reachGo$@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #24
	mov	x0, x19
	bl	_rl_class_addMethod
	ldur	x8, [x29, #-40]
Lloh25:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh26:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh27:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB0_2
; %bb.1:
	add	sp, sp, #1056
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB0_2:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh25, Lloh26, Lloh27
	.loh AdrpLdr	Lloh23, Lloh24
	.loh AdrpAdrp	Lloh21, Lloh23
	.loh AdrpLdr	Lloh21, Lloh22
	.loh AdrpLdr	Lloh19, Lloh20
	.loh AdrpLdr	Lloh17, Lloh18
	.loh AdrpAdrp	Lloh15, Lloh17
	.loh AdrpLdr	Lloh15, Lloh16
	.loh AdrpAdd	Lloh13, Lloh14
	.loh AdrpAdd	Lloh11, Lloh12
	.loh AdrpAdd	Lloh9, Lloh10
	.loh AdrpAdd	Lloh7, Lloh8
	.loh AdrpLdrGot	Lloh5, Lloh6
	.loh AdrpLdr	Lloh3, Lloh4
	.loh AdrpLdrGotLdr	Lloh0, Lloh1, Lloh2
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ___logosLocalCtor_a8ff4d33_block_invoke
____logosLocalCtor_a8ff4d33_block_invoke: ; @___logosLocalCtor_a8ff4d33_block_invoke
	.cfi_startproc
; %bb.0:
	b	_dmApply
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function dmApply
lCPI2_0:
	.quad	0x4072c00000000000              ; double 300
lCPI2_1:
	.quad	0x4061800000000000              ; double 140
lCPI2_2:
	.quad	0x40912c0000000000              ; double 1099
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_dmApply:                               ; @dmApply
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
	sub	sp, sp, #2192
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
Lloh28:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh29:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh30:
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	adrp	x22, _dmDocks@PAGE
	ldr	x0, [x22, _dmDocks@PAGEOFF]
Lloh31:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.14@PAGE
Lloh32:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.14@PAGEOFF]
	str	x1, [sp, #248]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	adrp	x24, _dmSearched@PAGE
	adrp	x23, _OBJC_SELECTOR_REFERENCES_.16@PAGE
	cbz	x0, LBB2_17
; %bb.1:
Lloh33:
	adrp	x8, _dmRoots@PAGE
Lloh34:
	ldr	x0, [x8, _dmRoots@PAGEOFF]
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	cbz	x0, LBB2_17
; %bb.2:
	bl	_CFAbsoluteTimeGetCurrent
	ldr	d1, [x24, _dmSearched@PAGEOFF]
	fsub	d0, d0, d1
Lloh35:
	adrp	x8, lCPI2_0@PAGE
Lloh36:
	ldr	d1, [x8, lCPI2_0@PAGEOFF]
	fcmp	d0, d1
	b.gt	LBB2_17
; %bb.3:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #608]
	stp	q0, q0, [sp, #576]
	ldr	x0, [x22, _dmDocks@PAGEOFF]
	bl	_objc_retain
	mov	x19, x0
	ldr	x1, [x23, _OBJC_SELECTOR_REFERENCES_.16@PAGEOFF]
Ltmp0:
	add	x2, sp, #576
	add	x3, sp, #1280
	str	x1, [sp, #424]                  ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp1:
; %bb.4:
	mov	x20, x0
	cbz	x0, LBB2_286
; %bb.5:
	ldr	x8, [sp, #592]
	ldr	x25, [x8]
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.18@PAGE
LBB2_6:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB2_7 Depth 2
	mov	x27, #0                         ; =0x0
	ldr	x21, [x26, _OBJC_SELECTOR_REFERENCES_.18@PAGEOFF]
LBB2_7:                                 ;   Parent Loop BB2_6 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #592]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	LBB2_9
; %bb.8:                                ;   in Loop: Header=BB2_7 Depth=2
Ltmp3:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp4:
LBB2_9:                                 ;   in Loop: Header=BB2_7 Depth=2
	ldr	x8, [sp, #584]
	ldr	x0, [x8, x27, lsl #3]
Ltmp5:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp6:
; %bb.10:                               ;   in Loop: Header=BB2_7 Depth=2
	cmp	x0, #0
	cset	w28, eq
Ltmp8:
	bl	_objc_release
Ltmp9:
; %bb.11:                               ;   in Loop: Header=BB2_7 Depth=2
	cbnz	w28, LBB2_16
; %bb.12:                               ;   in Loop: Header=BB2_7 Depth=2
	add	x27, x27, #1
	subs	x20, x20, #1
	b.ne	LBB2_7
; %bb.13:                               ;   in Loop: Header=BB2_6 Depth=1
Ltmp10:
	add	x2, sp, #576
	add	x3, sp, #1280
	mov	x0, x19
	ldr	x1, [sp, #424]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp11:
; %bb.14:                               ;   in Loop: Header=BB2_6 Depth=1
	mov	x20, x0
	cbnz	x0, LBB2_6
; %bb.15:
Ltmp17:
	mov	x0, x19
	bl	_objc_release
Ltmp18:
	b	LBB2_29
LBB2_16:
Ltmp19:
	mov	x0, x19
	bl	_objc_release
Ltmp20:
LBB2_17:
Ltmp23:
Lloh37:
	adrp	x0, l_.str.19@PAGE
Lloh38:
	add	x0, x0, l_.str.19@PAGEOFF
	bl	_rl_find_views
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp24:
; %bb.18:
	ldr	x8, [x22, _dmDocks@PAGEOFF]
	str	x0, [x22, _dmDocks@PAGEOFF]
Ltmp25:
	mov	x0, x8
	bl	_objc_release
Ltmp26:
; %bb.19:
Ltmp27:
Lloh39:
	adrp	x0, l_.str.20@PAGE
Lloh40:
	add	x0, x0, l_.str.20@PAGEOFF
	bl	_rl_find_views
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp28:
; %bb.20:
	adrp	x9, _dmRoots@PAGE
	ldr	x8, [x9, _dmRoots@PAGEOFF]
	str	x0, [x9, _dmRoots@PAGEOFF]
Ltmp29:
	mov	x0, x8
	bl	_objc_release
Ltmp30:
; %bb.21:
Ltmp31:
Lloh41:
	adrp	x0, l_.str.21@PAGE
Lloh42:
	add	x0, x0, l_.str.21@PAGEOFF
	bl	_rl_find_views
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp32:
; %bb.22:
	adrp	x9, _dmStatus@PAGE
	ldr	x8, [x9, _dmStatus@PAGEOFF]
	str	x0, [x9, _dmStatus@PAGEOFF]
Ltmp33:
	mov	x0, x8
	bl	_objc_release
Ltmp34:
; %bb.23:
Ltmp35:
	bl	_CFAbsoluteTimeGetCurrent
Ltmp36:
; %bb.24:
	str	d0, [x24, _dmSearched@PAGEOFF]
	ldr	x0, [x22, _dmDocks@PAGEOFF]
Ltmp37:
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp38:
; %bb.25:
	mov	x19, x0
Lloh43:
	adrp	x8, _dmRoots@PAGE
Lloh44:
	ldr	x0, [x8, _dmRoots@PAGEOFF]
Ltmp39:
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp40:
; %bb.26:
	mov	x20, x0
Lloh45:
	adrp	x8, _dmStatus@PAGE
Lloh46:
	ldr	x0, [x8, _dmStatus@PAGEOFF]
Ltmp41:
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp42:
; %bb.27:
Ltmp43:
	stp	x20, x0, [sp, #8]
	str	x19, [sp]
Lloh47:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh48:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	bl	_rl_log
Ltmp44:
; %bb.28:
	ldr	x8, [x23, _OBJC_SELECTOR_REFERENCES_.16@PAGEOFF]
	str	x8, [sp, #424]                  ; 8-byte Folded Spill
LBB2_29:
Ltmp45:
Lloh49:
	adrp	x0, l_.str.1@PAGE
Lloh50:
	add	x0, x0, l_.str.1@PAGEOFF
Lloh51:
	adrp	x1, l_.str.23@PAGE
Lloh52:
	add	x1, x1, l_.str.23@PAGEOFF
	bl	_rl_pref_bool
	str	w0, [sp, #84]                   ; 4-byte Folded Spill
Ltmp46:
; %bb.30:
	ldr	w8, [sp, #84]                   ; 4-byte Folded Reload
	cmp	w8, #0
	mov	w8, #8                          ; =0x8
	mov	w9, #2                          ; =0x2
	csel	x8, x9, x8, ne
	str	x8, [sp, #152]                  ; 8-byte Folded Spill
Lloh53:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.24@PAGE
Lloh54:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.24@PAGEOFF]
Lloh55:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.26@PAGE
Lloh56:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.26@PAGEOFF]
Ltmp47:
	str	x1, [sp, #72]                   ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #144]                  ; 8-byte Folded Spill
Ltmp48:
; %bb.31:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #544]
	stp	q0, q0, [sp, #512]
	ldr	x0, [x22, _dmDocks@PAGEOFF]
	bl	_objc_retain
Ltmp49:
	add	x2, sp, #512
	add	x3, sp, #1152
	str	x0, [sp, #440]                  ; 8-byte Folded Spill
	ldr	x1, [sp, #424]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp50:
; %bb.32:
	mov	x21, x0
	cbz	x0, LBB2_62
; %bb.33:
	ldr	x8, [sp, #528]
	ldr	x19, [x8]
LBB2_34:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB2_35 Depth 2
	mov	x28, #0                         ; =0x0
Lloh57:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.18@PAGE
Lloh58:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.18@PAGEOFF]
Lloh59:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh60:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
Lloh61:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.30@PAGE
Lloh62:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.30@PAGEOFF]
Lloh63:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh64:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Lloh65:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.34@PAGE
Lloh66:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
	str	x8, [sp, #432]                  ; 8-byte Folded Spill
Lloh67:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh68:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
	str	x8, [sp, #416]                  ; 8-byte Folded Spill
LBB2_35:                                ;   Parent Loop BB2_34 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #528]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB2_37
; %bb.36:                               ;   in Loop: Header=BB2_35 Depth=2
Ltmp51:
	ldr	x0, [sp, #440]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp52:
LBB2_37:                                ;   in Loop: Header=BB2_35 Depth=2
	ldr	x8, [sp, #520]
	ldr	x0, [x8, x28, lsl #3]
Ltmp53:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp54:
; %bb.38:                               ;   in Loop: Header=BB2_35 Depth=2
Ltmp55:
	mov	x22, x0
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp56:
; %bb.39:                               ;   in Loop: Header=BB2_35 Depth=2
Ltmp57:
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
Ltmp58:
; %bb.40:                               ;   in Loop: Header=BB2_35 Depth=2
	cbz	x20, LBB2_50
; %bb.41:                               ;   in Loop: Header=BB2_35 Depth=2
Ltmp59:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	mov	x1, x26
	mov	x2, x20
	bl	_objc_msgSend
Ltmp60:
; %bb.42:                               ;   in Loop: Header=BB2_35 Depth=2
Ltmp62:
	mov	x0, x20
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp63:
; %bb.43:                               ;   in Loop: Header=BB2_35 Depth=2
	mov	x22, x0
	cbz	x0, LBB2_49
; %bb.44:                               ;   in Loop: Header=BB2_35 Depth=2
Ltmp65:
	mov	x0, x22
	ldr	x1, [sp, #432]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp66:
; %bb.45:                               ;   in Loop: Header=BB2_35 Depth=2
	mov	x23, x0
	ldr	x8, [sp, #152]                  ; 8-byte Folded Reload
	cmp	x0, x8
	b.eq	LBB2_49
; %bb.46:                               ;   in Loop: Header=BB2_35 Depth=2
	cmp	x23, #2
	ccmp	x23, #8, #4, ne
	b.ne	LBB2_49
; %bb.47:                               ;   in Loop: Header=BB2_35 Depth=2
Ltmp67:
	mov	x0, x22
	ldr	x1, [sp, #416]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #152]                  ; 8-byte Folded Reload
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp68:
; %bb.48:                               ;   in Loop: Header=BB2_35 Depth=2
Ltmp69:
	ldr	x8, [sp, #152]                  ; 8-byte Folded Reload
	stp	x23, x8, [sp]
Lloh69:
	adrp	x0, l__unnamed_cfstring_.39@PAGE
Lloh70:
	add	x0, x0, l__unnamed_cfstring_.39@PAGEOFF
	bl	_rl_log
Ltmp70:
LBB2_49:                                ;   in Loop: Header=BB2_35 Depth=2
Ltmp79:
	mov	x0, x22
	bl	_objc_release
Ltmp80:
LBB2_50:                                ;   in Loop: Header=BB2_35 Depth=2
Ltmp81:
	mov	x0, x20
	bl	_objc_release
Ltmp82:
LBB2_51:                                ;   in Loop: Header=BB2_35 Depth=2
	add	x28, x28, #1
	subs	x21, x21, #1
	b.ne	LBB2_35
	b	LBB2_60
LBB2_52:                                ;   in Loop: Header=BB2_35 Depth=2
Ltmp64:
	b	LBB2_55
LBB2_53:                                ;   in Loop: Header=BB2_35 Depth=2
Ltmp71:
	b	LBB2_55
LBB2_54:                                ;   in Loop: Header=BB2_35 Depth=2
Ltmp61:
LBB2_55:                                ;   in Loop: Header=BB2_35 Depth=2
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB2_328
; %bb.56:                               ;   in Loop: Header=BB2_35 Depth=2
	mov	x0, x20
	bl	_objc_begin_catch
Ltmp72:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp73:
; %bb.57:                               ;   in Loop: Header=BB2_35 Depth=2
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Ltmp74:
	str	x0, [sp]
Lloh71:
	adrp	x0, l__unnamed_cfstring_.42@PAGE
Lloh72:
	add	x0, x0, l__unnamed_cfstring_.42@PAGEOFF
	bl	_rl_log
Ltmp75:
; %bb.58:                               ;   in Loop: Header=BB2_35 Depth=2
Ltmp77:
	mov	x0, x20
	bl	_objc_release
Ltmp78:
; %bb.59:                               ;   in Loop: Header=BB2_35 Depth=2
	bl	_objc_end_catch
	b	LBB2_51
LBB2_60:                                ;   in Loop: Header=BB2_34 Depth=1
Ltmp83:
	add	x2, sp, #512
	add	x3, sp, #1152
	ldr	x0, [sp, #440]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #424]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp84:
; %bb.61:                               ;   in Loop: Header=BB2_34 Depth=1
	mov	x21, x0
	cbnz	x0, LBB2_34
LBB2_62:
Ltmp85:
	ldr	x0, [sp, #440]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp86:
; %bb.63:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #480]
	stp	q0, q0, [sp, #448]
Lloh73:
	adrp	x8, _dmRoots@PAGE
Lloh74:
	ldr	x0, [x8, _dmRoots@PAGEOFF]
	bl	_objc_retain
Ltmp87:
	add	x2, sp, #448
	add	x3, sp, #1024
	str	x0, [sp, #104]                  ; 8-byte Folded Spill
	ldr	x1, [sp, #424]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	str	x0, [sp, #128]                  ; 8-byte Folded Spill
Ltmp88:
; %bb.64:
	ldr	x8, [sp, #128]                  ; 8-byte Folded Reload
	cbz	x8, LBB2_206
; %bb.65:
	ldr	x8, [sp, #464]
	ldr	x8, [x8]
	str	x8, [sp, #120]                  ; 8-byte Folded Spill
	mov	x9, #4630826316843712512        ; =0x4044000000000000
	mov	x8, #4636174341401214976        ; =0x4057000000000000
	stp	x9, x8, [sp, #184]              ; 16-byte Folded Spill
Lloh75:
	adrp	x8, lCPI2_1@PAGE
Lloh76:
	ldr	d10, [x8, lCPI2_1@PAGEOFF]
LBB2_66:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB2_67 Depth 2
                                        ;       Child Loop BB2_90 Depth 3
                                        ;         Child Loop BB2_91 Depth 4
                                        ;           Child Loop BB2_114 Depth 5
                                        ;             Child Loop BB2_115 Depth 6
                                        ;           Child Loop BB2_152 Depth 5
                                        ;             Child Loop BB2_153 Depth 6
	mov	x10, #0                         ; =0x0
Lloh77:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.18@PAGE
Lloh78:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.18@PAGEOFF]
	str	x8, [sp, #440]                  ; 8-byte Folded Spill
Lloh79:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.34@PAGE
Lloh80:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
	str	x8, [sp, #112]                  ; 8-byte Folded Spill
Lloh81:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.44@PAGE
Lloh82:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.44@PAGEOFF]
Lloh83:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.46@PAGE
Lloh84:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.46@PAGEOFF]
	stp	x8, x9, [sp, #88]               ; 16-byte Folded Spill
Lloh85:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh86:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
	str	x8, [sp, #408]                  ; 8-byte Folded Spill
Lloh87:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.54@PAGE
Lloh88:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.54@PAGEOFF]
	str	x8, [sp, #208]                  ; 8-byte Folded Spill
LBB2_67:                                ;   Parent Loop BB2_66 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB2_90 Depth 3
                                        ;         Child Loop BB2_91 Depth 4
                                        ;           Child Loop BB2_114 Depth 5
                                        ;             Child Loop BB2_115 Depth 6
                                        ;           Child Loop BB2_152 Depth 5
                                        ;             Child Loop BB2_153 Depth 6
	ldr	x8, [sp, #464]
	ldr	x8, [x8]
	ldr	x9, [sp, #120]                  ; 8-byte Folded Reload
	cmp	x8, x9
	b.eq	LBB2_70
; %bb.68:                               ;   in Loop: Header=BB2_67 Depth=2
Ltmp89:
	mov	x19, x10
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp90:
; %bb.69:                               ;   in Loop: Header=BB2_67 Depth=2
	mov	x10, x19
LBB2_70:                                ;   in Loop: Header=BB2_67 Depth=2
	ldr	x8, [sp, #456]
	str	x10, [sp, #136]                 ; 8-byte Folded Spill
	ldr	x19, [x8, x10, lsl #3]
Ltmp91:
	mov	x0, x19
	ldr	x1, [sp, #440]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp92:
; %bb.71:                               ;   in Loop: Header=BB2_67 Depth=2
	cmp	x0, #0
	cset	w20, eq
Ltmp94:
	bl	_objc_release
Ltmp95:
; %bb.72:                               ;   in Loop: Header=BB2_67 Depth=2
	tbnz	w20, #0, LBB2_192
; %bb.73:                               ;   in Loop: Header=BB2_67 Depth=2
Ltmp96:
	mov	x0, x19
	ldr	x1, [sp, #112]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp97:
; %bb.74:                               ;   in Loop: Header=BB2_67 Depth=2
	ldr	x8, [sp, #152]                  ; 8-byte Folded Reload
	cmp	x0, x8
	b.eq	LBB2_78
; %bb.75:                               ;   in Loop: Header=BB2_67 Depth=2
	cmp	x0, #8
	ccmp	x0, #2, #4, ne
	b.ne	LBB2_78
; %bb.76:                               ;   in Loop: Header=BB2_67 Depth=2
Ltmp98:
	mov	x0, x19
	ldr	x1, [sp, #96]                   ; 8-byte Folded Reload
	ldr	x2, [sp, #152]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp99:
; %bb.77:                               ;   in Loop: Header=BB2_67 Depth=2
Ltmp100:
	mov	x0, x19
	ldr	x1, [sp, #88]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp101:
LBB2_78:                                ;   in Loop: Header=BB2_67 Depth=2
	mov	x0, x19
	bl	_objc_retain
Ltmp102:
	str	x0, [sp, #216]                  ; 8-byte Folded Spill
	ldr	x1, [sp, #440]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #200]                  ; 8-byte Folded Spill
Ltmp103:
; %bb.79:                               ;   in Loop: Header=BB2_67 Depth=2
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	cbz	x0, LBB2_190
; %bb.80:                               ;   in Loop: Header=BB2_67 Depth=2
Ltmp104:
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	str	d2, [sp, #160]                  ; 8-byte Folded Spill
Ltmp105:
; %bb.81:                               ;   in Loop: Header=BB2_67 Depth=2
	ldr	d0, [sp, #160]                  ; 8-byte Folded Reload
	fcmp	d0, d3
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	b.gt	LBB2_190
; %bb.82:                               ;   in Loop: Header=BB2_67 Depth=2
	ldr	w8, [sp, #84]                   ; 4-byte Folded Reload
	cbz	w8, LBB2_84
; %bb.83:                               ;   in Loop: Header=BB2_67 Depth=2
Ltmp106:
Lloh89:
	adrp	x0, l_.str.1@PAGE
Lloh90:
	add	x0, x0, l_.str.1@PAGEOFF
Lloh91:
	adrp	x1, l_.str.52@PAGE
Lloh92:
	add	x1, x1, l_.str.52@PAGEOFF
	bl	_rl_pref_bool
	str	w0, [sp, #228]                  ; 4-byte Folded Spill
Ltmp107:
	b	LBB2_85
LBB2_84:                                ;   in Loop: Header=BB2_67 Depth=2
	str	wzr, [sp, #228]                 ; 4-byte Folded Spill
LBB2_85:                                ;   in Loop: Header=BB2_67 Depth=2
Lloh93:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.24@PAGE
Lloh94:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.24@PAGEOFF]
Ltmp108:
	ldr	x1, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #344]                  ; 8-byte Folded Spill
Ltmp109:
; %bb.86:                               ;   in Loop: Header=BB2_67 Depth=2
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #736]
	stp	q0, q0, [sp, #704]
Ltmp110:
	ldp	x1, x0, [sp, #208]              ; 16-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp111:
; %bb.87:                               ;   in Loop: Header=BB2_67 Depth=2
Ltmp112:
	mov	x19, x0
	add	x2, sp, #704
	add	x3, sp, #1536
	ldr	x1, [sp, #424]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp113:
; %bb.88:                               ;   in Loop: Header=BB2_67 Depth=2
	str	x19, [sp, #280]                 ; 8-byte Folded Spill
	str	x0, [sp, #376]                  ; 8-byte Folded Spill
	cbz	x0, LBB2_187
; %bb.89:                               ;   in Loop: Header=BB2_67 Depth=2
	ldr	x8, [sp, #720]
	ldr	x8, [x8]
	str	x8, [sp, #352]                  ; 8-byte Folded Spill
	fmov	d0, #-4.00000000
	ldr	d1, [sp, #160]                  ; 8-byte Folded Reload
	fadd	d12, d1, d0
LBB2_90:                                ;   Parent Loop BB2_66 Depth=1
                                        ;     Parent Loop BB2_67 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB2_91 Depth 4
                                        ;           Child Loop BB2_114 Depth 5
                                        ;             Child Loop BB2_115 Depth 6
                                        ;           Child Loop BB2_152 Depth 5
                                        ;             Child Loop BB2_153 Depth 6
	str	xzr, [sp, #392]                 ; 8-byte Folded Spill
Lloh95:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh96:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Lloh97:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.58@PAGE
Lloh98:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.58@PAGEOFF]
	stp	x8, x9, [sp, #360]              ; 16-byte Folded Spill
Lloh99:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.61@PAGE
Lloh100:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.61@PAGEOFF]
Lloh101:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh102:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
	stp	x8, x9, [sp, #296]              ; 16-byte Folded Spill
Lloh103:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.30@PAGE
Lloh104:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.30@PAGEOFF]
Lloh105:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.65@PAGE
Lloh106:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.65@PAGEOFF]
	stp	x8, x9, [sp, #264]              ; 16-byte Folded Spill
Lloh107:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.67@PAGE
Lloh108:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.67@PAGEOFF]
	str	x8, [sp, #256]                  ; 8-byte Folded Spill
Lloh109:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.69@PAGE
Lloh110:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.69@PAGEOFF]
Lloh111:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.71@PAGE
Lloh112:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.71@PAGEOFF]
	stp	x8, x9, [sp, #168]              ; 16-byte Folded Spill
Lloh113:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh114:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Lloh115:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh116:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	str	x8, [sp, #432]                  ; 8-byte Folded Spill
Lloh117:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.75@PAGE
Lloh118:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.75@PAGEOFF]
	stp	x8, x9, [sp, #232]              ; 16-byte Folded Spill
LBB2_91:                                ;   Parent Loop BB2_66 Depth=1
                                        ;     Parent Loop BB2_67 Depth=2
                                        ;       Parent Loop BB2_90 Depth=3
                                        ; =>      This Loop Header: Depth=4
                                        ;           Child Loop BB2_114 Depth 5
                                        ;             Child Loop BB2_115 Depth 6
                                        ;           Child Loop BB2_152 Depth 5
                                        ;             Child Loop BB2_153 Depth 6
	ldr	x8, [sp, #720]
	ldr	x8, [x8]
	ldr	x9, [sp, #352]                  ; 8-byte Folded Reload
	cmp	x8, x9
	b.eq	LBB2_93
; %bb.92:                               ;   in Loop: Header=BB2_91 Depth=4
Ltmp115:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp116:
LBB2_93:                                ;   in Loop: Header=BB2_91 Depth=4
	ldr	x8, [sp, #712]
	ldr	x9, [sp, #392]                  ; 8-byte Folded Reload
	ldr	x0, [x8, x9, lsl #3]
Ltmp118:
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp119:
; %bb.94:                               ;   in Loop: Header=BB2_91 Depth=4
Ltmp120:
	mov	x19, x0
	ldr	x1, [sp, #360]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #400]                  ; 8-byte Folded Spill
Ltmp121:
; %bb.95:                               ;   in Loop: Header=BB2_91 Depth=4
Ltmp123:
	mov	x0, x19
	bl	_objc_release
Ltmp124:
; %bb.96:                               ;   in Loop: Header=BB2_91 Depth=4
	ldr	x2, [sp, #400]                  ; 8-byte Folded Reload
	cbz	x2, LBB2_165
; %bb.97:                               ;   in Loop: Header=BB2_91 Depth=4
Lloh119:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.59@PAGE
Lloh120:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.59@PAGEOFF]
Ltmp125:
	ldr	x1, [sp, #304]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp126:
; %bb.98:                               ;   in Loop: Header=BB2_91 Depth=4
Ltmp127:
	mov	x19, x0
	ldr	x0, [sp, #344]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #296]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
Ltmp128:
; %bb.99:                               ;   in Loop: Header=BB2_91 Depth=4
	str	x19, [sp, #384]                 ; 8-byte Folded Spill
	tbnz	w0, #0, LBB2_163
; %bb.100:                              ;   in Loop: Header=BB2_91 Depth=4
Ltmp129:
	ldr	x0, [sp, #344]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp130:
; %bb.101:                              ;   in Loop: Header=BB2_91 Depth=4
Ltmp132:
	ldr	x19, [sp, #400]                 ; 8-byte Folded Reload
	mov	x0, x19
	ldr	x1, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	stp	d1, d0, [sp, #328]              ; 16-byte Folded Spill
	stp	d2, d3, [sp, #312]              ; 16-byte Folded Spill
Ltmp133:
; %bb.102:                              ;   in Loop: Header=BB2_91 Depth=4
Lloh121:
	adrp	x8, _dmStockInsets@PAGE
Lloh122:
	ldr	x0, [x8, _dmStockInsets@PAGEOFF]
Ltmp135:
	ldr	x1, [sp, #256]                  ; 8-byte Folded Reload
	mov	x2, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp136:
; %bb.103:                              ;   in Loop: Header=BB2_91 Depth=4
	mov	x19, x0
	cbnz	x0, LBB2_108
; %bb.104:                              ;   in Loop: Header=BB2_91 Depth=4
	ldp	d3, d2, [sp, #320]              ; 16-byte Folded Reload
	fsub	d0, d3, d2
	ldr	d1, [sp, #184]                  ; 8-byte Folded Reload
	fcmp	d0, d1
	b.pl	LBB2_106
; %bb.105:                              ;   in Loop: Header=BB2_91 Depth=4
	str	xzr, [sp, #288]                 ; 8-byte Folded Spill
	b	LBB2_162
LBB2_106:                               ;   in Loop: Header=BB2_91 Depth=4
Lloh123:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.59@PAGE
Lloh124:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.59@PAGEOFF]
Ltmp137:
	ldr	x1, [sp, #176]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #336]                  ; 8-byte Folded Reload
	mov.16b	v1, v2
	ldr	d2, [sp, #312]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp138:
; %bb.107:                              ;   in Loop: Header=BB2_91 Depth=4
	mov	x19, x0
Lloh125:
	adrp	x8, _dmStockInsets@PAGE
Lloh126:
	ldr	x0, [x8, _dmStockInsets@PAGEOFF]
Ltmp139:
	ldr	x1, [sp, #168]                  ; 8-byte Folded Reload
	mov	x2, x19
	ldr	x3, [sp, #400]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp140:
LBB2_108:                               ;   in Loop: Header=BB2_91 Depth=4
Ltmp142:
	str	x19, [sp, #288]                 ; 8-byte Folded Spill
	mov	x0, x19
	ldr	x1, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp143:
; %bb.109:                              ;   in Loop: Header=BB2_91 Depth=4
	mov.16b	v13, v0
	mov.16b	v14, v1
	mov.16b	v15, v2
	mov.16b	v8, v3
	ldr	w8, [sp, #228]                  ; 4-byte Folded Reload
	cbz	w8, LBB2_145
; %bb.110:                              ;   in Loop: Header=BB2_91 Depth=4
Ltmp145:
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #432]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp146:
; %bb.111:                              ;   in Loop: Header=BB2_91 Depth=4
	bl	_objc_retain
	mov	x26, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #768]
	stp	q0, q0, [sp, #800]
Lloh127:
	adrp	x8, _dmStatus@PAGE
Lloh128:
	ldr	x0, [x8, _dmStatus@PAGEOFF]
	bl	_objc_retain
	mov	x25, x0
Ltmp147:
	add	x2, sp, #768
	add	x3, sp, #1664
	ldr	x1, [sp, #424]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp148:
; %bb.112:                              ;   in Loop: Header=BB2_91 Depth=4
	mov	x19, x0
	movi.2d	v9, #0000000000000000
	cbz	x0, LBB2_141
; %bb.113:                              ;   in Loop: Header=BB2_91 Depth=4
	ldr	x8, [sp, #784]
	ldr	x27, [x8]
LBB2_114:                               ;   Parent Loop BB2_66 Depth=1
                                        ;     Parent Loop BB2_67 Depth=2
                                        ;       Parent Loop BB2_90 Depth=3
                                        ;         Parent Loop BB2_91 Depth=4
                                        ; =>        This Loop Header: Depth=5
                                        ;             Child Loop BB2_115 Depth 6
	mov	x28, #0                         ; =0x0
Lloh129:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh130:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
Lloh131:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.89@PAGE
Lloh132:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.89@PAGEOFF]
	str	x8, [sp, #416]                  ; 8-byte Folded Spill
LBB2_115:                               ;   Parent Loop BB2_66 Depth=1
                                        ;     Parent Loop BB2_67 Depth=2
                                        ;       Parent Loop BB2_90 Depth=3
                                        ;         Parent Loop BB2_91 Depth=4
                                        ;           Parent Loop BB2_114 Depth=5
                                        ; =>          This Inner Loop Header: Depth=6
	ldr	x8, [sp, #784]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	LBB2_117
; %bb.116:                              ;   in Loop: Header=BB2_115 Depth=6
Ltmp150:
	mov	x0, x25
	bl	_objc_enumerationMutation
Ltmp151:
LBB2_117:                               ;   in Loop: Header=BB2_115 Depth=6
	ldr	x8, [sp, #776]
	ldr	x23, [x8, x28, lsl #3]
Ltmp153:
	mov	x0, x23
	ldr	x1, [sp, #440]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp154:
; %bb.118:                              ;   in Loop: Header=BB2_115 Depth=6
	mov	x24, x0
	cbz	x0, LBB2_131
; %bb.119:                              ;   in Loop: Header=BB2_115 Depth=6
Ltmp155:
	mov	x0, x24
	ldr	x1, [sp, #432]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp156:
; %bb.120:                              ;   in Loop: Header=BB2_115 Depth=6
	mov	x21, x0
	cmp	x0, x26
	b.eq	LBB2_122
; %bb.121:                              ;   in Loop: Header=BB2_115 Depth=6
Ltmp157:
	mov	x0, x21
	bl	_objc_release
Ltmp158:
	b	LBB2_131
LBB2_122:                               ;   in Loop: Header=BB2_115 Depth=6
Ltmp159:
	mov	x0, x24
	mov	x1, x22
	bl	_objc_msgSend
Ltmp160:
; %bb.123:                              ;   in Loop: Header=BB2_115 Depth=6
Ltmp162:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
Ltmp163:
; %bb.124:                              ;   in Loop: Header=BB2_115 Depth=6
	tbnz	w20, #0, LBB2_131
; %bb.125:                              ;   in Loop: Header=BB2_115 Depth=6
Ltmp164:
	mov	x0, x23
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp165:
; %bb.126:                              ;   in Loop: Header=BB2_115 Depth=6
Ltmp166:
	mov	x0, x23
	ldr	x1, [sp, #416]                  ; 8-byte Folded Reload
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp167:
; %bb.127:                              ;   in Loop: Header=BB2_115 Depth=6
	fcmp	d2, #0.0
	b.le	LBB2_131
; %bb.128:                              ;   in Loop: Header=BB2_115 Depth=6
	fcmp	d2, d10
	b.pl	LBB2_131
; %bb.129:                              ;   in Loop: Header=BB2_115 Depth=6
Ltmp168:
	mov.16b	v11, v0
	bl	_CGRectGetMaxX
Ltmp169:
; %bb.130:                              ;   in Loop: Header=BB2_115 Depth=6
	fcmp	d0, d12
	b.gt	LBB2_139
LBB2_131:                               ;   in Loop: Header=BB2_115 Depth=6
Ltmp173:
	mov	x0, x24
	bl	_objc_release
Ltmp174:
LBB2_132:                               ;   in Loop: Header=BB2_115 Depth=6
	add	x28, x28, #1
	subs	x19, x19, #1
	b.ne	LBB2_115
	b	LBB2_137
LBB2_133:                               ;   in Loop: Header=BB2_115 Depth=6
Ltmp170:
	b	LBB2_135
LBB2_134:                               ;   in Loop: Header=BB2_115 Depth=6
Ltmp161:
LBB2_135:                               ;   in Loop: Header=BB2_115 Depth=6
	mov	x21, x1
	mov	x20, x0
	cmp	w21, #1
	b.ne	LBB2_180
; %bb.136:                              ;   in Loop: Header=BB2_115 Depth=6
	mov	x0, x20
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB2_132
LBB2_137:                               ;   in Loop: Header=BB2_114 Depth=5
Ltmp175:
	add	x2, sp, #768
	add	x3, sp, #1664
	mov	x0, x25
	ldr	x1, [sp, #424]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp176:
; %bb.138:                              ;   in Loop: Header=BB2_114 Depth=5
	mov	x19, x0
	cbnz	x0, LBB2_114
	b	LBB2_141
LBB2_139:                               ;   in Loop: Header=BB2_91 Depth=4
Ltmp171:
	mov	x0, x24
	bl	_objc_release
Ltmp172:
; %bb.140:                              ;   in Loop: Header=BB2_91 Depth=4
	ldr	d0, [sp, #160]                  ; 8-byte Folded Reload
	fsub	d9, d0, d11
LBB2_141:                               ;   in Loop: Header=BB2_91 Depth=4
Ltmp178:
	mov	x0, x25
	bl	_objc_release
Ltmp179:
; %bb.142:                              ;   in Loop: Header=BB2_91 Depth=4
Ltmp180:
	mov	x0, x26
	bl	_objc_release
Ltmp181:
; %bb.143:                              ;   in Loop: Header=BB2_91 Depth=4
Ltmp182:
	mov	x0, x26
	bl	_objc_release
Ltmp183:
; %bb.144:                              ;   in Loop: Header=BB2_91 Depth=4
	fmov	d0, #-15.00000000
	fadd	d0, d8, d0
	fmov	d1, #4.00000000
	fadd	d1, d9, d1
	fcmp	d9, #0.0
	ldr	d2, [sp, #192]                  ; 8-byte Folded Reload
	fcsel	d1, d1, d2, gt
	fcmp	d14, d1
	fcsel	d8, d1, d14, mi
	mov.16b	v14, v0
LBB2_145:                               ;   in Loop: Header=BB2_91 Depth=4
	ldr	d0, [sp, #336]                  ; 8-byte Folded Reload
	fabd	d0, d0, d13
	fmov	d1, #0.50000000
	fcmp	d0, d1
	b.pl	LBB2_147
; %bb.146:                              ;   in Loop: Header=BB2_91 Depth=4
	ldr	d0, [sp, #328]                  ; 8-byte Folded Reload
	fabd	d0, d0, d14
	fcmp	d0, d1
	ldr	d0, [sp, #312]                  ; 8-byte Folded Reload
	fabd	d0, d0, d15
	fccmp	d0, d1, #0, mi
	ldr	d0, [sp, #320]                  ; 8-byte Folded Reload
	fabd	d0, d0, d8
	fccmp	d0, d1, #0, mi
	b.mi	LBB2_162
LBB2_147:                               ;   in Loop: Header=BB2_91 Depth=4
Ltmp184:
	ldr	x0, [sp, #400]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #232]                  ; 8-byte Folded Reload
	mov.16b	v0, v13
	mov.16b	v1, v14
	mov.16b	v2, v15
	mov.16b	v3, v8
	bl	_objc_msgSend
Ltmp185:
; %bb.148:                              ;   in Loop: Header=BB2_91 Depth=4
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #672]
	stp	q0, q0, [sp, #640]
Ltmp186:
	ldp	x1, x0, [sp, #208]              ; 16-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp187:
; %bb.149:                              ;   in Loop: Header=BB2_91 Depth=4
Ltmp188:
	mov	x19, x0
	add	x2, sp, #640
	add	x3, sp, #1408
	ldr	x1, [sp, #424]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp189:
; %bb.150:                              ;   in Loop: Header=BB2_91 Depth=4
	mov	x20, x0
	cbz	x0, LBB2_160
; %bb.151:                              ;   in Loop: Header=BB2_91 Depth=4
	ldr	x8, [sp, #656]
	ldr	x24, [x8]
LBB2_152:                               ;   Parent Loop BB2_66 Depth=1
                                        ;     Parent Loop BB2_67 Depth=2
                                        ;       Parent Loop BB2_90 Depth=3
                                        ;         Parent Loop BB2_91 Depth=4
                                        ; =>        This Loop Header: Depth=5
                                        ;             Child Loop BB2_153 Depth 6
	mov	x25, #0                         ; =0x0
Lloh133:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh134:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
Lloh135:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.79@PAGE
Lloh136:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.79@PAGEOFF]
LBB2_153:                               ;   Parent Loop BB2_66 Depth=1
                                        ;     Parent Loop BB2_67 Depth=2
                                        ;       Parent Loop BB2_90 Depth=3
                                        ;         Parent Loop BB2_91 Depth=4
                                        ;           Parent Loop BB2_152 Depth=5
                                        ; =>          This Inner Loop Header: Depth=6
	ldr	x8, [sp, #656]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB2_155
; %bb.154:                              ;   in Loop: Header=BB2_153 Depth=6
Ltmp191:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp192:
LBB2_155:                               ;   in Loop: Header=BB2_153 Depth=6
	ldr	x8, [sp, #648]
	ldr	x21, [x8, x25, lsl #3]
Ltmp193:
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
Ltmp194:
; %bb.156:                              ;   in Loop: Header=BB2_153 Depth=6
Ltmp195:
	mov	x0, x21
	mov	x1, x23
	bl	_objc_msgSend
Ltmp196:
; %bb.157:                              ;   in Loop: Header=BB2_153 Depth=6
	add	x25, x25, #1
	subs	x20, x20, #1
	b.ne	LBB2_153
; %bb.158:                              ;   in Loop: Header=BB2_152 Depth=5
Ltmp198:
	add	x2, sp, #640
	add	x3, sp, #1408
	mov	x0, x19
	ldr	x1, [sp, #424]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp199:
; %bb.159:                              ;   in Loop: Header=BB2_152 Depth=5
	mov	x20, x0
	cbnz	x0, LBB2_152
LBB2_160:                               ;   in Loop: Header=BB2_91 Depth=4
Ltmp201:
	mov	x0, x19
	bl	_objc_release
Ltmp202:
; %bb.161:                              ;   in Loop: Header=BB2_91 Depth=4
Ltmp203:
	stp	d15, d8, [sp, #48]
	stp	d13, d14, [sp, #32]
	ldp	d0, d1, [sp, #312]              ; 16-byte Folded Reload
	stp	d0, d1, [sp, #16]
	ldp	d1, d0, [sp, #328]              ; 16-byte Folded Reload
	stp	d0, d1, [sp]
Lloh137:
	adrp	x0, l__unnamed_cfstring_.82@PAGE
Lloh138:
	add	x0, x0, l__unnamed_cfstring_.82@PAGEOFF
	bl	_rl_log
Ltmp204:
LBB2_162:                               ;   in Loop: Header=BB2_91 Depth=4
Ltmp213:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp214:
LBB2_163:                               ;   in Loop: Header=BB2_91 Depth=4
Ltmp215:
	ldr	x0, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp216:
; %bb.164:                              ;   in Loop: Header=BB2_91 Depth=4
	ldr	x2, [sp, #400]                  ; 8-byte Folded Reload
LBB2_165:                               ;   in Loop: Header=BB2_91 Depth=4
Ltmp217:
	mov	x0, x2
	bl	_objc_release
Ltmp218:
LBB2_166:                               ;   in Loop: Header=BB2_91 Depth=4
	ldr	x9, [sp, #392]                  ; 8-byte Folded Reload
	add	x9, x9, #1
	ldr	x8, [sp, #376]                  ; 8-byte Folded Reload
	str	x9, [sp, #392]                  ; 8-byte Folded Spill
	cmp	x9, x8
	b.ne	LBB2_91
	b	LBB2_185
LBB2_167:                               ;   in Loop: Header=BB2_91 Depth=4
Ltmp149:
	b	LBB2_179
LBB2_168:                               ;   in Loop: Header=BB2_91 Depth=4
Ltmp144:
	b	LBB2_179
LBB2_169:                               ;   in Loop: Header=BB2_91 Depth=4
Ltmp134:
	b	LBB2_179
LBB2_170:                               ;   in Loop: Header=BB2_91 Depth=4
Ltmp141:
	b	LBB2_179
LBB2_171:                               ;   in Loop: Header=BB2_91 Depth=4
Ltmp205:
	b	LBB2_179
LBB2_172:                               ;   in Loop: Header=BB2_91 Depth=4
Ltmp190:
	b	LBB2_179
LBB2_173:                               ;   in Loop: Header=BB2_91 Depth=4
Ltmp177:
	b	LBB2_179
LBB2_174:                               ;   in Loop: Header=BB2_91 Depth=4
Ltmp131:
	b	LBB2_179
LBB2_175:                               ;   in Loop: Header=BB2_91 Depth=4
Ltmp122:
	b	LBB2_179
LBB2_176:                               ;   in Loop: Header=BB2_91 Depth=4
Ltmp200:
	b	LBB2_179
LBB2_177:                               ;   in Loop: Header=BB2_91 Depth=4
Ltmp152:
	b	LBB2_179
LBB2_178:                               ;   in Loop: Header=BB2_91 Depth=4
Ltmp197:
LBB2_179:                               ;   in Loop: Header=BB2_91 Depth=4
	mov	x21, x1
	mov	x20, x0
LBB2_180:                               ;   in Loop: Header=BB2_91 Depth=4
	cmp	w21, #1
	b.ne	LBB2_199
; %bb.181:                              ;   in Loop: Header=BB2_91 Depth=4
	mov	x0, x20
	bl	_objc_begin_catch
Ltmp206:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp207:
; %bb.182:                              ;   in Loop: Header=BB2_91 Depth=4
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp208:
	str	x0, [sp]
Lloh139:
	adrp	x0, l__unnamed_cfstring_.85@PAGE
Lloh140:
	add	x0, x0, l__unnamed_cfstring_.85@PAGEOFF
	bl	_rl_log
Ltmp209:
; %bb.183:                              ;   in Loop: Header=BB2_91 Depth=4
Ltmp211:
	mov	x0, x19
	bl	_objc_release
Ltmp212:
; %bb.184:                              ;   in Loop: Header=BB2_91 Depth=4
	bl	_objc_end_catch
	b	LBB2_166
LBB2_185:                               ;   in Loop: Header=BB2_90 Depth=3
Ltmp219:
	add	x2, sp, #704
	add	x3, sp, #1536
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #424]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp220:
; %bb.186:                              ;   in Loop: Header=BB2_90 Depth=3
	str	x0, [sp, #376]                  ; 8-byte Folded Spill
	cbnz	x0, LBB2_90
LBB2_187:                               ;   in Loop: Header=BB2_67 Depth=2
Ltmp229:
	ldr	x0, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp230:
; %bb.188:                              ;   in Loop: Header=BB2_67 Depth=2
Ltmp231:
	ldr	x0, [sp, #344]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp232:
; %bb.189:                              ;   in Loop: Header=BB2_67 Depth=2
	ldr	x0, [sp, #200]                  ; 8-byte Folded Reload
LBB2_190:                               ;   in Loop: Header=BB2_67 Depth=2
Ltmp233:
	bl	_objc_release
Ltmp234:
; %bb.191:                              ;   in Loop: Header=BB2_67 Depth=2
Ltmp235:
	ldr	x0, [sp, #216]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp236:
LBB2_192:                               ;   in Loop: Header=BB2_67 Depth=2
	ldp	x8, x10, [sp, #128]             ; 16-byte Folded Reload
	add	x10, x10, #1
	cmp	x10, x8
	b.ne	LBB2_67
	b	LBB2_204
LBB2_193:                               ;   in Loop: Header=BB2_67 Depth=2
Ltmp210:
	mov	x21, x1
	mov	x20, x0
	bl	_objc_end_catch
	b	LBB2_199
LBB2_194:                               ;   in Loop: Header=BB2_67 Depth=2
Ltmp93:
	b	LBB2_198
LBB2_195:                               ;   in Loop: Header=BB2_67 Depth=2
Ltmp114:
	b	LBB2_198
LBB2_196:                               ;   in Loop: Header=BB2_67 Depth=2
Ltmp221:
	b	LBB2_198
LBB2_197:                               ;   in Loop: Header=BB2_67 Depth=2
Ltmp117:
LBB2_198:                               ;   in Loop: Header=BB2_67 Depth=2
	mov	x21, x1
	mov	x20, x0
LBB2_199:                               ;   in Loop: Header=BB2_67 Depth=2
	cmp	w21, #1
	b.ne	LBB2_328
; %bb.200:                              ;   in Loop: Header=BB2_67 Depth=2
	mov	x0, x20
	bl	_objc_begin_catch
Ltmp222:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp223:
; %bb.201:                              ;   in Loop: Header=BB2_67 Depth=2
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp224:
	str	x0, [sp]
Lloh141:
	adrp	x0, l__unnamed_cfstring_.49@PAGE
Lloh142:
	add	x0, x0, l__unnamed_cfstring_.49@PAGEOFF
	bl	_rl_log
Ltmp225:
; %bb.202:                              ;   in Loop: Header=BB2_67 Depth=2
Ltmp227:
	mov	x0, x19
	bl	_objc_release
Ltmp228:
; %bb.203:                              ;   in Loop: Header=BB2_67 Depth=2
	bl	_objc_end_catch
	b	LBB2_192
LBB2_204:                               ;   in Loop: Header=BB2_66 Depth=1
Ltmp237:
	add	x2, sp, #448
	add	x3, sp, #1024
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #424]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	str	x0, [sp, #128]                  ; 8-byte Folded Spill
Ltmp238:
; %bb.205:                              ;   in Loop: Header=BB2_66 Depth=1
	ldr	x8, [sp, #128]                  ; 8-byte Folded Reload
	cbnz	x8, LBB2_66
LBB2_206:
Ltmp239:
	ldr	x0, [sp, #104]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp240:
; %bb.207:
	ldr	x0, [sp, #144]                  ; 8-byte Folded Reload
	bl	_objc_retain
	str	x0, [sp, #240]                  ; 8-byte Folded Spill
Ltmp241:
Lloh143:
	adrp	x0, l_.str.1@PAGE
Lloh144:
	add	x0, x0, l_.str.1@PAGEOFF
Lloh145:
	adrp	x1, l_.str.90@PAGE
Lloh146:
	add	x1, x1, l_.str.90@PAGEOFF
	bl	_rl_pref_bool
	str	w0, [sp, #400]                  ; 4-byte Folded Spill
Ltmp242:
; %bb.208:
Ltmp243:
Lloh147:
	adrp	x0, l_.str.1@PAGE
Lloh148:
	add	x0, x0, l_.str.1@PAGEOFF
Lloh149:
	adrp	x1, l_.str.91@PAGE
Lloh150:
	add	x1, x1, l_.str.91@PAGEOFF
	bl	_rl_pref_double
Ltmp244:
; %bb.209:
	mov	x8, #4630826316843712512        ; =0x4044000000000000
	fmov	d1, x8
	fcmp	d0, d1
	fmov	d1, #6.00000000
	fccmp	d0, d1, #8, le
	fmov	d1, #16.00000000
	fcsel	d8, d1, d0, mi
	ldr	w8, [sp, #400]                  ; 4-byte Folded Reload
	tbnz	w8, #0, LBB2_213
; %bb.210:
Lloh151:
	adrp	x8, _dmMoved@PAGE
Lloh152:
	ldr	x0, [x8, _dmMoved@PAGEOFF]
Ltmp245:
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp246:
; %bb.211:
	cbz	x0, LBB2_213
; %bb.212:
Ltmp247:
	bl	_dmReachEnd
Ltmp248:
LBB2_213:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #992]
	stp	q0, q0, [sp, #960]
	ldr	x0, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_retain
Ltmp250:
	add	x2, sp, #960
	add	x3, sp, #2048
	str	x0, [sp, #288]                  ; 8-byte Folded Spill
	ldr	x1, [sp, #424]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp251:
; %bb.214:
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
	cbz	x0, LBB2_285
; %bb.215:
Lloh153:
	adrp	x8, _CGRectZero@GOTPAGE
Lloh154:
	ldr	x8, [x8, _CGRectZero@GOTPAGEOFF]
	ldr	x9, [sp, #976]
	ldr	x9, [x9]
	str	x9, [sp, #296]                  ; 8-byte Folded Spill
	ldp	d0, d9, [x8]
	str	d0, [sp, #432]                  ; 8-byte Folded Spill
	ldp	d10, d15, [x8, #16]
Lloh155:
	adrp	x8, lCPI2_2@PAGE
Lloh156:
	ldr	d0, [x8, lCPI2_2@PAGEOFF]
	str	d0, [sp, #336]                  ; 8-byte Folded Spill
	mov	w24, #19794                     ; =0x4d52
	movk	w24, #68, lsl #16
	mov	x9, #-4587760645406982144       ; =0xc055000000000000
	mov	x8, #-4591982770057641984       ; =0xc046000000000000
	stp	x8, x9, [sp, #352]              ; 16-byte Folded Spill
	mov	x8, #4635611391447793664        ; =0x4055000000000000
	str	x8, [sp, #392]                  ; 8-byte Folded Spill
LBB2_216:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB2_217 Depth 2
                                        ;       Child Loop BB2_231 Depth 3
                                        ;       Child Loop BB2_251 Depth 3
                                        ;         Child Loop BB2_258 Depth 4
                                        ;           Child Loop BB2_259 Depth 5
	str	xzr, [sp, #320]                 ; 8-byte Folded Spill
Lloh157:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.67@PAGE
Lloh158:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.67@PAGEOFF]
	str	x8, [sp, #304]                  ; 8-byte Folded Spill
Lloh159:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.93@PAGE
Lloh160:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.93@PAGEOFF]
Lloh161:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh162:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
	stp	x8, x9, [sp, #272]              ; 16-byte Folded Spill
Lloh163:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.96@PAGE
Lloh164:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.96@PAGEOFF]
Lloh165:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.71@PAGE
Lloh166:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.71@PAGEOFF]
	stp	x8, x9, [sp, #256]              ; 16-byte Folded Spill
LBB2_217:                               ;   Parent Loop BB2_216 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB2_231 Depth 3
                                        ;       Child Loop BB2_251 Depth 3
                                        ;         Child Loop BB2_258 Depth 4
                                        ;           Child Loop BB2_259 Depth 5
	ldr	x8, [sp, #976]
	ldr	x8, [x8]
	ldr	x9, [sp, #296]                  ; 8-byte Folded Reload
	cmp	x8, x9
	b.eq	LBB2_219
; %bb.218:                              ;   in Loop: Header=BB2_217 Depth=2
Ltmp253:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp254:
LBB2_219:                               ;   in Loop: Header=BB2_217 Depth=2
	ldr	x8, [sp, #968]
	ldr	x9, [sp, #320]                  ; 8-byte Folded Reload
	ldr	x2, [x8, x9, lsl #3]
Lloh167:
	adrp	x8, _dmStrips@PAGE
Lloh168:
	ldr	x0, [x8, _dmStrips@PAGEOFF]
Ltmp256:
	ldr	x1, [sp, #304]                  ; 8-byte Folded Reload
	str	x2, [sp, #440]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp257:
; %bb.220:                              ;   in Loop: Header=BB2_217 Depth=2
	mov	x28, x0
	cmp	x0, #0
	cset	w8, eq
	ldr	w9, [sp, #400]                  ; 4-byte Folded Reload
	and	w8, w8, w9
	cmp	w8, #1
	b.ne	LBB2_250
; %bb.221:                              ;   in Loop: Header=BB2_217 Depth=2
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #928]
	stp	q0, q0, [sp, #896]
Ltmp259:
	ldr	x0, [sp, #440]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #280]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp260:
; %bb.222:                              ;   in Loop: Header=BB2_217 Depth=2
Ltmp261:
	mov	x19, x0
	add	x2, sp, #896
	add	x3, sp, #1920
	ldr	x1, [sp, #424]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp262:
; %bb.223:                              ;   in Loop: Header=BB2_217 Depth=2
	ldr	d13, [sp, #432]                 ; 8-byte Folded Reload
	mov.16b	v14, v9
	mov.16b	v11, v10
	mov.16b	v12, v15
	cbz	x0, LBB2_226
; %bb.224:                              ;   in Loop: Header=BB2_217 Depth=2
	ldr	x8, [sp, #904]
	ldr	x0, [x8]
Ltmp264:
	ldr	x1, [sp, #272]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp265:
; %bb.225:                              ;   in Loop: Header=BB2_217 Depth=2
	mov.16b	v13, v0
	mov.16b	v14, v1
	mov.16b	v11, v2
	mov.16b	v12, v3
LBB2_226:                               ;   in Loop: Header=BB2_217 Depth=2
Ltmp267:
	mov	x0, x19
	bl	_objc_release
Ltmp268:
; %bb.227:                              ;   in Loop: Header=BB2_217 Depth=2
Ltmp269:
	mov.16b	v0, v13
	mov.16b	v1, v14
	mov.16b	v2, v11
	mov.16b	v3, v12
	bl	_CGRectIsEmpty
Ltmp270:
; %bb.228:                              ;   in Loop: Header=BB2_217 Depth=2
	fcmp	d11, d12
	csinc	w8, w0, wzr, le
	tbnz	w8, #0, LBB2_282
; %bb.229:                              ;   in Loop: Header=BB2_217 Depth=2
Lloh169:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.94@PAGE
Lloh170:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.94@PAGEOFF]
Ltmp272:
	ldr	x1, [sp, #264]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp273:
; %bb.230:                              ;   in Loop: Header=BB2_217 Depth=2
	mov	x19, x0
Lloh171:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.99@PAGE
Lloh172:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.99@PAGEOFF]
Lloh173:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.101@PAGE
Lloh174:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.101@PAGEOFF]
	stp	x8, x9, [sp, #408]              ; 16-byte Folded Spill
Lloh175:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.104@PAGE
Lloh176:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.104@PAGEOFF]
Lloh177:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.106@PAGE
Lloh178:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.106@PAGEOFF]
	stp	x8, x9, [sp, #376]              ; 16-byte Folded Spill
Lloh179:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh180:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
	str	x8, [sp, #368]                  ; 8-byte Folded Spill
Lloh181:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.9@PAGE
Lloh182:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.9@PAGEOFF]
	str	x8, [sp, #344]                  ; 8-byte Folded Spill
Lloh183:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.111@PAGE
Lloh184:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.111@PAGEOFF]
Lloh185:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.113@PAGE
Lloh186:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.113@PAGEOFF]
Lloh187:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.115@PAGE
Lloh188:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.115@PAGEOFF]
Lloh189:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh190:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
	mov	w8, #1                          ; =0x1
Lloh191:
	adrp	x9, _OBJC_SELECTOR_REFERENCES_.30@PAGE
Lloh192:
	ldr	x22, [x9, _OBJC_SELECTOR_REFERENCES_.30@PAGEOFF]
LBB2_231:                               ;   Parent Loop BB2_216 Depth=1
                                        ;     Parent Loop BB2_217 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	mov	x26, x8
Lloh193:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.97@PAGE
Lloh194:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.97@PAGEOFF]
Ltmp274:
	bl	_objc_alloc
Ltmp275:
; %bb.232:                              ;   in Loop: Header=BB2_231 Depth=3
Ltmp276:
	ldr	x1, [sp, #416]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #440]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp277:
; %bb.233:                              ;   in Loop: Header=BB2_231 Depth=3
Ltmp278:
	mov	x23, x0
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	ldr	d0, [sp, #336]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp279:
; %bb.234:                              ;   in Loop: Header=BB2_231 Depth=3
Lloh195:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.102@PAGE
Lloh196:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.102@PAGEOFF]
Ltmp280:
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp281:
; %bb.235:                              ;   in Loop: Header=BB2_231 Depth=3
Ltmp282:
	mov	x25, x0
	mov	x0, x23
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	mov	x2, x25
	bl	_objc_msgSend
Ltmp283:
; %bb.236:                              ;   in Loop: Header=BB2_231 Depth=3
Ltmp284:
	mov	x0, x25
	bl	_objc_release
Ltmp285:
; %bb.237:                              ;   in Loop: Header=BB2_231 Depth=3
Ltmp286:
	mov	x0, x23
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	mov	w2, #19794                      ; =0x4d52
	movk	w2, #68, lsl #16
	bl	_objc_msgSend
Ltmp287:
; %bb.238:                              ;   in Loop: Header=BB2_231 Depth=3
Lloh197:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.109@PAGE
Lloh198:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.109@PAGEOFF]
Ltmp289:
	bl	_objc_alloc
Ltmp290:
; %bb.239:                              ;   in Loop: Header=BB2_231 Depth=3
Ltmp291:
	mov	x1, x27
	mov	x2, x23
	ldr	x3, [sp, #344]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp292:
; %bb.240:                              ;   in Loop: Header=BB2_231 Depth=3
Ltmp293:
	mov	x25, x0
	mov	x1, x28
	mov	w2, #2                          ; =0x2
	bl	_objc_msgSend
Ltmp294:
; %bb.241:                              ;   in Loop: Header=BB2_231 Depth=3
Ltmp295:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x25
	bl	_objc_msgSend
Ltmp296:
; %bb.242:                              ;   in Loop: Header=BB2_231 Depth=3
Ltmp297:
	mov	x0, x23
	mov	x1, x21
	mov	w2, #1                          ; =0x1
	bl	_rl_when_app_gone
Ltmp298:
; %bb.243:                              ;   in Loop: Header=BB2_231 Depth=3
Ltmp299:
	mov	x0, x19
	mov	x1, x22
	mov	x2, x23
	bl	_objc_msgSend
Ltmp300:
; %bb.244:                              ;   in Loop: Header=BB2_231 Depth=3
Ltmp302:
	mov	x0, x25
	bl	_objc_release
Ltmp303:
; %bb.245:                              ;   in Loop: Header=BB2_231 Depth=3
Ltmp304:
	mov	x0, x23
	bl	_objc_release
Ltmp305:
; %bb.246:                              ;   in Loop: Header=BB2_231 Depth=3
	mov	w8, #0                          ; =0x0
	tbnz	w26, #0, LBB2_231
; %bb.247:                              ;   in Loop: Header=BB2_217 Depth=2
	mov	x0, x19
	bl	_objc_retain
	mov	x28, x0
Lloh199:
	adrp	x8, _dmStrips@PAGE
Lloh200:
	ldr	x0, [x8, _dmStrips@PAGEOFF]
Ltmp306:
	ldr	x1, [sp, #256]                  ; 8-byte Folded Reload
	mov	x2, x28
	ldr	x3, [sp, #440]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp307:
; %bb.248:                              ;   in Loop: Header=BB2_217 Depth=2
Ltmp308:
	stp	d11, d12, [sp]
Lloh201:
	adrp	x0, l__unnamed_cfstring_.120@PAGE
Lloh202:
	add	x0, x0, l__unnamed_cfstring_.120@PAGEOFF
	bl	_rl_log
Ltmp309:
; %bb.249:                              ;   in Loop: Header=BB2_217 Depth=2
Ltmp311:
	mov	x0, x28
	bl	_objc_release
Ltmp312:
LBB2_250:                               ;   in Loop: Header=BB2_217 Depth=2
	mov	x21, #0                         ; =0x0
Lloh203:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.122@PAGE
Lloh204:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.122@PAGEOFF]
Lloh205:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.93@PAGE
Lloh206:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.93@PAGEOFF]
	stp	x8, x9, [sp, #408]              ; 16-byte Folded Spill
Lloh207:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh208:
	ldr	x9, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
Lloh209:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.126@PAGE
Lloh210:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.126@PAGEOFF]
	stp	x8, x9, [sp, #376]              ; 16-byte Folded Spill
Lloh211:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh212:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
	str	x8, [sp, #344]                  ; 8-byte Folded Spill
Lloh213:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh214:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
	str	x8, [sp, #368]                  ; 8-byte Folded Spill
Lloh215:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh216:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
	str	x8, [sp, #328]                  ; 8-byte Folded Spill
LBB2_251:                               ;   Parent Loop BB2_216 Depth=1
                                        ;     Parent Loop BB2_217 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB2_258 Depth 4
                                        ;           Child Loop BB2_259 Depth 5
Ltmp313:
	mov	x0, x28
	ldr	x1, [sp, #248]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp314:
; %bb.252:                              ;   in Loop: Header=BB2_251 Depth=3
	cmp	x21, x0
	b.hs	LBB2_281
; %bb.253:                              ;   in Loop: Header=BB2_251 Depth=3
Ltmp318:
	mov	x0, x28
	ldr	x1, [sp, #416]                  ; 8-byte Folded Reload
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp319:
; %bb.254:                              ;   in Loop: Header=BB2_251 Depth=3
	mov	x19, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #864]
	stp	q0, q0, [sp, #832]
Ltmp321:
	ldr	x0, [sp, #440]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #408]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp322:
; %bb.255:                              ;   in Loop: Header=BB2_251 Depth=3
Ltmp323:
	mov	x20, x0
	add	x2, sp, #832
	add	x3, sp, #1792
	ldr	x1, [sp, #424]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp324:
; %bb.256:                              ;   in Loop: Header=BB2_251 Depth=3
	mov	x23, x0
	ldr	d13, [sp, #432]                 ; 8-byte Folded Reload
	mov.16b	v14, v9
	mov.16b	v11, v10
	mov.16b	v12, v15
	cbz	x0, LBB2_269
; %bb.257:                              ;   in Loop: Header=BB2_251 Depth=3
	ldr	x8, [sp, #848]
	ldr	x27, [x8]
LBB2_258:                               ;   Parent Loop BB2_216 Depth=1
                                        ;     Parent Loop BB2_217 Depth=2
                                        ;       Parent Loop BB2_251 Depth=3
                                        ; =>      This Loop Header: Depth=4
                                        ;           Child Loop BB2_259 Depth 5
	mov	x22, #0                         ; =0x0
Lloh217:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.124@PAGE
Lloh218:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.124@PAGEOFF]
LBB2_259:                               ;   Parent Loop BB2_216 Depth=1
                                        ;     Parent Loop BB2_217 Depth=2
                                        ;       Parent Loop BB2_251 Depth=3
                                        ;         Parent Loop BB2_258 Depth=4
                                        ; =>        This Inner Loop Header: Depth=5
	ldr	x8, [sp, #848]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	LBB2_261
; %bb.260:                              ;   in Loop: Header=BB2_259 Depth=5
Ltmp326:
	mov	x0, x20
	bl	_objc_enumerationMutation
Ltmp327:
LBB2_261:                               ;   in Loop: Header=BB2_259 Depth=5
	ldr	x8, [sp, #840]
	ldr	x26, [x8, x22, lsl #3]
Ltmp328:
	mov	x0, x26
	mov	x1, x25
	bl	_objc_msgSend
Ltmp329:
; %bb.262:                              ;   in Loop: Header=BB2_259 Depth=5
	cmp	x0, x24
	b.ne	LBB2_267
; %bb.263:                              ;   in Loop: Header=BB2_259 Depth=5
	add	x22, x22, #1
	subs	x23, x23, #1
	b.ne	LBB2_259
; %bb.264:                              ;   in Loop: Header=BB2_258 Depth=4
Ltmp334:
	add	x2, sp, #832
	add	x3, sp, #1792
	mov	x0, x20
	ldr	x1, [sp, #424]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp335:
; %bb.265:                              ;   in Loop: Header=BB2_258 Depth=4
	mov	x23, x0
	cbnz	x0, LBB2_258
; %bb.266:                              ;   in Loop: Header=BB2_251 Depth=3
	ldr	d13, [sp, #432]                 ; 8-byte Folded Reload
	mov.16b	v14, v9
	mov.16b	v11, v10
	mov.16b	v12, v15
	b	LBB2_269
LBB2_267:                               ;   in Loop: Header=BB2_251 Depth=3
Ltmp331:
	mov	x0, x26
	ldr	x1, [sp, #384]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp332:
; %bb.268:                              ;   in Loop: Header=BB2_251 Depth=3
	mov.16b	v13, v0
	mov.16b	v14, v1
	mov.16b	v11, v2
	mov.16b	v12, v3
LBB2_269:                               ;   in Loop: Header=BB2_251 Depth=3
Ltmp337:
	mov	x0, x20
	bl	_objc_release
Ltmp338:
; %bb.270:                              ;   in Loop: Header=BB2_251 Depth=3
Ltmp339:
	mov.16b	v0, v13
	mov.16b	v1, v14
	mov.16b	v2, v11
	mov.16b	v3, v12
	bl	_CGRectIsEmpty
Ltmp340:
; %bb.271:                              ;   in Loop: Header=BB2_251 Depth=3
	tbnz	w0, #0, LBB2_279
; %bb.272:                              ;   in Loop: Header=BB2_251 Depth=3
Ltmp342:
	mov	x0, x19
	ldr	x1, [sp, #376]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp343:
; %bb.273:                              ;   in Loop: Header=BB2_251 Depth=3
	fsub	d4, d11, d8
	cmp	x21, #0
	movi.2d	v5, #0000000000000000
	fcsel	d13, d5, d4, eq
	ldp	d5, d4, [sp, #352]              ; 16-byte Folded Reload
	fadd	d4, d12, d4
	fadd	d11, d4, d5
Ltmp344:
	mov.16b	v4, v13
	ldr	d5, [sp, #392]                  ; 8-byte Folded Reload
	mov.16b	v6, v8
	mov.16b	v7, v11
	bl	_CGRectEqualToRect
Ltmp345:
; %bb.274:                              ;   in Loop: Header=BB2_251 Depth=3
	tbnz	w0, #0, LBB2_276
; %bb.275:                              ;   in Loop: Header=BB2_251 Depth=3
Ltmp346:
	mov	x0, x19
	ldr	x1, [sp, #344]                  ; 8-byte Folded Reload
	mov.16b	v0, v13
	ldr	d1, [sp, #392]                  ; 8-byte Folded Reload
	mov.16b	v2, v8
	mov.16b	v3, v11
	bl	_objc_msgSend
Ltmp347:
LBB2_276:                               ;   in Loop: Header=BB2_251 Depth=3
Ltmp348:
	mov	x0, x19
	ldr	x1, [sp, #368]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp349:
; %bb.277:                              ;   in Loop: Header=BB2_251 Depth=3
	ldr	w8, [sp, #400]                  ; 4-byte Folded Reload
	cmp	w8, w0
	b.ne	LBB2_279
; %bb.278:                              ;   in Loop: Header=BB2_251 Depth=3
Ltmp350:
	ldr	w8, [sp, #400]                  ; 4-byte Folded Reload
	eor	w2, w8, #0x1
	mov	x0, x19
	ldr	x1, [sp, #328]                  ; 8-byte Folded Reload
	bl	_objc_msgSend
Ltmp351:
LBB2_279:                               ;   in Loop: Header=BB2_251 Depth=3
Ltmp353:
	mov	x0, x19
	bl	_objc_release
Ltmp354:
; %bb.280:                              ;   in Loop: Header=BB2_251 Depth=3
	add	x21, x21, #1
	b	LBB2_251
LBB2_281:                               ;   in Loop: Header=BB2_217 Depth=2
Ltmp316:
	mov	x0, x28
	bl	_objc_release
Ltmp317:
LBB2_282:                               ;   in Loop: Header=BB2_217 Depth=2
	ldp	x8, x9, [sp, #312]              ; 16-byte Folded Reload
	add	x9, x9, #1
	str	x9, [sp, #320]                  ; 8-byte Folded Spill
	cmp	x9, x8
	b.ne	LBB2_217
; %bb.283:                              ;   in Loop: Header=BB2_216 Depth=1
Ltmp355:
	add	x2, sp, #960
	add	x3, sp, #2048
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	ldr	x1, [sp, #424]                  ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp356:
; %bb.284:                              ;   in Loop: Header=BB2_216 Depth=1
	str	x0, [sp, #312]                  ; 8-byte Folded Spill
	cbnz	x0, LBB2_216
LBB2_285:
Ltmp365:
	ldr	x0, [sp, #288]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp366:
	b	LBB2_320
LBB2_286:
Ltmp21:
	mov	x0, x19
	bl	_objc_release
Ltmp22:
	b	LBB2_29
LBB2_287:
Ltmp76:
	b	LBB2_326
LBB2_288:
Ltmp12:
	b	LBB2_295
LBB2_289:
Ltmp226:
	b	LBB2_326
LBB2_290:
Ltmp2:
	b	LBB2_295
LBB2_291:
Ltmp249:
	b	LBB2_315
LBB2_292:
Ltmp252:
	b	LBB2_315
LBB2_293:
Ltmp357:
	b	LBB2_315
LBB2_294:
Ltmp7:
LBB2_295:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB2_328
; %bb.296:
	mov	x0, x20
	bl	_objc_begin_catch
Ltmp13:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp14:
; %bb.297:
	bl	_objc_retainAutoreleasedReturnValue
Ltmp15:
	bl	_objc_release
Ltmp16:
; %bb.298:
	bl	_objc_end_catch
	b	LBB2_17
LBB2_299:
Ltmp266:
	b	LBB2_315
LBB2_300:
Ltmp255:
	b	LBB2_315
LBB2_301:
Ltmp271:
	b	LBB2_315
LBB2_302:
Ltmp310:
	b	LBB2_315
LBB2_303:
Ltmp258:
	b	LBB2_315
LBB2_304:
Ltmp263:
	b	LBB2_315
LBB2_305:
Ltmp336:
	b	LBB2_315
LBB2_306:
Ltmp333:
	b	LBB2_315
LBB2_307:
Ltmp341:
	b	LBB2_315
LBB2_308:
Ltmp320:
	b	LBB2_315
LBB2_309:
Ltmp315:
	b	LBB2_315
LBB2_310:
Ltmp352:
	b	LBB2_315
LBB2_311:
Ltmp325:
	b	LBB2_315
LBB2_312:
Ltmp301:
	b	LBB2_315
LBB2_313:
Ltmp288:
	b	LBB2_315
LBB2_314:
Ltmp330:
LBB2_315:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB2_328
; %bb.316:
	mov	x0, x20
	bl	_objc_begin_catch
Ltmp358:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp359:
; %bb.317:
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp360:
	str	x0, [sp]
Lloh219:
	adrp	x0, l__unnamed_cfstring_.131@PAGE
Lloh220:
	add	x0, x0, l__unnamed_cfstring_.131@PAGEOFF
	bl	_rl_log
Ltmp361:
; %bb.318:
Ltmp363:
	mov	x0, x19
	bl	_objc_release
Ltmp364:
; %bb.319:
	bl	_objc_end_catch
LBB2_320:
Ltmp367:
	ldr	x0, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp368:
; %bb.321:
Ltmp369:
	ldr	x0, [sp, #240]                  ; 8-byte Folded Reload
	bl	_objc_release
Ltmp370:
; %bb.322:
	ldur	x8, [x29, #-160]
Lloh221:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh222:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh223:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB2_324
; %bb.323:
	add	sp, sp, #2192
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
LBB2_324:
	bl	___stack_chk_fail
LBB2_325:
Ltmp362:
LBB2_326:
	mov	x20, x0
	bl	_objc_end_catch
	b	LBB2_328
LBB2_327:
Ltmp371:
	mov	x20, x0
LBB2_328:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh31, Lloh32
	.loh AdrpLdrGotLdr	Lloh28, Lloh29, Lloh30
	.loh AdrpLdr	Lloh33, Lloh34
	.loh AdrpLdr	Lloh35, Lloh36
	.loh AdrpAdd	Lloh37, Lloh38
	.loh AdrpAdd	Lloh39, Lloh40
	.loh AdrpAdd	Lloh41, Lloh42
	.loh AdrpLdr	Lloh43, Lloh44
	.loh AdrpLdr	Lloh45, Lloh46
	.loh AdrpAdd	Lloh47, Lloh48
	.loh AdrpAdd	Lloh51, Lloh52
	.loh AdrpAdd	Lloh49, Lloh50
	.loh AdrpLdr	Lloh55, Lloh56
	.loh AdrpAdrp	Lloh53, Lloh55
	.loh AdrpLdr	Lloh53, Lloh54
	.loh AdrpLdr	Lloh67, Lloh68
	.loh AdrpLdr	Lloh65, Lloh66
	.loh AdrpAdrp	Lloh63, Lloh65
	.loh AdrpLdr	Lloh63, Lloh64
	.loh AdrpAdrp	Lloh61, Lloh63
	.loh AdrpLdr	Lloh61, Lloh62
	.loh AdrpAdrp	Lloh59, Lloh61
	.loh AdrpLdr	Lloh59, Lloh60
	.loh AdrpAdrp	Lloh57, Lloh59
	.loh AdrpLdr	Lloh57, Lloh58
	.loh AdrpAdd	Lloh69, Lloh70
	.loh AdrpAdd	Lloh71, Lloh72
	.loh AdrpLdr	Lloh73, Lloh74
	.loh AdrpLdr	Lloh75, Lloh76
	.loh AdrpLdr	Lloh87, Lloh88
	.loh AdrpLdr	Lloh85, Lloh86
	.loh AdrpLdr	Lloh83, Lloh84
	.loh AdrpAdrp	Lloh81, Lloh83
	.loh AdrpLdr	Lloh81, Lloh82
	.loh AdrpLdr	Lloh79, Lloh80
	.loh AdrpLdr	Lloh77, Lloh78
	.loh AdrpAdd	Lloh91, Lloh92
	.loh AdrpAdd	Lloh89, Lloh90
	.loh AdrpLdr	Lloh93, Lloh94
	.loh AdrpLdr	Lloh117, Lloh118
	.loh AdrpLdr	Lloh115, Lloh116
	.loh AdrpAdrp	Lloh113, Lloh115
	.loh AdrpLdr	Lloh113, Lloh114
	.loh AdrpLdr	Lloh111, Lloh112
	.loh AdrpAdrp	Lloh109, Lloh111
	.loh AdrpLdr	Lloh109, Lloh110
	.loh AdrpLdr	Lloh107, Lloh108
	.loh AdrpLdr	Lloh105, Lloh106
	.loh AdrpAdrp	Lloh103, Lloh105
	.loh AdrpLdr	Lloh103, Lloh104
	.loh AdrpLdr	Lloh101, Lloh102
	.loh AdrpAdrp	Lloh99, Lloh101
	.loh AdrpLdr	Lloh99, Lloh100
	.loh AdrpLdr	Lloh97, Lloh98
	.loh AdrpAdrp	Lloh95, Lloh97
	.loh AdrpLdr	Lloh95, Lloh96
	.loh AdrpLdr	Lloh119, Lloh120
	.loh AdrpLdr	Lloh121, Lloh122
	.loh AdrpLdr	Lloh123, Lloh124
	.loh AdrpLdr	Lloh125, Lloh126
	.loh AdrpLdr	Lloh127, Lloh128
	.loh AdrpLdr	Lloh131, Lloh132
	.loh AdrpAdrp	Lloh129, Lloh131
	.loh AdrpLdr	Lloh129, Lloh130
	.loh AdrpLdr	Lloh135, Lloh136
	.loh AdrpAdrp	Lloh133, Lloh135
	.loh AdrpLdr	Lloh133, Lloh134
	.loh AdrpAdd	Lloh137, Lloh138
	.loh AdrpAdd	Lloh139, Lloh140
	.loh AdrpAdd	Lloh141, Lloh142
	.loh AdrpAdd	Lloh145, Lloh146
	.loh AdrpAdd	Lloh143, Lloh144
	.loh AdrpAdd	Lloh149, Lloh150
	.loh AdrpAdd	Lloh147, Lloh148
	.loh AdrpLdr	Lloh151, Lloh152
	.loh AdrpLdr	Lloh155, Lloh156
	.loh AdrpLdrGot	Lloh153, Lloh154
	.loh AdrpLdr	Lloh165, Lloh166
	.loh AdrpAdrp	Lloh163, Lloh165
	.loh AdrpLdr	Lloh163, Lloh164
	.loh AdrpLdr	Lloh161, Lloh162
	.loh AdrpAdrp	Lloh159, Lloh161
	.loh AdrpLdr	Lloh159, Lloh160
	.loh AdrpLdr	Lloh157, Lloh158
	.loh AdrpLdr	Lloh167, Lloh168
	.loh AdrpLdr	Lloh169, Lloh170
	.loh AdrpLdr	Lloh191, Lloh192
	.loh AdrpLdr	Lloh189, Lloh190
	.loh AdrpAdrp	Lloh187, Lloh189
	.loh AdrpLdr	Lloh187, Lloh188
	.loh AdrpAdrp	Lloh185, Lloh187
	.loh AdrpLdr	Lloh185, Lloh186
	.loh AdrpAdrp	Lloh183, Lloh185
	.loh AdrpLdr	Lloh183, Lloh184
	.loh AdrpLdr	Lloh181, Lloh182
	.loh AdrpLdr	Lloh179, Lloh180
	.loh AdrpLdr	Lloh177, Lloh178
	.loh AdrpAdrp	Lloh175, Lloh177
	.loh AdrpLdr	Lloh175, Lloh176
	.loh AdrpLdr	Lloh173, Lloh174
	.loh AdrpAdrp	Lloh171, Lloh173
	.loh AdrpLdr	Lloh171, Lloh172
	.loh AdrpLdr	Lloh193, Lloh194
	.loh AdrpLdr	Lloh195, Lloh196
	.loh AdrpLdr	Lloh197, Lloh198
	.loh AdrpLdr	Lloh199, Lloh200
	.loh AdrpAdd	Lloh201, Lloh202
	.loh AdrpLdr	Lloh215, Lloh216
	.loh AdrpLdr	Lloh213, Lloh214
	.loh AdrpLdr	Lloh211, Lloh212
	.loh AdrpLdr	Lloh209, Lloh210
	.loh AdrpAdrp	Lloh207, Lloh209
	.loh AdrpLdr	Lloh207, Lloh208
	.loh AdrpLdr	Lloh205, Lloh206
	.loh AdrpAdrp	Lloh203, Lloh205
	.loh AdrpLdr	Lloh203, Lloh204
	.loh AdrpLdr	Lloh217, Lloh218
	.loh AdrpAdd	Lloh219, Lloh220
	.loh AdrpLdrGotLdr	Lloh221, Lloh222, Lloh223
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
	.uleb128 Ltmp7-Lfunc_begin0             ;     jumps to Ltmp7
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp8-Lfunc_begin0             ; >> Call Site 4 <<
	.uleb128 Ltmp9-Ltmp8                    ;   Call between Ltmp8 and Ltmp9
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp10-Lfunc_begin0            ; >> Call Site 5 <<
	.uleb128 Ltmp11-Ltmp10                  ;   Call between Ltmp10 and Ltmp11
	.uleb128 Ltmp12-Lfunc_begin0            ;     jumps to Ltmp12
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp17-Lfunc_begin0            ; >> Call Site 6 <<
	.uleb128 Ltmp48-Ltmp17                  ;   Call between Ltmp17 and Ltmp48
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp48-Lfunc_begin0            ; >> Call Site 7 <<
	.uleb128 Ltmp49-Ltmp48                  ;   Call between Ltmp48 and Ltmp49
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp49-Lfunc_begin0            ; >> Call Site 8 <<
	.uleb128 Ltmp52-Ltmp49                  ;   Call between Ltmp49 and Ltmp52
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp53-Lfunc_begin0            ; >> Call Site 9 <<
	.uleb128 Ltmp56-Ltmp53                  ;   Call between Ltmp53 and Ltmp56
	.uleb128 Ltmp61-Lfunc_begin0            ;     jumps to Ltmp61
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp57-Lfunc_begin0            ; >> Call Site 10 <<
	.uleb128 Ltmp58-Ltmp57                  ;   Call between Ltmp57 and Ltmp58
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp59-Lfunc_begin0            ; >> Call Site 11 <<
	.uleb128 Ltmp60-Ltmp59                  ;   Call between Ltmp59 and Ltmp60
	.uleb128 Ltmp61-Lfunc_begin0            ;     jumps to Ltmp61
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp62-Lfunc_begin0            ; >> Call Site 12 <<
	.uleb128 Ltmp63-Ltmp62                  ;   Call between Ltmp62 and Ltmp63
	.uleb128 Ltmp64-Lfunc_begin0            ;     jumps to Ltmp64
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp65-Lfunc_begin0            ; >> Call Site 13 <<
	.uleb128 Ltmp70-Ltmp65                  ;   Call between Ltmp65 and Ltmp70
	.uleb128 Ltmp71-Lfunc_begin0            ;     jumps to Ltmp71
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp79-Lfunc_begin0            ; >> Call Site 14 <<
	.uleb128 Ltmp82-Ltmp79                  ;   Call between Ltmp79 and Ltmp82
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp82-Lfunc_begin0            ; >> Call Site 15 <<
	.uleb128 Ltmp72-Ltmp82                  ;   Call between Ltmp82 and Ltmp72
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp72-Lfunc_begin0            ; >> Call Site 16 <<
	.uleb128 Ltmp73-Ltmp72                  ;   Call between Ltmp72 and Ltmp73
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp73-Lfunc_begin0            ; >> Call Site 17 <<
	.uleb128 Ltmp74-Ltmp73                  ;   Call between Ltmp73 and Ltmp74
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp74-Lfunc_begin0            ; >> Call Site 18 <<
	.uleb128 Ltmp75-Ltmp74                  ;   Call between Ltmp74 and Ltmp75
	.uleb128 Ltmp76-Lfunc_begin0            ;     jumps to Ltmp76
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp77-Lfunc_begin0            ; >> Call Site 19 <<
	.uleb128 Ltmp78-Ltmp77                  ;   Call between Ltmp77 and Ltmp78
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp78-Lfunc_begin0            ; >> Call Site 20 <<
	.uleb128 Ltmp83-Ltmp78                  ;   Call between Ltmp78 and Ltmp83
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp83-Lfunc_begin0            ; >> Call Site 21 <<
	.uleb128 Ltmp86-Ltmp83                  ;   Call between Ltmp83 and Ltmp86
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp86-Lfunc_begin0            ; >> Call Site 22 <<
	.uleb128 Ltmp87-Ltmp86                  ;   Call between Ltmp86 and Ltmp87
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp87-Lfunc_begin0            ; >> Call Site 23 <<
	.uleb128 Ltmp90-Ltmp87                  ;   Call between Ltmp87 and Ltmp90
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp91-Lfunc_begin0            ; >> Call Site 24 <<
	.uleb128 Ltmp92-Ltmp91                  ;   Call between Ltmp91 and Ltmp92
	.uleb128 Ltmp93-Lfunc_begin0            ;     jumps to Ltmp93
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp94-Lfunc_begin0            ; >> Call Site 25 <<
	.uleb128 Ltmp95-Ltmp94                  ;   Call between Ltmp94 and Ltmp95
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp96-Lfunc_begin0            ; >> Call Site 26 <<
	.uleb128 Ltmp101-Ltmp96                 ;   Call between Ltmp96 and Ltmp101
	.uleb128 Ltmp114-Lfunc_begin0           ;     jumps to Ltmp114
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp101-Lfunc_begin0           ; >> Call Site 27 <<
	.uleb128 Ltmp102-Ltmp101                ;   Call between Ltmp101 and Ltmp102
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp102-Lfunc_begin0           ; >> Call Site 28 <<
	.uleb128 Ltmp113-Ltmp102                ;   Call between Ltmp102 and Ltmp113
	.uleb128 Ltmp114-Lfunc_begin0           ;     jumps to Ltmp114
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp115-Lfunc_begin0           ; >> Call Site 29 <<
	.uleb128 Ltmp116-Ltmp115                ;   Call between Ltmp115 and Ltmp116
	.uleb128 Ltmp117-Lfunc_begin0           ;     jumps to Ltmp117
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp118-Lfunc_begin0           ; >> Call Site 30 <<
	.uleb128 Ltmp121-Ltmp118                ;   Call between Ltmp118 and Ltmp121
	.uleb128 Ltmp122-Lfunc_begin0           ;     jumps to Ltmp122
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp123-Lfunc_begin0           ; >> Call Site 31 <<
	.uleb128 Ltmp124-Ltmp123                ;   Call between Ltmp123 and Ltmp124
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp125-Lfunc_begin0           ; >> Call Site 32 <<
	.uleb128 Ltmp130-Ltmp125                ;   Call between Ltmp125 and Ltmp130
	.uleb128 Ltmp131-Lfunc_begin0           ;     jumps to Ltmp131
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp132-Lfunc_begin0           ; >> Call Site 33 <<
	.uleb128 Ltmp133-Ltmp132                ;   Call between Ltmp132 and Ltmp133
	.uleb128 Ltmp134-Lfunc_begin0           ;     jumps to Ltmp134
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp135-Lfunc_begin0           ; >> Call Site 34 <<
	.uleb128 Ltmp140-Ltmp135                ;   Call between Ltmp135 and Ltmp140
	.uleb128 Ltmp141-Lfunc_begin0           ;     jumps to Ltmp141
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp142-Lfunc_begin0           ; >> Call Site 35 <<
	.uleb128 Ltmp143-Ltmp142                ;   Call between Ltmp142 and Ltmp143
	.uleb128 Ltmp144-Lfunc_begin0           ;     jumps to Ltmp144
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp145-Lfunc_begin0           ; >> Call Site 36 <<
	.uleb128 Ltmp146-Ltmp145                ;   Call between Ltmp145 and Ltmp146
	.uleb128 Ltmp149-Lfunc_begin0           ;     jumps to Ltmp149
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp146-Lfunc_begin0           ; >> Call Site 37 <<
	.uleb128 Ltmp147-Ltmp146                ;   Call between Ltmp146 and Ltmp147
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp147-Lfunc_begin0           ; >> Call Site 38 <<
	.uleb128 Ltmp148-Ltmp147                ;   Call between Ltmp147 and Ltmp148
	.uleb128 Ltmp149-Lfunc_begin0           ;     jumps to Ltmp149
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp150-Lfunc_begin0           ; >> Call Site 39 <<
	.uleb128 Ltmp151-Ltmp150                ;   Call between Ltmp150 and Ltmp151
	.uleb128 Ltmp152-Lfunc_begin0           ;     jumps to Ltmp152
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp153-Lfunc_begin0           ; >> Call Site 40 <<
	.uleb128 Ltmp156-Ltmp153                ;   Call between Ltmp153 and Ltmp156
	.uleb128 Ltmp161-Lfunc_begin0           ;     jumps to Ltmp161
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp157-Lfunc_begin0           ; >> Call Site 41 <<
	.uleb128 Ltmp158-Ltmp157                ;   Call between Ltmp157 and Ltmp158
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp159-Lfunc_begin0           ; >> Call Site 42 <<
	.uleb128 Ltmp160-Ltmp159                ;   Call between Ltmp159 and Ltmp160
	.uleb128 Ltmp161-Lfunc_begin0           ;     jumps to Ltmp161
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp162-Lfunc_begin0           ; >> Call Site 43 <<
	.uleb128 Ltmp163-Ltmp162                ;   Call between Ltmp162 and Ltmp163
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp164-Lfunc_begin0           ; >> Call Site 44 <<
	.uleb128 Ltmp169-Ltmp164                ;   Call between Ltmp164 and Ltmp169
	.uleb128 Ltmp170-Lfunc_begin0           ;     jumps to Ltmp170
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp173-Lfunc_begin0           ; >> Call Site 45 <<
	.uleb128 Ltmp174-Ltmp173                ;   Call between Ltmp173 and Ltmp174
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp174-Lfunc_begin0           ; >> Call Site 46 <<
	.uleb128 Ltmp175-Ltmp174                ;   Call between Ltmp174 and Ltmp175
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp175-Lfunc_begin0           ; >> Call Site 47 <<
	.uleb128 Ltmp176-Ltmp175                ;   Call between Ltmp175 and Ltmp176
	.uleb128 Ltmp177-Lfunc_begin0           ;     jumps to Ltmp177
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp171-Lfunc_begin0           ; >> Call Site 48 <<
	.uleb128 Ltmp183-Ltmp171                ;   Call between Ltmp171 and Ltmp183
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp184-Lfunc_begin0           ; >> Call Site 49 <<
	.uleb128 Ltmp185-Ltmp184                ;   Call between Ltmp184 and Ltmp185
	.uleb128 Ltmp205-Lfunc_begin0           ;     jumps to Ltmp205
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp186-Lfunc_begin0           ; >> Call Site 50 <<
	.uleb128 Ltmp189-Ltmp186                ;   Call between Ltmp186 and Ltmp189
	.uleb128 Ltmp190-Lfunc_begin0           ;     jumps to Ltmp190
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp191-Lfunc_begin0           ; >> Call Site 51 <<
	.uleb128 Ltmp196-Ltmp191                ;   Call between Ltmp191 and Ltmp196
	.uleb128 Ltmp197-Lfunc_begin0           ;     jumps to Ltmp197
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp198-Lfunc_begin0           ; >> Call Site 52 <<
	.uleb128 Ltmp199-Ltmp198                ;   Call between Ltmp198 and Ltmp199
	.uleb128 Ltmp200-Lfunc_begin0           ;     jumps to Ltmp200
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp201-Lfunc_begin0           ; >> Call Site 53 <<
	.uleb128 Ltmp202-Ltmp201                ;   Call between Ltmp201 and Ltmp202
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp203-Lfunc_begin0           ; >> Call Site 54 <<
	.uleb128 Ltmp204-Ltmp203                ;   Call between Ltmp203 and Ltmp204
	.uleb128 Ltmp205-Lfunc_begin0           ;     jumps to Ltmp205
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp213-Lfunc_begin0           ; >> Call Site 55 <<
	.uleb128 Ltmp218-Ltmp213                ;   Call between Ltmp213 and Ltmp218
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp218-Lfunc_begin0           ; >> Call Site 56 <<
	.uleb128 Ltmp206-Ltmp218                ;   Call between Ltmp218 and Ltmp206
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp206-Lfunc_begin0           ; >> Call Site 57 <<
	.uleb128 Ltmp207-Ltmp206                ;   Call between Ltmp206 and Ltmp207
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp207-Lfunc_begin0           ; >> Call Site 58 <<
	.uleb128 Ltmp208-Ltmp207                ;   Call between Ltmp207 and Ltmp208
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp208-Lfunc_begin0           ; >> Call Site 59 <<
	.uleb128 Ltmp209-Ltmp208                ;   Call between Ltmp208 and Ltmp209
	.uleb128 Ltmp210-Lfunc_begin0           ;     jumps to Ltmp210
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp211-Lfunc_begin0           ; >> Call Site 60 <<
	.uleb128 Ltmp212-Ltmp211                ;   Call between Ltmp211 and Ltmp212
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp212-Lfunc_begin0           ; >> Call Site 61 <<
	.uleb128 Ltmp219-Ltmp212                ;   Call between Ltmp212 and Ltmp219
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp219-Lfunc_begin0           ; >> Call Site 62 <<
	.uleb128 Ltmp220-Ltmp219                ;   Call between Ltmp219 and Ltmp220
	.uleb128 Ltmp221-Lfunc_begin0           ;     jumps to Ltmp221
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp229-Lfunc_begin0           ; >> Call Site 63 <<
	.uleb128 Ltmp236-Ltmp229                ;   Call between Ltmp229 and Ltmp236
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp236-Lfunc_begin0           ; >> Call Site 64 <<
	.uleb128 Ltmp222-Ltmp236                ;   Call between Ltmp236 and Ltmp222
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp222-Lfunc_begin0           ; >> Call Site 65 <<
	.uleb128 Ltmp223-Ltmp222                ;   Call between Ltmp222 and Ltmp223
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp223-Lfunc_begin0           ; >> Call Site 66 <<
	.uleb128 Ltmp224-Ltmp223                ;   Call between Ltmp223 and Ltmp224
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp224-Lfunc_begin0           ; >> Call Site 67 <<
	.uleb128 Ltmp225-Ltmp224                ;   Call between Ltmp224 and Ltmp225
	.uleb128 Ltmp226-Lfunc_begin0           ;     jumps to Ltmp226
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp227-Lfunc_begin0           ; >> Call Site 68 <<
	.uleb128 Ltmp228-Ltmp227                ;   Call between Ltmp227 and Ltmp228
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp228-Lfunc_begin0           ; >> Call Site 69 <<
	.uleb128 Ltmp237-Ltmp228                ;   Call between Ltmp228 and Ltmp237
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp237-Lfunc_begin0           ; >> Call Site 70 <<
	.uleb128 Ltmp240-Ltmp237                ;   Call between Ltmp237 and Ltmp240
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp240-Lfunc_begin0           ; >> Call Site 71 <<
	.uleb128 Ltmp241-Ltmp240                ;   Call between Ltmp240 and Ltmp241
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp241-Lfunc_begin0           ; >> Call Site 72 <<
	.uleb128 Ltmp244-Ltmp241                ;   Call between Ltmp241 and Ltmp244
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp245-Lfunc_begin0           ; >> Call Site 73 <<
	.uleb128 Ltmp248-Ltmp245                ;   Call between Ltmp245 and Ltmp248
	.uleb128 Ltmp249-Lfunc_begin0           ;     jumps to Ltmp249
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp248-Lfunc_begin0           ; >> Call Site 74 <<
	.uleb128 Ltmp250-Ltmp248                ;   Call between Ltmp248 and Ltmp250
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp250-Lfunc_begin0           ; >> Call Site 75 <<
	.uleb128 Ltmp251-Ltmp250                ;   Call between Ltmp250 and Ltmp251
	.uleb128 Ltmp252-Lfunc_begin0           ;     jumps to Ltmp252
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp253-Lfunc_begin0           ; >> Call Site 76 <<
	.uleb128 Ltmp254-Ltmp253                ;   Call between Ltmp253 and Ltmp254
	.uleb128 Ltmp255-Lfunc_begin0           ;     jumps to Ltmp255
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp256-Lfunc_begin0           ; >> Call Site 77 <<
	.uleb128 Ltmp257-Ltmp256                ;   Call between Ltmp256 and Ltmp257
	.uleb128 Ltmp258-Lfunc_begin0           ;     jumps to Ltmp258
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp259-Lfunc_begin0           ; >> Call Site 78 <<
	.uleb128 Ltmp262-Ltmp259                ;   Call between Ltmp259 and Ltmp262
	.uleb128 Ltmp263-Lfunc_begin0           ;     jumps to Ltmp263
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp264-Lfunc_begin0           ; >> Call Site 79 <<
	.uleb128 Ltmp265-Ltmp264                ;   Call between Ltmp264 and Ltmp265
	.uleb128 Ltmp266-Lfunc_begin0           ;     jumps to Ltmp266
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp267-Lfunc_begin0           ; >> Call Site 80 <<
	.uleb128 Ltmp268-Ltmp267                ;   Call between Ltmp267 and Ltmp268
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp269-Lfunc_begin0           ; >> Call Site 81 <<
	.uleb128 Ltmp270-Ltmp269                ;   Call between Ltmp269 and Ltmp270
	.uleb128 Ltmp271-Lfunc_begin0           ;     jumps to Ltmp271
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp272-Lfunc_begin0           ; >> Call Site 82 <<
	.uleb128 Ltmp273-Ltmp272                ;   Call between Ltmp272 and Ltmp273
	.uleb128 Ltmp310-Lfunc_begin0           ;     jumps to Ltmp310
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp274-Lfunc_begin0           ; >> Call Site 83 <<
	.uleb128 Ltmp283-Ltmp274                ;   Call between Ltmp274 and Ltmp283
	.uleb128 Ltmp288-Lfunc_begin0           ;     jumps to Ltmp288
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp284-Lfunc_begin0           ; >> Call Site 84 <<
	.uleb128 Ltmp285-Ltmp284                ;   Call between Ltmp284 and Ltmp285
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp286-Lfunc_begin0           ; >> Call Site 85 <<
	.uleb128 Ltmp287-Ltmp286                ;   Call between Ltmp286 and Ltmp287
	.uleb128 Ltmp288-Lfunc_begin0           ;     jumps to Ltmp288
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp289-Lfunc_begin0           ; >> Call Site 86 <<
	.uleb128 Ltmp300-Ltmp289                ;   Call between Ltmp289 and Ltmp300
	.uleb128 Ltmp301-Lfunc_begin0           ;     jumps to Ltmp301
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp302-Lfunc_begin0           ; >> Call Site 87 <<
	.uleb128 Ltmp305-Ltmp302                ;   Call between Ltmp302 and Ltmp305
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp305-Lfunc_begin0           ; >> Call Site 88 <<
	.uleb128 Ltmp306-Ltmp305                ;   Call between Ltmp305 and Ltmp306
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp306-Lfunc_begin0           ; >> Call Site 89 <<
	.uleb128 Ltmp309-Ltmp306                ;   Call between Ltmp306 and Ltmp309
	.uleb128 Ltmp310-Lfunc_begin0           ;     jumps to Ltmp310
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp311-Lfunc_begin0           ; >> Call Site 90 <<
	.uleb128 Ltmp312-Ltmp311                ;   Call between Ltmp311 and Ltmp312
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp313-Lfunc_begin0           ; >> Call Site 91 <<
	.uleb128 Ltmp314-Ltmp313                ;   Call between Ltmp313 and Ltmp314
	.uleb128 Ltmp315-Lfunc_begin0           ;     jumps to Ltmp315
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp318-Lfunc_begin0           ; >> Call Site 92 <<
	.uleb128 Ltmp319-Ltmp318                ;   Call between Ltmp318 and Ltmp319
	.uleb128 Ltmp320-Lfunc_begin0           ;     jumps to Ltmp320
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp321-Lfunc_begin0           ; >> Call Site 93 <<
	.uleb128 Ltmp324-Ltmp321                ;   Call between Ltmp321 and Ltmp324
	.uleb128 Ltmp325-Lfunc_begin0           ;     jumps to Ltmp325
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp326-Lfunc_begin0           ; >> Call Site 94 <<
	.uleb128 Ltmp329-Ltmp326                ;   Call between Ltmp326 and Ltmp329
	.uleb128 Ltmp330-Lfunc_begin0           ;     jumps to Ltmp330
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp334-Lfunc_begin0           ; >> Call Site 95 <<
	.uleb128 Ltmp335-Ltmp334                ;   Call between Ltmp334 and Ltmp335
	.uleb128 Ltmp336-Lfunc_begin0           ;     jumps to Ltmp336
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp331-Lfunc_begin0           ; >> Call Site 96 <<
	.uleb128 Ltmp332-Ltmp331                ;   Call between Ltmp331 and Ltmp332
	.uleb128 Ltmp333-Lfunc_begin0           ;     jumps to Ltmp333
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp337-Lfunc_begin0           ; >> Call Site 97 <<
	.uleb128 Ltmp338-Ltmp337                ;   Call between Ltmp337 and Ltmp338
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp339-Lfunc_begin0           ; >> Call Site 98 <<
	.uleb128 Ltmp340-Ltmp339                ;   Call between Ltmp339 and Ltmp340
	.uleb128 Ltmp341-Lfunc_begin0           ;     jumps to Ltmp341
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp342-Lfunc_begin0           ; >> Call Site 99 <<
	.uleb128 Ltmp351-Ltmp342                ;   Call between Ltmp342 and Ltmp351
	.uleb128 Ltmp352-Lfunc_begin0           ;     jumps to Ltmp352
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp353-Lfunc_begin0           ; >> Call Site 100 <<
	.uleb128 Ltmp317-Ltmp353                ;   Call between Ltmp353 and Ltmp317
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp355-Lfunc_begin0           ; >> Call Site 101 <<
	.uleb128 Ltmp356-Ltmp355                ;   Call between Ltmp355 and Ltmp356
	.uleb128 Ltmp357-Lfunc_begin0           ;     jumps to Ltmp357
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp365-Lfunc_begin0           ; >> Call Site 102 <<
	.uleb128 Ltmp22-Ltmp365                 ;   Call between Ltmp365 and Ltmp22
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp22-Lfunc_begin0            ; >> Call Site 103 <<
	.uleb128 Ltmp13-Ltmp22                  ;   Call between Ltmp22 and Ltmp13
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp13-Lfunc_begin0            ; >> Call Site 104 <<
	.uleb128 Ltmp14-Ltmp13                  ;   Call between Ltmp13 and Ltmp14
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp14-Lfunc_begin0            ; >> Call Site 105 <<
	.uleb128 Ltmp15-Ltmp14                  ;   Call between Ltmp14 and Ltmp15
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp15-Lfunc_begin0            ; >> Call Site 106 <<
	.uleb128 Ltmp16-Ltmp15                  ;   Call between Ltmp15 and Ltmp16
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp16-Lfunc_begin0            ; >> Call Site 107 <<
	.uleb128 Ltmp358-Ltmp16                 ;   Call between Ltmp16 and Ltmp358
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp358-Lfunc_begin0           ; >> Call Site 108 <<
	.uleb128 Ltmp359-Ltmp358                ;   Call between Ltmp358 and Ltmp359
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp359-Lfunc_begin0           ; >> Call Site 109 <<
	.uleb128 Ltmp360-Ltmp359                ;   Call between Ltmp359 and Ltmp360
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp360-Lfunc_begin0           ; >> Call Site 110 <<
	.uleb128 Ltmp361-Ltmp360                ;   Call between Ltmp360 and Ltmp361
	.uleb128 Ltmp362-Lfunc_begin0           ;     jumps to Ltmp362
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp363-Lfunc_begin0           ; >> Call Site 111 <<
	.uleb128 Ltmp364-Ltmp363                ;   Call between Ltmp363 and Ltmp364
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp364-Lfunc_begin0           ; >> Call Site 112 <<
	.uleb128 Ltmp367-Ltmp364                ;   Call between Ltmp364 and Ltmp367
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp367-Lfunc_begin0           ; >> Call Site 113 <<
	.uleb128 Ltmp370-Ltmp367                ;   Call between Ltmp367 and Ltmp370
	.uleb128 Ltmp371-Lfunc_begin0           ;     jumps to Ltmp371
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp370-Lfunc_begin0           ; >> Call Site 114 <<
	.uleb128 Lfunc_end0-Ltmp370             ;   Call between Ltmp370 and Lfunc_end0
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
Ltmp422:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp422
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function ___logosLocalCtor_a8ff4d33_block_invoke_2
____logosLocalCtor_a8ff4d33_block_invoke_2: ; @___logosLocalCtor_a8ff4d33_block_invoke_2
	.cfi_startproc
; %bb.0:
	b	_dmApply
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$UIWindow$dm_reachTapped$
__logos_method$_ungrouped$UIWindow$dm_reachTapped$: ; @"_logos_method$_ungrouped$UIWindow$dm_reachTapped$"
	.cfi_startproc
; %bb.0:
	b	_dmReachEnd
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$UIWindow$dm_reachEdgeTapped$
__logos_method$_ungrouped$UIWindow$dm_reachEdgeTapped$: ; @"_logos_method$_ungrouped$UIWindow$dm_reachEdgeTapped$"
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception1
; %bb.0:
	pacibsp
	sub	sp, sp, #64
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
	mov	x20, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh224:
	adrp	x8, _dmMoved@PAGE
Lloh225:
	ldr	x0, [x8, _dmMoved@PAGEOFF]
Lloh226:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.14@PAGE
Lloh227:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.14@PAGEOFF]
Ltmp372:
	bl	_objc_msgSend
Ltmp373:
; %bb.1:
	cbz	x0, LBB5_3
; %bb.2:
Ltmp374:
	bl	_dmReachEnd
Ltmp375:
	b	LBB5_8
LBB5_3:
Lloh228:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.126@PAGE
Lloh229:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.126@PAGEOFF]
Ltmp377:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp378:
; %bb.4:
	fmov	d1, #1.00000000
	fcmp	d0, d1
	mov	w8, #-1                         ; =0xffffffff
	csinc	w21, w8, wzr, mi
Lloh230:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh231:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
Ltmp380:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp381:
; %bb.5:
Ltmp382:
	mov	x20, x0
Lloh232:
	adrp	x0, l_.str.1@PAGE
Lloh233:
	add	x0, x0, l_.str.1@PAGEOFF
Lloh234:
	adrp	x1, l_.str.144@PAGE
Lloh235:
	add	x1, x1, l_.str.144@PAGEOFF
	bl	_rl_pref_choice
Ltmp383:
; %bb.6:
	cmp	w0, #1
	csel	w1, wzr, w21, eq
Ltmp384:
	mov	x0, x20
	bl	_dmReachBegin
Ltmp385:
; %bb.7:
	mov	x0, x20
	bl	_objc_release
LBB5_8:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp423
	brk	#0xc471
Ltmp423:
	b	_objc_release
LBB5_9:
Ltmp379:
	b	LBB5_12
LBB5_10:
Ltmp386:
	b	LBB5_12
LBB5_11:
Ltmp376:
LBB5_12:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB5_16
; %bb.13:
	mov	x0, x20
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Ltmp387:
	str	x0, [sp]
Lloh236:
	adrp	x0, l__unnamed_cfstring_.131@PAGE
Lloh237:
	add	x0, x0, l__unnamed_cfstring_.131@PAGEOFF
	bl	_rl_log
Ltmp388:
; %bb.14:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB5_8
LBB5_15:
Ltmp389:
	mov	x20, x0
	bl	_objc_end_catch
LBB5_16:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh226, Lloh227
	.loh AdrpAdrp	Lloh224, Lloh226
	.loh AdrpLdr	Lloh224, Lloh225
	.loh AdrpLdr	Lloh228, Lloh229
	.loh AdrpLdr	Lloh230, Lloh231
	.loh AdrpAdd	Lloh234, Lloh235
	.loh AdrpAdd	Lloh232, Lloh233
	.loh AdrpAdd	Lloh236, Lloh237
Lfunc_end1:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table5:
Lexception1:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase1-Lttbaseref1
Lttbaseref1:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end1-Lcst_begin1
Lcst_begin1:
	.uleb128 Lfunc_begin1-Lfunc_begin1      ; >> Call Site 1 <<
	.uleb128 Ltmp372-Lfunc_begin1           ;   Call between Lfunc_begin1 and Ltmp372
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp372-Lfunc_begin1           ; >> Call Site 2 <<
	.uleb128 Ltmp375-Ltmp372                ;   Call between Ltmp372 and Ltmp375
	.uleb128 Ltmp376-Lfunc_begin1           ;     jumps to Ltmp376
	.byte	7                               ;   On action: 4
	.uleb128 Ltmp377-Lfunc_begin1           ; >> Call Site 3 <<
	.uleb128 Ltmp378-Ltmp377                ;   Call between Ltmp377 and Ltmp378
	.uleb128 Ltmp379-Lfunc_begin1           ;     jumps to Ltmp379
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp380-Lfunc_begin1           ; >> Call Site 4 <<
	.uleb128 Ltmp385-Ltmp380                ;   Call between Ltmp380 and Ltmp385
	.uleb128 Ltmp386-Lfunc_begin1           ;     jumps to Ltmp386
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp385-Lfunc_begin1           ; >> Call Site 5 <<
	.uleb128 Ltmp387-Ltmp385                ;   Call between Ltmp385 and Ltmp387
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp387-Lfunc_begin1           ; >> Call Site 6 <<
	.uleb128 Ltmp388-Ltmp387                ;   Call between Ltmp387 and Ltmp388
	.uleb128 Ltmp389-Lfunc_begin1           ;     jumps to Ltmp389
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp388-Lfunc_begin1           ; >> Call Site 7 <<
	.uleb128 Lfunc_end1-Ltmp388             ;   Call between Ltmp388 and Lfunc_end1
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
	.byte	1                               ; >> Action Record 4 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp424:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp424
Lttbase1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$UIWindow$dm_reachGo$
__logos_method$_ungrouped$UIWindow$dm_reachGo$: ; @"_logos_method$_ungrouped$UIWindow$dm_reachGo$"
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception2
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
	mov	x19, x2
Lloh238:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh239:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
Ltmp390:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp391:
; %bb.1:
Ltmp392:
	mov	x20, x0
	mov	x1, x19
	bl	_dmReachBegin
Ltmp393:
; %bb.2:
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp425
	brk	#0xc471
Ltmp425:
	b	_objc_release
LBB6_3:
Ltmp394:
	mov	x19, x0
	cmp	w1, #1
	b.ne	LBB6_7
; %bb.4:
	mov	x0, x19
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp395:
	str	x0, [sp]
Lloh240:
	adrp	x0, l__unnamed_cfstring_.131@PAGE
Lloh241:
	add	x0, x0, l__unnamed_cfstring_.131@PAGEOFF
	bl	_rl_log
Ltmp396:
; %bb.5:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp426
	brk	#0xc471
Ltmp426:
	b	_objc_end_catch
LBB6_6:
Ltmp397:
	mov	x19, x0
	bl	_objc_end_catch
LBB6_7:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh238, Lloh239
	.loh AdrpAdd	Lloh240, Lloh241
Lfunc_end2:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table6:
Lexception2:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase2-Lttbaseref2
Lttbaseref2:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end2-Lcst_begin2
Lcst_begin2:
	.uleb128 Ltmp390-Lfunc_begin2           ; >> Call Site 1 <<
	.uleb128 Ltmp393-Ltmp390                ;   Call between Ltmp390 and Ltmp393
	.uleb128 Ltmp394-Lfunc_begin2           ;     jumps to Ltmp394
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp393-Lfunc_begin2           ; >> Call Site 2 <<
	.uleb128 Ltmp395-Ltmp393                ;   Call between Ltmp393 and Ltmp395
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp395-Lfunc_begin2           ; >> Call Site 3 <<
	.uleb128 Ltmp396-Ltmp395                ;   Call between Ltmp395 and Ltmp396
	.uleb128 Ltmp397-Lfunc_begin2           ;     jumps to Ltmp397
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp396-Lfunc_begin2           ; >> Call Site 4 <<
	.uleb128 Lfunc_end2-Ltmp396             ;   Call between Ltmp396 and Lfunc_end2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end2:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp427:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp427
Lttbase2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function dmReachEnd
lCPI7_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
lCPI7_1:
	.quad	0x3fd999999999999a              ; double 0.40000000000000002
lCPI7_2:
	.quad	0x3feccccccccccccd              ; double 0.90000000000000002
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_dmReachEnd:                            ; @dmReachEnd
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception3
; %bb.0:
	pacibsp
	sub	sp, sp, #144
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
	adrp	x8, _dmReachGeneration@PAGE
	ldr	w9, [x8, _dmReachGeneration@PAGEOFF]
	add	w9, w9, #1
	str	w9, [x8, _dmReachGeneration@PAGEOFF]
	adrp	x20, _dmMoved@PAGE
	ldr	x0, [x20, _dmMoved@PAGEOFF]
	bl	_objc_retain
	mov	x19, x0
	ldr	x0, [x20, _dmMoved@PAGEOFF]
	str	xzr, [x20, _dmMoved@PAGEOFF]
	bl	_objc_release
Lloh242:
	adrp	x8, _dmCatcher@PAGE
Lloh243:
	ldr	x0, [x8, _dmCatcher@PAGEOFF]
Lloh244:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh245:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
Ltmp398:
	mov	x1, x20
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp399:
LBB7_1:
Lloh246:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.14@PAGE
Lloh247:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.14@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x8, x0
Lloh248:
	adrp	x9, _dmBlack@PAGE
Lloh249:
	ldr	x0, [x9, _dmBlack@PAGEOFF]
	cbz	x8, LBB7_5
; %bb.2:
	bl	_objc_retain
	mov	x21, x0
	add	x8, sp, #40
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #40]
Lloh250:
	adrp	x9, lCPI7_0@PAGE
Lloh251:
	ldr	d8, [x9, lCPI7_0@PAGEOFF]
	str	d8, [sp, #48]
	add	x8, x8, #16
	adrp	x16, ___dmReachEnd_block_invoke@PAGE
	add	x16, x16, ___dmReachEnd_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh252:
	adrp	x8, "___block_descriptor_40_e8_32s_e5_v8?0l"@PAGE
Lloh253:
	add	x8, x8, "___block_descriptor_40_e8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #56]
	mov	x0, x19
	bl	_objc_retain
	str	x0, [sp, #72]
	add	x0, sp, #40
	bl	_objc_retainBlock
	mov	x20, x0
Lloh254:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.134@PAGE
Lloh255:
	ldr	x22, [x8, _OBJC_CLASSLIST_REFERENCES_$_.134@PAGEOFF]
	mov	x8, sp
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp]
	str	d8, [sp, #8]
	add	x8, x8, #16
	adrp	x16, ___dmReachEnd_block_invoke.135@PAGE
	add	x16, x16, ___dmReachEnd_block_invoke.135@PAGEOFF
	pacia	x16, x8
Lloh256:
	adrp	x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGE
Lloh257:
	add	x8, x8, "___block_descriptor_40_e8_32s_e8_v12?0B8l"@PAGEOFF
	stp	x16, x8, [sp, #16]
	mov	x0, x21
	bl	_objc_retain
	mov	x21, x0
	str	x0, [sp, #32]
Lloh258:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.140@PAGE
Lloh259:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.140@PAGEOFF]
Ltmp401:
Lloh260:
	adrp	x8, lCPI7_1@PAGE
Lloh261:
	ldr	d0, [x8, lCPI7_1@PAGEOFF]
Lloh262:
	adrp	x8, lCPI7_2@PAGE
Lloh263:
	ldr	d2, [x8, lCPI7_2@PAGEOFF]
	movi.2d	v1, #0000000000000000
	movi.2d	v3, #0000000000000000
	mov	x4, sp
	mov	x0, x22
	mov	x2, #0                          ; =0x0
	mov	x3, x20
	bl	_objc_msgSend
Ltmp402:
; %bb.3:
	ldr	x0, [sp, #32]
	bl	_objc_release
LBB7_4:
Lloh264:
	adrp	x0, l__unnamed_cfstring_.143@PAGE
Lloh265:
	add	x0, x0, l__unnamed_cfstring_.143@PAGEOFF
	bl	_rl_log
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [sp, #72]
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	b	LBB7_6
LBB7_5:
Ltmp407:
	mov	x1, x20
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp408:
LBB7_6:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #80]               ; 16-byte Folded Reload
	add	sp, sp, #144
	retab
LBB7_7:
Ltmp409:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB7_15
; %bb.8:
	mov	x0, x22
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB7_6
LBB7_9:
Ltmp403:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB7_15
; %bb.10:
	mov	x0, x22
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x8, x20
	ldr	x9, [x8, #16]!
Ltmp404:
	mov	x0, x20
	blraa	x9, x8
Ltmp405:
; %bb.11:
	mov	x0, x22
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB7_4
LBB7_12:
Ltmp406:
	mov	x22, x0
	bl	_objc_end_catch
	b	LBB7_15
LBB7_13:
Ltmp400:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB7_15
; %bb.14:
	mov	x0, x22
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB7_1
LBB7_15:
	mov	x0, x22
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh244, Lloh245
	.loh AdrpAdrp	Lloh242, Lloh244
	.loh AdrpLdr	Lloh242, Lloh243
	.loh AdrpLdr	Lloh248, Lloh249
	.loh AdrpLdr	Lloh246, Lloh247
	.loh AdrpLdr	Lloh262, Lloh263
	.loh AdrpAdrp	Lloh260, Lloh262
	.loh AdrpLdr	Lloh260, Lloh261
	.loh AdrpAdrp	Lloh258, Lloh260
	.loh AdrpLdr	Lloh258, Lloh259
	.loh AdrpAdd	Lloh256, Lloh257
	.loh AdrpLdr	Lloh254, Lloh255
	.loh AdrpAdd	Lloh252, Lloh253
	.loh AdrpLdr	Lloh250, Lloh251
	.loh AdrpAdd	Lloh264, Lloh265
Lfunc_end3:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table7:
Lexception3:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase3-Lttbaseref3
Lttbaseref3:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end3-Lcst_begin3
Lcst_begin3:
	.uleb128 Lfunc_begin3-Lfunc_begin3      ; >> Call Site 1 <<
	.uleb128 Ltmp398-Lfunc_begin3           ;   Call between Lfunc_begin3 and Ltmp398
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp398-Lfunc_begin3           ; >> Call Site 2 <<
	.uleb128 Ltmp399-Ltmp398                ;   Call between Ltmp398 and Ltmp399
	.uleb128 Ltmp400-Lfunc_begin3           ;     jumps to Ltmp400
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp399-Lfunc_begin3           ; >> Call Site 3 <<
	.uleb128 Ltmp401-Ltmp399                ;   Call between Ltmp399 and Ltmp401
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp401-Lfunc_begin3           ; >> Call Site 4 <<
	.uleb128 Ltmp402-Ltmp401                ;   Call between Ltmp401 and Ltmp402
	.uleb128 Ltmp403-Lfunc_begin3           ;     jumps to Ltmp403
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp402-Lfunc_begin3           ; >> Call Site 5 <<
	.uleb128 Ltmp407-Ltmp402                ;   Call between Ltmp402 and Ltmp407
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp407-Lfunc_begin3           ; >> Call Site 6 <<
	.uleb128 Ltmp408-Ltmp407                ;   Call between Ltmp407 and Ltmp408
	.uleb128 Ltmp409-Lfunc_begin3           ;     jumps to Ltmp409
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp408-Lfunc_begin3           ; >> Call Site 7 <<
	.uleb128 Ltmp404-Ltmp408                ;   Call between Ltmp408 and Ltmp404
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp404-Lfunc_begin3           ; >> Call Site 8 <<
	.uleb128 Ltmp405-Ltmp404                ;   Call between Ltmp404 and Ltmp405
	.uleb128 Ltmp406-Lfunc_begin3           ;     jumps to Ltmp406
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp405-Lfunc_begin3           ; >> Call Site 9 <<
	.uleb128 Lfunc_end3-Ltmp405             ;   Call between Ltmp405 and Lfunc_end3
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
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp428:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp428
Lttbase3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __dmReachEnd_block_invoke
___dmReachEnd_block_invoke:             ; @__dmReachEnd_block_invoke
Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception4
; %bb.0:
	pacibsp
	sub	sp, sp, #352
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
Lloh266:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh267:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh268:
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #80]
	ldr	x0, [x0, #32]
	bl	_objc_retain
	mov	x19, x0
Lloh269:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.16@PAGE
Lloh270:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.16@PAGEOFF]
Ltmp410:
	add	x2, sp, #48
	add	x3, sp, #120
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp411:
; %bb.1:
	mov	x21, x0
	cbz	x0, LBB8_12
; %bb.2:
	ldr	x8, [sp, #64]
	ldr	x23, [x8]
	adrp	x24, _OBJC_SELECTOR_REFERENCES_.133@PAGE
Lloh271:
	adrp	x25, _CGAffineTransformIdentity@GOTPAGE
Lloh272:
	ldr	x25, [x25, _CGAffineTransformIdentity@GOTPAGEOFF]
LBB8_3:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB8_4 Depth 2
	mov	x26, #0                         ; =0x0
	ldr	x22, [x24, _OBJC_SELECTOR_REFERENCES_.133@PAGEOFF]
LBB8_4:                                 ;   Parent Loop BB8_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	LBB8_6
; %bb.5:                                ;   in Loop: Header=BB8_4 Depth=2
Ltmp412:
	mov	x0, x19
	bl	_objc_enumerationMutation
Ltmp413:
LBB8_6:                                 ;   in Loop: Header=BB8_4 Depth=2
	ldr	x8, [sp, #56]
	ldr	x0, [x8, x26, lsl #3]
	ldp	q0, q1, [x25]
	stp	q0, q1, [sp]
	ldr	q0, [x25, #32]
	str	q0, [sp, #32]
Ltmp414:
	mov	x2, sp
	mov	x1, x22
	bl	_objc_msgSend
Ltmp415:
LBB8_7:                                 ;   in Loop: Header=BB8_4 Depth=2
	add	x26, x26, #1
	subs	x21, x21, #1
	b.ne	LBB8_4
	b	LBB8_10
LBB8_8:                                 ;   in Loop: Header=BB8_4 Depth=2
Ltmp416:
	cmp	w1, #1
	b.ne	LBB8_17
; %bb.9:                                ;   in Loop: Header=BB8_4 Depth=2
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB8_7
LBB8_10:                                ;   in Loop: Header=BB8_3 Depth=1
Ltmp417:
	add	x2, sp, #48
	add	x3, sp, #120
	mov	x0, x19
	mov	x1, x20
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp418:
; %bb.11:                               ;   in Loop: Header=BB8_3 Depth=1
	mov	x21, x0
	cbnz	x0, LBB8_3
LBB8_12:
Ltmp419:
	mov	x0, x19
	bl	_objc_release
Ltmp420:
; %bb.13:
	ldur	x8, [x29, #-88]
Lloh273:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh274:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh275:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB8_15
; %bb.14:
	ldp	x29, x30, [sp, #336]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #320]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #304]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #288]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #272]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #256]            ; 16-byte Folded Reload
	add	sp, sp, #352
	retab
LBB8_15:
	bl	___stack_chk_fail
LBB8_16:
Ltmp421:
LBB8_17:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh269, Lloh270
	.loh AdrpLdrGotLdr	Lloh266, Lloh267, Lloh268
	.loh AdrpLdrGot	Lloh271, Lloh272
	.loh AdrpLdrGotLdr	Lloh273, Lloh274, Lloh275
Lfunc_end4:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table8:
Lexception4:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase4-Lttbaseref4
Lttbaseref4:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end4-Lcst_begin4
Lcst_begin4:
	.uleb128 Lfunc_begin4-Lfunc_begin4      ; >> Call Site 1 <<
	.uleb128 Ltmp410-Lfunc_begin4           ;   Call between Lfunc_begin4 and Ltmp410
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp410-Lfunc_begin4           ; >> Call Site 2 <<
	.uleb128 Ltmp413-Ltmp410                ;   Call between Ltmp410 and Ltmp413
	.uleb128 Ltmp421-Lfunc_begin4           ;     jumps to Ltmp421
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp414-Lfunc_begin4           ; >> Call Site 3 <<
	.uleb128 Ltmp415-Ltmp414                ;   Call between Ltmp414 and Ltmp415
	.uleb128 Ltmp416-Lfunc_begin4           ;     jumps to Ltmp416
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp415-Lfunc_begin4           ; >> Call Site 4 <<
	.uleb128 Ltmp417-Ltmp415                ;   Call between Ltmp415 and Ltmp417
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp417-Lfunc_begin4           ; >> Call Site 5 <<
	.uleb128 Ltmp420-Ltmp417                ;   Call between Ltmp417 and Ltmp420
	.uleb128 Ltmp421-Lfunc_begin4           ;     jumps to Ltmp421
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp420-Lfunc_begin4           ; >> Call Site 6 <<
	.uleb128 Lfunc_end4-Ltmp420             ;   Call between Ltmp420 and Lfunc_end4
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
Ltmp429:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp429
Lttbase4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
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
	.p2align	2                               ; -- Begin function __dmReachEnd_block_invoke.135
___dmReachEnd_block_invoke.135:         ; @__dmReachEnd_block_invoke.135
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
Lloh276:
	adrp	x8, _dmMoved@PAGE
Lloh277:
	ldr	x0, [x8, _dmMoved@PAGEOFF]
Lloh278:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.14@PAGE
Lloh279:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.14@PAGEOFF]
	bl	_objc_msgSend
	cbz	x0, LBB11_2
; %bb.1:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
LBB11_2:
	ldr	x0, [x19, #32]
Lloh280:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.117@PAGE
Lloh281:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
	mov	w2, #1                          ; =0x1
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp430
	brk	#0xc471
Ltmp430:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh278, Lloh279
	.loh AdrpAdrp	Lloh276, Lloh278
	.loh AdrpLdr	Lloh276, Lloh277
	.loh AdrpLdr	Lloh280, Lloh281
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function dmReachBegin
lCPI12_0:
	.quad	0x416312cfe0000000              ; double 9999999
lCPI12_1:
	.quad	0x3feae147ae147ae1              ; double 0.83999999999999997
lCPI12_2:
	.quad	0xc0f86a0000000000              ; double -1.0E+5
lCPI12_3:
	.quad	0x4091300000000000              ; double 1100
lCPI12_4:
	.quad	0x3fe199999999999a              ; double 0.55000000000000004
lCPI12_5:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
lCPI12_6:
	.quad	0x3fdccccccccccccd              ; double 0.45000000000000001
lCPI12_7:
	.quad	0x3feb851eb851eb85              ; double 0.85999999999999999
lCPI12_8:
	.quad	0x41cdcd6500000000              ; double 1.0E+9
lCPI12_9:
	.quad	0x41fdcd6500000000              ; double 8.0E+9
lCPI12_10:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_dmReachBegin:                          ; @dmReachBegin
	.cfi_startproc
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
	sub	sp, sp, #512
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
	mov	x20, x1
Lloh282:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh283:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh284:
	ldr	x8, [x8]
	stur	x8, [x29, #-160]
	bl	_objc_retain
	mov	x26, x0
Lloh285:
	adrp	x8, _dmMoved@PAGE
Lloh286:
	ldr	x0, [x8, _dmMoved@PAGEOFF]
Lloh287:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.14@PAGE
Lloh288:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.14@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	cbz	x0, LBB12_4
; %bb.1:
	bl	_dmReachEnd
LBB12_2:
	mov	x0, x26
	bl	_objc_release
	ldur	x8, [x29, #-160]
Lloh289:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh290:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh291:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB12_35
; %bb.3:
	add	sp, sp, #512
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
LBB12_4:
	cbz	x26, LBB12_2
; %bb.5:
Lloh292:
	adrp	x0, l_.str.1@PAGE
Lloh293:
	add	x0, x0, l_.str.1@PAGEOFF
Lloh294:
	adrp	x1, l_.str.90@PAGE
Lloh295:
	add	x1, x1, l_.str.90@PAGEOFF
	bl	_rl_pref_bool
	cbz	w0, LBB12_2
; %bb.6:
	str	w20, [sp, #36]                  ; 4-byte Folded Spill
	str	x19, [sp, #40]                  ; 8-byte Folded Spill
Lloh296:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.94@PAGE
Lloh297:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.94@PAGEOFF]
Lloh298:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.96@PAGE
Lloh299:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.96@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #72]                   ; 8-byte Folded Spill
Lloh300:
	adrp	x8, _CGRectZero@GOTPAGE
Lloh301:
	ldr	x8, [x8, _CGRectZero@GOTPAGEOFF]
	ldp	d10, d11, [x8]
	ldp	d8, d9, [x8, #16]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #304]
	stp	q0, q0, [sp, #336]
Lloh302:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.93@PAGE
Lloh303:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.93@PAGEOFF]
	str	x26, [sp, #48]                  ; 8-byte Folded Spill
	mov	x0, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh304:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.16@PAGE
Lloh305:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.16@PAGEOFF]
	add	x2, sp, #304
	add	x3, sp, #368
	str	x1, [sp, #56]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB12_19
; %bb.7:
	mov	x25, x0
	mov	w21, #19794                     ; =0x4d52
	movk	w21, #68, lsl #16
	ldr	x8, [sp, #320]
	ldr	x24, [x8]
Lloh306:
	adrp	x8, lCPI12_0@PAGE
Lloh307:
	ldr	d12, [x8, lCPI12_0@PAGEOFF]
LBB12_8:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB12_9 Depth 2
	mov	x22, #0                         ; =0x0
Lloh308:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh309:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
Lloh310:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.124@PAGE
Lloh311:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.124@PAGEOFF]
Lloh312:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.146@PAGE
Lloh313:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.146@PAGEOFF]
Lloh314:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh315:
	ldr	x8, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
	str	x8, [sp, #64]                   ; 8-byte Folded Spill
Lloh316:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.30@PAGE
Lloh317:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.30@PAGEOFF]
LBB12_9:                                ;   Parent Loop BB12_8 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #320]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB12_11
; %bb.10:                               ;   in Loop: Header=BB12_9 Depth=2
	mov	x0, x23
	bl	_objc_enumerationMutation
LBB12_11:                               ;   in Loop: Header=BB12_9 Depth=2
	ldr	x8, [sp, #312]
	ldr	x19, [x8, x22, lsl #3]
	mov	x0, x19
	mov	x1, x26
	bl	_objc_msgSend
	tbnz	w0, #0, LBB12_17
; %bb.12:                               ;   in Loop: Header=BB12_9 Depth=2
	mov	x0, x19
	mov	x1, x27
	bl	_objc_msgSend
	cmp	x0, x21
	b.eq	LBB12_17
; %bb.13:                               ;   in Loop: Header=BB12_9 Depth=2
	mov	x0, x19
	mov	x1, x28
	bl	_objc_msgSend
	fcmp	d0, d12
	b.ge	LBB12_17
; %bb.14:                               ;   in Loop: Header=BB12_9 Depth=2
	mov.16b	v0, v10
	mov.16b	v1, v11
	mov.16b	v2, v8
	mov.16b	v3, v9
	bl	_CGRectIsEmpty
	cbz	w0, LBB12_16
; %bb.15:                               ;   in Loop: Header=BB12_9 Depth=2
	mov	x0, x19
	ldr	x1, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov.16b	v10, v0
	mov.16b	v11, v1
	mov.16b	v8, v2
	mov.16b	v9, v3
LBB12_16:                               ;   in Loop: Header=BB12_9 Depth=2
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	mov	x1, x20
	mov	x2, x19
	bl	_objc_msgSend
LBB12_17:                               ;   in Loop: Header=BB12_9 Depth=2
	add	x22, x22, #1
	subs	x25, x25, #1
	b.ne	LBB12_9
; %bb.18:                               ;   in Loop: Header=BB12_8 Depth=1
	add	x2, sp, #304
	add	x3, sp, #368
	mov	x0, x23
	ldr	x1, [sp, #56]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x25, x0
	cbnz	x0, LBB12_8
LBB12_19:
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x27, [sp, #40]                  ; 8-byte Folded Reload
	mov	x1, x27
	bl	_objc_msgSend
	ldr	x26, [sp, #48]                  ; 8-byte Folded Reload
	cbz	x0, LBB12_34
; %bb.20:
	fcmp	d8, d9
	b.le	LBB12_22
; %bb.21:
Lloh318:
	adrp	x0, l__unnamed_cfstring_.149@PAGE
Lloh319:
	add	x0, x0, l__unnamed_cfstring_.149@PAGEOFF
	bl	_rl_log
	b	LBB12_34
LBB12_22:
	ldr	w28, [sp, #36]                  ; 4-byte Folded Reload
	cbz	w28, LBB12_24
; %bb.23:
	cmp	w28, #0
	mov	x8, #4639552041121742848        ; =0x4063000000000000
	fmov	d0, x8
	mov	x8, #-4583819995733032960       ; =0xc063000000000000
	fmov	d1, x8
	fcsel	d0, d1, d0, lt
	add	x8, sp, #208
	fmov	d1, #24.00000000
	bl	_CGAffineTransformMakeTranslation
Lloh320:
	adrp	x8, lCPI12_1@PAGE
Lloh321:
	ldr	d12, [x8, lCPI12_1@PAGEOFF]
	add	x8, sp, #256
	add	x0, sp, #208
	mov.16b	v0, v12
	mov.16b	v1, v12
	bl	_CGAffineTransformScale
	fmov	d0, #0.50000000
	fmul	d1, d8, d0
	fmul	d2, d8, d12
	fmul	d0, d2, d0
	fsub	d2, d1, d0
	mov	x8, #4639552041121742848        ; =0x4063000000000000
	fmov	d3, x8
	fadd	d2, d2, d3
	movi.2d	v3, #0000000000000000
	fadd	d0, d1, d0
	mov	x8, #-4583819995733032960       ; =0xc063000000000000
	fmov	d1, x8
	fadd	d0, d0, d1
	fsub	d1, d8, d0
	tst	w28, #0x80000000
	fcsel	d14, d3, d0, eq
	fcsel	d15, d3, d3, eq
	fcsel	d13, d2, d1, eq
	mov.16b	v12, v9
	b	LBB12_25
LBB12_24:
Lloh322:
	adrp	x0, l_.str.1@PAGE
Lloh323:
	add	x0, x0, l_.str.1@PAGEOFF
Lloh324:
	adrp	x1, l_.str.150@PAGE
Lloh325:
	add	x1, x1, l_.str.150@PAGEOFF
	bl	_rl_pref_double
	mov	x8, #4635329916471083008        ; =0x4054000000000000
	fmov	d1, x8
	fcmp	d0, d1
	fmov	d1, #10.00000000
	fccmp	d0, d1, #8, le
	mov	x8, #4630826316843712512        ; =0x4044000000000000
	fmov	d1, x8
	fcsel	d0, d1, d0, mi
	fmul	d0, d9, d0
	mov	x8, #4636737291354636288        ; =0x4059000000000000
	fmov	d1, x8
	fdiv	d0, d0, d1
	frinta	d12, d0
	movi.2d	v14, #0000000000000000
	add	x8, sp, #256
	movi.2d	v0, #0000000000000000
	mov.16b	v1, v12
	bl	_CGAffineTransformMakeTranslation
	movi.2d	v15, #0000000000000000
	mov.16b	v13, v8
LBB12_25:
	adrp	x22, _dmBlack@PAGE
	ldr	x8, [x22, _dmBlack@PAGEOFF]
	adrp	x23, _OBJC_SELECTOR_REFERENCES_.117@PAGE
	cbnz	x8, LBB12_27
; %bb.26:
Lloh326:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.97@PAGE
Lloh327:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.97@PAGEOFF]
	bl	_objc_alloc
Lloh328:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.99@PAGE
Lloh329:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.99@PAGEOFF]
	mov	x2, x26
	bl	_objc_msgSend
	ldr	x8, [x22, _dmBlack@PAGEOFF]
	str	x0, [x22, _dmBlack@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x22, _dmBlack@PAGEOFF]
Lloh330:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.101@PAGE
Lloh331:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.101@PAGEOFF]
Lloh332:
	adrp	x8, lCPI12_2@PAGE
Lloh333:
	ldr	d0, [x8, lCPI12_2@PAGEOFF]
	bl	_objc_msgSend
Lloh334:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.102@PAGE
Lloh335:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.102@PAGEOFF]
Lloh336:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.152@PAGE
Lloh337:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.152@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x22, _dmBlack@PAGEOFF]
Lloh338:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.106@PAGE
Lloh339:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.106@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
	ldr	x0, [x22, _dmBlack@PAGEOFF]
Lloh340:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh341:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
	mov	w2, #19794                      ; =0x4d52
	movk	w2, #68, lsl #16
	bl	_objc_msgSend
	ldr	x0, [x22, _dmBlack@PAGEOFF]
Lloh342:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.154@PAGE
Lloh343:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.154@PAGEOFF]
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	ldr	x0, [x22, _dmBlack@PAGEOFF]
	ldr	x1, [x23, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
	mov	w2, #1                          ; =0x1
	bl	_rl_when_app_gone
LBB12_27:
	adrp	x24, _dmCatcher@PAGE
	ldr	x8, [x24, _dmCatcher@PAGEOFF]
	adrp	x25, _dmArrow@PAGE
	cbnz	x8, LBB12_29
; %bb.28:
Lloh344:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.97@PAGE
Lloh345:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.97@PAGEOFF]
	bl	_objc_alloc
Lloh346:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.99@PAGE
Lloh347:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.99@PAGEOFF]
	mov	x2, x26
	bl	_objc_msgSend
	ldr	x8, [x24, _dmCatcher@PAGEOFF]
	str	x0, [x24, _dmCatcher@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x24, _dmCatcher@PAGEOFF]
Lloh348:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.101@PAGE
Lloh349:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.101@PAGEOFF]
Lloh350:
	adrp	x8, lCPI12_3@PAGE
Lloh351:
	ldr	d0, [x8, lCPI12_3@PAGEOFF]
	bl	_objc_msgSend
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_.102@PAGE
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.102@PAGEOFF]
Lloh352:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.104@PAGE
Lloh353:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.104@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x24, _dmCatcher@PAGEOFF]
Lloh354:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.106@PAGE
Lloh355:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.106@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
	ldr	x0, [x24, _dmCatcher@PAGEOFF]
Lloh356:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh357:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
	mov	w2, #19794                      ; =0x4d52
	movk	w2, #68, lsl #16
	bl	_objc_msgSend
Lloh358:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.109@PAGE
Lloh359:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.109@PAGEOFF]
	bl	_objc_alloc
	ldr	x2, [x24, _dmCatcher@PAGEOFF]
Lloh360:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh361:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
Lloh362:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.111@PAGE
Lloh363:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.111@PAGEOFF]
	bl	_objc_msgSend
	mov	x20, x0
	ldr	x0, [x24, _dmCatcher@PAGEOFF]
Lloh364:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.115@PAGE
Lloh365:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.115@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
Lloh366:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.155@PAGE
Lloh367:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.155@PAGEOFF]
	bl	_objc_alloc
Lloh368:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.157@PAGE
Lloh369:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.157@PAGEOFF]
	movi.2d	v0, #0000000000000000
	movi.2d	v1, #0000000000000000
	fmov	d2, #28.00000000
	fmov	d3, #28.00000000
	bl	_objc_msgSend
	ldr	x8, [x25, _dmArrow@PAGEOFF]
	str	x0, [x25, _dmArrow@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_.102@PAGEOFF]
Lloh370:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.159@PAGE
Lloh371:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.159@PAGEOFF]
Lloh372:
	adrp	x8, lCPI12_4@PAGE
Lloh373:
	ldr	d1, [x8, lCPI12_4@PAGEOFF]
	fmov	d0, #1.00000000
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x25, _dmArrow@PAGEOFF]
Lloh374:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.161@PAGE
Lloh375:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.161@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
	ldr	x0, [x25, _dmArrow@PAGEOFF]
Lloh376:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.163@PAGE
Lloh377:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.163@PAGEOFF]
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	ldr	x0, [x24, _dmCatcher@PAGEOFF]
	ldr	x2, [x25, _dmArrow@PAGEOFF]
Lloh378:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.165@PAGE
Lloh379:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.165@PAGEOFF]
	bl	_objc_msgSend
	ldr	x0, [x24, _dmCatcher@PAGEOFF]
	ldr	x1, [x23, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
	mov	w2, #1                          ; =0x1
	bl	_rl_when_app_gone
	mov	x0, x20
	bl	_objc_release
LBB12_29:
	ldr	x0, [x22, _dmBlack@PAGEOFF]
Lloh380:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh381:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	bl	_objc_release
	adrp	x21, _OBJC_SELECTOR_REFERENCES_.167@PAGE
	cmp	x20, x26
	b.eq	LBB12_31
; %bb.30:
	ldr	x0, [x22, _dmBlack@PAGEOFF]
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.167@PAGEOFF]
	mov	x2, x26
	bl	_objc_msgSend
LBB12_31:
	ldr	x0, [x24, _dmCatcher@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	bl	_objc_release
	cmp	x19, x26
	b.eq	LBB12_33
; %bb.32:
	ldr	x0, [x24, _dmCatcher@PAGEOFF]
	ldr	x1, [x21, _OBJC_SELECTOR_REFERENCES_.167@PAGEOFF]
	mov	x2, x26
	bl	_objc_msgSend
LBB12_33:
	ldr	x0, [x22, _dmBlack@PAGEOFF]
Lloh382:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh383:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
	mov	x1, x19
	mov.16b	v0, v10
	mov.16b	v1, v11
	mov.16b	v2, v8
	mov.16b	v3, v9
	bl	_objc_msgSend
	ldr	x0, [x22, _dmBlack@PAGEOFF]
	ldr	x20, [x23, _OBJC_SELECTOR_REFERENCES_.117@PAGEOFF]
	mov	x1, x20
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	ldr	x0, [x24, _dmCatcher@PAGEOFF]
	mov	x1, x19
	mov.16b	v0, v14
	mov.16b	v1, v15
	mov.16b	v2, v13
	mov.16b	v3, v12
	bl	_objc_msgSend
Lloh384:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.168@PAGE
Lloh385:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.168@PAGEOFF]
Lloh386:
	adrp	x8, l__unnamed_cfstring_.174@PAGE
Lloh387:
	add	x8, x8, l__unnamed_cfstring_.174@PAGEOFF
Lloh388:
	adrp	x9, l__unnamed_cfstring_.177@PAGE
Lloh389:
	add	x9, x9, l__unnamed_cfstring_.177@PAGEOFF
	cmp	w28, #0
	csel	x8, x9, x8, eq
Lloh390:
	adrp	x9, l__unnamed_cfstring_.171@PAGE
Lloh391:
	add	x9, x9, l__unnamed_cfstring_.171@PAGEOFF
	csel	x2, x9, x8, lt
Lloh392:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.179@PAGE
Lloh393:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.179@PAGEOFF]
Lloh394:
	adrp	x8, l__unnamed_cfstring_.196@PAGE
Lloh395:
	add	x8, x8, l__unnamed_cfstring_.196@PAGEOFF
Lloh396:
	adrp	x9, l__unnamed_cfstring_.199@PAGE
Lloh397:
	add	x9, x9, l__unnamed_cfstring_.199@PAGEOFF
	csel	x8, x9, x8, eq
Lloh398:
	adrp	x9, l__unnamed_cfstring_.193@PAGE
Lloh399:
	add	x9, x9, l__unnamed_cfstring_.193@PAGEOFF
	csel	x21, x9, x8, lt
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x25, _dmArrow@PAGEOFF]
Lloh400:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.181@PAGE
Lloh401:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.181@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_release
	fmov	d1, #0.50000000
	fmul	d0, d13, d1
	fmul	d1, d12, d1
	ldr	x0, [x25, _dmArrow@PAGEOFF]
Lloh402:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.183@PAGE
Lloh403:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.183@PAGEOFF]
	bl	_objc_msgSend
	ldr	x0, [x24, _dmCatcher@PAGEOFF]
	mov	x1, x20
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Lloh404:
	adrp	x0, _dmMoved@PAGE
Lloh405:
	add	x0, x0, _dmMoved@PAGEOFF
	ldr	x20, [sp, #72]                  ; 8-byte Folded Reload
	mov	x1, x20
	bl	_objc_storeStrong
Lloh406:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.134@PAGE
Lloh407:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.134@PAGEOFF]
	add	x8, sp, #120
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #120]
Lloh408:
	adrp	x9, lCPI12_5@PAGE
Lloh409:
	ldr	d0, [x9, lCPI12_5@PAGEOFF]
	str	d0, [sp, #128]
	add	x8, x8, #16
	adrp	x16, ___dmReachBegin_block_invoke@PAGE
	add	x16, x16, ___dmReachBegin_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh410:
	adrp	x8, "___block_descriptor_88_e8_32s_e5_v8?0l"@PAGE
Lloh411:
	add	x8, x8, "___block_descriptor_88_e8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #136]
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	str	x0, [sp, #152]
	ldp	q0, q1, [sp, #256]
	stp	q0, q1, [sp, #160]
	ldr	q0, [sp, #288]
	stur	q0, [sp, #192]
Lloh412:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.140@PAGE
Lloh413:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.140@PAGEOFF]
Lloh414:
	adrp	x8, lCPI12_6@PAGE
Lloh415:
	ldr	d0, [x8, lCPI12_6@PAGEOFF]
Lloh416:
	adrp	x8, lCPI12_7@PAGE
Lloh417:
	ldr	d2, [x8, lCPI12_7@PAGEOFF]
	movi.2d	v1, #0000000000000000
	movi.2d	v3, #0000000000000000
	add	x3, sp, #120
	mov	x0, x19
	mov	x2, #0                          ; =0x0
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
	adrp	x8, _dmReachGeneration@PAGE
	ldr	w9, [x8, _dmReachGeneration@PAGEOFF]
	add	w23, w9, #1
	str	w23, [x8, _dmReachGeneration@PAGEOFF]
Lloh418:
	adrp	x1, l_.str.186@PAGE
Lloh419:
	add	x1, x1, l_.str.186@PAGEOFF
Lloh420:
	adrp	x0, l_.str.1@PAGE
Lloh421:
	add	x0, x0, l_.str.1@PAGEOFF
	bl	_rl_pref_double
Lloh422:
	adrp	x8, lCPI12_8@PAGE
Lloh423:
	ldr	d1, [x8, lCPI12_8@PAGEOFF]
	fmul	d1, d0, d1
	fmov	d2, #1.00000000
	fcmp	d0, d2
Lloh424:
	adrp	x8, lCPI12_9@PAGE
Lloh425:
	ldr	d0, [x8, lCPI12_9@PAGEOFF]
	fcsel	d0, d0, d1, mi
	fcvtzs	x1, d0
	mov	x0, #0                          ; =0x0
	bl	_dispatch_time
	mov	x19, x0
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	add	x8, sp, #80
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #80]
Lloh426:
	adrp	x9, lCPI12_10@PAGE
Lloh427:
	ldr	d0, [x9, lCPI12_10@PAGEOFF]
	str	d0, [sp, #88]
	add	x8, x8, #16
	adrp	x16, ___dmReachBegin_block_invoke.187@PAGE
	add	x16, x16, ___dmReachBegin_block_invoke.187@PAGEOFF
	pacia	x16, x8
Lloh428:
	adrp	x8, "___block_descriptor_36_e5_v8?0l"@PAGE
Lloh429:
	add	x8, x8, "___block_descriptor_36_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #96]
	str	w23, [sp, #112]
	add	x0, sp, #80
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x19
	mov	x1, x22
	mov	x2, x23
	bl	_dispatch_after
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x20
	mov	x1, x27
	bl	_objc_msgSend
	stp	d8, d9, [sp, #16]
	stp	x0, x21, [sp]
Lloh430:
	adrp	x0, l__unnamed_cfstring_.190@PAGE
Lloh431:
	add	x0, x0, l__unnamed_cfstring_.190@PAGEOFF
	bl	_rl_log
	ldr	x0, [sp, #152]
	bl	_objc_release
LBB12_34:
	ldr	x0, [sp, #72]                   ; 8-byte Folded Reload
	bl	_objc_release
	b	LBB12_2
LBB12_35:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh287, Lloh288
	.loh AdrpAdrp	Lloh285, Lloh287
	.loh AdrpLdr	Lloh285, Lloh286
	.loh AdrpLdrGotLdr	Lloh282, Lloh283, Lloh284
	.loh AdrpLdrGotLdr	Lloh289, Lloh290, Lloh291
	.loh AdrpAdd	Lloh294, Lloh295
	.loh AdrpAdd	Lloh292, Lloh293
	.loh AdrpLdr	Lloh304, Lloh305
	.loh AdrpLdr	Lloh302, Lloh303
	.loh AdrpLdrGot	Lloh300, Lloh301
	.loh AdrpLdr	Lloh298, Lloh299
	.loh AdrpAdrp	Lloh296, Lloh298
	.loh AdrpLdr	Lloh296, Lloh297
	.loh AdrpLdr	Lloh306, Lloh307
	.loh AdrpLdr	Lloh316, Lloh317
	.loh AdrpLdr	Lloh314, Lloh315
	.loh AdrpAdrp	Lloh312, Lloh314
	.loh AdrpLdr	Lloh312, Lloh313
	.loh AdrpAdrp	Lloh310, Lloh312
	.loh AdrpLdr	Lloh310, Lloh311
	.loh AdrpAdrp	Lloh308, Lloh310
	.loh AdrpLdr	Lloh308, Lloh309
	.loh AdrpAdd	Lloh318, Lloh319
	.loh AdrpLdr	Lloh320, Lloh321
	.loh AdrpAdd	Lloh324, Lloh325
	.loh AdrpAdd	Lloh322, Lloh323
	.loh AdrpLdr	Lloh342, Lloh343
	.loh AdrpLdr	Lloh340, Lloh341
	.loh AdrpLdr	Lloh338, Lloh339
	.loh AdrpLdr	Lloh336, Lloh337
	.loh AdrpAdrp	Lloh334, Lloh336
	.loh AdrpLdr	Lloh334, Lloh335
	.loh AdrpLdr	Lloh332, Lloh333
	.loh AdrpAdrp	Lloh330, Lloh332
	.loh AdrpLdr	Lloh330, Lloh331
	.loh AdrpLdr	Lloh328, Lloh329
	.loh AdrpLdr	Lloh326, Lloh327
	.loh AdrpLdr	Lloh378, Lloh379
	.loh AdrpLdr	Lloh376, Lloh377
	.loh AdrpLdr	Lloh374, Lloh375
	.loh AdrpLdr	Lloh372, Lloh373
	.loh AdrpAdrp	Lloh370, Lloh372
	.loh AdrpLdr	Lloh370, Lloh371
	.loh AdrpLdr	Lloh368, Lloh369
	.loh AdrpLdr	Lloh366, Lloh367
	.loh AdrpLdr	Lloh364, Lloh365
	.loh AdrpLdr	Lloh362, Lloh363
	.loh AdrpAdrp	Lloh360, Lloh362
	.loh AdrpLdr	Lloh360, Lloh361
	.loh AdrpLdr	Lloh358, Lloh359
	.loh AdrpLdr	Lloh356, Lloh357
	.loh AdrpLdr	Lloh354, Lloh355
	.loh AdrpLdr	Lloh352, Lloh353
	.loh AdrpLdr	Lloh350, Lloh351
	.loh AdrpAdrp	Lloh348, Lloh350
	.loh AdrpLdr	Lloh348, Lloh349
	.loh AdrpLdr	Lloh346, Lloh347
	.loh AdrpLdr	Lloh344, Lloh345
	.loh AdrpLdr	Lloh380, Lloh381
	.loh AdrpAdd	Lloh430, Lloh431
	.loh AdrpAdd	Lloh428, Lloh429
	.loh AdrpLdr	Lloh426, Lloh427
	.loh AdrpLdr	Lloh424, Lloh425
	.loh AdrpAdrp	Lloh422, Lloh424
	.loh AdrpLdr	Lloh422, Lloh423
	.loh AdrpAdd	Lloh420, Lloh421
	.loh AdrpAdd	Lloh418, Lloh419
	.loh AdrpLdr	Lloh416, Lloh417
	.loh AdrpAdrp	Lloh414, Lloh416
	.loh AdrpLdr	Lloh414, Lloh415
	.loh AdrpAdrp	Lloh412, Lloh414
	.loh AdrpLdr	Lloh412, Lloh413
	.loh AdrpAdd	Lloh410, Lloh411
	.loh AdrpLdr	Lloh408, Lloh409
	.loh AdrpLdr	Lloh406, Lloh407
	.loh AdrpAdd	Lloh404, Lloh405
	.loh AdrpLdr	Lloh402, Lloh403
	.loh AdrpLdr	Lloh400, Lloh401
	.loh AdrpAdd	Lloh398, Lloh399
	.loh AdrpAdd	Lloh396, Lloh397
	.loh AdrpAdd	Lloh394, Lloh395
	.loh AdrpAdrp	Lloh392, Lloh394
	.loh AdrpLdr	Lloh392, Lloh393
	.loh AdrpAdd	Lloh390, Lloh391
	.loh AdrpAdd	Lloh388, Lloh389
	.loh AdrpAdd	Lloh386, Lloh387
	.loh AdrpAdrp	Lloh384, Lloh386
	.loh AdrpLdr	Lloh384, Lloh385
	.loh AdrpLdr	Lloh382, Lloh383
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __dmReachBegin_block_invoke
___dmReachBegin_block_invoke:           ; @__dmReachBegin_block_invoke
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #352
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
	mov	x19, x0
Lloh432:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh433:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh434:
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #80]
	ldr	x0, [x0, #32]
	bl	_objc_retain
	mov	x20, x0
Lloh435:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.16@PAGE
Lloh436:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.16@PAGEOFF]
	add	x2, sp, #48
	add	x3, sp, #120
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB13_7
; %bb.1:
	mov	x22, x0
	ldr	x8, [sp, #64]
	ldr	x24, [x8]
	adrp	x25, _OBJC_SELECTOR_REFERENCES_.133@PAGE
LBB13_2:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB13_3 Depth 2
	mov	x26, #0                         ; =0x0
	ldr	x23, [x25, _OBJC_SELECTOR_REFERENCES_.133@PAGEOFF]
LBB13_3:                                ;   Parent Loop BB13_2 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #64]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB13_5
; %bb.4:                                ;   in Loop: Header=BB13_3 Depth=2
	mov	x0, x20
	bl	_objc_enumerationMutation
LBB13_5:                                ;   in Loop: Header=BB13_3 Depth=2
	ldr	x8, [sp, #56]
	ldr	x0, [x8, x26, lsl #3]
	ldur	q0, [x19, #40]
	ldur	q1, [x19, #56]
	stp	q0, q1, [sp]
	ldur	q0, [x19, #72]
	str	q0, [sp, #32]
	mov	x2, sp
	mov	x1, x23
	bl	_objc_msgSend
	add	x26, x26, #1
	subs	x22, x22, #1
	b.ne	LBB13_3
; %bb.6:                                ;   in Loop: Header=BB13_2 Depth=1
	add	x2, sp, #48
	add	x3, sp, #120
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x22, x0
	cbnz	x0, LBB13_2
LBB13_7:
	mov	x0, x20
	bl	_objc_release
	ldur	x8, [x29, #-88]
Lloh437:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh438:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh439:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB13_9
; %bb.8:
	ldp	x29, x30, [sp, #336]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #320]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #304]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #288]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #272]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #256]            ; 16-byte Folded Reload
	add	sp, sp, #352
	retab
LBB13_9:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh435, Lloh436
	.loh AdrpLdrGotLdr	Lloh432, Lloh433, Lloh434
	.loh AdrpLdrGotLdr	Lloh437, Lloh438, Lloh439
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __dmReachBegin_block_invoke.187
___dmReachBegin_block_invoke.187:       ; @__dmReachBegin_block_invoke.187
	.cfi_startproc
; %bb.0:
	ldr	w8, [x0, #32]
Lloh440:
	adrp	x9, _dmReachGeneration@PAGE
Lloh441:
	ldr	w9, [x9, _dmReachGeneration@PAGEOFF]
	cmp	w8, w9
	b.ne	LBB14_2
; %bb.1:
	b	_dmReachEnd
LBB14_2:
	ret
	.loh AdrpLdr	Lloh440, Lloh441
	.cfi_endproc
                                        ; -- End function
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

.zerofill __DATA,__bss,_dmStockInsets,8,3 ; @dmStockInsets
.zerofill __DATA,__bss,_dmStrips,8,3    ; @dmStrips
.zerofill __DATA,__bss,_dmTimer,8,3     ; @dmTimer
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
	.quad	____logosLocalCtor_a8ff4d33_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.1:                               ; @.str.1
	.asciz	"DuoMirror"

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.3
___block_literal_global.3:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	____logosLocalCtor_a8ff4d33_block_invoke_2@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__cstring,cstring_literals
l_.str.4:                               ; @.str.4
	.asciz	"UIWindow"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.5:                ; @OBJC_METH_VAR_NAME_.5
	.asciz	"dm_reachTapped:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.6
_OBJC_SELECTOR_REFERENCES_.6:
	.quad	l_OBJC_METH_VAR_NAME_.5

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.8:                ; @OBJC_METH_VAR_NAME_.8
	.asciz	"dm_reachEdgeTapped:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.9
_OBJC_SELECTOR_REFERENCES_.9:
	.quad	l_OBJC_METH_VAR_NAME_.8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.11:               ; @OBJC_METH_VAR_NAME_.11
	.asciz	"dm_reachGo:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.12
_OBJC_SELECTOR_REFERENCES_.12:
	.quad	l_OBJC_METH_VAR_NAME_.11

.zerofill __DATA,__bss,_dmDocks,8,3     ; @dmDocks
.zerofill __DATA,__bss,_dmRoots,8,3     ; @dmRoots
.zerofill __DATA,__bss,_dmStatus,8,3    ; @dmStatus
.zerofill __DATA,__bss,_dmMoved,8,3     ; @dmMoved
.zerofill __DATA,__bss,_dmCatcher,8,3   ; @dmCatcher
.zerofill __DATA,__bss,_dmArrow,8,3     ; @dmArrow
.zerofill __DATA,__bss,_dmBlack,8,3     ; @dmBlack
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.13:               ; @OBJC_METH_VAR_NAME_.13
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.14
_OBJC_SELECTOR_REFERENCES_.14:
	.quad	l_OBJC_METH_VAR_NAME_.13

.zerofill __DATA,__bss,_dmSearched,8,3  ; @dmSearched
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.15:               ; @OBJC_METH_VAR_NAME_.15
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.16
_OBJC_SELECTOR_REFERENCES_.16:
	.quad	l_OBJC_METH_VAR_NAME_.15

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.17:               ; @OBJC_METH_VAR_NAME_.17
	.asciz	"window"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.18
_OBJC_SELECTOR_REFERENCES_.18:
	.quad	l_OBJC_METH_VAR_NAME_.17

	.section	__TEXT,__cstring,cstring_literals
l_.str.19:                              ; @.str.19
	.asciz	"SBFloatingDockView"

l_.str.20:                              ; @.str.20
	.asciz	"SBRootFolderView"

l_.str.21:                              ; @.str.21
	.asciz	"STUIStatusBarForegroundView"

l_.str.22:                              ; @.str.22
	.asciz	"[DuoMirror] found %lu dock(s), %lu home screen(s), %lu status cluster(s)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.22
	.quad	72                              ; 0x48

	.section	__TEXT,__cstring,cstring_literals
l_.str.23:                              ; @.str.23
	.asciz	"leftHanded"

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.24"
_OBJC_CLASSLIST_REFERENCES_$_.24:
	.quad	_OBJC_CLASS_$_NSMutableSet

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.25:               ; @OBJC_METH_VAR_NAME_.25
	.asciz	"set"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.26
_OBJC_SELECTOR_REFERENCES_.26:
	.quad	l_OBJC_METH_VAR_NAME_.25

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.27:               ; @OBJC_METH_VAR_NAME_.27
	.asciz	"windowScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.28
_OBJC_SELECTOR_REFERENCES_.28:
	.quad	l_OBJC_METH_VAR_NAME_.27

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.29:               ; @OBJC_METH_VAR_NAME_.29
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.30
_OBJC_SELECTOR_REFERENCES_.30:
	.quad	l_OBJC_METH_VAR_NAME_.29

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.31:               ; @OBJC_METH_VAR_NAME_.31
	.asciz	"floatingDockController"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.32
_OBJC_SELECTOR_REFERENCES_.32:
	.quad	l_OBJC_METH_VAR_NAME_.31

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.33:               ; @OBJC_METH_VAR_NAME_.33
	.asciz	"dockEdge"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.34
_OBJC_SELECTOR_REFERENCES_.34:
	.quad	l_OBJC_METH_VAR_NAME_.33

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.35:               ; @OBJC_METH_VAR_NAME_.35
	.asciz	"setDockEdge:animated:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.36
_OBJC_SELECTOR_REFERENCES_.36:
	.quad	l_OBJC_METH_VAR_NAME_.35

	.section	__TEXT,__cstring,cstring_literals
l_.str.38:                              ; @.str.38
	.asciz	"[DuoMirror] dock edge %lu -> %lu"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.39
l__unnamed_cfstring_.39:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.38
	.quad	32                              ; 0x20

	.section	__TEXT,__cstring,cstring_literals
l_.str.41:                              ; @.str.41
	.asciz	"[DuoMirror] dock: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.42
l__unnamed_cfstring_.42:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.41
	.quad	20                              ; 0x14

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.43:               ; @OBJC_METH_VAR_NAME_.43
	.asciz	"setDockEdge:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.44
_OBJC_SELECTOR_REFERENCES_.44:
	.quad	l_OBJC_METH_VAR_NAME_.43

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.45:               ; @OBJC_METH_VAR_NAME_.45
	.asciz	"setNeedsLayout"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.46
_OBJC_SELECTOR_REFERENCES_.46:
	.quad	l_OBJC_METH_VAR_NAME_.45

	.section	__TEXT,__cstring,cstring_literals
l_.str.48:                              ; @.str.48
	.asciz	"[DuoMirror] home screen: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.49
l__unnamed_cfstring_.49:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.48
	.quad	27                              ; 0x1b

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.50:               ; @OBJC_METH_VAR_NAME_.50
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.51
_OBJC_SELECTOR_REFERENCES_.51:
	.quad	l_OBJC_METH_VAR_NAME_.50

	.section	__TEXT,__cstring,cstring_literals
l_.str.52:                              ; @.str.52
	.asciz	"moveGrid"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.53:               ; @OBJC_METH_VAR_NAME_.53
	.asciz	"iconListViews"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.54
_OBJC_SELECTOR_REFERENCES_.54:
	.quad	l_OBJC_METH_VAR_NAME_.53

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.55:               ; @OBJC_METH_VAR_NAME_.55
	.asciz	"layout"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.56
_OBJC_SELECTOR_REFERENCES_.56:
	.quad	l_OBJC_METH_VAR_NAME_.55

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.57:               ; @OBJC_METH_VAR_NAME_.57
	.asciz	"layoutConfiguration"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.58
_OBJC_SELECTOR_REFERENCES_.58:
	.quad	l_OBJC_METH_VAR_NAME_.57

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.59"
_OBJC_CLASSLIST_REFERENCES_$_.59:
	.quad	_OBJC_CLASS_$_NSValue

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.60:               ; @OBJC_METH_VAR_NAME_.60
	.asciz	"valueWithNonretainedObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.61
_OBJC_SELECTOR_REFERENCES_.61:
	.quad	l_OBJC_METH_VAR_NAME_.60

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.62:               ; @OBJC_METH_VAR_NAME_.62
	.asciz	"containsObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.63
_OBJC_SELECTOR_REFERENCES_.63:
	.quad	l_OBJC_METH_VAR_NAME_.62

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.64:               ; @OBJC_METH_VAR_NAME_.64
	.asciz	"portraitLayoutInsets"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.65
_OBJC_SELECTOR_REFERENCES_.65:
	.quad	l_OBJC_METH_VAR_NAME_.64

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.66:               ; @OBJC_METH_VAR_NAME_.66
	.asciz	"objectForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.67
_OBJC_SELECTOR_REFERENCES_.67:
	.quad	l_OBJC_METH_VAR_NAME_.66

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.68:               ; @OBJC_METH_VAR_NAME_.68
	.asciz	"valueWithUIEdgeInsets:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.69
_OBJC_SELECTOR_REFERENCES_.69:
	.quad	l_OBJC_METH_VAR_NAME_.68

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.70:               ; @OBJC_METH_VAR_NAME_.70
	.asciz	"setObject:forKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.71
_OBJC_SELECTOR_REFERENCES_.71:
	.quad	l_OBJC_METH_VAR_NAME_.70

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.72:               ; @OBJC_METH_VAR_NAME_.72
	.asciz	"UIEdgeInsetsValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.73
_OBJC_SELECTOR_REFERENCES_.73:
	.quad	l_OBJC_METH_VAR_NAME_.72

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.74:               ; @OBJC_METH_VAR_NAME_.74
	.asciz	"setPortraitLayoutInsets:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.75
_OBJC_SELECTOR_REFERENCES_.75:
	.quad	l_OBJC_METH_VAR_NAME_.74

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.76:               ; @OBJC_METH_VAR_NAME_.76
	.asciz	"setIconsNeedLayout"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.77
_OBJC_SELECTOR_REFERENCES_.77:
	.quad	l_OBJC_METH_VAR_NAME_.76

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.78:               ; @OBJC_METH_VAR_NAME_.78
	.asciz	"layoutIconsNow"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.79
_OBJC_SELECTOR_REFERENCES_.79:
	.quad	l_OBJC_METH_VAR_NAME_.78

	.section	__TEXT,__cstring,cstring_literals
l_.str.81:                              ; @.str.81
	.asciz	"[DuoMirror] grid insets {%.0f, %.0f, %.0f, %.0f} -> {%.0f, %.0f, %.0f, %.0f}"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.82
l__unnamed_cfstring_.82:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.81
	.quad	76                              ; 0x4c

	.section	__TEXT,__cstring,cstring_literals
l_.str.84:                              ; @.str.84
	.asciz	"[DuoMirror] grid: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.85
l__unnamed_cfstring_.85:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.84
	.quad	20                              ; 0x14

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.86:               ; @OBJC_METH_VAR_NAME_.86
	.asciz	"isHidden"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.87
_OBJC_SELECTOR_REFERENCES_.87:
	.quad	l_OBJC_METH_VAR_NAME_.86

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.88:               ; @OBJC_METH_VAR_NAME_.88
	.asciz	"convertRect:toView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.89
_OBJC_SELECTOR_REFERENCES_.89:
	.quad	l_OBJC_METH_VAR_NAME_.88

	.section	__TEXT,__cstring,cstring_literals
l_.str.90:                              ; @.str.90
	.asciz	"reach"

l_.str.91:                              ; @.str.91
	.asciz	"reachEdge"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.92:               ; @OBJC_METH_VAR_NAME_.92
	.asciz	"windows"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.93
_OBJC_SELECTOR_REFERENCES_.93:
	.quad	l_OBJC_METH_VAR_NAME_.92

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.94"
_OBJC_CLASSLIST_REFERENCES_$_.94:
	.quad	_OBJC_CLASS_$_NSMutableArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.95:               ; @OBJC_METH_VAR_NAME_.95
	.asciz	"array"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.96
_OBJC_SELECTOR_REFERENCES_.96:
	.quad	l_OBJC_METH_VAR_NAME_.95

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.97"
_OBJC_CLASSLIST_REFERENCES_$_.97:
	.quad	_OBJC_CLASS_$_UIWindow

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.98:               ; @OBJC_METH_VAR_NAME_.98
	.asciz	"initWithWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.99
_OBJC_SELECTOR_REFERENCES_.99:
	.quad	l_OBJC_METH_VAR_NAME_.98

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.100:              ; @OBJC_METH_VAR_NAME_.100
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.101
_OBJC_SELECTOR_REFERENCES_.101:
	.quad	l_OBJC_METH_VAR_NAME_.100

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.102"
_OBJC_CLASSLIST_REFERENCES_$_.102:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.103:              ; @OBJC_METH_VAR_NAME_.103
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.104
_OBJC_SELECTOR_REFERENCES_.104:
	.quad	l_OBJC_METH_VAR_NAME_.103

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.105:              ; @OBJC_METH_VAR_NAME_.105
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.106
_OBJC_SELECTOR_REFERENCES_.106:
	.quad	l_OBJC_METH_VAR_NAME_.105

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.107:              ; @OBJC_METH_VAR_NAME_.107
	.asciz	"setTag:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.108
_OBJC_SELECTOR_REFERENCES_.108:
	.quad	l_OBJC_METH_VAR_NAME_.107

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.109"
_OBJC_CLASSLIST_REFERENCES_$_.109:
	.quad	_OBJC_CLASS_$_UITapGestureRecognizer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.110:              ; @OBJC_METH_VAR_NAME_.110
	.asciz	"initWithTarget:action:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.111
_OBJC_SELECTOR_REFERENCES_.111:
	.quad	l_OBJC_METH_VAR_NAME_.110

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.112:              ; @OBJC_METH_VAR_NAME_.112
	.asciz	"setNumberOfTapsRequired:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.113
_OBJC_SELECTOR_REFERENCES_.113:
	.quad	l_OBJC_METH_VAR_NAME_.112

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.114:              ; @OBJC_METH_VAR_NAME_.114
	.asciz	"addGestureRecognizer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.115
_OBJC_SELECTOR_REFERENCES_.115:
	.quad	l_OBJC_METH_VAR_NAME_.114

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.116:              ; @OBJC_METH_VAR_NAME_.116
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.117
_OBJC_SELECTOR_REFERENCES_.117:
	.quad	l_OBJC_METH_VAR_NAME_.116

	.section	__TEXT,__cstring,cstring_literals
l_.str.119:                             ; @.str.119
	.asciz	"[DuoMirror] Reachability: two taps on a side edge of the %.0f x %.0f screen"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.120
l__unnamed_cfstring_.120:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.119
	.quad	75                              ; 0x4b

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.121:              ; @OBJC_METH_VAR_NAME_.121
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.122
_OBJC_SELECTOR_REFERENCES_.122:
	.quad	l_OBJC_METH_VAR_NAME_.121

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.123:              ; @OBJC_METH_VAR_NAME_.123
	.asciz	"tag"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.124
_OBJC_SELECTOR_REFERENCES_.124:
	.quad	l_OBJC_METH_VAR_NAME_.123

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.125:              ; @OBJC_METH_VAR_NAME_.125
	.asciz	"frame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.126
_OBJC_SELECTOR_REFERENCES_.126:
	.quad	l_OBJC_METH_VAR_NAME_.125

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.127:              ; @OBJC_METH_VAR_NAME_.127
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.128
_OBJC_SELECTOR_REFERENCES_.128:
	.quad	l_OBJC_METH_VAR_NAME_.127

	.section	__TEXT,__cstring,cstring_literals
l_.str.130:                             ; @.str.130
	.asciz	"[DuoMirror] reachability: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.131
l__unnamed_cfstring_.131:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.130
	.quad	28                              ; 0x1c

.zerofill __DATA,__bss,_dmReachGeneration,4,2 ; @dmReachGeneration
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.132:              ; @OBJC_METH_VAR_NAME_.132
	.asciz	"setTransform:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.133
_OBJC_SELECTOR_REFERENCES_.133:
	.quad	l_OBJC_METH_VAR_NAME_.132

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

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.134"
_OBJC_CLASSLIST_REFERENCES_$_.134:
	.quad	_OBJC_CLASS_$_UIView

	.section	__TEXT,__cstring,cstring_literals
l_.str.136:                             ; @.str.136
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
	.quad	l_.str.136
	.quad	256                             ; 0x100

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.139:              ; @OBJC_METH_VAR_NAME_.139
	.asciz	"animateWithDuration:delay:usingSpringWithDamping:initialSpringVelocity:options:animations:completion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.140
_OBJC_SELECTOR_REFERENCES_.140:
	.quad	l_OBJC_METH_VAR_NAME_.139

	.section	__TEXT,__cstring,cstring_literals
l_.str.142:                             ; @.str.142
	.asciz	"[DuoMirror] Reachability: back"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.143
l__unnamed_cfstring_.143:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.142
	.quad	30                              ; 0x1e

	.section	__TEXT,__cstring,cstring_literals
l_.str.144:                             ; @.str.144
	.asciz	"reachStyle"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.145:              ; @OBJC_METH_VAR_NAME_.145
	.asciz	"windowLevel"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.146
_OBJC_SELECTOR_REFERENCES_.146:
	.quad	l_OBJC_METH_VAR_NAME_.145

	.section	__TEXT,__cstring,cstring_literals
l_.str.148:                             ; @.str.148
	.asciz	"[DuoMirror] Reachability: not on the wide display (as in iOS 27.3)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.149
l__unnamed_cfstring_.149:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.148
	.quad	66                              ; 0x42

	.section	__TEXT,__cstring,cstring_literals
l_.str.150:                             ; @.str.150
	.asciz	"reachAmount"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.151:              ; @OBJC_METH_VAR_NAME_.151
	.asciz	"blackColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.152
_OBJC_SELECTOR_REFERENCES_.152:
	.quad	l_OBJC_METH_VAR_NAME_.151

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.153:              ; @OBJC_METH_VAR_NAME_.153
	.asciz	"setUserInteractionEnabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.154
_OBJC_SELECTOR_REFERENCES_.154:
	.quad	l_OBJC_METH_VAR_NAME_.153

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.155"
_OBJC_CLASSLIST_REFERENCES_$_.155:
	.quad	_OBJC_CLASS_$_UIImageView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.156:              ; @OBJC_METH_VAR_NAME_.156
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.157
_OBJC_SELECTOR_REFERENCES_.157:
	.quad	l_OBJC_METH_VAR_NAME_.156

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.158:              ; @OBJC_METH_VAR_NAME_.158
	.asciz	"colorWithWhite:alpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.159
_OBJC_SELECTOR_REFERENCES_.159:
	.quad	l_OBJC_METH_VAR_NAME_.158

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.160:              ; @OBJC_METH_VAR_NAME_.160
	.asciz	"setTintColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.161
_OBJC_SELECTOR_REFERENCES_.161:
	.quad	l_OBJC_METH_VAR_NAME_.160

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.162:              ; @OBJC_METH_VAR_NAME_.162
	.asciz	"setContentMode:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.163
_OBJC_SELECTOR_REFERENCES_.163:
	.quad	l_OBJC_METH_VAR_NAME_.162

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.164:              ; @OBJC_METH_VAR_NAME_.164
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.165
_OBJC_SELECTOR_REFERENCES_.165:
	.quad	l_OBJC_METH_VAR_NAME_.164

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.166:              ; @OBJC_METH_VAR_NAME_.166
	.asciz	"setWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.167
_OBJC_SELECTOR_REFERENCES_.167:
	.quad	l_OBJC_METH_VAR_NAME_.166

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.168"
_OBJC_CLASSLIST_REFERENCES_$_.168:
	.quad	_OBJC_CLASS_$_UIImage

	.section	__TEXT,__cstring,cstring_literals
l_.str.170:                             ; @.str.170
	.asciz	"chevron.right"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.171
l__unnamed_cfstring_.171:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.170
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.173:                             ; @.str.173
	.asciz	"chevron.left"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.174
l__unnamed_cfstring_.174:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.173
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.176:                             ; @.str.176
	.asciz	"chevron.up"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.177
l__unnamed_cfstring_.177:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.176
	.quad	10                              ; 0xa

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.178:              ; @OBJC_METH_VAR_NAME_.178
	.asciz	"systemImageNamed:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.179
_OBJC_SELECTOR_REFERENCES_.179:
	.quad	l_OBJC_METH_VAR_NAME_.178

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.180:              ; @OBJC_METH_VAR_NAME_.180
	.asciz	"setImage:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.181
_OBJC_SELECTOR_REFERENCES_.181:
	.quad	l_OBJC_METH_VAR_NAME_.180

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.182:              ; @OBJC_METH_VAR_NAME_.182
	.asciz	"setCenter:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.183
_OBJC_SELECTOR_REFERENCES_.183:
	.quad	l_OBJC_METH_VAR_NAME_.182

	.private_extern	"___block_descriptor_88_e8_32s_e5_v8?0l" ; @"__block_descriptor_88_e8_32s_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_88_e8_32s_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_88_e8_32s_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_88_e8_32s_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	88                              ; 0x58
	.quad	___copy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s@AUTH(ia,0,addr)
	.quad	l_.str
	.quad	256                             ; 0x100

	.section	__TEXT,__cstring,cstring_literals
l_.str.186:                             ; @.str.186
	.asciz	"reachTimeout"

l_OBJC_LAYOUT_BITMAP_:                  ; @OBJC_LAYOUT_BITMAP_
	.space	1

	.private_extern	"___block_descriptor_36_e5_v8?0l" ; @"__block_descriptor_36_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_36_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_36_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_36_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	36                              ; 0x24
	.quad	l_.str
	.quad	l_OBJC_LAYOUT_BITMAP_

	.section	__TEXT,__cstring,cstring_literals
l_.str.189:                             ; @.str.189
	.asciz	"[DuoMirror] Reachability: %lu window(s) moved %@ on a %.0f x %.0f screen"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.190
l__unnamed_cfstring_.190:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.189
	.quad	72                              ; 0x48

	.section	__TEXT,__cstring,cstring_literals
l_.str.192:                             ; @.str.192
	.asciz	"to the left"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.193
l__unnamed_cfstring_.193:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.192
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.195:                             ; @.str.195
	.asciz	"to the right"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.196
l__unnamed_cfstring_.196:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.195
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.198:                             ; @.str.198
	.asciz	"down"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.199
l__unnamed_cfstring_.199:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.198
	.quad	4                               ; 0x4

	.section	__DATA,__rl_ctors,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_tweak_name
	.quad	__logosLocalCtor_a8ff4d33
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
l_rl_tweak_name:
	.asciz	"DuoMirror"
.subsections_via_symbols
