	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
                                        ; Start of file scope inline assembly


                                        ; End of file scope inline assembly
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL24_logosLocalCtor_7ea7e065iPPcS0_
__ZL24_logosLocalCtor_7ea7e065iPPcS0_:  ; @_ZL24_logosLocalCtor_7ea7e065iPPcS0_
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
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
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh0:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh2:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh3:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
Ltmp0:
	bl	_objc_msgSend
Ltmp1:
; %bb.1:
	cbz	w0, LBB0_22
; %bb.2:
Ltmp2:
Lloh4:
	adrp	x8, l_.str.3@PAGE
Lloh5:
	add	x8, x8, l_.str.3@PAGEOFF
	str	x8, [sp]
Lloh6:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh7:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	bl	_rl_log
Ltmp3:
; %bb.3:
Ltmp4:
Lloh8:
	adrp	x0, l_.str.4@PAGE
Lloh9:
	add	x0, x0, l_.str.4@PAGEOFF
	bl	_rl_getClass
Ltmp5:
; %bb.4:
	mov	x20, x0
Lloh10:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh11:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
Ltmp6:
Lloh12:
	adrp	x3, __ZL99_logos_orig$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnFirstPageOrientations@PAGE
Lloh13:
	add	x3, x3, __ZL99_logos_orig$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnFirstPageOrientations@PAGEOFF
	adrp	x16, __ZL101_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnFirstPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selector@PAGE
	add	x16, x16, __ZL101_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnFirstPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selector@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp7:
; %bb.5:
Lloh14:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh15:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
Ltmp8:
Lloh16:
	adrp	x3, __ZL98_logos_orig$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnLastPageOrientations@PAGE
Lloh17:
	add	x3, x3, __ZL98_logos_orig$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnLastPageOrientations@PAGEOFF
	adrp	x16, __ZL100_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnLastPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selector@PAGE
	add	x16, x16, __ZL100_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnLastPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selector@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x20
	bl	_MSHookMessageEx
Ltmp9:
; %bb.6:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh18:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh19:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
Ltmp11:
	mov	x1, x20
	bl	_objc_msgSend
Ltmp12:
; %bb.7:
	tbnz	w0, #0, LBB0_10
; %bb.8:
Lloh20:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.15@PAGE
Lloh21:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.15@PAGEOFF]
Ltmp13:
Lloh22:
	adrp	x2, l__unnamed_cfstring_.13@PAGE
Lloh23:
	add	x2, x2, l__unnamed_cfstring_.13@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
Ltmp14:
; %bb.9:
	tbnz	w0, #0, LBB0_12
LBB0_10:
Ltmp15:
Lloh24:
	adrp	x0, l_.str.16@PAGE
Lloh25:
	add	x0, x0, l_.str.16@PAGEOFF
	bl	_rl_getClass
Ltmp16:
; %bb.11:
Lloh26:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.18@PAGE
Lloh27:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.18@PAGEOFF]
Ltmp17:
Lloh28:
	adrp	x3, __ZL67_logos_orig$AppLibrarySwitch$SBIconController$isAppLibrarySupported@PAGE
Lloh29:
	add	x3, x3, __ZL67_logos_orig$AppLibrarySwitch$SBIconController$isAppLibrarySupported@PAGEOFF
	adrp	x16, __ZL69_logos_method$AppLibrarySwitch$SBIconController$isAppLibrarySupportedP16SBIconControllerP13objc_selector@PAGE
	add	x16, x16, __ZL69_logos_method$AppLibrarySwitch$SBIconController$isAppLibrarySupportedP16SBIconControllerP13objc_selector@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp18:
LBB0_12:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp20:
	mov	x1, x20
	bl	_objc_msgSend
Ltmp21:
; %bb.13:
	cbz	w0, LBB0_22
; %bb.14:
Lloh30:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.15@PAGE
Lloh31:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.15@PAGEOFF]
Ltmp22:
Lloh32:
	adrp	x2, l__unnamed_cfstring_.21@PAGE
Lloh33:
	add	x2, x2, l__unnamed_cfstring_.21@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
Ltmp23:
; %bb.15:
	cbz	w0, LBB0_22
; %bb.16:
Ltmp25:
Lloh34:
	adrp	x0, l_.str.22@PAGE
Lloh35:
	add	x0, x0, l_.str.22@PAGEOFF
	bl	_rl_getClass
Ltmp26:
; %bb.17:
Ltmp28:
Lloh36:
	adrp	x1, l_.str.23@PAGE
Lloh37:
	add	x1, x1, l_.str.23@PAGEOFF
	mov	x2, #0                          ; =0x0
	bl	_rl_objc_allocateClassPair
Ltmp29:
; %bb.18:
Ltmp30:
	bl	_rl_objc_registerClassPair
Ltmp31:
; %bb.19:
Ltmp33:
Lloh38:
	adrp	x0, l_.str.24@PAGE
Lloh39:
	add	x0, x0, l_.str.24@PAGEOFF
	bl	_rl_getClass
Ltmp34:
; %bb.20:
	mov	x20, x0
Lloh40:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.26@PAGE
Lloh41:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.26@PAGEOFF]
Ltmp35:
Lloh42:
	adrp	x3, __ZL69_logos_orig$AppLibraryFix$SBHLibraryViewController$listLayoutProvider@PAGE
Lloh43:
	add	x3, x3, __ZL69_logos_orig$AppLibraryFix$SBHLibraryViewController$listLayoutProvider@PAGEOFF
	adrp	x16, __ZL71_logos_method$AppLibraryFix$SBHLibraryViewController$listLayoutProviderP24SBHLibraryViewControllerP13objc_selector@PAGE
	add	x16, x16, __ZL71_logos_method$AppLibraryFix$SBHLibraryViewController$listLayoutProviderP24SBHLibraryViewControllerP13objc_selector@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp36:
; %bb.21:
Lloh44:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh45:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
Ltmp37:
Lloh46:
	adrp	x3, __ZL73_logos_orig$AppLibraryFix$SBHLibraryViewController$setListLayoutProvider$@PAGE
Lloh47:
	add	x3, x3, __ZL73_logos_orig$AppLibraryFix$SBHLibraryViewController$setListLayoutProvider$@PAGEOFF
	adrp	x16, __ZL75_logos_method$AppLibraryFix$SBHLibraryViewController$setListLayoutProvider$P24SBHLibraryViewControllerP13objc_selectorP11objc_object@PAGE
	add	x16, x16, __ZL75_logos_method$AppLibraryFix$SBHLibraryViewController$setListLayoutProvider$P24SBHLibraryViewControllerP13objc_selectorP11objc_object@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x20
	bl	_MSHookMessageEx
Ltmp38:
LBB0_22:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp75
	brk	#0xc471
Ltmp75:
	b	_objc_release
LBB0_23:
Ltmp27:
	b	LBB0_29
LBB0_24:
Ltmp32:
	b	LBB0_29
LBB0_25:
Ltmp39:
	b	LBB0_29
LBB0_26:
Ltmp19:
	b	LBB0_29
LBB0_27:
Ltmp10:
	b	LBB0_29
LBB0_28:
Ltmp24:
LBB0_29:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh2, Lloh3
	.loh AdrpLdr	Lloh0, Lloh1
	.loh AdrpAdd	Lloh6, Lloh7
	.loh AdrpAdd	Lloh4, Lloh5
	.loh AdrpAdd	Lloh8, Lloh9
	.loh AdrpAdd	Lloh12, Lloh13
	.loh AdrpLdr	Lloh10, Lloh11
	.loh AdrpAdd	Lloh16, Lloh17
	.loh AdrpLdr	Lloh14, Lloh15
	.loh AdrpLdr	Lloh18, Lloh19
	.loh AdrpAdd	Lloh22, Lloh23
	.loh AdrpLdr	Lloh20, Lloh21
	.loh AdrpAdd	Lloh24, Lloh25
	.loh AdrpAdd	Lloh28, Lloh29
	.loh AdrpLdr	Lloh26, Lloh27
	.loh AdrpAdd	Lloh32, Lloh33
	.loh AdrpLdr	Lloh30, Lloh31
	.loh AdrpAdd	Lloh34, Lloh35
	.loh AdrpAdd	Lloh36, Lloh37
	.loh AdrpAdd	Lloh38, Lloh39
	.loh AdrpAdd	Lloh42, Lloh43
	.loh AdrpLdr	Lloh40, Lloh41
	.loh AdrpAdd	Lloh46, Lloh47
	.loh AdrpLdr	Lloh44, Lloh45
Lfunc_end0:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table0:
Lexception0:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end0-Lcst_begin0
Lcst_begin0:
	.uleb128 Lfunc_begin0-Lfunc_begin0      ; >> Call Site 1 <<
	.uleb128 Ltmp0-Lfunc_begin0             ;   Call between Lfunc_begin0 and Ltmp0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp0-Lfunc_begin0             ; >> Call Site 2 <<
	.uleb128 Ltmp3-Ltmp0                    ;   Call between Ltmp0 and Ltmp3
	.uleb128 Ltmp24-Lfunc_begin0            ;     jumps to Ltmp24
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp4-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Ltmp9-Ltmp4                    ;   Call between Ltmp4 and Ltmp9
	.uleb128 Ltmp10-Lfunc_begin0            ;     jumps to Ltmp10
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp11-Lfunc_begin0            ; >> Call Site 4 <<
	.uleb128 Ltmp14-Ltmp11                  ;   Call between Ltmp11 and Ltmp14
	.uleb128 Ltmp24-Lfunc_begin0            ;     jumps to Ltmp24
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp15-Lfunc_begin0            ; >> Call Site 5 <<
	.uleb128 Ltmp18-Ltmp15                  ;   Call between Ltmp15 and Ltmp18
	.uleb128 Ltmp19-Lfunc_begin0            ;     jumps to Ltmp19
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp20-Lfunc_begin0            ; >> Call Site 6 <<
	.uleb128 Ltmp23-Ltmp20                  ;   Call between Ltmp20 and Ltmp23
	.uleb128 Ltmp24-Lfunc_begin0            ;     jumps to Ltmp24
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp25-Lfunc_begin0            ; >> Call Site 7 <<
	.uleb128 Ltmp26-Ltmp25                  ;   Call between Ltmp25 and Ltmp26
	.uleb128 Ltmp27-Lfunc_begin0            ;     jumps to Ltmp27
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp28-Lfunc_begin0            ; >> Call Site 8 <<
	.uleb128 Ltmp31-Ltmp28                  ;   Call between Ltmp28 and Ltmp31
	.uleb128 Ltmp32-Lfunc_begin0            ;     jumps to Ltmp32
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp33-Lfunc_begin0            ; >> Call Site 9 <<
	.uleb128 Ltmp38-Ltmp33                  ;   Call between Ltmp33 and Ltmp38
	.uleb128 Ltmp39-Lfunc_begin0            ;     jumps to Ltmp39
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp38-Lfunc_begin0            ; >> Call Site 10 <<
	.uleb128 Lfunc_end0-Ltmp38              ;   Call between Ltmp38 and Lfunc_end0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL101_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnFirstPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selector
__ZL101_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnFirstPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selector: ; @"_ZL101_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnFirstPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selector"
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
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
Lloh48:
	adrp	x8, __ZGVZL101_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnFirstPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE19disableTodayGesture@PAGE
Lloh49:
	add	x8, x8, __ZGVZL101_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnFirstPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE19disableTodayGesture@PAGEOFF
	ldaprb	w8, [x8]
	adrp	x21, __ZZL101_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnFirstPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE19disableTodayGesture@PAGE
	tbz	w8, #0, LBB1_4
LBB1_1:
	ldrb	w8, [x21, __ZZL101_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnFirstPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE19disableTodayGesture@PAGEOFF]
	tbz	w8, #0, LBB1_3
; %bb.2:
	mov	x0, #0                          ; =0x0
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
LBB1_3:
Lloh50:
	adrp	x8, __ZL99_logos_orig$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnFirstPageOrientations@PAGE
Lloh51:
	ldr	x2, [x8, __ZL99_logos_orig$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnFirstPageOrientations@PAGEOFF]
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp76
	brk	#0xc471
Ltmp76:
	braaz	x2
LBB1_4:
Lloh52:
	adrp	x8, __ZGVZL101_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnFirstPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE19disableTodayGesture@PAGE
Lloh53:
	add	x8, x8, __ZGVZL101_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnFirstPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE19disableTodayGesture@PAGEOFF
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	mov	x0, x8
	mov	x19, x1
	bl	___cxa_guard_acquire
	mov	x1, x19
	mov	x8, x0
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	cbz	w8, LBB1_1
; %bb.5:
Lloh54:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh55:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh56:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh57:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp40:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp41:
; %bb.6:
	mov	x21, x0
Lloh58:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.15@PAGE
Lloh59:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.15@PAGEOFF]
Ltmp43:
Lloh60:
	adrp	x2, l__unnamed_cfstring_.31@PAGE
Lloh61:
	add	x2, x2, l__unnamed_cfstring_.31@PAGEOFF
	bl	_objc_msgSend
Ltmp44:
; %bb.7:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
	adrp	x21, __ZZL101_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnFirstPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE19disableTodayGesture@PAGE
	strb	w20, [x21, __ZZL101_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnFirstPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE19disableTodayGesture@PAGEOFF]
Lloh62:
	adrp	x0, __ZGVZL101_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnFirstPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE19disableTodayGesture@PAGE
Lloh63:
	add	x0, x0, __ZGVZL101_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnFirstPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE19disableTodayGesture@PAGEOFF
	bl	___cxa_guard_release
	mov	x1, x19
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	b	LBB1_1
LBB1_8:
Ltmp45:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
	b	LBB1_10
LBB1_9:
Ltmp42:
	mov	x20, x0
LBB1_10:
Lloh64:
	adrp	x0, __ZGVZL101_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnFirstPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE19disableTodayGesture@PAGE
Lloh65:
	add	x0, x0, __ZGVZL101_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnFirstPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE19disableTodayGesture@PAGEOFF
	bl	___cxa_guard_abort
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh48, Lloh49
	.loh AdrpLdr	Lloh50, Lloh51
	.loh AdrpAdd	Lloh52, Lloh53
	.loh AdrpLdr	Lloh56, Lloh57
	.loh AdrpAdrp	Lloh54, Lloh56
	.loh AdrpLdr	Lloh54, Lloh55
	.loh AdrpAdd	Lloh60, Lloh61
	.loh AdrpLdr	Lloh58, Lloh59
	.loh AdrpAdd	Lloh62, Lloh63
	.loh AdrpAdd	Lloh64, Lloh65
Lfunc_end1:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table1:
Lexception1:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end1-Lcst_begin1
Lcst_begin1:
	.uleb128 Lfunc_begin1-Lfunc_begin1      ; >> Call Site 1 <<
	.uleb128 Ltmp40-Lfunc_begin1            ;   Call between Lfunc_begin1 and Ltmp40
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp40-Lfunc_begin1            ; >> Call Site 2 <<
	.uleb128 Ltmp41-Ltmp40                  ;   Call between Ltmp40 and Ltmp41
	.uleb128 Ltmp42-Lfunc_begin1            ;     jumps to Ltmp42
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp43-Lfunc_begin1            ; >> Call Site 3 <<
	.uleb128 Ltmp44-Ltmp43                  ;   Call between Ltmp43 and Ltmp44
	.uleb128 Ltmp45-Lfunc_begin1            ;     jumps to Ltmp45
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp44-Lfunc_begin1            ; >> Call Site 4 <<
	.uleb128 Lfunc_end1-Ltmp44              ;   Call between Ltmp44 and Lfunc_end1
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL100_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnLastPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selector
__ZL100_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnLastPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selector: ; @"_ZL100_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnLastPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selector"
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception2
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
Lloh66:
	adrp	x8, __ZGVZL100_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnLastPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE14disableGesture@PAGE
Lloh67:
	add	x8, x8, __ZGVZL100_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnLastPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE14disableGesture@PAGEOFF
	ldaprb	w8, [x8]
	adrp	x19, __ZZL100_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnLastPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE14disableGesture@PAGE
	tbz	w8, #0, LBB2_2
LBB2_1:
	ldrb	w8, [x19, __ZZL100_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnLastPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE14disableGesture@PAGEOFF]
	cmp	w8, #0
	mov	w8, #30                         ; =0x1e
	csel	x0, xzr, x8, ne
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB2_2:
Lloh68:
	adrp	x0, __ZGVZL100_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnLastPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE14disableGesture@PAGE
Lloh69:
	add	x0, x0, __ZGVZL100_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnLastPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE14disableGesture@PAGEOFF
	bl	___cxa_guard_acquire
	cbz	w0, LBB2_1
; %bb.3:
	adrp	x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh70:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh71:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp46:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp47:
; %bb.4:
	mov	x19, x0
Lloh72:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.15@PAGE
Lloh73:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.15@PAGEOFF]
Ltmp49:
Lloh74:
	adrp	x2, l__unnamed_cfstring_.13@PAGE
Lloh75:
	add	x2, x2, l__unnamed_cfstring_.13@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
Ltmp50:
; %bb.5:
	cbz	w0, LBB2_9
; %bb.6:
	ldr	x0, [x22, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp51:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp52:
; %bb.7:
Ltmp54:
	mov	x22, x0
Lloh76:
	adrp	x2, l__unnamed_cfstring_.34@PAGE
Lloh77:
	add	x2, x2, l__unnamed_cfstring_.34@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
Ltmp55:
; %bb.8:
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
	b	LBB2_10
LBB2_9:
	mov	w20, #1                         ; =0x1
LBB2_10:
	mov	x0, x19
	bl	_objc_release
	adrp	x19, __ZZL100_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnLastPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE14disableGesture@PAGE
	strb	w20, [x19, __ZZL100_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnLastPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE14disableGesture@PAGEOFF]
Lloh78:
	adrp	x0, __ZGVZL100_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnLastPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE14disableGesture@PAGE
Lloh79:
	add	x0, x0, __ZGVZL100_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnLastPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE14disableGesture@PAGEOFF
	bl	___cxa_guard_release
	b	LBB2_1
LBB2_11:
Ltmp56:
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
	b	LBB2_14
LBB2_12:
Ltmp48:
	mov	x20, x0
	b	LBB2_15
LBB2_13:
Ltmp53:
	mov	x20, x0
LBB2_14:
	mov	x0, x19
	bl	_objc_release
LBB2_15:
Lloh80:
	adrp	x0, __ZGVZL100_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnLastPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE14disableGesture@PAGE
Lloh81:
	add	x0, x0, __ZGVZL100_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnLastPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE14disableGesture@PAGEOFF
	bl	___cxa_guard_abort
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh66, Lloh67
	.loh AdrpAdd	Lloh68, Lloh69
	.loh AdrpLdr	Lloh70, Lloh71
	.loh AdrpAdd	Lloh74, Lloh75
	.loh AdrpLdr	Lloh72, Lloh73
	.loh AdrpAdd	Lloh76, Lloh77
	.loh AdrpAdd	Lloh78, Lloh79
	.loh AdrpAdd	Lloh80, Lloh81
Lfunc_end2:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table2:
Lexception2:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end2-Lcst_begin2
Lcst_begin2:
	.uleb128 Ltmp46-Lfunc_begin2            ; >> Call Site 1 <<
	.uleb128 Ltmp47-Ltmp46                  ;   Call between Ltmp46 and Ltmp47
	.uleb128 Ltmp48-Lfunc_begin2            ;     jumps to Ltmp48
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp49-Lfunc_begin2            ; >> Call Site 2 <<
	.uleb128 Ltmp52-Ltmp49                  ;   Call between Ltmp49 and Ltmp52
	.uleb128 Ltmp53-Lfunc_begin2            ;     jumps to Ltmp53
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp54-Lfunc_begin2            ; >> Call Site 3 <<
	.uleb128 Ltmp55-Ltmp54                  ;   Call between Ltmp54 and Ltmp55
	.uleb128 Ltmp56-Lfunc_begin2            ;     jumps to Ltmp56
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp55-Lfunc_begin2            ; >> Call Site 4 <<
	.uleb128 Lfunc_end2-Ltmp55              ;   Call between Ltmp55 and Lfunc_end2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL69_logos_method$AppLibrarySwitch$SBIconController$isAppLibrarySupportedP16SBIconControllerP13objc_selector
__ZL69_logos_method$AppLibrarySwitch$SBIconController$isAppLibrarySupportedP16SBIconControllerP13objc_selector: ; @"_ZL69_logos_method$AppLibrarySwitch$SBIconController$isAppLibrarySupportedP16SBIconControllerP13objc_selector"
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception3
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
Lloh82:
	adrp	x8, __ZGVZL69_logos_method$AppLibrarySwitch$SBIconController$isAppLibrarySupportedP16SBIconControllerP13objc_selectorE7enabled@PAGE
Lloh83:
	add	x8, x8, __ZGVZL69_logos_method$AppLibrarySwitch$SBIconController$isAppLibrarySupportedP16SBIconControllerP13objc_selectorE7enabled@PAGEOFF
	ldaprb	w8, [x8]
	adrp	x19, __ZZL69_logos_method$AppLibrarySwitch$SBIconController$isAppLibrarySupportedP16SBIconControllerP13objc_selectorE7enabled@PAGE
	tbz	w8, #0, LBB3_2
LBB3_1:
	ldrb	w0, [x19, __ZZL69_logos_method$AppLibrarySwitch$SBIconController$isAppLibrarySupportedP16SBIconControllerP13objc_selectorE7enabled@PAGEOFF]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
LBB3_2:
Lloh84:
	adrp	x0, __ZGVZL69_logos_method$AppLibrarySwitch$SBIconController$isAppLibrarySupportedP16SBIconControllerP13objc_selectorE7enabled@PAGE
Lloh85:
	add	x0, x0, __ZGVZL69_logos_method$AppLibrarySwitch$SBIconController$isAppLibrarySupportedP16SBIconControllerP13objc_selectorE7enabled@PAGEOFF
	bl	___cxa_guard_acquire
	cbz	w0, LBB3_1
; %bb.3:
Lloh86:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh87:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh88:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh89:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp57:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp58:
; %bb.4:
	mov	x19, x0
Lloh90:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.15@PAGE
Lloh91:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.15@PAGEOFF]
Ltmp60:
Lloh92:
	adrp	x2, l__unnamed_cfstring_.13@PAGE
Lloh93:
	add	x2, x2, l__unnamed_cfstring_.13@PAGEOFF
	bl	_objc_msgSend
Ltmp61:
; %bb.5:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	adrp	x19, __ZZL69_logos_method$AppLibrarySwitch$SBIconController$isAppLibrarySupportedP16SBIconControllerP13objc_selectorE7enabled@PAGE
	strb	w20, [x19, __ZZL69_logos_method$AppLibrarySwitch$SBIconController$isAppLibrarySupportedP16SBIconControllerP13objc_selectorE7enabled@PAGEOFF]
Lloh94:
	adrp	x0, __ZGVZL69_logos_method$AppLibrarySwitch$SBIconController$isAppLibrarySupportedP16SBIconControllerP13objc_selectorE7enabled@PAGE
Lloh95:
	add	x0, x0, __ZGVZL69_logos_method$AppLibrarySwitch$SBIconController$isAppLibrarySupportedP16SBIconControllerP13objc_selectorE7enabled@PAGEOFF
	bl	___cxa_guard_release
	b	LBB3_1
LBB3_6:
Ltmp62:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	b	LBB3_8
LBB3_7:
Ltmp59:
	mov	x20, x0
LBB3_8:
Lloh96:
	adrp	x0, __ZGVZL69_logos_method$AppLibrarySwitch$SBIconController$isAppLibrarySupportedP16SBIconControllerP13objc_selectorE7enabled@PAGE
Lloh97:
	add	x0, x0, __ZGVZL69_logos_method$AppLibrarySwitch$SBIconController$isAppLibrarySupportedP16SBIconControllerP13objc_selectorE7enabled@PAGEOFF
	bl	___cxa_guard_abort
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh82, Lloh83
	.loh AdrpAdd	Lloh84, Lloh85
	.loh AdrpLdr	Lloh88, Lloh89
	.loh AdrpAdrp	Lloh86, Lloh88
	.loh AdrpLdr	Lloh86, Lloh87
	.loh AdrpAdd	Lloh92, Lloh93
	.loh AdrpLdr	Lloh90, Lloh91
	.loh AdrpAdd	Lloh94, Lloh95
	.loh AdrpAdd	Lloh96, Lloh97
Lfunc_end3:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table3:
Lexception3:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end3-Lcst_begin3
Lcst_begin3:
	.uleb128 Ltmp57-Lfunc_begin3            ; >> Call Site 1 <<
	.uleb128 Ltmp58-Ltmp57                  ;   Call between Ltmp57 and Ltmp58
	.uleb128 Ltmp59-Lfunc_begin3            ;     jumps to Ltmp59
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp60-Lfunc_begin3            ; >> Call Site 2 <<
	.uleb128 Ltmp61-Ltmp60                  ;   Call between Ltmp60 and Ltmp61
	.uleb128 Ltmp62-Lfunc_begin3            ;     jumps to Ltmp62
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp61-Lfunc_begin3            ; >> Call Site 3 <<
	.uleb128 Lfunc_end3-Ltmp61              ;   Call between Ltmp61 and Lfunc_end3
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL71_logos_method$AppLibraryFix$SBHLibraryViewController$listLayoutProviderP24SBHLibraryViewControllerP13objc_selector
__ZL71_logos_method$AppLibraryFix$SBHLibraryViewController$listLayoutProviderP24SBHLibraryViewControllerP13objc_selector: ; @"_ZL71_logos_method$AppLibraryFix$SBHLibraryViewController$listLayoutProviderP24SBHLibraryViewControllerP13objc_selector"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh98:
	adrp	x8, __ZL24fixedLayoutForAppLibrary@PAGE
Lloh99:
	ldr	x8, [x8, __ZL24fixedLayoutForAppLibrary@PAGEOFF]
	cbz	x8, LBB4_2
; %bb.1:
	mov	x0, x8
	bl	_objc_retain
	b	LBB4_3
LBB4_2:
Lloh100:
	adrp	x8, __ZL69_logos_orig$AppLibraryFix$SBHLibraryViewController$listLayoutProvider@PAGE
Lloh101:
	ldr	x8, [x8, __ZL69_logos_orig$AppLibraryFix$SBHLibraryViewController$listLayoutProvider@PAGEOFF]
	blraaz	x8
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
LBB4_3:
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp77
	brk	#0xc471
Ltmp77:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh98, Lloh99
	.loh AdrpLdr	Lloh100, Lloh101
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZL75_logos_method$AppLibraryFix$SBHLibraryViewController$setListLayoutProvider$P24SBHLibraryViewControllerP13objc_selectorP11objc_object
__ZL75_logos_method$AppLibraryFix$SBHLibraryViewController$setListLayoutProvider$P24SBHLibraryViewControllerP13objc_selectorP11objc_object: ; @"_ZL75_logos_method$AppLibraryFix$SBHLibraryViewController$setListLayoutProvider$P24SBHLibraryViewControllerP13objc_selectorP11objc_object"
Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception4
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
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	adrp	x23, __ZL24fixedLayoutForAppLibrary@PAGE
	ldr	x2, [x23, __ZL24fixedLayoutForAppLibrary@PAGEOFF]
	cbnz	x2, LBB5_8
; %bb.1:
Lloh102:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh103:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh104:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh105:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp63:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp64:
; %bb.2:
	mov	x22, x0
Lloh106:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh107:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Ltmp65:
	bl	_objc_msgSend
Ltmp66:
; %bb.3:
	cmp	x0, #14
	b.lo	LBB5_6
; %bb.4:
Ltmp67:
Lloh108:
	adrp	x0, l_.str.23@PAGE
Lloh109:
	add	x0, x0, l_.str.23@PAGEOFF
	bl	_rl_getClass
Ltmp68:
; %bb.5:
Ltmp69:
	bl	_objc_opt_new
Ltmp70:
	b	LBB5_7
LBB5_6:
	mov	x0, #0                          ; =0x0
LBB5_7:
	ldr	x8, [x23, __ZL24fixedLayoutForAppLibrary@PAGEOFF]
	str	x0, [x23, __ZL24fixedLayoutForAppLibrary@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	ldr	x2, [x23, __ZL24fixedLayoutForAppLibrary@PAGEOFF]
LBB5_8:
Lloh110:
	adrp	x8, __ZL73_logos_orig$AppLibraryFix$SBHLibraryViewController$setListLayoutProvider$@PAGE
Lloh111:
	ldr	x8, [x8, __ZL73_logos_orig$AppLibraryFix$SBHLibraryViewController$setListLayoutProvider$@PAGEOFF]
Ltmp72:
	mov	x0, x21
	mov	x1, x20
	blraaz	x8
Ltmp73:
; %bb.9:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp78
	brk	#0xc471
Ltmp78:
	b	_objc_release
LBB5_10:
Ltmp71:
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
	b	LBB5_12
LBB5_11:
Ltmp74:
	mov	x20, x0
LBB5_12:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh104, Lloh105
	.loh AdrpAdrp	Lloh102, Lloh104
	.loh AdrpLdr	Lloh102, Lloh103
	.loh AdrpLdr	Lloh106, Lloh107
	.loh AdrpAdd	Lloh108, Lloh109
	.loh AdrpLdr	Lloh110, Lloh111
Lfunc_end4:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table5:
Lexception4:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end4-Lcst_begin4
Lcst_begin4:
	.uleb128 Lfunc_begin4-Lfunc_begin4      ; >> Call Site 1 <<
	.uleb128 Ltmp63-Lfunc_begin4            ;   Call between Lfunc_begin4 and Ltmp63
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp63-Lfunc_begin4            ; >> Call Site 2 <<
	.uleb128 Ltmp64-Ltmp63                  ;   Call between Ltmp63 and Ltmp64
	.uleb128 Ltmp74-Lfunc_begin4            ;     jumps to Ltmp74
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp65-Lfunc_begin4            ; >> Call Site 3 <<
	.uleb128 Ltmp70-Ltmp65                  ;   Call between Ltmp65 and Ltmp70
	.uleb128 Ltmp71-Lfunc_begin4            ;     jumps to Ltmp71
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp70-Lfunc_begin4            ; >> Call Site 4 <<
	.uleb128 Ltmp72-Ltmp70                  ;   Call between Ltmp70 and Ltmp72
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp72-Lfunc_begin4            ; >> Call Site 5 <<
	.uleb128 Ltmp73-Ltmp72                  ;   Call between Ltmp72 and Ltmp73
	.uleb128 Ltmp74-Lfunc_begin4            ;     jumps to Ltmp74
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp73-Lfunc_begin4            ; >> Call Site 6 <<
	.uleb128 Lfunc_end4-Ltmp73              ;   Call between Ltmp73 and Lfunc_end4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end4:
	.p2align	2, 0x0
                                        ; -- End function
.zerofill __DATA,__bss,__ZL24fixedLayoutForAppLibrary,8,3 ; @_ZL24fixedLayoutForAppLibrary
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
	.asciz	"isEnabled"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.2
_OBJC_SELECTOR_REFERENCES_.2:
	.quad	l_OBJC_METH_VAR_NAME_.1

	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"[Atria]: Loading hooks from %s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	30                              ; 0x1e

	.section	__TEXT,__cstring,cstring_literals
l_.str.3:                               ; @.str.3
	.asciz	"src/Hooks/AppLibrary.xm"

l_.str.4:                               ; @.str.4
	.asciz	"SBRootFolderControllerConfiguration"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.5:                ; @OBJC_METH_VAR_NAME_.5
	.asciz	"ignoresOverscrollOnFirstPageOrientations"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.6
_OBJC_SELECTOR_REFERENCES_.6:
	.quad	l_OBJC_METH_VAR_NAME_.5

.zerofill __DATA,__bss,__ZL99_logos_orig$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnFirstPageOrientations,8,3 ; @"_ZL99_logos_orig$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnFirstPageOrientations"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.7:                ; @OBJC_METH_VAR_NAME_.7
	.asciz	"ignoresOverscrollOnLastPageOrientations"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.8
_OBJC_SELECTOR_REFERENCES_.8:
	.quad	l_OBJC_METH_VAR_NAME_.7

.zerofill __DATA,__bss,__ZL98_logos_orig$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnLastPageOrientations,8,3 ; @"_ZL98_logos_orig$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnLastPageOrientations"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.9:                ; @OBJC_METH_VAR_NAME_.9
	.asciz	"installsEveryHook"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.10
_OBJC_SELECTOR_REFERENCES_.10:
	.quad	l_OBJC_METH_VAR_NAME_.9

	.section	__TEXT,__cstring,cstring_literals
l_.str.12:                              ; @.str.12
	.asciz	"enableAppLibrary"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.13
l__unnamed_cfstring_.13:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.12
	.quad	16                              ; 0x10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.14:               ; @OBJC_METH_VAR_NAME_.14
	.asciz	"boolValueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.15
_OBJC_SELECTOR_REFERENCES_.15:
	.quad	l_OBJC_METH_VAR_NAME_.14

	.section	__TEXT,__cstring,cstring_literals
l_.str.16:                              ; @.str.16
	.asciz	"SBIconController"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.17:               ; @OBJC_METH_VAR_NAME_.17
	.asciz	"isAppLibrarySupported"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.18
_OBJC_SELECTOR_REFERENCES_.18:
	.quad	l_OBJC_METH_VAR_NAME_.17

.zerofill __DATA,__bss,__ZL67_logos_orig$AppLibrarySwitch$SBIconController$isAppLibrarySupported,8,3 ; @"_ZL67_logos_orig$AppLibrarySwitch$SBIconController$isAppLibrarySupported"
	.section	__TEXT,__cstring,cstring_literals
l_.str.20:                              ; @.str.20
	.asciz	"layoutEnabled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.21
l__unnamed_cfstring_.21:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.20
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.22:                              ; @.str.22
	.asciz	"SBHDefaultIconListLayoutProvider"

l_.str.23:                              ; @.str.23
	.asciz	"ARIAppLibraryIconListLayoutProvider"

l_.str.24:                              ; @.str.24
	.asciz	"SBHLibraryViewController"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.25:               ; @OBJC_METH_VAR_NAME_.25
	.asciz	"listLayoutProvider"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.26
_OBJC_SELECTOR_REFERENCES_.26:
	.quad	l_OBJC_METH_VAR_NAME_.25

.zerofill __DATA,__bss,__ZL69_logos_orig$AppLibraryFix$SBHLibraryViewController$listLayoutProvider,8,3 ; @"_ZL69_logos_orig$AppLibraryFix$SBHLibraryViewController$listLayoutProvider"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.27:               ; @OBJC_METH_VAR_NAME_.27
	.asciz	"setListLayoutProvider:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.28
_OBJC_SELECTOR_REFERENCES_.28:
	.quad	l_OBJC_METH_VAR_NAME_.27

.zerofill __DATA,__bss,__ZL73_logos_orig$AppLibraryFix$SBHLibraryViewController$setListLayoutProvider$,8,3 ; @"_ZL73_logos_orig$AppLibraryFix$SBHLibraryViewController$setListLayoutProvider$"
.zerofill __DATA,__bss,__ZZL101_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnFirstPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE19disableTodayGesture,1,0 ; @"_ZZL101_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnFirstPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE19disableTodayGesture"
.zerofill __DATA,__bss,__ZGVZL101_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnFirstPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE19disableTodayGesture,8,3 ; @"_ZGVZL101_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnFirstPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE19disableTodayGesture"
	.section	__TEXT,__cstring,cstring_literals
l_.str.30:                              ; @.str.30
	.asciz	"disableTodayGesture"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.31
l__unnamed_cfstring_.31:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.30
	.quad	19                              ; 0x13

.zerofill __DATA,__bss,__ZZL100_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnLastPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE14disableGesture,1,0 ; @"_ZZL100_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnLastPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE14disableGesture"
.zerofill __DATA,__bss,__ZGVZL100_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnLastPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE14disableGesture,8,3 ; @"_ZGVZL100_logos_method$_ungrouped$SBRootFolderControllerConfiguration$ignoresOverscrollOnLastPageOrientationsP35SBRootFolderControllerConfigurationP13objc_selectorE14disableGesture"
	.section	__TEXT,__cstring,cstring_literals
l_.str.33:                              ; @.str.33
	.asciz	"disableAppLibraryGesture"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.34
l__unnamed_cfstring_.34:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.33
	.quad	24                              ; 0x18

.zerofill __DATA,__bss,__ZZL69_logos_method$AppLibrarySwitch$SBIconController$isAppLibrarySupportedP16SBIconControllerP13objc_selectorE7enabled,1,0 ; @"_ZZL69_logos_method$AppLibrarySwitch$SBIconController$isAppLibrarySupportedP16SBIconControllerP13objc_selectorE7enabled"
.zerofill __DATA,__bss,__ZGVZL69_logos_method$AppLibrarySwitch$SBIconController$isAppLibrarySupportedP16SBIconControllerP13objc_selectorE7enabled,8,3 ; @"_ZGVZL69_logos_method$AppLibrarySwitch$SBIconController$isAppLibrarySupportedP16SBIconControllerP13objc_selectorE7enabled"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.35:               ; @OBJC_METH_VAR_NAME_.35
	.asciz	"firmwareVersion"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.36
_OBJC_SELECTOR_REFERENCES_.36:
	.quad	l_OBJC_METH_VAR_NAME_.35

	.section	__DATA,__rl_ctors,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_tweak_name
	.quad	__ZL24_logosLocalCtor_7ea7e065iPPcS0_
	.section	__DATA,__objc_imageinfo,regular,no_dead_strip
L_OBJC_IMAGE_INFO:
	.long	0
	.long	80

	.section	__TEXT,__cstring,cstring_literals
l_rl_tweak_name:
	.asciz	"Atria"
.subsections_via_symbols
