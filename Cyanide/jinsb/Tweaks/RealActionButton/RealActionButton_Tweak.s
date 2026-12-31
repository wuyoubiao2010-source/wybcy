	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
                                        ; Start of file scope inline assembly


                                        ; End of file scope inline assembly
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _logosLocalCtor_55758052
__logosLocalCtor_55758052:              ; @_logosLocalCtor_55758052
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
Lloh0:
	adrp	x0, l_.str@PAGE
Lloh1:
	add	x0, x0, l_.str@PAGEOFF
	bl	_rl_getClass
	mov	x19, x0
Lloh2:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh3:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Lloh4:
	adrp	x3, __logos_orig$_ungrouped$SBActionHardwareButton$performActionsForButtonDown$@PAGE
Lloh5:
	add	x3, x3, __logos_orig$_ungrouped$SBActionHardwareButton$performActionsForButtonDown$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBActionHardwareButton$performActionsForButtonDown$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBActionHardwareButton$performActionsForButtonDown$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Lloh6:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh7:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
Lloh8:
	adrp	x3, __logos_orig$_ungrouped$SBActionHardwareButton$performActionsForButtonUp$@PAGE
Lloh9:
	add	x3, x3, __logos_orig$_ungrouped$SBActionHardwareButton$performActionsForButtonUp$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBActionHardwareButton$performActionsForButtonUp$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBActionHardwareButton$performActionsForButtonUp$@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x19
	bl	_MSHookMessageEx
Lloh10:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.4@PAGE
Lloh11:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.4@PAGEOFF]
Lloh12:
	adrp	x3, __logos_orig$_ungrouped$SBActionHardwareButton$performActionsForButtonLongPress$@PAGE
Lloh13:
	add	x3, x3, __logos_orig$_ungrouped$SBActionHardwareButton$performActionsForButtonLongPress$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBActionHardwareButton$performActionsForButtonLongPress$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBActionHardwareButton$performActionsForButtonLongPress$@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp65
	brk	#0xc471
Ltmp65:
	b	_MSHookMessageEx
	.loh AdrpAdd	Lloh12, Lloh13
	.loh AdrpLdr	Lloh10, Lloh11
	.loh AdrpAdd	Lloh8, Lloh9
	.loh AdrpLdr	Lloh6, Lloh7
	.loh AdrpAdd	Lloh4, Lloh5
	.loh AdrpLdr	Lloh2, Lloh3
	.loh AdrpAdd	Lloh0, Lloh1
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBActionHardwareButton$performActionsForButtonDown$
__logos_method$_ungrouped$SBActionHardwareButton$performActionsForButtonDown$: ; @"_logos_method$_ungrouped$SBActionHardwareButton$performActionsForButtonDown$"
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception0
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
	mov	x21, x2
	mov	x22, x1
	mov	x20, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	adrp	x8, _rabReplaying@PAGE
	ldrb	w8, [x8, _rabReplaying@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB1_2
; %bb.1:
Lloh14:
	adrp	x8, __logos_orig$_ungrouped$SBActionHardwareButton$performActionsForButtonDown$@PAGE
Lloh15:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBActionHardwareButton$performActionsForButtonDown$@PAGEOFF]
	mov	x0, x20
	mov	x1, x22
	mov	x2, x19
	blraaz	x8
	b	LBB1_8
LBB1_2:
Lloh16:
	adrp	x0, _rabButton@PAGE
Lloh17:
	add	x0, x0, _rabButton@PAGEOFF
	mov	x1, x20
	bl	_objc_storeStrong
Lloh18:
	adrp	x0, _rabDown@PAGE
Lloh19:
	add	x0, x0, _rabDown@PAGEOFF
	mov	x1, x21
	bl	_objc_storeStrong
Lloh20:
	adrp	x8, _rabHolding@PAGE
	strb	wzr, [x8, _rabHolding@PAGEOFF]
Lloh21:
	adrp	x8, _rabSetUp@PAGE
	ldrb	w9, [x8, _rabSetUp@PAGEOFF]
	tbnz	w9, #0, LBB1_8
; %bb.3:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _rabSetUp@PAGEOFF]
Ltmp0:
	mov	x0, x20
	bl	_rl_object_getClass
Ltmp1:
; %bb.4:
Ltmp2:
Lloh22:
	adrp	x1, l_.str.5@PAGE
Lloh23:
	add	x1, x1, l_.str.5@PAGEOFF
	bl	_rl_class_getInstanceVariable
	mov	x1, x0
Ltmp3:
; %bb.5:
Ltmp4:
	mov	x0, x20
	bl	_rl_object_getIvar
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp5:
; %bb.6:
	mov	x20, x0
Lloh24:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.7@PAGE
Lloh25:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.7@PAGEOFF]
Ltmp6:
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp7:
; %bb.7:
	mov	x0, x20
	bl	_objc_release
LBB1_8:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp66
	brk	#0xc471
Ltmp66:
	b	_objc_release
LBB1_9:
Ltmp8:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB1_13
; %bb.10:
	mov	x0, x20
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Ltmp9:
	str	x0, [sp]
Lloh26:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh27:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	bl	_rl_log
Ltmp10:
; %bb.11:
	mov	x0, x20
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB1_8
LBB1_12:
Ltmp11:
	mov	x20, x0
	bl	_objc_end_catch
LBB1_13:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh14, Lloh15
	.loh AdrpAdrp	Lloh20, Lloh21
	.loh AdrpAdd	Lloh18, Lloh19
	.loh AdrpAdd	Lloh16, Lloh17
	.loh AdrpAdd	Lloh22, Lloh23
	.loh AdrpLdr	Lloh24, Lloh25
	.loh AdrpAdd	Lloh26, Lloh27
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
	.uleb128 Ltmp7-Ltmp0                    ;   Call between Ltmp0 and Ltmp7
	.uleb128 Ltmp8-Lfunc_begin0             ;     jumps to Ltmp8
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp7-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Ltmp9-Ltmp7                    ;   Call between Ltmp7 and Ltmp9
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp9-Lfunc_begin0             ; >> Call Site 4 <<
	.uleb128 Ltmp10-Ltmp9                   ;   Call between Ltmp9 and Ltmp10
	.uleb128 Ltmp11-Lfunc_begin0            ;     jumps to Ltmp11
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp10-Lfunc_begin0            ; >> Call Site 5 <<
	.uleb128 Lfunc_end0-Ltmp10              ;   Call between Ltmp10 and Lfunc_end0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end0:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp67:                                 ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp67
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBActionHardwareButton$performActionsForButtonUp$
__logos_method$_ungrouped$SBActionHardwareButton$performActionsForButtonUp$: ; @"_logos_method$_ungrouped$SBActionHardwareButton$performActionsForButtonUp$"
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
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	adrp	x8, _rabReplaying@PAGE
	ldrb	w8, [x8, _rabReplaying@PAGEOFF]
	cmp	w8, #1
	b.eq	LBB2_3
; %bb.1:
	adrp	x8, _rabHolding@PAGE
	ldrb	w9, [x8, _rabHolding@PAGEOFF]
	cmp	w9, #1
	b.ne	LBB2_4
; %bb.2:
	strb	wzr, [x8, _rabHolding@PAGEOFF]
LBB2_3:
Lloh28:
	adrp	x8, __logos_orig$_ungrouped$SBActionHardwareButton$performActionsForButtonUp$@PAGE
Lloh29:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBActionHardwareButton$performActionsForButtonUp$@PAGEOFF]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blraaz	x8
	b	LBB2_5
LBB2_4:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh30:
	adrp	x0, ___block_literal_global@PAGE
Lloh31:
	add	x0, x0, ___block_literal_global@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x20
	mov	x1, x21
	bl	_dispatch_async
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
LBB2_5:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp68
	brk	#0xc471
Ltmp68:
	b	_objc_release
	.loh AdrpLdr	Lloh28, Lloh29
	.loh AdrpAdd	Lloh30, Lloh31
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBActionHardwareButton$performActionsForButtonLongPress$
__logos_method$_ungrouped$SBActionHardwareButton$performActionsForButtonLongPress$: ; @"_logos_method$_ungrouped$SBActionHardwareButton$performActionsForButtonLongPress$"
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
	mov	x19, x1
	mov	x21, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x20, x0
	adrp	x22, _rabReplaying@PAGE
	ldrb	w8, [x22, _rabReplaying@PAGEOFF]
	tbnz	w8, #0, LBB3_3
; %bb.1:
Lloh32:
	adrp	x8, _rabHolding@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, _rabHolding@PAGEOFF]
Lloh33:
	adrp	x8, _rabPresses@PAGE
	str	wzr, [x8, _rabPresses@PAGEOFF]
Lloh34:
	adrp	x8, _rabTurn@PAGE
	ldr	w10, [x8, _rabTurn@PAGEOFF]
	add	w10, w10, #1
	str	w10, [x8, _rabTurn@PAGEOFF]
	strb	w9, [x22, _rabReplaying@PAGEOFF]
Lloh35:
	adrp	x8, _rabDown@PAGE
Lloh36:
	ldr	x8, [x8, _rabDown@PAGEOFF]
	cmp	x8, #0
	csel	x2, x20, x8, eq
Lloh37:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh38:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp12:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp13:
LBB3_2:
	strb	wzr, [x22, _rabReplaying@PAGEOFF]
LBB3_3:
Lloh39:
	adrp	x8, __logos_orig$_ungrouped$SBActionHardwareButton$performActionsForButtonLongPress$@PAGE
Lloh40:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBActionHardwareButton$performActionsForButtonLongPress$@PAGEOFF]
	mov	x0, x21
	mov	x1, x19
	mov	x2, x20
	blraaz	x8
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp69
	brk	#0xc471
Ltmp69:
	b	_objc_release
LBB3_4:
Ltmp14:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB3_2
	.loh AdrpLdr	Lloh37, Lloh38
	.loh AdrpLdr	Lloh35, Lloh36
	.loh AdrpAdrp	Lloh34, Lloh35
	.loh AdrpAdrp	Lloh33, Lloh34
	.loh AdrpAdrp	Lloh32, Lloh33
	.loh AdrpLdr	Lloh39, Lloh40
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
	.uleb128 Ltmp12-Lfunc_begin1            ;   Call between Lfunc_begin1 and Ltmp12
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp12-Lfunc_begin1            ; >> Call Site 2 <<
	.uleb128 Ltmp13-Ltmp12                  ;   Call between Ltmp12 and Ltmp13
	.uleb128 Ltmp14-Lfunc_begin1            ;     jumps to Ltmp14
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp13-Lfunc_begin1            ; >> Call Site 3 <<
	.uleb128 Lfunc_end1-Ltmp13              ;   Call between Ltmp13 and Lfunc_end1
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end1:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp70:                                 ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp70
Lttbase1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function ___logos_method$_ungrouped$SBActionHardwareButton$performActionsForButtonUp$_block_invoke
lCPI4_0:
	.quad	0x3fc3333333333333              ; double 0.14999999999999999
lCPI4_1:
	.quad	0x41cdcd6500000000              ; double 1.0E+9
lCPI4_2:
	.long	3221225472                      ; 0xc0000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
____logos_method$_ungrouped$SBActionHardwareButton$performActionsForButtonUp$_block_invoke: ; @"___logos_method$_ungrouped$SBActionHardwareButton$performActionsForButtonUp$_block_invoke"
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
	adrp	x8, _rabTurn@PAGE
	ldr	w9, [x8, _rabTurn@PAGEOFF]
	add	w21, w9, #1
	str	w21, [x8, _rabTurn@PAGEOFF]
	adrp	x19, _rabPresses@PAGE
	ldr	w8, [x19, _rabPresses@PAGEOFF]
	add	w9, w8, #1
	str	w9, [x19, _rabPresses@PAGEOFF]
	cmp	w8, #1
	b.lt	LBB4_3
; %bb.1:
	str	wzr, [x19, _rabPresses@PAGEOFF]
	mov	w0, #2                          ; =0x2
LBB4_2:
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #96
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp71
	brk	#0xc471
Ltmp71:
	b	_rabFire
LBB4_3:
Lloh41:
	adrp	x0, l_.str.10@PAGE
Lloh42:
	add	x0, x0, l_.str.10@PAGEOFF
Lloh43:
	adrp	x1, l_.str.11@PAGE
Lloh44:
	add	x1, x1, l_.str.11@PAGEOFF
	bl	_rl_pref_choice
	cbz	w0, LBB4_5
; %bb.4:
Lloh45:
	adrp	x0, l_.str.10@PAGE
Lloh46:
	add	x0, x0, l_.str.10@PAGEOFF
Lloh47:
	adrp	x1, l_.str.12@PAGE
Lloh48:
	add	x1, x1, l_.str.12@PAGEOFF
	bl	_rl_pref_double
	fmov	d1, #1.50000000
	fcmp	d0, d1
Lloh49:
	adrp	x8, lCPI4_0@PAGE
Lloh50:
	ldr	d1, [x8, lCPI4_0@PAGEOFF]
	fccmp	d0, d1, #8, le
Lloh51:
	adrp	x8, lCPI4_1@PAGE
Lloh52:
	ldr	d1, [x8, lCPI4_1@PAGEOFF]
	fmul	d0, d0, d1
	fcvtzs	x8, d0
	mov	w9, #41728                      ; =0xa300
	movk	w9, #4577, lsl #16
	csel	x1, x9, x8, mi
	mov	x0, #0                          ; =0x0
	bl	_dispatch_time
	mov	x19, x0
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	add	x8, sp, #8
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #8]
Lloh53:
	adrp	x9, lCPI4_2@PAGE
Lloh54:
	ldr	d0, [x9, lCPI4_2@PAGEOFF]
	str	d0, [sp, #16]
	add	x8, x8, #16
	adrp	x16, ___rabPressed_block_invoke@PAGE
	add	x16, x16, ___rabPressed_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh55:
	adrp	x8, "___block_descriptor_36_e5_v8?0l"@PAGE
Lloh56:
	add	x8, x8, "___block_descriptor_36_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #24]
	str	w21, [sp, #40]
	add	x0, sp, #8
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x0, x19
	mov	x1, x20
	mov	x2, x21
	bl	_dispatch_after
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #96
	retab
LBB4_5:
	str	wzr, [x19, _rabPresses@PAGEOFF]
	mov	w0, #1                          ; =0x1
	b	LBB4_2
	.loh AdrpAdd	Lloh43, Lloh44
	.loh AdrpAdd	Lloh41, Lloh42
	.loh AdrpAdd	Lloh55, Lloh56
	.loh AdrpLdr	Lloh53, Lloh54
	.loh AdrpLdr	Lloh51, Lloh52
	.loh AdrpAdrp	Lloh49, Lloh51
	.loh AdrpLdr	Lloh49, Lloh50
	.loh AdrpAdd	Lloh47, Lloh48
	.loh AdrpAdd	Lloh45, Lloh46
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function rabFire
_rabFire:                               ; @rabFire
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception2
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
	mov	x19, x0
Lloh57:
	adrp	x8, l_.str.13@PAGE
Lloh58:
	add	x8, x8, l_.str.13@PAGEOFF
Lloh59:
	adrp	x9, l_.str.11@PAGE
Lloh60:
	add	x9, x9, l_.str.11@PAGEOFF
	cmp	w0, #1
	csel	x1, x9, x8, hi
Lloh61:
	adrp	x21, l_.str.10@PAGE
Lloh62:
	add	x21, x21, l_.str.10@PAGEOFF
Lloh63:
	adrp	x8, l_.str.15@PAGE
Lloh64:
	add	x8, x8, l_.str.15@PAGEOFF
Lloh65:
	adrp	x9, l_.str.14@PAGE
Lloh66:
	add	x9, x9, l_.str.14@PAGEOFF
	csel	x22, x9, x8, hi
	mov	x0, x21
	bl	_rl_pref_choice
	mov	x20, x0
	mov	x0, x21
	mov	x1, x22
	bl	_rl_pref_string
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	mov	x8, x20
	stp	x19, x8, [sp]
Lloh67:
	adrp	x0, l__unnamed_cfstring_.18@PAGE
Lloh68:
	add	x0, x0, l__unnamed_cfstring_.18@PAGEOFF
	bl	_rl_log
	mov	x0, x21
	bl	_objc_retain
	mov	x19, x0
Lloh69:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh70:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh71:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.23@PAGE
Lloh72:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.23@PAGEOFF]
Ltmp15:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp16:
; %bb.1:
	mov	x21, x0
	cmp	w20, #4
	b.le	LBB5_14
; %bb.2:
	cmp	w20, #6
	b.le	LBB5_26
; %bb.3:
	cmp	w20, #7
	b.eq	LBB5_37
; %bb.4:
	cmp	w20, #8
	b.eq	LBB5_40
; %bb.5:
	cmp	w20, #9
	b.ne	LBB5_43
; %bb.6:
Lloh73:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh74:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
Ltmp17:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp18:
; %bb.7:
	cbz	x0, LBB5_43
; %bb.8:
Lloh75:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.52@PAGE
Lloh76:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.52@PAGEOFF]
Lloh77:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.54@PAGE
Lloh78:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.54@PAGEOFF]
Ltmp19:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp20:
; %bb.9:
	mov	x23, x0
Lloh79:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh80:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Ltmp21:
	mov	x0, x19
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp22:
; %bb.10:
	mov	x22, x0
	mov	x0, x23
	bl	_objc_release
Lloh81:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGE
Lloh82:
	ldr	x24, [x8, _OBJC_CLASSLIST_REFERENCES_$_.57@PAGEOFF]
Lloh83:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.62@PAGE
Lloh84:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.62@PAGEOFF]
Ltmp23:
Lloh85:
	adrp	x0, l__unnamed_cfstring_.60@PAGE
Lloh86:
	add	x0, x0, l__unnamed_cfstring_.60@PAGEOFF
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp24:
; %bb.11:
	mov	x23, x0
Lloh87:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh88:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
Ltmp25:
	mov	x0, x24
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp26:
; %bb.12:
	mov	x24, x0
Lloh89:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh90:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
Ltmp27:
Lloh91:
	adrp	x3, ___NSDictionary0__struct@GOTPAGE
Lloh92:
	ldr	x3, [x3, ___NSDictionary0__struct@GOTPAGEOFF]
	mov	x0, x21
	mov	x2, x24
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp28:
; %bb.13:
	mov	x0, x24
	bl	_objc_release
	b	LBB5_34
LBB5_14:
	cmp	w20, #2
	b.gt	LBB5_21
; %bb.15:
	cmp	w20, #1
	b.eq	LBB5_29
; %bb.16:
	cmp	w20, #2
	b.ne	LBB5_43
; %bb.17:
Ltmp43:
Lloh93:
	adrp	x0, l_.str.24@PAGE
Lloh94:
	add	x0, x0, l_.str.24@PAGEOFF
	bl	_rl_getClass
Ltmp44:
; %bb.18:
Lloh95:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.26@PAGE
Lloh96:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.26@PAGEOFF]
Ltmp45:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp46:
; %bb.19:
	mov	x22, x0
Lloh97:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh98:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
Ltmp47:
	bl	_objc_msgSend
Ltmp48:
; %bb.20:
	cmp	x0, #0
	mov	w8, #4                          ; =0x4
	csel	x2, x8, xzr, eq
Lloh99:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.30@PAGE
Lloh100:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.30@PAGEOFF]
Ltmp49:
	mov	x0, x22
	bl	_objc_msgSend
Ltmp50:
	b	LBB5_35
LBB5_21:
	cmp	w20, #3
	b.eq	LBB5_36
; %bb.22:
	cmp	w20, #4
	b.ne	LBB5_43
; %bb.23:
Lloh101:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.37@PAGE
Lloh102:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.37@PAGEOFF]
Ltmp35:
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp36:
; %bb.24:
	mov	x22, x0
Lloh103:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.39@PAGE
Lloh104:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.39@PAGEOFF]
Ltmp37:
	bl	_objc_msgSend
Ltmp38:
; %bb.25:
Lloh105:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.44@PAGE
Lloh106:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.44@PAGEOFF]
Ltmp39:
Lloh107:
	adrp	x4, l__unnamed_cfstring_.42@PAGE
Lloh108:
	add	x4, x4, l__unnamed_cfstring_.42@PAGEOFF
	eor	w2, w0, #0x1
	mov	x0, x22
	mov	w3, #1                          ; =0x1
	mov	w5, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp40:
	b	LBB5_35
LBB5_26:
	cmp	w20, #5
	b.eq	LBB5_38
; %bb.27:
	cmp	w20, #6
	b.ne	LBB5_43
; %bb.28:
Lloh109:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.48@PAGE
Lloh110:
	add	x8, x8, _OBJC_SELECTOR_REFERENCES_.48@PAGEOFF
	b	LBB5_39
LBB5_29:
Lloh111:
	adrp	x8, _rabButton@PAGE
Lloh112:
	ldr	x0, [x8, _rabButton@PAGEOFF]
	bl	_objc_retain
	mov	x22, x0
Lloh113:
	adrp	x8, _rabDown@PAGE
Lloh114:
	ldr	x0, [x8, _rabDown@PAGEOFF]
	bl	_objc_retain
	mov	x23, x0
	cbz	x22, LBB5_34
; %bb.30:
	adrp	x26, _rabReplaying@PAGE
	mov	w8, #1                          ; =0x1
	strb	w8, [x26, _rabReplaying@PAGEOFF]
Lloh115:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh116:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp52:
	mov	x0, x22
	mov	x2, x23
	bl	_objc_msgSend
Ltmp53:
; %bb.31:
Lloh117:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.4@PAGE
Lloh118:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.4@PAGEOFF]
Ltmp54:
	mov	x0, x22
	mov	x2, x23
	bl	_objc_msgSend
Ltmp55:
; %bb.32:
Lloh119:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh120:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
Ltmp56:
	mov	x0, x22
	mov	x2, x23
	bl	_objc_msgSend
Ltmp57:
LBB5_33:
	strb	wzr, [x26, _rabReplaying@PAGEOFF]
LBB5_34:
	mov	x0, x23
	bl	_objc_release
LBB5_35:
	mov	x0, x22
	bl	_objc_release
	b	LBB5_43
LBB5_36:
Lloh121:
	adrp	x2, l__unnamed_cfstring_.33@PAGE
Lloh122:
	add	x2, x2, l__unnamed_cfstring_.33@PAGEOFF
	b	LBB5_42
LBB5_37:
Ltmp31:
Lloh123:
	adrp	x0, l_.str.49@PAGE
Lloh124:
	add	x0, x0, l_.str.49@PAGEOFF
	bl	_notify_post
Ltmp32:
	b	LBB5_43
LBB5_38:
Lloh125:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.46@PAGE
Lloh126:
	add	x8, x8, _OBJC_SELECTOR_REFERENCES_.46@PAGEOFF
LBB5_39:
	ldr	x1, [x8]
Ltmp33:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp34:
	b	LBB5_43
LBB5_40:
Lloh127:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh128:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
Ltmp29:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp30:
; %bb.41:
	mov	x2, x19
	cbz	x0, LBB5_43
LBB5_42:
Lloh129:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.35@PAGE
Lloh130:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.35@PAGEOFF]
Ltmp41:
	mov	x0, x21
	mov	w3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp42:
LBB5_43:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
LBB5_44:
	mov	x0, x19
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #96
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp72
	brk	#0xc471
Ltmp72:
	b	_objc_release
LBB5_45:
Ltmp58:
	mov	x25, x1
	mov	x24, x0
	cmp	w25, #1
	b.ne	LBB5_50
; %bb.46:
	mov	x0, x24
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Ltmp59:
	str	x0, [sp]
Lloh131:
	adrp	x0, l__unnamed_cfstring_.69@PAGE
Lloh132:
	add	x0, x0, l__unnamed_cfstring_.69@PAGEOFF
	bl	_rl_log
Ltmp60:
; %bb.47:
	mov	x0, x24
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB5_33
LBB5_48:
Ltmp61:
	mov	x25, x1
	mov	x24, x0
	bl	_objc_end_catch
	b	LBB5_50
LBB5_49:
Ltmp51:
	mov	x25, x1
	mov	x24, x0
LBB5_50:
	cmp	w25, #1
	b.ne	LBB5_54
; %bb.51:
	mov	x0, x24
	bl	_objc_begin_catch
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Ltmp62:
	stp	x20, x0, [sp]
Lloh133:
	adrp	x0, l__unnamed_cfstring_.21@PAGE
Lloh134:
	add	x0, x0, l__unnamed_cfstring_.21@PAGEOFF
	bl	_rl_log
Ltmp63:
; %bb.52:
	mov	x0, x21
	bl	_objc_release
	bl	_objc_end_catch
	b	LBB5_44
LBB5_53:
Ltmp64:
	mov	x24, x0
	bl	_objc_end_catch
LBB5_54:
	mov	x0, x24
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh71, Lloh72
	.loh AdrpAdrp	Lloh69, Lloh71
	.loh AdrpLdr	Lloh69, Lloh70
	.loh AdrpAdd	Lloh67, Lloh68
	.loh AdrpAdd	Lloh65, Lloh66
	.loh AdrpAdd	Lloh63, Lloh64
	.loh AdrpAdd	Lloh61, Lloh62
	.loh AdrpAdd	Lloh59, Lloh60
	.loh AdrpAdd	Lloh57, Lloh58
	.loh AdrpLdr	Lloh73, Lloh74
	.loh AdrpLdr	Lloh77, Lloh78
	.loh AdrpAdrp	Lloh75, Lloh77
	.loh AdrpLdr	Lloh75, Lloh76
	.loh AdrpLdr	Lloh79, Lloh80
	.loh AdrpAdd	Lloh85, Lloh86
	.loh AdrpLdr	Lloh83, Lloh84
	.loh AdrpAdrp	Lloh81, Lloh83
	.loh AdrpLdr	Lloh81, Lloh82
	.loh AdrpLdr	Lloh87, Lloh88
	.loh AdrpLdrGot	Lloh91, Lloh92
	.loh AdrpLdr	Lloh89, Lloh90
	.loh AdrpAdd	Lloh93, Lloh94
	.loh AdrpLdr	Lloh95, Lloh96
	.loh AdrpLdr	Lloh97, Lloh98
	.loh AdrpLdr	Lloh99, Lloh100
	.loh AdrpLdr	Lloh101, Lloh102
	.loh AdrpLdr	Lloh103, Lloh104
	.loh AdrpAdd	Lloh107, Lloh108
	.loh AdrpLdr	Lloh105, Lloh106
	.loh AdrpAdd	Lloh109, Lloh110
	.loh AdrpLdr	Lloh113, Lloh114
	.loh AdrpLdr	Lloh111, Lloh112
	.loh AdrpLdr	Lloh115, Lloh116
	.loh AdrpLdr	Lloh117, Lloh118
	.loh AdrpLdr	Lloh119, Lloh120
	.loh AdrpAdd	Lloh121, Lloh122
	.loh AdrpAdd	Lloh123, Lloh124
	.loh AdrpAdd	Lloh125, Lloh126
	.loh AdrpLdr	Lloh127, Lloh128
	.loh AdrpLdr	Lloh129, Lloh130
	.loh AdrpAdd	Lloh131, Lloh132
	.loh AdrpAdd	Lloh133, Lloh134
Lfunc_end2:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table5:
Lexception2:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase2-Lttbaseref2
Lttbaseref2:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end2-Lcst_begin2
Lcst_begin2:
	.uleb128 Lfunc_begin2-Lfunc_begin2      ; >> Call Site 1 <<
	.uleb128 Ltmp15-Lfunc_begin2            ;   Call between Lfunc_begin2 and Ltmp15
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp15-Lfunc_begin2            ; >> Call Site 2 <<
	.uleb128 Ltmp22-Ltmp15                  ;   Call between Ltmp15 and Ltmp22
	.uleb128 Ltmp51-Lfunc_begin2            ;     jumps to Ltmp51
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp22-Lfunc_begin2            ; >> Call Site 3 <<
	.uleb128 Ltmp23-Ltmp22                  ;   Call between Ltmp22 and Ltmp23
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp23-Lfunc_begin2            ; >> Call Site 4 <<
	.uleb128 Ltmp28-Ltmp23                  ;   Call between Ltmp23 and Ltmp28
	.uleb128 Ltmp51-Lfunc_begin2            ;     jumps to Ltmp51
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp28-Lfunc_begin2            ; >> Call Site 5 <<
	.uleb128 Ltmp43-Ltmp28                  ;   Call between Ltmp28 and Ltmp43
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp43-Lfunc_begin2            ; >> Call Site 6 <<
	.uleb128 Ltmp40-Ltmp43                  ;   Call between Ltmp43 and Ltmp40
	.uleb128 Ltmp51-Lfunc_begin2            ;     jumps to Ltmp51
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp40-Lfunc_begin2            ; >> Call Site 7 <<
	.uleb128 Ltmp52-Ltmp40                  ;   Call between Ltmp40 and Ltmp52
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp52-Lfunc_begin2            ; >> Call Site 8 <<
	.uleb128 Ltmp57-Ltmp52                  ;   Call between Ltmp52 and Ltmp57
	.uleb128 Ltmp58-Lfunc_begin2            ;     jumps to Ltmp58
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp57-Lfunc_begin2            ; >> Call Site 9 <<
	.uleb128 Ltmp31-Ltmp57                  ;   Call between Ltmp57 and Ltmp31
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp31-Lfunc_begin2            ; >> Call Site 10 <<
	.uleb128 Ltmp42-Ltmp31                  ;   Call between Ltmp31 and Ltmp42
	.uleb128 Ltmp51-Lfunc_begin2            ;     jumps to Ltmp51
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp42-Lfunc_begin2            ; >> Call Site 11 <<
	.uleb128 Ltmp59-Ltmp42                  ;   Call between Ltmp42 and Ltmp59
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp59-Lfunc_begin2            ; >> Call Site 12 <<
	.uleb128 Ltmp60-Ltmp59                  ;   Call between Ltmp59 and Ltmp60
	.uleb128 Ltmp61-Lfunc_begin2            ;     jumps to Ltmp61
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp60-Lfunc_begin2            ; >> Call Site 13 <<
	.uleb128 Ltmp62-Ltmp60                  ;   Call between Ltmp60 and Ltmp62
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp62-Lfunc_begin2            ; >> Call Site 14 <<
	.uleb128 Ltmp63-Ltmp62                  ;   Call between Ltmp62 and Ltmp63
	.uleb128 Ltmp64-Lfunc_begin2            ;     jumps to Ltmp64
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp63-Lfunc_begin2            ; >> Call Site 15 <<
	.uleb128 Lfunc_end2-Ltmp63              ;   Call between Ltmp63 and Lfunc_end2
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
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp73:                                 ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp73
Lttbase2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __rabPressed_block_invoke
___rabPressed_block_invoke:             ; @__rabPressed_block_invoke
	.cfi_startproc
; %bb.0:
	ldr	w8, [x0, #32]
Lloh135:
	adrp	x9, _rabTurn@PAGE
Lloh136:
	ldr	w9, [x9, _rabTurn@PAGEOFF]
	cmp	w8, w9
	b.ne	LBB6_2
; %bb.1:
	adrp	x8, _rabPresses@PAGE
	str	wzr, [x8, _rabPresses@PAGEOFF]
	mov	w0, #1                          ; =0x1
	b	_rabFire
LBB6_2:
	ret
	.loh AdrpLdr	Lloh135, Lloh136
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"SBActionHardwareButton"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_:                  ; @OBJC_METH_VAR_NAME_
	.asciz	"performActionsForButtonDown:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBActionHardwareButton$performActionsForButtonDown$,8,3 ; @"_logos_orig$_ungrouped$SBActionHardwareButton$performActionsForButtonDown$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.1:                ; @OBJC_METH_VAR_NAME_.1
	.asciz	"performActionsForButtonUp:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.2
_OBJC_SELECTOR_REFERENCES_.2:
	.quad	l_OBJC_METH_VAR_NAME_.1

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBActionHardwareButton$performActionsForButtonUp$,8,3 ; @"_logos_orig$_ungrouped$SBActionHardwareButton$performActionsForButtonUp$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.3:                ; @OBJC_METH_VAR_NAME_.3
	.asciz	"performActionsForButtonLongPress:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.4
_OBJC_SELECTOR_REFERENCES_.4:
	.quad	l_OBJC_METH_VAR_NAME_.3

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBActionHardwareButton$performActionsForButtonLongPress$,8,3 ; @"_logos_orig$_ungrouped$SBActionHardwareButton$performActionsForButtonLongPress$"
.zerofill __DATA,__bss,_rabButton,8,3   ; @rabButton
.zerofill __DATA,__bss,_rabDown,8,3     ; @rabDown
.zerofill __DATA,__bss,_rabReplaying,1,0 ; @rabReplaying
.zerofill __DATA,__bss,_rabHolding,1,0  ; @rabHolding
.zerofill __DATA,__bss,_rabSetUp,1,0    ; @rabSetUp
	.section	__TEXT,__cstring,cstring_literals
l_.str.5:                               ; @.str.5
	.asciz	"_buttonArbiter"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.6:                ; @OBJC_METH_VAR_NAME_.6
	.asciz	"setMaximumRepeatedPressCount:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.7
_OBJC_SELECTOR_REFERENCES_.7:
	.quad	l_OBJC_METH_VAR_NAME_.6

	.section	__TEXT,__cstring,cstring_literals
l_.str.8:                               ; @.str.8
	.asciz	"[RealActionButton] arbiter: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.8
	.quad	30                              ; 0x1e

	.section	__TEXT,__cstring,cstring_literals
l_.str.9:                               ; @.str.9
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_32_e5_v8?0l" ; @"__block_descriptor_32_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_32_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.9
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	____logos_method$_ungrouped$SBActionHardwareButton$performActionsForButtonUp$_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

.zerofill __DATA,__bss,_rabTurn,4,2     ; @rabTurn
.zerofill __DATA,__bss,_rabPresses,4,2  ; @rabPresses
	.section	__TEXT,__cstring,cstring_literals
l_.str.10:                              ; @.str.10
	.asciz	"RealActionButton"

l_.str.11:                              ; @.str.11
	.asciz	"double"

l_.str.12:                              ; @.str.12
	.asciz	"timeout"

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
	.quad	l_.str.9
	.quad	l_OBJC_LAYOUT_BITMAP_

	.section	__TEXT,__cstring,cstring_literals
l_.str.13:                              ; @.str.13
	.asciz	"single"

l_.str.14:                              ; @.str.14
	.asciz	"doubleTarget"

l_.str.15:                              ; @.str.15
	.asciz	"singleTarget"

l_.str.17:                              ; @.str.17
	.asciz	"[RealActionButton] %d press(es): action %d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.18
l__unnamed_cfstring_.18:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.17
	.quad	42                              ; 0x2a

	.section	__TEXT,__cstring,cstring_literals
l_.str.20:                              ; @.str.20
	.asciz	"[RealActionButton] action %d: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.21
l__unnamed_cfstring_.21:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.20
	.quad	32                              ; 0x20

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.22:               ; @OBJC_METH_VAR_NAME_.22
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.23
_OBJC_SELECTOR_REFERENCES_.23:
	.quad	l_OBJC_METH_VAR_NAME_.22

	.section	__TEXT,__cstring,cstring_literals
l_.str.24:                              ; @.str.24
	.asciz	"SBUIFlashlightController"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.25:               ; @OBJC_METH_VAR_NAME_.25
	.asciz	"sharedInstance"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.26
_OBJC_SELECTOR_REFERENCES_.26:
	.quad	l_OBJC_METH_VAR_NAME_.25

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.27:               ; @OBJC_METH_VAR_NAME_.27
	.asciz	"level"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.28
_OBJC_SELECTOR_REFERENCES_.28:
	.quad	l_OBJC_METH_VAR_NAME_.27

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.29:               ; @OBJC_METH_VAR_NAME_.29
	.asciz	"setLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.30
_OBJC_SELECTOR_REFERENCES_.30:
	.quad	l_OBJC_METH_VAR_NAME_.29

	.section	__TEXT,__cstring,cstring_literals
l_.str.32:                              ; @.str.32
	.asciz	"com.apple.camera"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.33
l__unnamed_cfstring_.33:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.32
	.quad	16                              ; 0x10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.34:               ; @OBJC_METH_VAR_NAME_.34
	.asciz	"launchApplicationWithIdentifier:suspended:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.35
_OBJC_SELECTOR_REFERENCES_.35:
	.quad	l_OBJC_METH_VAR_NAME_.34

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.36:               ; @OBJC_METH_VAR_NAME_.36
	.asciz	"ringerControl"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.37
_OBJC_SELECTOR_REFERENCES_.37:
	.quad	l_OBJC_METH_VAR_NAME_.36

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.38:               ; @OBJC_METH_VAR_NAME_.38
	.asciz	"_accessibilityIsRingerMuted"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.39
_OBJC_SELECTOR_REFERENCES_.39:
	.quad	l_OBJC_METH_VAR_NAME_.38

	.section	__TEXT,__cstring,cstring_literals
l_.str.41:                              ; @.str.41
	.asciz	"RealActionButton"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.42
l__unnamed_cfstring_.42:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.41
	.quad	16                              ; 0x10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.43:               ; @OBJC_METH_VAR_NAME_.43
	.asciz	"setRingerMuted:withFeedback:reason:clientType:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.44
_OBJC_SELECTOR_REFERENCES_.44:
	.quad	l_OBJC_METH_VAR_NAME_.43

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.45:               ; @OBJC_METH_VAR_NAME_.45
	.asciz	"takeScreenshot"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.46
_OBJC_SELECTOR_REFERENCES_.46:
	.quad	l_OBJC_METH_VAR_NAME_.45

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.47:               ; @OBJC_METH_VAR_NAME_.47
	.asciz	"_simulateLockButtonPress"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.48
_OBJC_SELECTOR_REFERENCES_.48:
	.quad	l_OBJC_METH_VAR_NAME_.47

	.section	__TEXT,__cstring,cstring_literals
l_.str.49:                              ; @.str.49
	.asciz	"com.34306.cliplog.toggle"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.50:               ; @OBJC_METH_VAR_NAME_.50
	.asciz	"length"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.51
_OBJC_SELECTOR_REFERENCES_.51:
	.quad	l_OBJC_METH_VAR_NAME_.50

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.52"
_OBJC_CLASSLIST_REFERENCES_$_.52:
	.quad	_OBJC_CLASS_$_NSCharacterSet

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.53:               ; @OBJC_METH_VAR_NAME_.53
	.asciz	"URLQueryAllowedCharacterSet"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.54
_OBJC_SELECTOR_REFERENCES_.54:
	.quad	l_OBJC_METH_VAR_NAME_.53

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.55:               ; @OBJC_METH_VAR_NAME_.55
	.asciz	"stringByAddingPercentEncodingWithAllowedCharacters:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.56
_OBJC_SELECTOR_REFERENCES_.56:
	.quad	l_OBJC_METH_VAR_NAME_.55

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.57"
_OBJC_CLASSLIST_REFERENCES_$_.57:
	.quad	_OBJC_CLASS_$_NSURL

	.section	__TEXT,__cstring,cstring_literals
l_.str.59:                              ; @.str.59
	.asciz	"shortcuts://run-shortcut?name="

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.60
l__unnamed_cfstring_.60:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.59
	.quad	30                              ; 0x1e

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.61:               ; @OBJC_METH_VAR_NAME_.61
	.asciz	"stringByAppendingString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.62
_OBJC_SELECTOR_REFERENCES_.62:
	.quad	l_OBJC_METH_VAR_NAME_.61

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.63:               ; @OBJC_METH_VAR_NAME_.63
	.asciz	"URLWithString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.64
_OBJC_SELECTOR_REFERENCES_.64:
	.quad	l_OBJC_METH_VAR_NAME_.63

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.65:               ; @OBJC_METH_VAR_NAME_.65
	.asciz	"openURL:options:completionHandler:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.66
_OBJC_SELECTOR_REFERENCES_.66:
	.quad	l_OBJC_METH_VAR_NAME_.65

	.section	__TEXT,__cstring,cstring_literals
l_.str.68:                              ; @.str.68
	.asciz	"[RealActionButton] system action: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.69
l__unnamed_cfstring_.69:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.68
	.quad	36                              ; 0x24

	.section	__DATA,__rl_ctors,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_tweak_name
	.quad	__logosLocalCtor_55758052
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
	.asciz	"RealActionButton"
.subsections_via_symbols
