	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
                                        ; Start of file scope inline assembly


                                        ; End of file scope inline assembly
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL24_logosLocalCtor_7d006fd9iPPcS0_
__ZL24_logosLocalCtor_7d006fd9iPPcS0_:  ; @_ZL24_logosLocalCtor_7d006fd9iPPcS0_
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
Lloh0:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh1:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh3:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh4:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh5:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
Ltmp0:
	bl	_objc_msgSend
Ltmp1:
; %bb.1:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	cbz	w20, LBB0_13
; %bb.2:
Lloh6:
	adrp	x8, l_.str.3@PAGE
Lloh7:
	add	x8, x8, l_.str.3@PAGEOFF
	str	x8, [sp]
Lloh8:
	adrp	x0, l__unnamed_cfstring_@PAGE
Lloh9:
	add	x0, x0, l__unnamed_cfstring_@PAGEOFF
	bl	_rl_log
Lloh10:
	adrp	x0, l_.str.4@PAGE
Lloh11:
	add	x0, x0, l_.str.4@PAGEOFF
	bl	_rl_getClass
Lloh12:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.9@PAGE
Lloh13:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.9@PAGEOFF]
	mov	x1, x19
	bl	_rl_class_getInstanceMethod
	cbz	x0, LBB0_7
; %bb.3:
	mov	w1, #2                          ; =0x2
	bl	_rl_method_copyArgumentType
	cbz	x0, LBB0_7
; %bb.4:
	mov	x20, x0
	mov	w9, #1                          ; =0x1
	mov	x10, #275                       ; =0x113
	movk	x10, #19, lsl #32
	mov	x8, x0
LBB0_5:                                 ; =>This Inner Loop Header: Depth=1
	ldrb	w11, [x8]
	sub	w12, w11, #78
	cmp	w12, #36
	lsl	x12, x9, x12
	and	x12, x12, x10
	ccmp	x12, #0, #4, ls
	b.eq	LBB0_8
; %bb.6:                                ;   in Loop: Header=BB0_5 Depth=1
	add	x8, x8, #1
	b	LBB0_5
LBB0_7:
	mov	x20, #0                         ; =0x0
	adrp	x8, __ZL14ariMetricsSize@PAGE
	str	xzr, [x8, __ZL14ariMetricsSize@PAGEOFF]
	b	LBB0_12
LBB0_8:
	str	xzr, [sp, #8]
	cmp	w11, #94
	b.ne	LBB0_10
; %bb.9:
Ltmp3:
	add	x0, x8, #1
	add	x1, sp, #8
	mov	x2, #0                          ; =0x0
	bl	_NSGetSizeAndAlignment
Ltmp4:
LBB0_10:
	mov	x0, x20
	bl	_free
	ldr	x20, [sp, #8]
	adrp	x8, __ZL14ariMetricsSize@PAGE
	str	x20, [x8, __ZL14ariMetricsSize@PAGEOFF]
	sub	x8, x20, #1
	mov	w9, #65534                      ; =0xfffe
	cmp	x8, x9
	b.hi	LBB0_12
; %bb.11:
	mov	w0, #1                          ; =0x1
	mov	x1, x20
	bl	_calloc
	adrp	x8, __ZL16ariCachedMetrics@PAGE
	str	x0, [x8, __ZL16ariCachedMetrics@PAGEOFF]
LBB0_12:
	str	x20, [sp]
Lloh14:
	adrp	x0, l__unnamed_cfstring_.7@PAGE
Lloh15:
	add	x0, x0, l__unnamed_cfstring_.7@PAGEOFF
	bl	_rl_log
Lloh16:
	adrp	x0, l_.str.4@PAGE
Lloh17:
	add	x0, x0, l_.str.4@PAGEOFF
	bl	_rl_getClass
Lloh18:
	adrp	x3, __ZL69_logos_orig$_ungrouped$SBRootFolderView$layoutPageControlWithMetrics$@PAGE
Lloh19:
	add	x3, x3, __ZL69_logos_orig$_ungrouped$SBRootFolderView$layoutPageControlWithMetrics$@PAGEOFF
	adrp	x16, __ZL71_logos_method$_ungrouped$SBRootFolderView$layoutPageControlWithMetrics$P16SBRootFolderViewP13objc_selectorPK23SBRootFolderViewMetrics@PAGE
	add	x16, x16, __ZL71_logos_method$_ungrouped$SBRootFolderView$layoutPageControlWithMetrics$P16SBRootFolderViewP13objc_selectorPK23SBRootFolderViewMetrics@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x1, x19
	bl	_MSHookMessageEx
LBB0_13:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	retab
LBB0_14:
Ltmp5:
	mov	x21, x0
	cmp	w1, #1
	b.ne	LBB0_17
; %bb.15:
	mov	x0, x21
	bl	_objc_begin_catch
	str	xzr, [sp, #8]
	bl	_objc_end_catch
	b	LBB0_10
LBB0_16:
Ltmp2:
	mov	x21, x0
	mov	x0, x19
	bl	_objc_release
LBB0_17:
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh4, Lloh5
	.loh AdrpLdr	Lloh2, Lloh3
	.loh AdrpAdrp	Lloh0, Lloh2
	.loh AdrpLdr	Lloh0, Lloh1
	.loh AdrpLdr	Lloh12, Lloh13
	.loh AdrpAdd	Lloh10, Lloh11
	.loh AdrpAdd	Lloh8, Lloh9
	.loh AdrpAdd	Lloh6, Lloh7
	.loh AdrpAdd	Lloh18, Lloh19
	.loh AdrpAdd	Lloh16, Lloh17
	.loh AdrpAdd	Lloh14, Lloh15
Lfunc_end0:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table0:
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
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Ltmp3-Ltmp1                    ;   Call between Ltmp1 and Ltmp3
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp3-Lfunc_begin0             ; >> Call Site 4 <<
	.uleb128 Ltmp4-Ltmp3                    ;   Call between Ltmp3 and Ltmp4
	.uleb128 Ltmp5-Lfunc_begin0             ;     jumps to Ltmp5
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp4-Lfunc_begin0             ; >> Call Site 5 <<
	.uleb128 Lfunc_end0-Ltmp4               ;   Call between Ltmp4 and Lfunc_end0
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
Ltmp23:                                 ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp23
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL71_logos_method$_ungrouped$SBRootFolderView$layoutPageControlWithMetrics$P16SBRootFolderViewP13objc_selectorPK23SBRootFolderViewMetrics
__ZL71_logos_method$_ungrouped$SBRootFolderView$layoutPageControlWithMetrics$P16SBRootFolderViewP13objc_selectorPK23SBRootFolderViewMetrics: ; @"_ZL71_logos_method$_ungrouped$SBRootFolderView$layoutPageControlWithMetrics$P16SBRootFolderViewP13objc_selectorPK23SBRootFolderViewMetrics"
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception1
; %bb.0:
	pacibsp
	stp	d13, d12, [sp, #-96]!           ; 16-byte Folded Spill
	stp	d11, d10, [sp, #16]             ; 16-byte Folded Spill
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
	.cfi_offset b10, -72
	.cfi_offset b11, -80
	.cfi_offset b12, -88
	.cfi_offset b13, -96
	mov	x21, x2
	mov	x19, x1
	mov	x20, x0
Lloh20:
	adrp	x8, __ZL16ariCachedMetrics@PAGE
Lloh21:
	ldr	x0, [x8, __ZL16ariCachedMetrics@PAGEOFF]
	cbz	x2, LBB1_3
; %bb.1:
	cbz	x0, LBB1_3
; %bb.2:
Lloh22:
	adrp	x8, __ZL14ariMetricsSize@PAGE
Lloh23:
	ldr	x2, [x8, __ZL14ariMetricsSize@PAGEOFF]
	mov	x1, x21
	bl	_memcpy
	adrp	x8, __ZL20ariHaveCachedMetrics@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, __ZL20ariHaveCachedMetrics@PAGEOFF]
	b	LBB1_5
LBB1_3:
	cbnz	x21, LBB1_5
; %bb.4:
	adrp	x8, __ZL20ariHaveCachedMetrics@PAGE
	ldrb	w8, [x8, __ZL20ariHaveCachedMetrics@PAGEOFF]
	mov	x21, x0
	cmp	w8, #1
	b.ne	LBB1_14
LBB1_5:
Lloh24:
	adrp	x8, __ZL69_logos_orig$_ungrouped$SBRootFolderView$layoutPageControlWithMetrics$@PAGE
Lloh25:
	ldr	x8, [x8, __ZL69_logos_orig$_ungrouped$SBRootFolderView$layoutPageControlWithMetrics$@PAGEOFF]
	mov	x0, x20
	mov	x1, x19
	mov	x2, x21
	blraaz	x8
Lloh26:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh27:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh28:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh29:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh30:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.11@PAGE
Lloh31:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.11@PAGEOFF]
Ltmp6:
	bl	_objc_msgSend
Ltmp7:
; %bb.6:
	cmp	x0, #16
	b.lo	LBB1_8
; %bb.7:
Lloh32:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh33:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp11:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp12:
	b	LBB1_9
LBB1_8:
Lloh34:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.15@PAGE
Lloh35:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.15@PAGEOFF]
Ltmp8:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp9:
LBB1_9:
	mov	x20, x0
Lloh36:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh37:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Ltmp14:
	bl	_objc_msgSend
Ltmp15:
; %bb.10:
	mov.16b	v11, v0
	mov.16b	v10, v1
	mov.16b	v8, v2
	mov.16b	v9, v3
Lloh38:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.22@PAGE
Lloh39:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.22@PAGEOFF]
Ltmp16:
Lloh40:
	adrp	x2, l__unnamed_cfstring_.20@PAGE
Lloh41:
	add	x2, x2, l__unnamed_cfstring_.20@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
Ltmp17:
; %bb.11:
Ltmp18:
	mov.16b	v12, v0
Lloh42:
	adrp	x2, l__unnamed_cfstring_.25@PAGE
Lloh43:
	add	x2, x2, l__unnamed_cfstring_.25@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
Ltmp19:
; %bb.12:
	fcvt	d1, s12
	fadd	d2, d11, d1
	fcvt	d0, s0
	fadd	d1, d10, d0
Lloh44:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.27@PAGE
Lloh45:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.27@PAGEOFF]
Ltmp20:
	mov	x0, x20
	mov.16b	v0, v2
	mov.16b	v2, v8
	mov.16b	v3, v9
	bl	_objc_msgSend
Ltmp21:
; %bb.13:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #16]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp], #96             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp24
	brk	#0xc471
Ltmp24:
	b	_objc_release
LBB1_14:
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #16]             ; 16-byte Folded Reload
	ldp	d13, d12, [sp], #96             ; 16-byte Folded Reload
	retab
LBB1_15:
Ltmp10:
	b	LBB1_17
LBB1_16:
Ltmp13:
LBB1_17:
	mov	x21, x0
	b	LBB1_19
LBB1_18:
Ltmp22:
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
LBB1_19:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh20, Lloh21
	.loh AdrpLdr	Lloh22, Lloh23
	.loh AdrpLdr	Lloh30, Lloh31
	.loh AdrpLdr	Lloh28, Lloh29
	.loh AdrpAdrp	Lloh26, Lloh28
	.loh AdrpLdr	Lloh26, Lloh27
	.loh AdrpLdr	Lloh24, Lloh25
	.loh AdrpLdr	Lloh32, Lloh33
	.loh AdrpLdr	Lloh34, Lloh35
	.loh AdrpLdr	Lloh36, Lloh37
	.loh AdrpAdd	Lloh40, Lloh41
	.loh AdrpLdr	Lloh38, Lloh39
	.loh AdrpAdd	Lloh42, Lloh43
	.loh AdrpLdr	Lloh44, Lloh45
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
	.uleb128 Ltmp6-Lfunc_begin1             ;   Call between Lfunc_begin1 and Ltmp6
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp6-Lfunc_begin1             ; >> Call Site 2 <<
	.uleb128 Ltmp12-Ltmp6                   ;   Call between Ltmp6 and Ltmp12
	.uleb128 Ltmp13-Lfunc_begin1            ;     jumps to Ltmp13
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp8-Lfunc_begin1             ; >> Call Site 3 <<
	.uleb128 Ltmp9-Ltmp8                    ;   Call between Ltmp8 and Ltmp9
	.uleb128 Ltmp10-Lfunc_begin1            ;     jumps to Ltmp10
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp14-Lfunc_begin1            ; >> Call Site 4 <<
	.uleb128 Ltmp21-Ltmp14                  ;   Call between Ltmp14 and Ltmp21
	.uleb128 Ltmp22-Lfunc_begin1            ;     jumps to Ltmp22
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp21-Lfunc_begin1            ; >> Call Site 5 <<
	.uleb128 Lfunc_end1-Ltmp21              ;   Call between Ltmp21 and Lfunc_end1
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end1:
	.p2align	2, 0x0
                                        ; -- End function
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
	.asciz	"src/Hooks/PageDots.xm"

l_.str.4:                               ; @.str.4
	.asciz	"SBRootFolderView"

.zerofill __DATA,__bss,__ZL14ariMetricsSize,8,3 ; @_ZL14ariMetricsSize
.zerofill __DATA,__bss,__ZL16ariCachedMetrics,8,3 ; @_ZL16ariCachedMetrics
l_.str.6:                               ; @.str.6
	.asciz	"[Atria]: SBRootFolderViewMetrics is %zu bytes"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.7
l__unnamed_cfstring_.7:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.6
	.quad	45                              ; 0x2d

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.8:                ; @OBJC_METH_VAR_NAME_.8
	.asciz	"layoutPageControlWithMetrics:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.9
_OBJC_SELECTOR_REFERENCES_.9:
	.quad	l_OBJC_METH_VAR_NAME_.8

.zerofill __DATA,__bss,__ZL69_logos_orig$_ungrouped$SBRootFolderView$layoutPageControlWithMetrics$,8,3 ; @"_ZL69_logos_orig$_ungrouped$SBRootFolderView$layoutPageControlWithMetrics$"
.zerofill __DATA,__bss,__ZL20ariHaveCachedMetrics,1,0 ; @_ZL20ariHaveCachedMetrics
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.10:               ; @OBJC_METH_VAR_NAME_.10
	.asciz	"firmwareVersion"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.11
_OBJC_SELECTOR_REFERENCES_.11:
	.quad	l_OBJC_METH_VAR_NAME_.10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.12:               ; @OBJC_METH_VAR_NAME_.12
	.asciz	"scrollAccessoryView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.13
_OBJC_SELECTOR_REFERENCES_.13:
	.quad	l_OBJC_METH_VAR_NAME_.12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.14:               ; @OBJC_METH_VAR_NAME_.14
	.asciz	"pageControl"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.15
_OBJC_SELECTOR_REFERENCES_.15:
	.quad	l_OBJC_METH_VAR_NAME_.14

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.16:               ; @OBJC_METH_VAR_NAME_.16
	.asciz	"frame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.17
_OBJC_SELECTOR_REFERENCES_.17:
	.quad	l_OBJC_METH_VAR_NAME_.16

	.section	__TEXT,__cstring,cstring_literals
l_.str.19:                              ; @.str.19
	.asciz	"pagedot_offsetX"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.20
l__unnamed_cfstring_.20:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.19
	.quad	15                              ; 0xf

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.21:               ; @OBJC_METH_VAR_NAME_.21
	.asciz	"floatValueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.22
_OBJC_SELECTOR_REFERENCES_.22:
	.quad	l_OBJC_METH_VAR_NAME_.21

	.section	__TEXT,__cstring,cstring_literals
l_.str.24:                              ; @.str.24
	.asciz	"pagedot_offsetY"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.25
l__unnamed_cfstring_.25:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.24
	.quad	15                              ; 0xf

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.26:               ; @OBJC_METH_VAR_NAME_.26
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.27
_OBJC_SELECTOR_REFERENCES_.27:
	.quad	l_OBJC_METH_VAR_NAME_.26

	.section	__DATA,__rl_ctors,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_tweak_name
	.quad	__ZL24_logosLocalCtor_7d006fd9iPPcS0_
	.section	__DATA,__objc_imageinfo,regular,no_dead_strip
L_OBJC_IMAGE_INFO:
	.long	0
	.long	80

	.section	__TEXT,__cstring,cstring_literals
l_rl_tweak_name:
	.asciz	"Atria"
.subsections_via_symbols
