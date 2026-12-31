	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
                                        ; Start of file scope inline assembly


                                        ; End of file scope inline assembly
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL60_logos_property$_ungrouped$SBIconView$_atriaLastIconListViewP10SBIconViewP13objc_selector
__ZL60_logos_property$_ungrouped$SBIconView$_atriaLastIconListViewP10SBIconViewP13objc_selector: ; @"_ZL60_logos_property$_ungrouped$SBIconView$_atriaLastIconListViewP10SBIconViewP13objc_selector"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x16, __ZL60_logos_property$_ungrouped$SBIconView$_atriaLastIconListViewP10SBIconViewP13objc_selector@PAGE
	add	x16, x16, __ZL60_logos_property$_ungrouped$SBIconView$_atriaLastIconListViewP10SBIconViewP13objc_selector@PAGEOFF
	paciza	x16
	mov	x1, x16
	bl	_rl_objc_getAssociatedObject
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp598
	brk	#0xc471
Ltmp598:
	b	_objc_autoreleaseReturnValue
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZL63_logos_property$_ungrouped$SBIconView$set_atriaLastIconListViewP10SBIconViewP13objc_selectorP14SBIconListView
__ZL63_logos_property$_ungrouped$SBIconView$set_atriaLastIconListViewP10SBIconViewP13objc_selectorP14SBIconListView: ; @"_ZL63_logos_property$_ungrouped$SBIconView$set_atriaLastIconListViewP10SBIconViewP13objc_selectorP14SBIconListView"
	.cfi_startproc
; %bb.0:
	adrp	x16, __ZL60_logos_property$_ungrouped$SBIconView$_atriaLastIconListViewP10SBIconViewP13objc_selector@PAGE
	add	x16, x16, __ZL60_logos_property$_ungrouped$SBIconView$_atriaLastIconListViewP10SBIconViewP13objc_selector@PAGEOFF
	paciza	x16
	mov	x1, x16
	mov	w3, #1                          ; =0x1
	b	_rl_objc_setAssociatedObject
	.cfi_endproc
                                        ; -- End function
	.globl	_ARIIconViewOptionalHooks       ; -- Begin function ARIIconViewOptionalHooks
	.p2align	2
_ARIIconViewOptionalHooks:              ; @ARIIconViewOptionalHooks
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception0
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
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh0:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh1:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh2:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh3:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
Ltmp0:
	bl	_objc_msgSend
Ltmp1:
; %bb.1:
	mov	x20, x0
	adrp	x21, __ZL14ariScaleHooked@PAGE
	ldrb	w8, [x21, __ZL14ariScaleHooked@PAGEOFF]
	tbnz	w8, #0, LBB2_9
; %bb.2:
	tbnz	w20, #0, LBB2_5
; %bb.3:
Lloh4:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.4@PAGE
Lloh5:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.4@PAGEOFF]
Ltmp2:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp3:
; %bb.4:
	cbz	w0, LBB2_11
LBB2_5:
	mov	w8, #1                          ; =0x1
	strb	w8, [x21, __ZL14ariScaleHooked@PAGEOFF]
Ltmp4:
Lloh6:
	adrp	x0, l_.str@PAGE
Lloh7:
	add	x0, x0, l_.str@PAGEOFF
	bl	_rl_getClass
Ltmp5:
; %bb.6:
	mov	x21, x0
Lloh8:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.6@PAGE
Lloh9:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.6@PAGEOFF]
Ltmp6:
Lloh10:
	adrp	x3, __ZL49_logos_orig$IconScale$SBIconView$iconContentScale@PAGE
Lloh11:
	add	x3, x3, __ZL49_logos_orig$IconScale$SBIconView$iconContentScale@PAGEOFF
	adrp	x16, __ZL51_logos_method$IconScale$SBIconView$iconContentScaleP10SBIconViewP13objc_selector@PAGE
	add	x16, x16, __ZL51_logos_method$IconScale$SBIconView$iconContentScaleP10SBIconViewP13objc_selector@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp7:
; %bb.7:
Lloh12:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh13:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
Ltmp8:
Lloh14:
	adrp	x3, __ZL62_logos_orig$IconScale$SBIconView$_updateIconImageViewAnimated$@PAGE
Lloh15:
	add	x3, x3, __ZL62_logos_orig$IconScale$SBIconView$_updateIconImageViewAnimated$@PAGEOFF
	adrp	x16, __ZL64_logos_method$IconScale$SBIconView$_updateIconImageViewAnimated$P10SBIconViewP13objc_selectorb@PAGE
	add	x16, x16, __ZL64_logos_method$IconScale$SBIconView$_updateIconImageViewAnimated$P10SBIconViewP13objc_selectorb@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x21
	bl	_MSHookMessageEx
Ltmp9:
; %bb.8:
Lloh16:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.10@PAGE
Lloh17:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.10@PAGEOFF]
Ltmp10:
Lloh18:
	adrp	x3, __ZL53_logos_orig$IconScale$SBIconView$setIconContentScale$@PAGE
Lloh19:
	add	x3, x3, __ZL53_logos_orig$IconScale$SBIconView$setIconContentScale$@PAGEOFF
	adrp	x16, __ZL55_logos_method$IconScale$SBIconView$setIconContentScale$P10SBIconViewP13objc_selectord@PAGE
	add	x16, x16, __ZL55_logos_method$IconScale$SBIconView$setIconContentScale$P10SBIconViewP13objc_selectord@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x21
	bl	_MSHookMessageEx
Ltmp11:
LBB2_9:
	adrp	x8, __ZL15ariShadowHooked@PAGE
	ldrb	w8, [x8, __ZL15ariShadowHooked@PAGEOFF]
	tbnz	w8, #0, LBB2_17
; %bb.10:
	tbz	w20, #0, LBB2_12
	b	LBB2_14
LBB2_11:
	adrp	x8, __ZL15ariShadowHooked@PAGE
	ldrb	w8, [x8, __ZL15ariShadowHooked@PAGEOFF]
	tbnz	w8, #0, LBB2_17
LBB2_12:
Lloh20:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh21:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp13:
Lloh22:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh23:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
Ltmp14:
; %bb.13:
	cbz	w0, LBB2_17
LBB2_14:
	adrp	x8, __ZL15ariShadowHooked@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, __ZL15ariShadowHooked@PAGEOFF]
Ltmp15:
Lloh24:
	adrp	x0, l_.str@PAGE
Lloh25:
	add	x0, x0, l_.str@PAGEOFF
	bl	_rl_getClass
Ltmp16:
; %bb.15:
	mov	x21, x0
Lloh26:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.15@PAGE
Lloh27:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.15@PAGEOFF]
Ltmp17:
Lloh28:
	adrp	x3, __ZL54_logos_orig$DropShadow$SBIconView$setEditing$animated$@PAGE
Lloh29:
	add	x3, x3, __ZL54_logos_orig$DropShadow$SBIconView$setEditing$animated$@PAGEOFF
	adrp	x16, __ZL56_logos_method$DropShadow$SBIconView$setEditing$animated$P10SBIconViewP13objc_selectorbb@PAGE
	add	x16, x16, __ZL56_logos_method$DropShadow$SBIconView$setEditing$animated$P10SBIconViewP13objc_selectorbb@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp18:
; %bb.16:
Lloh30:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh31:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Ltmp19:
Lloh32:
	adrp	x3, __ZL44_logos_orig$DropShadow$SBIconView$setBounds$@PAGE
Lloh33:
	add	x3, x3, __ZL44_logos_orig$DropShadow$SBIconView$setBounds$@PAGEOFF
	adrp	x16, __ZL46_logos_method$DropShadow$SBIconView$setBounds$P10SBIconViewP13objc_selector6CGRect@PAGE
	add	x16, x16, __ZL46_logos_method$DropShadow$SBIconView$setBounds$P10SBIconViewP13objc_selector6CGRect@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x21
	bl	_MSHookMessageEx
Ltmp20:
LBB2_17:
	adrp	x22, __ZL14ariBadgeHooked@PAGE
	ldrb	w8, [x22, __ZL14ariBadgeHooked@PAGEOFF]
	tbnz	w8, #0, LBB2_24
; %bb.18:
	tbnz	w20, #0, LBB2_21
; %bb.19:
Lloh34:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh35:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp22:
Lloh36:
	adrp	x2, l__unnamed_cfstring_.20@PAGE
Lloh37:
	add	x2, x2, l__unnamed_cfstring_.20@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
Ltmp23:
; %bb.20:
	cbz	w0, LBB2_27
LBB2_21:
	mov	w8, #1                          ; =0x1
	strb	w8, [x22, __ZL14ariBadgeHooked@PAGEOFF]
Ltmp24:
Lloh38:
	adrp	x0, l_.str.21@PAGE
Lloh39:
	add	x0, x0, l_.str.21@PAGEOFF
	bl	_rl_getClass
Ltmp25:
; %bb.22:
	mov	x21, x0
Lloh40:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.23@PAGE
Lloh41:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.23@PAGEOFF]
Ltmp26:
Lloh42:
	adrp	x3, __ZL44_logos_orig$HideBadges$SBIconBadgeView$alpha@PAGE
Lloh43:
	add	x3, x3, __ZL44_logos_orig$HideBadges$SBIconBadgeView$alpha@PAGEOFF
	adrp	x16, __ZL46_logos_method$HideBadges$SBIconBadgeView$alphaP15SBIconBadgeViewP13objc_selector@PAGE
	add	x16, x16, __ZL46_logos_method$HideBadges$SBIconBadgeView$alphaP15SBIconBadgeViewP13objc_selector@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp27:
; %bb.23:
Lloh44:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.25@PAGE
Lloh45:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.25@PAGEOFF]
Ltmp28:
Lloh46:
	adrp	x3, __ZL48_logos_orig$HideBadges$SBIconBadgeView$setAlpha$@PAGE
Lloh47:
	add	x3, x3, __ZL48_logos_orig$HideBadges$SBIconBadgeView$setAlpha$@PAGEOFF
	adrp	x16, __ZL50_logos_method$HideBadges$SBIconBadgeView$setAlpha$P15SBIconBadgeViewP13objc_selectord@PAGE
	add	x16, x16, __ZL50_logos_method$HideBadges$SBIconBadgeView$setAlpha$P15SBIconBadgeViewP13objc_selectord@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x21
	bl	_MSHookMessageEx
Ltmp29:
LBB2_24:
	adrp	x8, __ZL13ariDotsHooked@PAGE
	ldrb	w8, [x8, __ZL13ariDotsHooked@PAGEOFF]
	tbnz	w8, #0, LBB2_32
; %bb.25:
	tbnz	w20, #0, LBB2_30
; %bb.26:
Lloh48:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh49:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
	b	LBB2_28
LBB2_27:
	adrp	x8, __ZL13ariDotsHooked@PAGE
	ldrb	w8, [x8, __ZL13ariDotsHooked@PAGEOFF]
	tbnz	w8, #0, LBB2_32
LBB2_28:
Ltmp31:
Lloh50:
	adrp	x2, l__unnamed_cfstring_.28@PAGE
Lloh51:
	add	x2, x2, l__unnamed_cfstring_.28@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
Ltmp32:
; %bb.29:
	cbz	w0, LBB2_32
LBB2_30:
	adrp	x8, __ZL13ariDotsHooked@PAGE
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, __ZL13ariDotsHooked@PAGEOFF]
Ltmp34:
Lloh52:
	adrp	x0, l_.str.29@PAGE
Lloh53:
	add	x0, x0, l_.str.29@PAGEOFF
	bl	_rl_getClass
Ltmp35:
; %bb.31:
Lloh54:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.31@PAGE
Lloh55:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.31@PAGEOFF]
Ltmp36:
Lloh56:
	adrp	x3, __ZL57_logos_orig$HidePageDots$SBIconListPageControl$setHidden$@PAGE
Lloh57:
	add	x3, x3, __ZL57_logos_orig$HidePageDots$SBIconListPageControl$setHidden$@PAGEOFF
	adrp	x16, __ZL59_logos_method$HidePageDots$SBIconListPageControl$setHidden$P21SBIconListPageControlP13objc_selectorb@PAGE
	add	x16, x16, __ZL59_logos_method$HidePageDots$SBIconListPageControl$setHidden$P21SBIconListPageControlP13objc_selectorb@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp37:
LBB2_32:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp599
	brk	#0xc471
Ltmp599:
	b	_objc_release
LBB2_33:
Ltmp38:
	b	LBB2_38
LBB2_34:
Ltmp21:
	b	LBB2_38
LBB2_35:
Ltmp30:
	b	LBB2_38
LBB2_36:
Ltmp12:
	b	LBB2_38
LBB2_37:
Ltmp33:
LBB2_38:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh2, Lloh3
	.loh AdrpLdr	Lloh0, Lloh1
	.loh AdrpLdr	Lloh4, Lloh5
	.loh AdrpAdd	Lloh6, Lloh7
	.loh AdrpAdd	Lloh10, Lloh11
	.loh AdrpLdr	Lloh8, Lloh9
	.loh AdrpAdd	Lloh14, Lloh15
	.loh AdrpLdr	Lloh12, Lloh13
	.loh AdrpAdd	Lloh18, Lloh19
	.loh AdrpLdr	Lloh16, Lloh17
	.loh AdrpAdd	Lloh22, Lloh23
	.loh AdrpLdr	Lloh20, Lloh21
	.loh AdrpAdd	Lloh24, Lloh25
	.loh AdrpAdd	Lloh28, Lloh29
	.loh AdrpLdr	Lloh26, Lloh27
	.loh AdrpAdd	Lloh32, Lloh33
	.loh AdrpLdr	Lloh30, Lloh31
	.loh AdrpAdd	Lloh36, Lloh37
	.loh AdrpLdr	Lloh34, Lloh35
	.loh AdrpAdd	Lloh38, Lloh39
	.loh AdrpAdd	Lloh42, Lloh43
	.loh AdrpLdr	Lloh40, Lloh41
	.loh AdrpAdd	Lloh46, Lloh47
	.loh AdrpLdr	Lloh44, Lloh45
	.loh AdrpLdr	Lloh48, Lloh49
	.loh AdrpAdd	Lloh50, Lloh51
	.loh AdrpAdd	Lloh52, Lloh53
	.loh AdrpAdd	Lloh56, Lloh57
	.loh AdrpLdr	Lloh54, Lloh55
Lfunc_end0:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table2:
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
	.uleb128 Ltmp33-Lfunc_begin0            ;     jumps to Ltmp33
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp4-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Ltmp11-Ltmp4                   ;   Call between Ltmp4 and Ltmp11
	.uleb128 Ltmp12-Lfunc_begin0            ;     jumps to Ltmp12
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp13-Lfunc_begin0            ; >> Call Site 4 <<
	.uleb128 Ltmp14-Ltmp13                  ;   Call between Ltmp13 and Ltmp14
	.uleb128 Ltmp33-Lfunc_begin0            ;     jumps to Ltmp33
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp15-Lfunc_begin0            ; >> Call Site 5 <<
	.uleb128 Ltmp20-Ltmp15                  ;   Call between Ltmp15 and Ltmp20
	.uleb128 Ltmp21-Lfunc_begin0            ;     jumps to Ltmp21
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp22-Lfunc_begin0            ; >> Call Site 6 <<
	.uleb128 Ltmp23-Ltmp22                  ;   Call between Ltmp22 and Ltmp23
	.uleb128 Ltmp33-Lfunc_begin0            ;     jumps to Ltmp33
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp24-Lfunc_begin0            ; >> Call Site 7 <<
	.uleb128 Ltmp29-Ltmp24                  ;   Call between Ltmp24 and Ltmp29
	.uleb128 Ltmp30-Lfunc_begin0            ;     jumps to Ltmp30
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp31-Lfunc_begin0            ; >> Call Site 8 <<
	.uleb128 Ltmp32-Ltmp31                  ;   Call between Ltmp31 and Ltmp32
	.uleb128 Ltmp33-Lfunc_begin0            ;     jumps to Ltmp33
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp34-Lfunc_begin0            ; >> Call Site 9 <<
	.uleb128 Ltmp37-Ltmp34                  ;   Call between Ltmp34 and Ltmp37
	.uleb128 Ltmp38-Lfunc_begin0            ;     jumps to Ltmp38
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp37-Lfunc_begin0            ; >> Call Site 10 <<
	.uleb128 Lfunc_end0-Ltmp37              ;   Call between Ltmp37 and Lfunc_end0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL51_logos_method$IconScale$SBIconView$iconContentScaleP10SBIconViewP13objc_selector
__ZL51_logos_method$IconScale$SBIconView$iconContentScaleP10SBIconViewP13objc_selector: ; @"_ZL51_logos_method$IconScale$SBIconView$iconContentScaleP10SBIconViewP13objc_selector"
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception1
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
	mov	x21, x1
	mov	x20, x0
Lloh58:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh59:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh60:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh61:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh62:
	adrp	x8, __ZL49_logos_orig$IconScale$SBIconView$iconContentScale@PAGE
Lloh63:
	ldr	x8, [x8, __ZL49_logos_orig$IconScale$SBIconView$iconContentScale@PAGEOFF]
Ltmp39:
	mov	x0, x20
	mov	x1, x21
	blraaz	x8
Ltmp40:
; %bb.1:
	mov.16b	v8, v0
Lloh64:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.80@PAGE
Lloh65:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.80@PAGEOFF]
Ltmp41:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp42:
; %bb.2:
	cbz	w0, LBB3_18
; %bb.3:
Lloh66:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh67:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
Ltmp43:
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp44:
; %bb.4:
	mov	x21, x0
Lloh68:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh69:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
Ltmp45:
Lloh70:
	adrp	x2, l__unnamed_cfstring_.85@PAGE
Lloh71:
	add	x2, x2, l__unnamed_cfstring_.85@PAGEOFF
	bl	_objc_msgSend
Ltmp46:
; %bb.5:
	mov	x23, x0
	mov	x0, x21
	bl	_objc_release
	cbz	w23, LBB3_9
; %bb.6:
Lloh72:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh73:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
Ltmp60:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp61:
; %bb.7:
	mov	x21, x0
Lloh74:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.92@PAGE
Lloh75:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.92@PAGEOFF]
Ltmp63:
Lloh76:
	adrp	x2, l__unnamed_cfstring_.90@PAGE
Lloh77:
	add	x2, x2, l__unnamed_cfstring_.90@PAGEOFF
	mov	x0, x19
	mov	x3, x21
	bl	_objc_msgSend
Ltmp64:
; %bb.8:
	fcvt	d8, s0
	mov	x0, x21
	bl	_objc_release
	b	LBB3_18
LBB3_9:
Ltmp48:
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp49:
; %bb.10:
	mov	x21, x0
Lloh78:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh79:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Ltmp50:
Lloh80:
	adrp	x2, l__unnamed_cfstring_.95@PAGE
Lloh81:
	add	x2, x2, l__unnamed_cfstring_.95@PAGEOFF
	mov	x1, x23
	bl	_objc_msgSend
Ltmp51:
; %bb.11:
	cbz	w0, LBB3_13
; %bb.12:
	mov	x0, x21
	bl	_objc_release
	b	LBB3_16
LBB3_13:
Ltmp52:
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp53:
; %bb.14:
Ltmp55:
	mov	x22, x0
Lloh82:
	adrp	x2, l__unnamed_cfstring_.100@PAGE
Lloh83:
	add	x2, x2, l__unnamed_cfstring_.100@PAGEOFF
	mov	x1, x23
	bl	_objc_msgSend
Ltmp56:
; %bb.15:
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	cbz	w20, LBB3_18
LBB3_16:
Lloh84:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.105@PAGE
Lloh85:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.105@PAGEOFF]
Ltmp58:
Lloh86:
	adrp	x2, l__unnamed_cfstring_.103@PAGE
Lloh87:
	add	x2, x2, l__unnamed_cfstring_.103@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
Ltmp59:
; %bb.17:
	fcvt	d8, s0
LBB3_18:
	mov	x0, x19
	bl	_objc_release
	mov.16b	v0, v8
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #80               ; 16-byte Folded Reload
	retab
LBB3_19:
Ltmp57:
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
	b	LBB3_24
LBB3_20:
Ltmp65:
	b	LBB3_23
LBB3_21:
Ltmp54:
	b	LBB3_23
LBB3_22:
Ltmp47:
LBB3_23:
	mov	x20, x0
LBB3_24:
	mov	x0, x21
	bl	_objc_release
	b	LBB3_26
LBB3_25:
Ltmp62:
	mov	x20, x0
LBB3_26:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh62, Lloh63
	.loh AdrpLdr	Lloh60, Lloh61
	.loh AdrpAdrp	Lloh58, Lloh60
	.loh AdrpLdr	Lloh58, Lloh59
	.loh AdrpLdr	Lloh64, Lloh65
	.loh AdrpLdr	Lloh66, Lloh67
	.loh AdrpAdd	Lloh70, Lloh71
	.loh AdrpLdr	Lloh68, Lloh69
	.loh AdrpLdr	Lloh72, Lloh73
	.loh AdrpAdd	Lloh76, Lloh77
	.loh AdrpLdr	Lloh74, Lloh75
	.loh AdrpAdd	Lloh80, Lloh81
	.loh AdrpLdr	Lloh78, Lloh79
	.loh AdrpAdd	Lloh82, Lloh83
	.loh AdrpAdd	Lloh86, Lloh87
	.loh AdrpLdr	Lloh84, Lloh85
Lfunc_end1:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table3:
Lexception1:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end1-Lcst_begin1
Lcst_begin1:
	.uleb128 Lfunc_begin1-Lfunc_begin1      ; >> Call Site 1 <<
	.uleb128 Ltmp39-Lfunc_begin1            ;   Call between Lfunc_begin1 and Ltmp39
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp39-Lfunc_begin1            ; >> Call Site 2 <<
	.uleb128 Ltmp44-Ltmp39                  ;   Call between Ltmp39 and Ltmp44
	.uleb128 Ltmp62-Lfunc_begin1            ;     jumps to Ltmp62
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp45-Lfunc_begin1            ; >> Call Site 3 <<
	.uleb128 Ltmp46-Ltmp45                  ;   Call between Ltmp45 and Ltmp46
	.uleb128 Ltmp47-Lfunc_begin1            ;     jumps to Ltmp47
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp46-Lfunc_begin1            ; >> Call Site 4 <<
	.uleb128 Ltmp60-Ltmp46                  ;   Call between Ltmp46 and Ltmp60
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp60-Lfunc_begin1            ; >> Call Site 5 <<
	.uleb128 Ltmp61-Ltmp60                  ;   Call between Ltmp60 and Ltmp61
	.uleb128 Ltmp62-Lfunc_begin1            ;     jumps to Ltmp62
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp63-Lfunc_begin1            ; >> Call Site 6 <<
	.uleb128 Ltmp64-Ltmp63                  ;   Call between Ltmp63 and Ltmp64
	.uleb128 Ltmp65-Lfunc_begin1            ;     jumps to Ltmp65
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp64-Lfunc_begin1            ; >> Call Site 7 <<
	.uleb128 Ltmp48-Ltmp64                  ;   Call between Ltmp64 and Ltmp48
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp48-Lfunc_begin1            ; >> Call Site 8 <<
	.uleb128 Ltmp49-Ltmp48                  ;   Call between Ltmp48 and Ltmp49
	.uleb128 Ltmp62-Lfunc_begin1            ;     jumps to Ltmp62
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp50-Lfunc_begin1            ; >> Call Site 9 <<
	.uleb128 Ltmp51-Ltmp50                  ;   Call between Ltmp50 and Ltmp51
	.uleb128 Ltmp54-Lfunc_begin1            ;     jumps to Ltmp54
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp51-Lfunc_begin1            ; >> Call Site 10 <<
	.uleb128 Ltmp52-Ltmp51                  ;   Call between Ltmp51 and Ltmp52
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp52-Lfunc_begin1            ; >> Call Site 11 <<
	.uleb128 Ltmp53-Ltmp52                  ;   Call between Ltmp52 and Ltmp53
	.uleb128 Ltmp54-Lfunc_begin1            ;     jumps to Ltmp54
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp55-Lfunc_begin1            ; >> Call Site 12 <<
	.uleb128 Ltmp56-Ltmp55                  ;   Call between Ltmp55 and Ltmp56
	.uleb128 Ltmp57-Lfunc_begin1            ;     jumps to Ltmp57
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp56-Lfunc_begin1            ; >> Call Site 13 <<
	.uleb128 Ltmp58-Ltmp56                  ;   Call between Ltmp56 and Ltmp58
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp58-Lfunc_begin1            ; >> Call Site 14 <<
	.uleb128 Ltmp59-Ltmp58                  ;   Call between Ltmp58 and Ltmp59
	.uleb128 Ltmp62-Lfunc_begin1            ;     jumps to Ltmp62
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp59-Lfunc_begin1            ; >> Call Site 15 <<
	.uleb128 Lfunc_end1-Ltmp59              ;   Call between Ltmp59 and Lfunc_end1
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL64_logos_method$IconScale$SBIconView$_updateIconImageViewAnimated$P10SBIconViewP13objc_selectorb
__ZL64_logos_method$IconScale$SBIconView$_updateIconImageViewAnimated$P10SBIconViewP13objc_selectorb: ; @"_ZL64_logos_method$IconScale$SBIconView$_updateIconImageViewAnimated$P10SBIconViewP13objc_selectorb"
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
Lloh88:
	adrp	x8, __ZL62_logos_orig$IconScale$SBIconView$_updateIconImageViewAnimated$@PAGE
Lloh89:
	ldr	x8, [x8, __ZL62_logos_orig$IconScale$SBIconView$_updateIconImageViewAnimated$@PAGEOFF]
	blraaz	x8
Lloh90:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.54@PAGE
Lloh91:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.54@PAGEOFF]
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp600
	brk	#0xc471
Ltmp600:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh90, Lloh91
	.loh AdrpLdr	Lloh88, Lloh89
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZL55_logos_method$IconScale$SBIconView$setIconContentScale$P10SBIconViewP13objc_selectord
__ZL55_logos_method$IconScale$SBIconView$setIconContentScale$P10SBIconViewP13objc_selectord: ; @"_ZL55_logos_method$IconScale$SBIconView$setIconContentScale$P10SBIconViewP13objc_selectord"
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
Lloh92:
	adrp	x8, __ZL53_logos_orig$IconScale$SBIconView$setIconContentScale$@PAGE
Lloh93:
	ldr	x8, [x8, __ZL53_logos_orig$IconScale$SBIconView$setIconContentScale$@PAGEOFF]
	blraaz	x8
Lloh94:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.54@PAGE
Lloh95:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.54@PAGEOFF]
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp601
	brk	#0xc471
Ltmp601:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh94, Lloh95
	.loh AdrpLdr	Lloh92, Lloh93
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZL56_logos_method$DropShadow$SBIconView$setEditing$animated$P10SBIconViewP13objc_selectorbb
__ZL56_logos_method$DropShadow$SBIconView$setEditing$animated$P10SBIconViewP13objc_selectorbb: ; @"_ZL56_logos_method$DropShadow$SBIconView$setEditing$animated$P10SBIconViewP13objc_selectorbb"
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
	mov	x19, x3
	mov	x20, x2
	mov	x21, x1
	mov	x22, x0
Lloh96:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.62@PAGE
Lloh97:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.62@PAGEOFF]
	bl	_objc_msgSend
Lloh98:
	adrp	x8, __ZL54_logos_orig$DropShadow$SBIconView$setEditing$animated$@PAGE
Lloh99:
	ldr	x4, [x8, __ZL54_logos_orig$DropShadow$SBIconView$setEditing$animated$@PAGEOFF]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	mov	x3, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp602
	brk	#0xc471
Ltmp602:
	braaz	x4
	.loh AdrpLdr	Lloh98, Lloh99
	.loh AdrpLdr	Lloh96, Lloh97
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZL46_logos_method$DropShadow$SBIconView$setBounds$P10SBIconViewP13objc_selector6CGRect
__ZL46_logos_method$DropShadow$SBIconView$setBounds$P10SBIconViewP13objc_selector6CGRect: ; @"_ZL46_logos_method$DropShadow$SBIconView$setBounds$P10SBIconViewP13objc_selector6CGRect"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	d11, d10, [sp, #-64]!           ; 16-byte Folded Spill
	stp	d9, d8, [sp, #16]               ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset b8, -40
	.cfi_offset b9, -48
	.cfi_offset b10, -56
	.cfi_offset b11, -64
	mov.16b	v8, v3
	mov.16b	v9, v2
	mov.16b	v10, v1
	mov.16b	v11, v0
	mov	x19, x0
Lloh100:
	adrp	x8, __ZL44_logos_orig$DropShadow$SBIconView$setBounds$@PAGE
Lloh101:
	ldr	x8, [x8, __ZL44_logos_orig$DropShadow$SBIconView$setBounds$@PAGEOFF]
	blraaz	x8
Lloh102:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.59@PAGE
Lloh103:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.59@PAGEOFF]
	mov	x0, x19
	mov.16b	v0, v11
	mov.16b	v1, v10
	mov.16b	v2, v9
	mov.16b	v3, v8
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp603
	brk	#0xc471
Ltmp603:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh102, Lloh103
	.loh AdrpLdr	Lloh100, Lloh101
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZL46_logos_method$HideBadges$SBIconBadgeView$alphaP15SBIconBadgeViewP13objc_selector
__ZL46_logos_method$HideBadges$SBIconBadgeView$alphaP15SBIconBadgeViewP13objc_selector: ; @"_ZL46_logos_method$HideBadges$SBIconBadgeView$alphaP15SBIconBadgeViewP13objc_selector"
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception2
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
Lloh104:
	adrp	x8, __ZL44_logos_orig$HideBadges$SBIconBadgeView$alpha@PAGE
Lloh105:
	ldr	x8, [x8, __ZL44_logos_orig$HideBadges$SBIconBadgeView$alpha@PAGEOFF]
	blraaz	x8
	mov.16b	v8, v0
	fmov	d0, #1.00000000
	fcmp	d8, d0
	b.ne	LBB8_3
; %bb.1:
Lloh106:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh107:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh108:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh109:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh110:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh111:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp66:
Lloh112:
	adrp	x2, l__unnamed_cfstring_.20@PAGE
Lloh113:
	add	x2, x2, l__unnamed_cfstring_.20@PAGEOFF
	bl	_objc_msgSend
Ltmp67:
; %bb.2:
	eor	w8, w0, #0x1
	ucvtf	d8, w8
	mov	x0, x19
	bl	_objc_release
LBB8_3:
	mov.16b	v0, v8
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #48               ; 16-byte Folded Reload
	retab
LBB8_4:
Ltmp68:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh104, Lloh105
	.loh AdrpAdd	Lloh112, Lloh113
	.loh AdrpLdr	Lloh110, Lloh111
	.loh AdrpLdr	Lloh108, Lloh109
	.loh AdrpAdrp	Lloh106, Lloh108
	.loh AdrpLdr	Lloh106, Lloh107
Lfunc_end2:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table8:
Lexception2:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end2-Lcst_begin2
Lcst_begin2:
	.uleb128 Lfunc_begin2-Lfunc_begin2      ; >> Call Site 1 <<
	.uleb128 Ltmp66-Lfunc_begin2            ;   Call between Lfunc_begin2 and Ltmp66
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp66-Lfunc_begin2            ; >> Call Site 2 <<
	.uleb128 Ltmp67-Ltmp66                  ;   Call between Ltmp66 and Ltmp67
	.uleb128 Ltmp68-Lfunc_begin2            ;     jumps to Ltmp68
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp67-Lfunc_begin2            ; >> Call Site 3 <<
	.uleb128 Lfunc_end2-Ltmp67              ;   Call between Ltmp67 and Lfunc_end2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL50_logos_method$HideBadges$SBIconBadgeView$setAlpha$P15SBIconBadgeViewP13objc_selectord
__ZL50_logos_method$HideBadges$SBIconBadgeView$setAlpha$P15SBIconBadgeViewP13objc_selectord: ; @"_ZL50_logos_method$HideBadges$SBIconBadgeView$setAlpha$P15SBIconBadgeViewP13objc_selectord"
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception3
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
	mov.16b	v8, v0
	mov	x20, x1
	mov	x21, x0
Lloh114:
	adrp	x8, __ZL48_logos_orig$HideBadges$SBIconBadgeView$setAlpha$@PAGE
Lloh115:
	ldr	x22, [x8, __ZL48_logos_orig$HideBadges$SBIconBadgeView$setAlpha$@PAGEOFF]
	fmov	d0, #1.00000000
	fcmp	d8, d0
	b.ne	LBB9_3
; %bb.1:
Lloh116:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh117:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh118:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh119:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh120:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh121:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp69:
Lloh122:
	adrp	x2, l__unnamed_cfstring_.20@PAGE
Lloh123:
	add	x2, x2, l__unnamed_cfstring_.20@PAGEOFF
	bl	_objc_msgSend
Ltmp70:
; %bb.2:
	eor	w8, w0, #0x1
	ucvtf	d0, w8
	b	LBB9_4
LBB9_3:
                                        ; implicit-def: $x19
	mov.16b	v0, v8
LBB9_4:
Ltmp72:
	mov	x0, x21
	mov	x1, x20
	blraaz	x22
Ltmp73:
; %bb.5:
	fmov	d0, #1.00000000
	fcmp	d8, d0
	b.ne	LBB9_7
; %bb.6:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #64               ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp604
	brk	#0xc471
Ltmp604:
	b	_objc_release
LBB9_7:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #64               ; 16-byte Folded Reload
	retab
LBB9_8:
Ltmp71:
	mov	x20, x0
	b	LBB9_10
LBB9_9:
Ltmp74:
	mov	x20, x0
	fmov	d0, #1.00000000
	fcmp	d8, d0
	b.ne	LBB9_11
LBB9_10:
	mov	x0, x19
	bl	_objc_release
LBB9_11:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh114, Lloh115
	.loh AdrpAdd	Lloh122, Lloh123
	.loh AdrpLdr	Lloh120, Lloh121
	.loh AdrpLdr	Lloh118, Lloh119
	.loh AdrpAdrp	Lloh116, Lloh118
	.loh AdrpLdr	Lloh116, Lloh117
Lfunc_end3:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table9:
Lexception3:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end3-Lcst_begin3
Lcst_begin3:
	.uleb128 Lfunc_begin3-Lfunc_begin3      ; >> Call Site 1 <<
	.uleb128 Ltmp69-Lfunc_begin3            ;   Call between Lfunc_begin3 and Ltmp69
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp69-Lfunc_begin3            ; >> Call Site 2 <<
	.uleb128 Ltmp70-Ltmp69                  ;   Call between Ltmp69 and Ltmp70
	.uleb128 Ltmp71-Lfunc_begin3            ;     jumps to Ltmp71
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp72-Lfunc_begin3            ; >> Call Site 3 <<
	.uleb128 Ltmp73-Ltmp72                  ;   Call between Ltmp72 and Ltmp73
	.uleb128 Ltmp74-Lfunc_begin3            ;     jumps to Ltmp74
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp73-Lfunc_begin3            ; >> Call Site 4 <<
	.uleb128 Lfunc_end3-Ltmp73              ;   Call between Ltmp73 and Lfunc_end3
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL59_logos_method$HidePageDots$SBIconListPageControl$setHidden$P21SBIconListPageControlP13objc_selectorb
__ZL59_logos_method$HidePageDots$SBIconListPageControl$setHidden$P21SBIconListPageControlP13objc_selectorb: ; @"_ZL59_logos_method$HidePageDots$SBIconListPageControl$setHidden$P21SBIconListPageControlP13objc_selectorb"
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
	mov	x20, x2
	mov	x19, x1
	mov	x21, x0
Lloh124:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh125:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh126:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh127:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh128:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh129:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp75:
Lloh130:
	adrp	x2, l__unnamed_cfstring_.28@PAGE
Lloh131:
	add	x2, x2, l__unnamed_cfstring_.28@PAGEOFF
	bl	_objc_msgSend
Ltmp76:
; %bb.1:
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
Lloh132:
	adrp	x8, __ZL57_logos_orig$HidePageDots$SBIconListPageControl$setHidden$@PAGE
Lloh133:
	ldr	x3, [x8, __ZL57_logos_orig$HidePageDots$SBIconListPageControl$setHidden$@PAGEOFF]
	orr	w2, w23, w20
	mov	x0, x21
	mov	x1, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp605
	brk	#0xc471
Ltmp605:
	braaz	x3
LBB10_2:
Ltmp77:
	mov	x19, x0
	mov	x0, x22
	bl	_objc_release
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh130, Lloh131
	.loh AdrpLdr	Lloh128, Lloh129
	.loh AdrpLdr	Lloh126, Lloh127
	.loh AdrpAdrp	Lloh124, Lloh126
	.loh AdrpLdr	Lloh124, Lloh125
	.loh AdrpLdr	Lloh132, Lloh133
Lfunc_end4:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table10:
Lexception4:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end4-Lcst_begin4
Lcst_begin4:
	.uleb128 Lfunc_begin4-Lfunc_begin4      ; >> Call Site 1 <<
	.uleb128 Ltmp75-Lfunc_begin4            ;   Call between Lfunc_begin4 and Ltmp75
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp75-Lfunc_begin4            ; >> Call Site 2 <<
	.uleb128 Ltmp76-Ltmp75                  ;   Call between Ltmp75 and Ltmp76
	.uleb128 Ltmp77-Lfunc_begin4            ;     jumps to Ltmp77
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp76-Lfunc_begin4            ; >> Call Site 3 <<
	.uleb128 Lfunc_end4-Ltmp76              ;   Call between Ltmp76 and Lfunc_end4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function _ZL24_logosLocalCtor_eb899c71iPPcS0_
lCPI11_0:
	.byte	118                             ; 0x76
	.byte	64                              ; 0x40
	.byte	58                              ; 0x3a
	.byte	0                               ; 0x0
	.space	1
	.space	1
	.space	1
	.space	1
lCPI11_1:
	.byte	118                             ; 0x76
	.byte	64                              ; 0x40
	.byte	58                              ; 0x3a
	.byte	66                              ; 0x42
	.space	1
	.space	1
	.space	1
	.space	1
lCPI11_2:
	.byte	64                              ; 0x40
	.byte	64                              ; 0x40
	.byte	58                              ; 0x3a
	.byte	64                              ; 0x40
	.space	1
	.space	1
	.space	1
	.space	1
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__ZL24_logosLocalCtor_eb899c71iPPcS0_:  ; @_ZL24_logosLocalCtor_eb899c71iPPcS0_
Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception5
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-64]!           ; 16-byte Folded Spill
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	sub	sp, sp, #1296
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w27, -56
	.cfi_offset w28, -64
Lloh134:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh135:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh136:
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh137:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh138:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp78:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp79:
; %bb.1:
	mov	x19, x0
Lloh139:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.33@PAGE
Lloh140:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.33@PAGEOFF]
Ltmp80:
	bl	_objc_msgSend
Ltmp81:
; %bb.2:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	cbz	w20, LBB11_24
; %bb.3:
Lloh141:
	adrp	x8, l_.str.37@PAGE
Lloh142:
	add	x8, x8, l_.str.37@PAGEOFF
	str	x8, [sp]
Lloh143:
	adrp	x0, l__unnamed_cfstring_.36@PAGE
Lloh144:
	add	x0, x0, l__unnamed_cfstring_.36@PAGEOFF
	bl	_rl_log
Lloh145:
	adrp	x0, l_.str@PAGE
Lloh146:
	add	x0, x0, l_.str@PAGEOFF
	bl	_rl_getClass
	mov	x20, x0
	bl	_rl_object_getClass
	mov	x19, x0
Lloh147:
	adrp	x8, l_.str.38@PAGE
Lloh148:
	add	x8, x8, l_.str.38@PAGEOFF
Lloh149:
	adrp	x9, l_.str.39@PAGE
Lloh150:
	add	x9, x9, l_.str.39@PAGEOFF
	str	x8, [sp, #1032]
	str	x9, [sp, #1040]
Lloh151:
	adrp	x8, l_.str.40@PAGE
Lloh152:
	add	x8, x8, l_.str.40@PAGEOFF
Lloh153:
	adrp	x9, l_.str.41@PAGE
Lloh154:
	add	x9, x9, l_.str.41@PAGEOFF
	str	x8, [sp, #1048]
	str	x9, [sp, #1056]
Lloh155:
	adrp	x8, l_.str.42@PAGE
Lloh156:
	add	x8, x8, l_.str.42@PAGEOFF
	str	x8, [sp, #1064]
	str	x9, [sp, #1072]
Ltmp83:
Lloh157:
	adrp	x1, l_.str.43@PAGE
Lloh158:
	add	x1, x1, l_.str.43@PAGEOFF
	add	x2, sp, #1032
	mov	x0, x20
	mov	w3, #3                          ; =0x3
	bl	_rl_class_addProperty
Ltmp84:
; %bb.4:
Lloh159:
	adrp	x22, l_.str.45@PAGE
Lloh160:
	add	x22, x22, l_.str.45@PAGEOFF
	str	x22, [sp]
Lloh161:
	adrp	x2, l_.str.44@PAGE
Lloh162:
	add	x2, x2, l_.str.44@PAGEOFF
	add	x0, sp, #8
	mov	w1, #1024                       ; =0x400
	bl	_snprintf
Lloh163:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh164:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
Ltmp85:
	adrp	x16, __ZL60_logos_property$_ungrouped$SBIconView$_atriaLastIconListViewP10SBIconViewP13objc_selector@PAGE
	add	x16, x16, __ZL60_logos_property$_ungrouped$SBIconView$_atriaLastIconListViewP10SBIconViewP13objc_selector@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #8
	mov	x0, x20
	bl	_rl_class_addMethod
Ltmp86:
; %bb.5:
	str	x22, [sp]
Lloh165:
	adrp	x2, l_.str.48@PAGE
Lloh166:
	add	x2, x2, l_.str.48@PAGEOFF
	add	x0, sp, #8
	mov	w1, #1024                       ; =0x400
	bl	_snprintf
Lloh167:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh168:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
Ltmp87:
	adrp	x16, __ZL63_logos_property$_ungrouped$SBIconView$set_atriaLastIconListViewP10SBIconViewP13objc_selectorP14SBIconListView@PAGE
	add	x16, x16, __ZL63_logos_property$_ungrouped$SBIconView$set_atriaLastIconListViewP10SBIconViewP13objc_selectorP14SBIconListView@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #8
	mov	x0, x20
	bl	_rl_class_addMethod
Ltmp88:
; %bb.6:
Lloh169:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh170:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
Ltmp89:
Lloh171:
	adrp	x3, __ZL53_logos_orig$_ungrouped$SBIconView$setAllowsLabelArea$@PAGE
Lloh172:
	add	x3, x3, __ZL53_logos_orig$_ungrouped$SBIconView$setAllowsLabelArea$@PAGEOFF
	adrp	x16, __ZL55_logos_method$_ungrouped$SBIconView$setAllowsLabelArea$P10SBIconViewP13objc_selectorb@PAGE
	add	x16, x16, __ZL55_logos_method$_ungrouped$SBIconView$setAllowsLabelArea$P10SBIconViewP13objc_selectorb@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x20
	bl	_MSHookMessageEx
Ltmp90:
; %bb.7:
Lloh173:
	adrp	x8, lCPI11_0@PAGE
Lloh174:
	ldr	d0, [x8, lCPI11_0@PAGEOFF]
	str	s0, [sp, #8]
Lloh175:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.54@PAGE
Lloh176:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.54@PAGEOFF]
Ltmp91:
	adrp	x16, __ZL64_logos_method$_ungrouped$SBIconView$_atriaUpdateIconContentScaleP10SBIconViewP13objc_selector@PAGE
	add	x16, x16, __ZL64_logos_method$_ungrouped$SBIconView$_atriaUpdateIconContentScaleP10SBIconViewP13objc_selector@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #8
	mov	x0, x20
	bl	_rl_class_addMethod
Ltmp92:
; %bb.8:
Lloh177:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh178:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
Ltmp93:
Lloh179:
	adrp	x3, __ZL52_logos_orig$_ungrouped$SBIconView$didMoveToSuperview@PAGE
Lloh180:
	add	x3, x3, __ZL52_logos_orig$_ungrouped$SBIconView$didMoveToSuperview@PAGEOFF
	adrp	x16, __ZL54_logos_method$_ungrouped$SBIconView$didMoveToSuperviewP10SBIconViewP13objc_selector@PAGE
	add	x16, x16, __ZL54_logos_method$_ungrouped$SBIconView$didMoveToSuperviewP10SBIconViewP13objc_selector@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x20
	bl	_MSHookMessageEx
Ltmp94:
; %bb.9:
	mov	w8, #16502                      ; =0x4076
	strh	w8, [sp, #8]
	mov	w8, #58                         ; =0x3a
	strb	w8, [sp, #10]
Lloh181:
	adrp	x8, l_.str.57@PAGE
Lloh182:
	add	x8, x8, l_.str.57@PAGEOFF
	ldp	q0, q1, [x8]
	stur	q0, [sp, #11]
	stur	q1, [sp, #27]
	strb	wzr, [sp, #43]
Lloh183:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.59@PAGE
Lloh184:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.59@PAGEOFF]
Ltmp95:
	adrp	x16, __ZL61_logos_method$_ungrouped$SBIconView$_atriaGenerateDropShadow$P10SBIconViewP13objc_selector6CGRect@PAGE
	add	x16, x16, __ZL61_logos_method$_ungrouped$SBIconView$_atriaGenerateDropShadow$P10SBIconViewP13objc_selector6CGRect@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #8
	mov	x0, x20
	bl	_rl_class_addMethod
Ltmp96:
; %bb.10:
Lloh185:
	adrp	x8, lCPI11_1@PAGE
Lloh186:
	ldr	d0, [x8, lCPI11_1@PAGEOFF]
	str	s0, [sp, #8]
	strb	wzr, [sp, #12]
Lloh187:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.62@PAGE
Lloh188:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.62@PAGEOFF]
Ltmp97:
	adrp	x16, __ZL58_logos_method$_ungrouped$SBIconView$_atriaSetupDropShadow$P10SBIconViewP13objc_selectorb@PAGE
	add	x16, x16, __ZL58_logos_method$_ungrouped$SBIconView$_atriaSetupDropShadow$P10SBIconViewP13objc_selectorb@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #8
	mov	x0, x20
	bl	_rl_class_addMethod
Ltmp98:
; %bb.11:
Lloh189:
	adrp	x8, lCPI11_2@PAGE
Lloh190:
	ldr	d0, [x8, lCPI11_2@PAGEOFF]
	str	s0, [sp, #8]
	mov	w8, #64                         ; =0x40
	strh	w8, [sp, #12]
Lloh191:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh192:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
Ltmp99:
	adrp	x16, __ZL69_logos_method$_ungrouped$SBIconView$_atriaGenerateItemWithTitle$type$P10SBIconViewP13objc_selectorP8NSStringS4_@PAGE
	add	x16, x16, __ZL69_logos_method$_ungrouped$SBIconView$_atriaGenerateItemWithTitle$type$P10SBIconViewP13objc_selectorP8NSStringS4_@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #8
	mov	x0, x20
	bl	_rl_class_addMethod
Ltmp100:
; %bb.12:
Lloh193:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh194:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
Ltmp101:
Lloh195:
	adrp	x3, __ZL58_logos_orig$_ungrouped$SBIconView$applicationShortcutItems@PAGE
Lloh196:
	add	x3, x3, __ZL58_logos_orig$_ungrouped$SBIconView$applicationShortcutItems@PAGEOFF
	adrp	x16, __ZL60_logos_method$_ungrouped$SBIconView$applicationShortcutItemsP10SBIconViewP13objc_selector@PAGE
	add	x16, x16, __ZL60_logos_method$_ungrouped$SBIconView$applicationShortcutItemsP10SBIconViewP13objc_selector@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x20
	bl	_MSHookMessageEx
Ltmp102:
; %bb.13:
Lloh197:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.68@PAGE
Lloh198:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.68@PAGEOFF]
Ltmp103:
Lloh199:
	adrp	x3, __ZL89_logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$@PAGE
Lloh200:
	add	x3, x3, __ZL89_logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$@PAGEOFF
	adrp	x16, __ZL91_logos_meta_method$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$P10objc_classP13objc_selectorP26SBSApplicationShortcutItemP8NSStringP10SBIconView@PAGE
	add	x16, x16, __ZL91_logos_meta_method$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$P10objc_classP13objc_selectorP26SBSApplicationShortcutItemP8NSStringP10SBIconView@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x19
	mov	x1, x20
	bl	_MSHookMessageEx
Ltmp104:
; %bb.14:
Ltmp105:
Lloh201:
	adrp	x0, l_.str.69@PAGE
Lloh202:
	add	x0, x0, l_.str.69@PAGEOFF
	bl	_rl_getClass
Ltmp106:
; %bb.15:
Lloh203:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.71@PAGE
Lloh204:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.71@PAGEOFF]
Ltmp107:
Lloh205:
	adrp	x3, __ZL63_logos_orig$_ungrouped$SBFolderIconImageView$setBackgroundView$@PAGE
Lloh206:
	add	x3, x3, __ZL63_logos_orig$_ungrouped$SBFolderIconImageView$setBackgroundView$@PAGEOFF
	adrp	x16, __ZL65_logos_method$_ungrouped$SBFolderIconImageView$setBackgroundView$P21SBFolderIconImageViewP13objc_selectorP11objc_object@PAGE
	add	x16, x16, __ZL65_logos_method$_ungrouped$SBFolderIconImageView$setBackgroundView$P21SBFolderIconImageViewP13objc_selectorP11objc_object@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp108:
; %bb.16:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh207:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.73@PAGE
Lloh208:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.73@PAGEOFF]
Ltmp109:
	adrp	x16, _ARIIconViewOptionalHooks@PAGE
	add	x16, x16, _ARIIconViewOptionalHooks@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_objc_msgSend
Ltmp110:
; %bb.17:
Ltmp111:
Lloh209:
	adrp	x0, l_.str.74@PAGE
Lloh210:
	add	x0, x0, l_.str.74@PAGEOFF
	bl	_rl_getClass
Ltmp112:
; %bb.18:
	cbz	x0, LBB11_24
; %bb.19:
Ltmp113:
Lloh211:
	adrp	x0, l_.str.74@PAGE
Lloh212:
	add	x0, x0, l_.str.74@PAGEOFF
	bl	_rl_getClass
Ltmp114:
; %bb.20:
Ltmp115:
	mov	x21, x0
	bl	_rl_object_getClass
Ltmp116:
; %bb.21:
	mov	x19, x0
Lloh213:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.76@PAGE
Lloh214:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.76@PAGEOFF]
Ltmp117:
Lloh215:
	adrp	x3, __ZL127_logos_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$@PAGE
Lloh216:
	add	x3, x3, __ZL127_logos_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$@PAGEOFF
	adrp	x16, __ZL129_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP10SBIconView@PAGE
	add	x16, x16, __ZL129_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP10SBIconView@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x21
	bl	_MSHookMessageEx
Ltmp118:
; %bb.22:
Lloh217:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.78@PAGE
Lloh218:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.78@PAGEOFF]
Ltmp119:
Lloh219:
	adrp	x3, __ZL140_logos_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$@PAGE
Lloh220:
	add	x3, x3, __ZL140_logos_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$@PAGEOFF
	adrp	x16, __ZL142_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP26SBSApplicationShortcutItemmP10SBIconView@PAGE
	add	x16, x16, __ZL142_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP26SBSApplicationShortcutItemmP10SBIconView@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x21
	bl	_MSHookMessageEx
Ltmp120:
; %bb.23:
Ltmp121:
Lloh221:
	adrp	x3, __ZL137_logos_meta_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$@PAGE
Lloh222:
	add	x3, x3, __ZL137_logos_meta_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$@PAGEOFF
	adrp	x16, __ZL139_logos_meta_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$P10objc_classP13objc_selectorP26SBSApplicationShortcutItemP8NSStringP10SBIconView@PAGE
	add	x16, x16, __ZL139_logos_meta_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$P10objc_classP13objc_selectorP26SBSApplicationShortcutItemP8NSStringP10SBIconView@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x19
	mov	x1, x20
	bl	_MSHookMessageEx
Ltmp122:
LBB11_24:
	ldur	x8, [x29, #-56]
Lloh223:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh224:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh225:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB11_26
; %bb.25:
	add	sp, sp, #1296
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #64             ; 16-byte Folded Reload
	retab
LBB11_26:
	bl	___stack_chk_fail
LBB11_27:
Ltmp82:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	b	LBB11_29
LBB11_28:
Ltmp123:
	mov	x20, x0
LBB11_29:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh137, Lloh138
	.loh AdrpLdrGotLdr	Lloh134, Lloh135, Lloh136
	.loh AdrpLdr	Lloh139, Lloh140
	.loh AdrpAdd	Lloh157, Lloh158
	.loh AdrpAdd	Lloh155, Lloh156
	.loh AdrpAdd	Lloh153, Lloh154
	.loh AdrpAdd	Lloh151, Lloh152
	.loh AdrpAdd	Lloh149, Lloh150
	.loh AdrpAdd	Lloh147, Lloh148
	.loh AdrpAdd	Lloh145, Lloh146
	.loh AdrpAdd	Lloh143, Lloh144
	.loh AdrpAdd	Lloh141, Lloh142
	.loh AdrpLdr	Lloh163, Lloh164
	.loh AdrpAdd	Lloh161, Lloh162
	.loh AdrpAdd	Lloh159, Lloh160
	.loh AdrpLdr	Lloh167, Lloh168
	.loh AdrpAdd	Lloh165, Lloh166
	.loh AdrpAdd	Lloh171, Lloh172
	.loh AdrpLdr	Lloh169, Lloh170
	.loh AdrpLdr	Lloh175, Lloh176
	.loh AdrpAdrp	Lloh173, Lloh175
	.loh AdrpLdr	Lloh173, Lloh174
	.loh AdrpAdd	Lloh179, Lloh180
	.loh AdrpLdr	Lloh177, Lloh178
	.loh AdrpLdr	Lloh183, Lloh184
	.loh AdrpAdd	Lloh181, Lloh182
	.loh AdrpLdr	Lloh187, Lloh188
	.loh AdrpAdrp	Lloh185, Lloh187
	.loh AdrpLdr	Lloh185, Lloh186
	.loh AdrpLdr	Lloh191, Lloh192
	.loh AdrpLdr	Lloh189, Lloh190
	.loh AdrpAdd	Lloh195, Lloh196
	.loh AdrpLdr	Lloh193, Lloh194
	.loh AdrpAdd	Lloh199, Lloh200
	.loh AdrpLdr	Lloh197, Lloh198
	.loh AdrpAdd	Lloh201, Lloh202
	.loh AdrpAdd	Lloh205, Lloh206
	.loh AdrpLdr	Lloh203, Lloh204
	.loh AdrpLdr	Lloh207, Lloh208
	.loh AdrpAdd	Lloh209, Lloh210
	.loh AdrpAdd	Lloh211, Lloh212
	.loh AdrpAdd	Lloh215, Lloh216
	.loh AdrpLdr	Lloh213, Lloh214
	.loh AdrpAdd	Lloh219, Lloh220
	.loh AdrpLdr	Lloh217, Lloh218
	.loh AdrpAdd	Lloh221, Lloh222
	.loh AdrpLdrGotLdr	Lloh223, Lloh224, Lloh225
Lfunc_end5:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table11:
Lexception5:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end5-Lcst_begin5
Lcst_begin5:
	.uleb128 Ltmp78-Lfunc_begin5            ; >> Call Site 1 <<
	.uleb128 Ltmp79-Ltmp78                  ;   Call between Ltmp78 and Ltmp79
	.uleb128 Ltmp123-Lfunc_begin5           ;     jumps to Ltmp123
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp80-Lfunc_begin5            ; >> Call Site 2 <<
	.uleb128 Ltmp81-Ltmp80                  ;   Call between Ltmp80 and Ltmp81
	.uleb128 Ltmp82-Lfunc_begin5            ;     jumps to Ltmp82
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp81-Lfunc_begin5            ; >> Call Site 3 <<
	.uleb128 Ltmp83-Ltmp81                  ;   Call between Ltmp81 and Ltmp83
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp83-Lfunc_begin5            ; >> Call Site 4 <<
	.uleb128 Ltmp122-Ltmp83                 ;   Call between Ltmp83 and Ltmp122
	.uleb128 Ltmp123-Lfunc_begin5           ;     jumps to Ltmp123
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp122-Lfunc_begin5           ; >> Call Site 5 <<
	.uleb128 Lfunc_end5-Ltmp122             ;   Call between Ltmp122 and Lfunc_end5
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end5:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL55_logos_method$_ungrouped$SBIconView$setAllowsLabelArea$P10SBIconViewP13objc_selectorb
__ZL55_logos_method$_ungrouped$SBIconView$setAllowsLabelArea$P10SBIconViewP13objc_selectorb: ; @"_ZL55_logos_method$_ungrouped$SBIconView$setAllowsLabelArea$P10SBIconViewP13objc_selectorb"
Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception6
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
	mov	x20, x2
	mov	x21, x1
	mov	x22, x0
Lloh226:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh227:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh228:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh229:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh230:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.107@PAGE
Lloh231:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.107@PAGEOFF]
Ltmp124:
	bl	_objc_msgSend
Ltmp125:
; %bb.1:
	cbz	w0, LBB12_3
; %bb.2:
Lloh232:
	adrp	x8, __ZL53_logos_orig$_ungrouped$SBIconView$setAllowsLabelArea$@PAGE
Lloh233:
	ldr	x8, [x8, __ZL53_logos_orig$_ungrouped$SBIconView$setAllowsLabelArea$@PAGEOFF]
Ltmp146:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	blraaz	x8
Ltmp147:
	b	LBB12_15
LBB12_3:
Lloh234:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh235:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
Ltmp126:
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp127:
; %bb.4:
	mov	x23, x0
Lloh236:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh237:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
Ltmp129:
Lloh238:
	adrp	x2, l__unnamed_cfstring_.85@PAGE
Lloh239:
	add	x2, x2, l__unnamed_cfstring_.85@PAGEOFF
	mov	x1, x24
	bl	_objc_msgSend
Ltmp130:
; %bb.5:
	cbz	w0, LBB12_7
; %bb.6:
Lloh240:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh241:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp141:
Lloh242:
	adrp	x2, l__unnamed_cfstring_.110@PAGE
Lloh243:
	add	x2, x2, l__unnamed_cfstring_.110@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
Ltmp142:
	b	LBB12_12
LBB12_7:
Lloh244:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh245:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Ltmp131:
Lloh246:
	adrp	x2, l__unnamed_cfstring_.113@PAGE
Lloh247:
	add	x2, x2, l__unnamed_cfstring_.113@PAGEOFF
	mov	x0, x23
	mov	x1, x25
	bl	_objc_msgSend
Ltmp132:
; %bb.8:
	tbnz	w0, #0, LBB12_11
; %bb.9:
Ltmp133:
Lloh248:
	adrp	x2, l__unnamed_cfstring_.116@PAGE
Lloh249:
	add	x2, x2, l__unnamed_cfstring_.116@PAGEOFF
	mov	x0, x23
	mov	x1, x24
	bl	_objc_msgSend
Ltmp134:
; %bb.10:
	cbz	w0, LBB12_16
LBB12_11:
Lloh250:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh251:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp139:
Lloh252:
	adrp	x2, l__unnamed_cfstring_.119@PAGE
Lloh253:
	add	x2, x2, l__unnamed_cfstring_.119@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
Ltmp140:
LBB12_12:
	eor	w8, w0, #0x1
	and	w20, w20, w8
LBB12_13:
Lloh254:
	adrp	x8, __ZL53_logos_orig$_ungrouped$SBIconView$setAllowsLabelArea$@PAGE
Lloh255:
	ldr	x8, [x8, __ZL53_logos_orig$_ungrouped$SBIconView$setAllowsLabelArea$@PAGEOFF]
Ltmp143:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	blraaz	x8
Ltmp144:
; %bb.14:
	mov	x0, x23
	bl	_objc_release
LBB12_15:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp606
	brk	#0xc471
Ltmp606:
	b	_objc_release
LBB12_16:
Ltmp135:
Lloh256:
	adrp	x2, l__unnamed_cfstring_.122@PAGE
Lloh257:
	add	x2, x2, l__unnamed_cfstring_.122@PAGEOFF
	mov	x0, x23
	mov	x1, x25
	bl	_objc_msgSend
Ltmp136:
; %bb.17:
	cbz	w0, LBB12_13
; %bb.18:
Lloh258:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh259:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp137:
Lloh260:
	adrp	x2, l__unnamed_cfstring_.125@PAGE
Lloh261:
	add	x2, x2, l__unnamed_cfstring_.125@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
Ltmp138:
	b	LBB12_12
LBB12_19:
Ltmp128:
	b	LBB12_21
LBB12_20:
Ltmp148:
LBB12_21:
	mov	x20, x0
	b	LBB12_23
LBB12_22:
Ltmp145:
	mov	x20, x0
	mov	x0, x23
	bl	_objc_release
LBB12_23:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh230, Lloh231
	.loh AdrpLdr	Lloh228, Lloh229
	.loh AdrpAdrp	Lloh226, Lloh228
	.loh AdrpLdr	Lloh226, Lloh227
	.loh AdrpLdr	Lloh232, Lloh233
	.loh AdrpLdr	Lloh234, Lloh235
	.loh AdrpAdd	Lloh238, Lloh239
	.loh AdrpLdr	Lloh236, Lloh237
	.loh AdrpAdd	Lloh242, Lloh243
	.loh AdrpLdr	Lloh240, Lloh241
	.loh AdrpAdd	Lloh246, Lloh247
	.loh AdrpLdr	Lloh244, Lloh245
	.loh AdrpAdd	Lloh248, Lloh249
	.loh AdrpAdd	Lloh252, Lloh253
	.loh AdrpLdr	Lloh250, Lloh251
	.loh AdrpLdr	Lloh254, Lloh255
	.loh AdrpAdd	Lloh256, Lloh257
	.loh AdrpAdd	Lloh260, Lloh261
	.loh AdrpLdr	Lloh258, Lloh259
Lfunc_end6:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table12:
Lexception6:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end6-Lcst_begin6
Lcst_begin6:
	.uleb128 Lfunc_begin6-Lfunc_begin6      ; >> Call Site 1 <<
	.uleb128 Ltmp124-Lfunc_begin6           ;   Call between Lfunc_begin6 and Ltmp124
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp124-Lfunc_begin6           ; >> Call Site 2 <<
	.uleb128 Ltmp147-Ltmp124                ;   Call between Ltmp124 and Ltmp147
	.uleb128 Ltmp148-Lfunc_begin6           ;     jumps to Ltmp148
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp126-Lfunc_begin6           ; >> Call Site 3 <<
	.uleb128 Ltmp127-Ltmp126                ;   Call between Ltmp126 and Ltmp127
	.uleb128 Ltmp128-Lfunc_begin6           ;     jumps to Ltmp128
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp129-Lfunc_begin6           ; >> Call Site 4 <<
	.uleb128 Ltmp144-Ltmp129                ;   Call between Ltmp129 and Ltmp144
	.uleb128 Ltmp145-Lfunc_begin6           ;     jumps to Ltmp145
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp144-Lfunc_begin6           ; >> Call Site 5 <<
	.uleb128 Ltmp135-Ltmp144                ;   Call between Ltmp144 and Ltmp135
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp135-Lfunc_begin6           ; >> Call Site 6 <<
	.uleb128 Ltmp138-Ltmp135                ;   Call between Ltmp135 and Ltmp138
	.uleb128 Ltmp145-Lfunc_begin6           ;     jumps to Ltmp145
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp138-Lfunc_begin6           ; >> Call Site 7 <<
	.uleb128 Lfunc_end6-Ltmp138             ;   Call between Ltmp138 and Lfunc_end6
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end6:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL64_logos_method$_ungrouped$SBIconView$_atriaUpdateIconContentScaleP10SBIconViewP13objc_selector
__ZL64_logos_method$_ungrouped$SBIconView$_atriaUpdateIconContentScaleP10SBIconViewP13objc_selector: ; @"_ZL64_logos_method$_ungrouped$SBIconView$_atriaUpdateIconContentScaleP10SBIconViewP13objc_selector"
Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception7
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
	sub	sp, sp, #768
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
	mov	x21, x0
Lloh262:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh263:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh264:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh265:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh266:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.127@PAGE
Lloh267:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.127@PAGEOFF]
Ltmp149:
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp150:
; %bb.1:
	mov	x20, x0
	cbz	x0, LBB13_3
; %bb.2:
Lloh268:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.129@PAGE
Lloh269:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.129@PAGEOFF]
Ltmp152:
	sub	x8, x29, #224
	mov	x0, x20
	bl	_objc_msgSend
Ltmp153:
	b	LBB13_4
LBB13_3:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x29, #-128]
	stp	q0, q0, [x29, #-160]
	stp	q0, q0, [x29, #-192]
	stp	q0, q0, [x29, #-224]
LBB13_4:
	mov	x0, x20
	bl	_objc_release
Lloh270:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh271:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
Ltmp155:
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp156:
; %bb.5:
	mov	x20, x0
Lloh272:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh273:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
Ltmp158:
Lloh274:
	adrp	x2, l__unnamed_cfstring_.85@PAGE
Lloh275:
	add	x2, x2, l__unnamed_cfstring_.85@PAGEOFF
	mov	x1, x25
	bl	_objc_msgSend
Ltmp159:
; %bb.6:
	mov	x23, x0
Lloh276:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh277:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Ltmp161:
Lloh278:
	adrp	x2, l__unnamed_cfstring_.122@PAGE
Lloh279:
	add	x2, x2, l__unnamed_cfstring_.122@PAGEOFF
	mov	x0, x20
	mov	x1, x26
	bl	_objc_msgSend
Ltmp162:
; %bb.7:
Ltmp164:
	mov	x24, x0
Lloh280:
	adrp	x2, l__unnamed_cfstring_.95@PAGE
Lloh281:
	add	x2, x2, l__unnamed_cfstring_.95@PAGEOFF
	mov	x0, x20
	mov	x1, x26
	bl	_objc_msgSend
Ltmp165:
; %bb.8:
	tbnz	w0, #0, LBB13_11
; %bb.9:
Ltmp166:
Lloh282:
	adrp	x2, l__unnamed_cfstring_.100@PAGE
Lloh283:
	add	x2, x2, l__unnamed_cfstring_.100@PAGEOFF
	mov	x0, x20
	mov	x1, x26
	bl	_objc_msgSend
Ltmp167:
; %bb.10:
	tbz	w0, #0, LBB13_21
LBB13_11:
	mov	w25, #1                         ; =0x1
LBB13_12:
Lloh284:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.139@PAGE
Lloh285:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.139@PAGEOFF]
Ltmp180:
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp181:
; %bb.13:
Ltmp182:
	mov	x26, x0
Lloh286:
	adrp	x0, l_.str.140@PAGE
Lloh287:
	add	x0, x0, l_.str.140@PAGEOFF
	bl	_rl_getClass
	mov	x1, x0
Ltmp183:
; %bb.14:
Ltmp184:
	mov	x0, x26
	bl	_objc_opt_isKindOfClass
Ltmp185:
; %bb.15:
	mov	x27, x0
	mov	x0, x26
	bl	_objc_release
	tbz	w27, #0, LBB13_18
; %bb.16:
Lloh288:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh289:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
Ltmp199:
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp200:
; %bb.17:
	mov	x23, x0
Lloh290:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.92@PAGE
Lloh291:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.92@PAGEOFF]
Ltmp201:
Lloh292:
	adrp	x2, l__unnamed_cfstring_.143@PAGE
Lloh293:
	add	x2, x2, l__unnamed_cfstring_.143@PAGEOFF
	mov	x0, x19
	mov	x3, x23
	bl	_objc_msgSend
Ltmp202:
	b	LBB13_33
LBB13_18:
	tbz	w23, #0, LBB13_27
LBB13_19:
Lloh294:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh295:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
Ltmp194:
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp195:
; %bb.20:
	mov	x23, x0
Lloh296:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.92@PAGE
Lloh297:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.92@PAGEOFF]
Ltmp196:
Lloh298:
	adrp	x2, l__unnamed_cfstring_.90@PAGE
Lloh299:
	add	x2, x2, l__unnamed_cfstring_.90@PAGEOFF
	mov	x0, x19
	mov	x3, x23
	bl	_objc_msgSend
Ltmp197:
	b	LBB13_33
LBB13_21:
Ltmp168:
Lloh300:
	adrp	x2, l__unnamed_cfstring_.132@PAGE
Lloh301:
	add	x2, x2, l__unnamed_cfstring_.132@PAGEOFF
	mov	x0, x20
	mov	x1, x25
	bl	_objc_msgSend
Ltmp169:
; %bb.22:
	mov	x25, x0
	orr	w8, w0, w23
	tbnz	w8, #0, LBB13_12
; %bb.23:
	cbz	w24, LBB13_42
; %bb.24:
Lloh302:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh303:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp170:
Lloh304:
	adrp	x2, l__unnamed_cfstring_.135@PAGE
Lloh305:
	add	x2, x2, l__unnamed_cfstring_.135@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
Ltmp171:
; %bb.25:
	tbz	w0, #0, LBB13_42
; %bb.26:
	mov	w25, #0                         ; =0x0
	b	LBB13_12
LBB13_27:
	cbz	w24, LBB13_30
; %bb.28:
Lloh306:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh307:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp187:
Lloh308:
	adrp	x2, l__unnamed_cfstring_.135@PAGE
Lloh309:
	add	x2, x2, l__unnamed_cfstring_.135@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
Ltmp188:
; %bb.29:
	cbnz	w0, LBB13_19
LBB13_30:
	fmov	d8, #1.00000000
	cbz	w25, LBB13_34
; %bb.31:
Lloh310:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh311:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
Ltmp189:
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp190:
; %bb.32:
	mov	x23, x0
Lloh312:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.92@PAGE
Lloh313:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.92@PAGEOFF]
Ltmp191:
Lloh314:
	adrp	x2, l__unnamed_cfstring_.103@PAGE
Lloh315:
	add	x2, x2, l__unnamed_cfstring_.103@PAGEOFF
	mov	x0, x19
	mov	x3, x23
	bl	_objc_msgSend
Ltmp192:
LBB13_33:
	fcvt	d8, s0
	mov	x0, x23
	bl	_objc_release
LBB13_34:
	ldur	d0, [x29, #-224]
	fcmp	d0, d8
	b.ne	LBB13_36
; %bb.35:
	ldur	d0, [x29, #-184]
	fcmp	d0, d8
	b.eq	LBB13_41
LBB13_36:
Ltmp204:
	mov	x8, sp
	fmov	d2, #1.00000000
	mov.16b	v0, v8
	mov.16b	v1, v8
	bl	_CATransform3DMakeScale
Ltmp205:
; %bb.37:
	ldp	q0, q1, [sp, #64]
	stp	q0, q1, [sp, #192]
	ldp	q0, q1, [sp, #96]
	stp	q0, q1, [sp, #224]
	ldp	q0, q1, [sp]
	stp	q0, q1, [sp, #128]
	ldp	q0, q1, [sp, #32]
	stp	q0, q1, [sp, #160]
Ltmp206:
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp207:
; %bb.38:
	mov	x22, x0
	ldp	q0, q1, [sp, #192]
	stp	q0, q1, [sp, #320]
	ldp	q0, q1, [sp, #224]
	stp	q0, q1, [sp, #352]
	ldp	q0, q1, [sp, #128]
	stp	q0, q1, [sp, #256]
	ldp	q0, q1, [sp, #160]
	stp	q0, q1, [sp, #288]
Lloh316:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.137@PAGE
Lloh317:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.137@PAGEOFF]
Ltmp208:
	add	x2, sp, #256
	bl	_objc_msgSend
Ltmp209:
; %bb.39:
	mov	x0, x22
	bl	_objc_release
Lloh318:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.145@PAGE
Lloh319:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.145@PAGEOFF]
Ltmp211:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp212:
; %bb.40:
Lloh320:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.59@PAGE
Lloh321:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.59@PAGEOFF]
Ltmp213:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp214:
LBB13_41:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	add	sp, sp, #768
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #112              ; 16-byte Folded Reload
	retab
LBB13_42:
	ldur	d1, [x29, #-224]
	fmov	d0, #1.00000000
	fcmp	d1, d0
	b.ne	LBB13_44
; %bb.43:
	ldur	d1, [x29, #-184]
	fcmp	d1, d0
	b.eq	LBB13_41
LBB13_44:
Ltmp172:
	add	x8, sp, #384
	fmov	d1, #1.00000000
	fmov	d2, #1.00000000
	bl	_CATransform3DMakeScale
Ltmp173:
; %bb.45:
	ldp	q0, q1, [sp, #448]
	stp	q0, q1, [sp, #576]
	ldp	q0, q1, [sp, #480]
	stp	q0, q1, [sp, #608]
	ldp	q0, q1, [sp, #384]
	stp	q0, q1, [sp, #512]
	ldp	q0, q1, [sp, #416]
	stp	q0, q1, [sp, #544]
Ltmp174:
	mov	x0, x21
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp175:
; %bb.46:
	mov	x22, x0
	ldp	q0, q1, [sp, #576]
	stp	q0, q1, [sp, #320]
	ldp	q0, q1, [sp, #608]
	stp	q0, q1, [sp, #352]
	ldp	q0, q1, [sp, #512]
	stp	q0, q1, [sp, #256]
	ldp	q0, q1, [sp, #544]
	stp	q0, q1, [sp, #288]
Lloh322:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.137@PAGE
Lloh323:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.137@PAGEOFF]
Ltmp177:
	add	x2, sp, #256
	bl	_objc_msgSend
Ltmp178:
; %bb.47:
	mov	x0, x22
	bl	_objc_release
	b	LBB13_41
LBB13_48:
Ltmp179:
	b	LBB13_52
LBB13_49:
Ltmp193:
	b	LBB13_54
LBB13_50:
Ltmp198:
	b	LBB13_54
LBB13_51:
Ltmp210:
LBB13_52:
	mov	x21, x0
	mov	x0, x22
	b	LBB13_62
LBB13_53:
Ltmp203:
LBB13_54:
	mov	x21, x0
	mov	x0, x23
	b	LBB13_62
LBB13_55:
Ltmp154:
	b	LBB13_65
LBB13_56:
Ltmp163:
	b	LBB13_65
LBB13_57:
Ltmp160:
	b	LBB13_65
LBB13_58:
Ltmp157:
	b	LBB13_60
LBB13_59:
Ltmp151:
LBB13_60:
	mov	x21, x0
	b	LBB13_67
LBB13_61:
Ltmp186:
	mov	x21, x0
	mov	x0, x26
LBB13_62:
	bl	_objc_release
	b	LBB13_66
LBB13_63:
Ltmp176:
	b	LBB13_65
LBB13_64:
Ltmp215:
LBB13_65:
	mov	x21, x0
LBB13_66:
	mov	x0, x20
	bl	_objc_release
LBB13_67:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh266, Lloh267
	.loh AdrpLdr	Lloh264, Lloh265
	.loh AdrpAdrp	Lloh262, Lloh264
	.loh AdrpLdr	Lloh262, Lloh263
	.loh AdrpLdr	Lloh268, Lloh269
	.loh AdrpLdr	Lloh270, Lloh271
	.loh AdrpAdd	Lloh274, Lloh275
	.loh AdrpLdr	Lloh272, Lloh273
	.loh AdrpAdd	Lloh278, Lloh279
	.loh AdrpLdr	Lloh276, Lloh277
	.loh AdrpAdd	Lloh280, Lloh281
	.loh AdrpAdd	Lloh282, Lloh283
	.loh AdrpLdr	Lloh284, Lloh285
	.loh AdrpAdd	Lloh286, Lloh287
	.loh AdrpLdr	Lloh288, Lloh289
	.loh AdrpAdd	Lloh292, Lloh293
	.loh AdrpLdr	Lloh290, Lloh291
	.loh AdrpLdr	Lloh294, Lloh295
	.loh AdrpAdd	Lloh298, Lloh299
	.loh AdrpLdr	Lloh296, Lloh297
	.loh AdrpAdd	Lloh300, Lloh301
	.loh AdrpAdd	Lloh304, Lloh305
	.loh AdrpLdr	Lloh302, Lloh303
	.loh AdrpAdd	Lloh308, Lloh309
	.loh AdrpLdr	Lloh306, Lloh307
	.loh AdrpLdr	Lloh310, Lloh311
	.loh AdrpAdd	Lloh314, Lloh315
	.loh AdrpLdr	Lloh312, Lloh313
	.loh AdrpLdr	Lloh316, Lloh317
	.loh AdrpLdr	Lloh318, Lloh319
	.loh AdrpLdr	Lloh320, Lloh321
	.loh AdrpLdr	Lloh322, Lloh323
Lfunc_end7:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table13:
Lexception7:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end7-Lcst_begin7
Lcst_begin7:
	.uleb128 Lfunc_begin7-Lfunc_begin7      ; >> Call Site 1 <<
	.uleb128 Ltmp149-Lfunc_begin7           ;   Call between Lfunc_begin7 and Ltmp149
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp149-Lfunc_begin7           ; >> Call Site 2 <<
	.uleb128 Ltmp150-Ltmp149                ;   Call between Ltmp149 and Ltmp150
	.uleb128 Ltmp151-Lfunc_begin7           ;     jumps to Ltmp151
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp152-Lfunc_begin7           ; >> Call Site 3 <<
	.uleb128 Ltmp153-Ltmp152                ;   Call between Ltmp152 and Ltmp153
	.uleb128 Ltmp154-Lfunc_begin7           ;     jumps to Ltmp154
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp153-Lfunc_begin7           ; >> Call Site 4 <<
	.uleb128 Ltmp155-Ltmp153                ;   Call between Ltmp153 and Ltmp155
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp155-Lfunc_begin7           ; >> Call Site 5 <<
	.uleb128 Ltmp156-Ltmp155                ;   Call between Ltmp155 and Ltmp156
	.uleb128 Ltmp157-Lfunc_begin7           ;     jumps to Ltmp157
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp158-Lfunc_begin7           ; >> Call Site 6 <<
	.uleb128 Ltmp159-Ltmp158                ;   Call between Ltmp158 and Ltmp159
	.uleb128 Ltmp160-Lfunc_begin7           ;     jumps to Ltmp160
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp161-Lfunc_begin7           ; >> Call Site 7 <<
	.uleb128 Ltmp162-Ltmp161                ;   Call between Ltmp161 and Ltmp162
	.uleb128 Ltmp163-Lfunc_begin7           ;     jumps to Ltmp163
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp164-Lfunc_begin7           ; >> Call Site 8 <<
	.uleb128 Ltmp167-Ltmp164                ;   Call between Ltmp164 and Ltmp167
	.uleb128 Ltmp176-Lfunc_begin7           ;     jumps to Ltmp176
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp180-Lfunc_begin7           ; >> Call Site 9 <<
	.uleb128 Ltmp181-Ltmp180                ;   Call between Ltmp180 and Ltmp181
	.uleb128 Ltmp215-Lfunc_begin7           ;     jumps to Ltmp215
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp182-Lfunc_begin7           ; >> Call Site 10 <<
	.uleb128 Ltmp185-Ltmp182                ;   Call between Ltmp182 and Ltmp185
	.uleb128 Ltmp186-Lfunc_begin7           ;     jumps to Ltmp186
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp185-Lfunc_begin7           ; >> Call Site 11 <<
	.uleb128 Ltmp199-Ltmp185                ;   Call between Ltmp185 and Ltmp199
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp199-Lfunc_begin7           ; >> Call Site 12 <<
	.uleb128 Ltmp200-Ltmp199                ;   Call between Ltmp199 and Ltmp200
	.uleb128 Ltmp215-Lfunc_begin7           ;     jumps to Ltmp215
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp201-Lfunc_begin7           ; >> Call Site 13 <<
	.uleb128 Ltmp202-Ltmp201                ;   Call between Ltmp201 and Ltmp202
	.uleb128 Ltmp203-Lfunc_begin7           ;     jumps to Ltmp203
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp194-Lfunc_begin7           ; >> Call Site 14 <<
	.uleb128 Ltmp195-Ltmp194                ;   Call between Ltmp194 and Ltmp195
	.uleb128 Ltmp215-Lfunc_begin7           ;     jumps to Ltmp215
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp196-Lfunc_begin7           ; >> Call Site 15 <<
	.uleb128 Ltmp197-Ltmp196                ;   Call between Ltmp196 and Ltmp197
	.uleb128 Ltmp198-Lfunc_begin7           ;     jumps to Ltmp198
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp168-Lfunc_begin7           ; >> Call Site 16 <<
	.uleb128 Ltmp171-Ltmp168                ;   Call between Ltmp168 and Ltmp171
	.uleb128 Ltmp176-Lfunc_begin7           ;     jumps to Ltmp176
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp187-Lfunc_begin7           ; >> Call Site 17 <<
	.uleb128 Ltmp190-Ltmp187                ;   Call between Ltmp187 and Ltmp190
	.uleb128 Ltmp215-Lfunc_begin7           ;     jumps to Ltmp215
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp191-Lfunc_begin7           ; >> Call Site 18 <<
	.uleb128 Ltmp192-Ltmp191                ;   Call between Ltmp191 and Ltmp192
	.uleb128 Ltmp193-Lfunc_begin7           ;     jumps to Ltmp193
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp192-Lfunc_begin7           ; >> Call Site 19 <<
	.uleb128 Ltmp204-Ltmp192                ;   Call between Ltmp192 and Ltmp204
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp204-Lfunc_begin7           ; >> Call Site 20 <<
	.uleb128 Ltmp207-Ltmp204                ;   Call between Ltmp204 and Ltmp207
	.uleb128 Ltmp215-Lfunc_begin7           ;     jumps to Ltmp215
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp208-Lfunc_begin7           ; >> Call Site 21 <<
	.uleb128 Ltmp209-Ltmp208                ;   Call between Ltmp208 and Ltmp209
	.uleb128 Ltmp210-Lfunc_begin7           ;     jumps to Ltmp210
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp209-Lfunc_begin7           ; >> Call Site 22 <<
	.uleb128 Ltmp211-Ltmp209                ;   Call between Ltmp209 and Ltmp211
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp211-Lfunc_begin7           ; >> Call Site 23 <<
	.uleb128 Ltmp214-Ltmp211                ;   Call between Ltmp211 and Ltmp214
	.uleb128 Ltmp215-Lfunc_begin7           ;     jumps to Ltmp215
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp214-Lfunc_begin7           ; >> Call Site 24 <<
	.uleb128 Ltmp172-Ltmp214                ;   Call between Ltmp214 and Ltmp172
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp172-Lfunc_begin7           ; >> Call Site 25 <<
	.uleb128 Ltmp175-Ltmp172                ;   Call between Ltmp172 and Ltmp175
	.uleb128 Ltmp176-Lfunc_begin7           ;     jumps to Ltmp176
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp177-Lfunc_begin7           ; >> Call Site 26 <<
	.uleb128 Ltmp178-Ltmp177                ;   Call between Ltmp177 and Ltmp178
	.uleb128 Ltmp179-Lfunc_begin7           ;     jumps to Ltmp179
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp178-Lfunc_begin7           ; >> Call Site 27 <<
	.uleb128 Lfunc_end7-Ltmp178             ;   Call between Ltmp178 and Lfunc_end7
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end7:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL54_logos_method$_ungrouped$SBIconView$didMoveToSuperviewP10SBIconViewP13objc_selector
__ZL54_logos_method$_ungrouped$SBIconView$didMoveToSuperviewP10SBIconViewP13objc_selector: ; @"_ZL54_logos_method$_ungrouped$SBIconView$didMoveToSuperviewP10SBIconViewP13objc_selector"
Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception8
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
Lloh324:
	adrp	x8, __ZL52_logos_orig$_ungrouped$SBIconView$didMoveToSuperview@PAGE
Lloh325:
	ldr	x8, [x8, __ZL52_logos_orig$_ungrouped$SBIconView$didMoveToSuperview@PAGEOFF]
	blraaz	x8
Lloh326:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.147@PAGE
Lloh327:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.147@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	adrp	x23, __ZL14ariScaleHooked@PAGE
	cbz	x0, LBB14_8
; %bb.1:
Ltmp216:
Lloh328:
	adrp	x0, l_.str.148@PAGE
Lloh329:
	add	x0, x0, l_.str.148@PAGEOFF
	bl	_rl_getClass
	mov	x1, x0
Ltmp217:
; %bb.2:
Ltmp218:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp219:
; %bb.3:
	tbz	w0, #0, LBB14_8
; %bb.4:
	ldrb	w8, [x23, __ZL14ariScaleHooked@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB14_6
; %bb.5:
Lloh330:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.50@PAGE
Lloh331:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.50@PAGEOFF]
Ltmp220:
	mov	x0, x20
	mov	x2, x19
	bl	_objc_msgSend
Ltmp221:
LBB14_6:
Lloh332:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.150@PAGE
Lloh333:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.150@PAGEOFF]
Ltmp222:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp223:
; %bb.7:
	mov	x2, x0
Lloh334:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh335:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
Ltmp224:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp225:
LBB14_8:
	adrp	x8, __ZL15ariShadowHooked@PAGE
	ldrb	w8, [x8, __ZL15ariShadowHooked@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB14_15
; %bb.9:
Ltmp226:
Lloh336:
	adrp	x0, l_.str.151@PAGE
Lloh337:
	add	x0, x0, l_.str.151@PAGEOFF
	bl	_rl_getClass
Ltmp227:
; %bb.10:
Lloh338:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh339:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp228:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp229:
; %bb.11:
	mov	x21, x0
Lloh340:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.153@PAGE
Lloh341:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.153@PAGEOFF]
Ltmp230:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp231:
; %bb.12:
	mov	x22, x0
Lloh342:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.155@PAGE
Lloh343:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.155@PAGEOFF]
Ltmp233:
	bl	_objc_msgSend
Ltmp234:
; %bb.13:
	mov	x2, x0
Lloh344:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.62@PAGE
Lloh345:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.62@PAGEOFF]
Ltmp235:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp236:
; %bb.14:
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
LBB14_15:
	ldrb	w8, [x23, __ZL14ariScaleHooked@PAGEOFF]
	cmp	w8, #1
	b.ne	LBB14_17
; %bb.16:
Lloh346:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.8@PAGE
Lloh347:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.8@PAGEOFF]
Ltmp238:
	mov	x0, x20
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp239:
LBB14_17:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp607
	brk	#0xc471
Ltmp607:
	b	_objc_release
LBB14_18:
Ltmp232:
	mov	x20, x0
	b	LBB14_20
LBB14_19:
Ltmp237:
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
LBB14_20:
	mov	x0, x21
	bl	_objc_release
	b	LBB14_22
LBB14_21:
Ltmp240:
	mov	x20, x0
LBB14_22:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh326, Lloh327
	.loh AdrpLdr	Lloh324, Lloh325
	.loh AdrpAdd	Lloh328, Lloh329
	.loh AdrpLdr	Lloh330, Lloh331
	.loh AdrpLdr	Lloh332, Lloh333
	.loh AdrpLdr	Lloh334, Lloh335
	.loh AdrpAdd	Lloh336, Lloh337
	.loh AdrpLdr	Lloh338, Lloh339
	.loh AdrpLdr	Lloh340, Lloh341
	.loh AdrpLdr	Lloh342, Lloh343
	.loh AdrpLdr	Lloh344, Lloh345
	.loh AdrpLdr	Lloh346, Lloh347
Lfunc_end8:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table14:
Lexception8:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end8-Lcst_begin8
Lcst_begin8:
	.uleb128 Lfunc_begin8-Lfunc_begin8      ; >> Call Site 1 <<
	.uleb128 Ltmp216-Lfunc_begin8           ;   Call between Lfunc_begin8 and Ltmp216
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp216-Lfunc_begin8           ; >> Call Site 2 <<
	.uleb128 Ltmp229-Ltmp216                ;   Call between Ltmp216 and Ltmp229
	.uleb128 Ltmp240-Lfunc_begin8           ;     jumps to Ltmp240
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp230-Lfunc_begin8           ; >> Call Site 3 <<
	.uleb128 Ltmp231-Ltmp230                ;   Call between Ltmp230 and Ltmp231
	.uleb128 Ltmp232-Lfunc_begin8           ;     jumps to Ltmp232
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp233-Lfunc_begin8           ; >> Call Site 4 <<
	.uleb128 Ltmp236-Ltmp233                ;   Call between Ltmp233 and Ltmp236
	.uleb128 Ltmp237-Lfunc_begin8           ;     jumps to Ltmp237
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp236-Lfunc_begin8           ; >> Call Site 5 <<
	.uleb128 Ltmp238-Ltmp236                ;   Call between Ltmp236 and Ltmp238
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp238-Lfunc_begin8           ; >> Call Site 6 <<
	.uleb128 Ltmp239-Ltmp238                ;   Call between Ltmp238 and Ltmp239
	.uleb128 Ltmp240-Lfunc_begin8           ;     jumps to Ltmp240
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp239-Lfunc_begin8           ; >> Call Site 7 <<
	.uleb128 Lfunc_end8-Ltmp239             ;   Call between Ltmp239 and Lfunc_end8
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end8:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL61_logos_method$_ungrouped$SBIconView$_atriaGenerateDropShadow$P10SBIconViewP13objc_selector6CGRect
__ZL61_logos_method$_ungrouped$SBIconView$_atriaGenerateDropShadow$P10SBIconViewP13objc_selector6CGRect: ; @"_ZL61_logos_method$_ungrouped$SBIconView$_atriaGenerateDropShadow$P10SBIconViewP13objc_selector6CGRect"
Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception9
; %bb.0:
	pacibsp
	sub	sp, sp, #224
	stp	d13, d12, [sp, #128]            ; 16-byte Folded Spill
	stp	d11, d10, [sp, #144]            ; 16-byte Folded Spill
	stp	d9, d8, [sp, #160]              ; 16-byte Folded Spill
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
	.cfi_offset b8, -56
	.cfi_offset b9, -64
	.cfi_offset b10, -72
	.cfi_offset b11, -80
	.cfi_offset b12, -88
	.cfi_offset b13, -96
	mov.16b	v8, v3
	mov.16b	v9, v2
	mov.16b	v10, v1
	mov.16b	v11, v0
	mov	x19, x0
Lloh348:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.127@PAGE
Lloh349:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.127@PAGEOFF]
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh350:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.157@PAGE
Lloh351:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.157@PAGEOFF]
Ltmp241:
	bl	_objc_msgSend
Ltmp242:
; %bb.1:
	mov.16b	v12, v0
	mov	x0, x21
	bl	_objc_release
	fcmp	d12, #0.0
	b.le	LBB15_10
; %bb.2:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, LBB15_5
; %bb.3:
Lloh352:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.129@PAGE
Lloh353:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.129@PAGEOFF]
Ltmp244:
	mov	x8, sp
	mov	x0, x21
	bl	_objc_msgSend
Ltmp245:
; %bb.4:
	ldr	d0, [sp]
	fcvt	s0, d0
	fcvt	d12, s0
	b	LBB15_6
LBB15_5:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
	movi.2d	v12, #0000000000000000
	stp	q0, q0, [sp]
LBB15_6:
	mov	x0, x21
	bl	_objc_release
	fmul	d0, d9, d9
	fmul	d0, d0, d12
	fsqrt	d0, d0
	fsub	d0, d9, d0
	fmov	d1, #0.50000000
	fmul	d4, d0, d1
	fmul	d0, d8, d8
	fmul	d0, d0, d12
	fsqrt	d0, d0
	fsub	d0, d8, d0
	fmul	d5, d0, d1
	mov.16b	v0, v11
	mov.16b	v1, v10
	mov.16b	v2, v9
	mov.16b	v3, v8
	bl	_CGRectInset
	mov.16b	v8, v0
	mov.16b	v9, v1
	mov.16b	v10, v2
	mov.16b	v11, v3
Lloh354:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.158@PAGE
Lloh355:
	ldr	x21, [x8, _OBJC_CLASSLIST_REFERENCES_$_.158@PAGEOFF]
Lloh356:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.160@PAGE
Lloh357:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.160@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov.16b	v4, v0
Lloh358:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.162@PAGE
Lloh359:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.162@PAGEOFF]
	mov	x0, x21
	mov.16b	v0, v8
	mov.16b	v1, v9
	mov.16b	v2, v10
	mov.16b	v3, v11
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_objc_retainAutorelease
Lloh360:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.164@PAGE
Lloh361:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.164@PAGEOFF]
Ltmp247:
	bl	_objc_msgSend
Ltmp248:
; %bb.7:
Ltmp249:
	mov	x22, x0
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp250:
; %bb.8:
	mov	x20, x0
Lloh362:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.166@PAGE
Lloh363:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.166@PAGEOFF]
Ltmp252:
	mov	x2, x22
	bl	_objc_msgSend
Ltmp253:
; %bb.9:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
LBB15_10:
	ldp	x29, x30, [sp, #208]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #192]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #176]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #160]              ; 16-byte Folded Reload
	ldp	d11, d10, [sp, #144]            ; 16-byte Folded Reload
	ldp	d13, d12, [sp, #128]            ; 16-byte Folded Reload
	add	sp, sp, #224
	retab
LBB15_11:
Ltmp246:
	b	LBB15_15
LBB15_12:
Ltmp254:
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
	b	LBB15_16
LBB15_13:
Ltmp251:
	b	LBB15_15
LBB15_14:
Ltmp243:
LBB15_15:
	mov	x19, x0
LBB15_16:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh350, Lloh351
	.loh AdrpLdr	Lloh348, Lloh349
	.loh AdrpLdr	Lloh352, Lloh353
	.loh AdrpLdr	Lloh360, Lloh361
	.loh AdrpLdr	Lloh358, Lloh359
	.loh AdrpLdr	Lloh356, Lloh357
	.loh AdrpAdrp	Lloh354, Lloh356
	.loh AdrpLdr	Lloh354, Lloh355
	.loh AdrpLdr	Lloh362, Lloh363
Lfunc_end9:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table15:
Lexception9:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end9-Lcst_begin9
Lcst_begin9:
	.uleb128 Lfunc_begin9-Lfunc_begin9      ; >> Call Site 1 <<
	.uleb128 Ltmp241-Lfunc_begin9           ;   Call between Lfunc_begin9 and Ltmp241
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp241-Lfunc_begin9           ; >> Call Site 2 <<
	.uleb128 Ltmp242-Ltmp241                ;   Call between Ltmp241 and Ltmp242
	.uleb128 Ltmp243-Lfunc_begin9           ;     jumps to Ltmp243
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp242-Lfunc_begin9           ; >> Call Site 3 <<
	.uleb128 Ltmp244-Ltmp242                ;   Call between Ltmp242 and Ltmp244
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp244-Lfunc_begin9           ; >> Call Site 4 <<
	.uleb128 Ltmp245-Ltmp244                ;   Call between Ltmp244 and Ltmp245
	.uleb128 Ltmp246-Lfunc_begin9           ;     jumps to Ltmp246
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp245-Lfunc_begin9           ; >> Call Site 5 <<
	.uleb128 Ltmp247-Ltmp245                ;   Call between Ltmp245 and Ltmp247
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp247-Lfunc_begin9           ; >> Call Site 6 <<
	.uleb128 Ltmp250-Ltmp247                ;   Call between Ltmp247 and Ltmp250
	.uleb128 Ltmp251-Lfunc_begin9           ;     jumps to Ltmp251
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp252-Lfunc_begin9           ; >> Call Site 7 <<
	.uleb128 Ltmp253-Ltmp252                ;   Call between Ltmp252 and Ltmp253
	.uleb128 Ltmp254-Lfunc_begin9           ;     jumps to Ltmp254
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp253-Lfunc_begin9           ; >> Call Site 8 <<
	.uleb128 Lfunc_end9-Ltmp253             ;   Call between Ltmp253 and Lfunc_end9
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end9:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal4,4byte_literals
	.p2align	2, 0x0                          ; -- Begin function _ZL58_logos_method$_ungrouped$SBIconView$_atriaSetupDropShadow$P10SBIconViewP13objc_selectorb
lCPI16_0:
	.long	0x3ecccccd                      ; float 0.400000006
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__ZL58_logos_method$_ungrouped$SBIconView$_atriaSetupDropShadow$P10SBIconViewP13objc_selectorb: ; @"_ZL58_logos_method$_ungrouped$SBIconView$_atriaSetupDropShadow$P10SBIconViewP13objc_selectorb"
Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception10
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
	mov	x21, x2
	mov	x20, x0
Lloh364:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh365:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh366:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh367:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh368:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh369:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp255:
Lloh370:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh371:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
	bl	_objc_msgSend
Ltmp256:
; %bb.1:
	mov	x22, x0
	mov	x0, x19
	bl	_objc_release
Lloh372:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.139@PAGE
Lloh373:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.139@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh374:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.168@PAGE
Lloh375:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.168@PAGEOFF]
Ltmp258:
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
Ltmp259:
; %bb.2:
	tbz	w0, #0, LBB16_5
; %bb.3:
Ltmp260:
	mov	x0, x19
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp261:
; %bb.4:
	mov	x23, x0
	bl	_objc_release
	cbnz	x23, LBB16_8
LBB16_5:
Ltmp263:
Lloh376:
	adrp	x0, l_.str.140@PAGE
Lloh377:
	add	x0, x0, l_.str.140@PAGEOFF
	bl	_rl_getClass
	mov	x1, x0
Ltmp264:
; %bb.6:
Ltmp265:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp266:
; %bb.7:
	tbz	w0, #0, LBB16_9
LBB16_8:
	mov	w0, #1                          ; =0x1
	b	LBB16_11
LBB16_9:
Ltmp267:
Lloh378:
	adrp	x0, l_.str.169@PAGE
Lloh379:
	add	x0, x0, l_.str.169@PAGEOFF
	bl	_rl_getClass
	mov	x1, x0
Ltmp268:
; %bb.10:
Ltmp269:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp270:
LBB16_11:
	eor	w8, w21, #0x1
	and	w8, w22, w8
	cmp	w8, #1
	b.ne	LBB16_16
; %bb.12:
	tbz	w0, #0, LBB16_16
; %bb.13:
Lloh380:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh381:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
Ltmp271:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp272:
; %bb.14:
	mov	x21, x0
Lloh382:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh383:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
Ltmp273:
Lloh384:
	adrp	x2, l__unnamed_cfstring_.132@PAGE
Lloh385:
	add	x2, x2, l__unnamed_cfstring_.132@PAGEOFF
	bl	_objc_msgSend
Ltmp274:
; %bb.15:
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
	tbz	w22, #0, LBB16_22
LBB16_16:
Lloh386:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.127@PAGE
Lloh387:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.127@PAGEOFF]
Ltmp315:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp316:
; %bb.17:
	mov	x22, x0
Lloh388:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.173@PAGE
Lloh389:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.173@PAGEOFF]
Ltmp317:
	movi.2d	v0, #0000000000000000
	bl	_objc_msgSend
Ltmp318:
; %bb.18:
	mov	x0, x22
	bl	_objc_release
Ltmp320:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp321:
; %bb.19:
	mov	x21, x0
Lloh390:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.175@PAGE
Lloh391:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.175@PAGEOFF]
Ltmp323:
	movi.2d	v0, #0000000000000000
	bl	_objc_msgSend
Ltmp324:
; %bb.20:
	mov	x0, x21
	bl	_objc_release
LBB16_21:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #80               ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp608
	brk	#0xc471
Ltmp608:
	b	_objc_release
LBB16_22:
Lloh392:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.127@PAGE
Lloh393:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.127@PAGEOFF]
Ltmp276:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp277:
; %bb.23:
	mov	x22, x0
Lloh394:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.157@PAGE
Lloh395:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.157@PAGEOFF]
Ltmp278:
	bl	_objc_msgSend
Ltmp279:
; %bb.24:
	mov.16b	v8, v0
	mov	x0, x22
	bl	_objc_release
	fcmp	d8, #0.0
	b.gt	LBB16_21
; %bb.25:
Ltmp281:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp282:
; %bb.26:
	mov	x22, x0
Lloh396:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.171@PAGE
Lloh397:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.171@PAGEOFF]
Ltmp283:
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp284:
; %bb.27:
	mov	x0, x22
	bl	_objc_release
Ltmp286:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp287:
; %bb.28:
	mov	x22, x0
Lloh398:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.173@PAGE
Lloh399:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.173@PAGEOFF]
Ltmp288:
Lloh400:
	adrp	x8, lCPI16_0@PAGE
Lloh401:
	ldr	s0, [x8, lCPI16_0@PAGEOFF]
	bl	_objc_msgSend
Ltmp289:
; %bb.29:
	mov	x0, x22
	bl	_objc_release
Ltmp291:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp292:
; %bb.30:
	mov	x22, x0
Lloh402:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.175@PAGE
Lloh403:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.175@PAGEOFF]
Ltmp293:
	fmov	d0, #5.00000000
	bl	_objc_msgSend
Ltmp294:
; %bb.31:
	mov	x0, x22
	bl	_objc_release
Lloh404:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.176@PAGE
Lloh405:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.176@PAGEOFF]
Lloh406:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.178@PAGE
Lloh407:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.178@PAGEOFF]
Ltmp296:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp297:
; %bb.32:
	mov	x22, x0
	bl	_objc_retainAutorelease
Lloh408:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.180@PAGE
Lloh409:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.180@PAGEOFF]
Ltmp298:
	bl	_objc_msgSend
Ltmp299:
; %bb.33:
Ltmp300:
	mov	x24, x0
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp301:
; %bb.34:
	mov	x23, x0
Lloh410:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.182@PAGE
Lloh411:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.182@PAGEOFF]
Ltmp303:
	mov	x2, x24
	bl	_objc_msgSend
Ltmp304:
; %bb.35:
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
Ltmp306:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp307:
; %bb.36:
	mov	x21, x0
Lloh412:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.184@PAGE
Lloh413:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.184@PAGEOFF]
Ltmp308:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp309:
; %bb.37:
	mov	x0, x21
	bl	_objc_release
Lloh414:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.145@PAGE
Lloh415:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.145@PAGEOFF]
Ltmp311:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp312:
; %bb.38:
Lloh416:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.59@PAGE
Lloh417:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.59@PAGEOFF]
Ltmp313:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp314:
	b	LBB16_21
LBB16_39:
Ltmp310:
	b	LBB16_48
LBB16_40:
Ltmp305:
	mov	x20, x0
	mov	x0, x23
	bl	_objc_release
	b	LBB16_51
LBB16_41:
Ltmp295:
	b	LBB16_50
LBB16_42:
Ltmp290:
	b	LBB16_50
LBB16_43:
Ltmp285:
	b	LBB16_50
LBB16_44:
Ltmp302:
	b	LBB16_50
LBB16_45:
Ltmp280:
	b	LBB16_50
LBB16_46:
Ltmp275:
	b	LBB16_48
LBB16_47:
Ltmp325:
LBB16_48:
	mov	x20, x0
	mov	x0, x21
	b	LBB16_52
LBB16_49:
Ltmp319:
LBB16_50:
	mov	x20, x0
LBB16_51:
	mov	x0, x22
LBB16_52:
	bl	_objc_release
	b	LBB16_57
LBB16_53:
Ltmp257:
	b	LBB16_56
LBB16_54:
Ltmp262:
	b	LBB16_56
LBB16_55:
Ltmp322:
LBB16_56:
	mov	x20, x0
LBB16_57:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh370, Lloh371
	.loh AdrpLdr	Lloh368, Lloh369
	.loh AdrpLdr	Lloh366, Lloh367
	.loh AdrpAdrp	Lloh364, Lloh366
	.loh AdrpLdr	Lloh364, Lloh365
	.loh AdrpLdr	Lloh374, Lloh375
	.loh AdrpLdr	Lloh372, Lloh373
	.loh AdrpAdd	Lloh376, Lloh377
	.loh AdrpAdd	Lloh378, Lloh379
	.loh AdrpLdr	Lloh380, Lloh381
	.loh AdrpAdd	Lloh384, Lloh385
	.loh AdrpLdr	Lloh382, Lloh383
	.loh AdrpLdr	Lloh386, Lloh387
	.loh AdrpLdr	Lloh388, Lloh389
	.loh AdrpLdr	Lloh390, Lloh391
	.loh AdrpLdr	Lloh392, Lloh393
	.loh AdrpLdr	Lloh394, Lloh395
	.loh AdrpLdr	Lloh396, Lloh397
	.loh AdrpLdr	Lloh400, Lloh401
	.loh AdrpAdrp	Lloh398, Lloh400
	.loh AdrpLdr	Lloh398, Lloh399
	.loh AdrpLdr	Lloh402, Lloh403
	.loh AdrpLdr	Lloh406, Lloh407
	.loh AdrpAdrp	Lloh404, Lloh406
	.loh AdrpLdr	Lloh404, Lloh405
	.loh AdrpLdr	Lloh408, Lloh409
	.loh AdrpLdr	Lloh410, Lloh411
	.loh AdrpLdr	Lloh412, Lloh413
	.loh AdrpLdr	Lloh414, Lloh415
	.loh AdrpLdr	Lloh416, Lloh417
Lfunc_end10:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table16:
Lexception10:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end10-Lcst_begin10
Lcst_begin10:
	.uleb128 Lfunc_begin10-Lfunc_begin10    ; >> Call Site 1 <<
	.uleb128 Ltmp255-Lfunc_begin10          ;   Call between Lfunc_begin10 and Ltmp255
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp255-Lfunc_begin10          ; >> Call Site 2 <<
	.uleb128 Ltmp256-Ltmp255                ;   Call between Ltmp255 and Ltmp256
	.uleb128 Ltmp257-Lfunc_begin10          ;     jumps to Ltmp257
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp256-Lfunc_begin10          ; >> Call Site 3 <<
	.uleb128 Ltmp258-Ltmp256                ;   Call between Ltmp256 and Ltmp258
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp258-Lfunc_begin10          ; >> Call Site 4 <<
	.uleb128 Ltmp261-Ltmp258                ;   Call between Ltmp258 and Ltmp261
	.uleb128 Ltmp262-Lfunc_begin10          ;     jumps to Ltmp262
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp261-Lfunc_begin10          ; >> Call Site 5 <<
	.uleb128 Ltmp263-Ltmp261                ;   Call between Ltmp261 and Ltmp263
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp263-Lfunc_begin10          ; >> Call Site 6 <<
	.uleb128 Ltmp272-Ltmp263                ;   Call between Ltmp263 and Ltmp272
	.uleb128 Ltmp322-Lfunc_begin10          ;     jumps to Ltmp322
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp273-Lfunc_begin10          ; >> Call Site 7 <<
	.uleb128 Ltmp274-Ltmp273                ;   Call between Ltmp273 and Ltmp274
	.uleb128 Ltmp275-Lfunc_begin10          ;     jumps to Ltmp275
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp274-Lfunc_begin10          ; >> Call Site 8 <<
	.uleb128 Ltmp315-Ltmp274                ;   Call between Ltmp274 and Ltmp315
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp315-Lfunc_begin10          ; >> Call Site 9 <<
	.uleb128 Ltmp316-Ltmp315                ;   Call between Ltmp315 and Ltmp316
	.uleb128 Ltmp322-Lfunc_begin10          ;     jumps to Ltmp322
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp317-Lfunc_begin10          ; >> Call Site 10 <<
	.uleb128 Ltmp318-Ltmp317                ;   Call between Ltmp317 and Ltmp318
	.uleb128 Ltmp319-Lfunc_begin10          ;     jumps to Ltmp319
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp318-Lfunc_begin10          ; >> Call Site 11 <<
	.uleb128 Ltmp320-Ltmp318                ;   Call between Ltmp318 and Ltmp320
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp320-Lfunc_begin10          ; >> Call Site 12 <<
	.uleb128 Ltmp321-Ltmp320                ;   Call between Ltmp320 and Ltmp321
	.uleb128 Ltmp322-Lfunc_begin10          ;     jumps to Ltmp322
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp323-Lfunc_begin10          ; >> Call Site 13 <<
	.uleb128 Ltmp324-Ltmp323                ;   Call between Ltmp323 and Ltmp324
	.uleb128 Ltmp325-Lfunc_begin10          ;     jumps to Ltmp325
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp324-Lfunc_begin10          ; >> Call Site 14 <<
	.uleb128 Ltmp276-Ltmp324                ;   Call between Ltmp324 and Ltmp276
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp276-Lfunc_begin10          ; >> Call Site 15 <<
	.uleb128 Ltmp277-Ltmp276                ;   Call between Ltmp276 and Ltmp277
	.uleb128 Ltmp322-Lfunc_begin10          ;     jumps to Ltmp322
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp278-Lfunc_begin10          ; >> Call Site 16 <<
	.uleb128 Ltmp279-Ltmp278                ;   Call between Ltmp278 and Ltmp279
	.uleb128 Ltmp280-Lfunc_begin10          ;     jumps to Ltmp280
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp279-Lfunc_begin10          ; >> Call Site 17 <<
	.uleb128 Ltmp281-Ltmp279                ;   Call between Ltmp279 and Ltmp281
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp281-Lfunc_begin10          ; >> Call Site 18 <<
	.uleb128 Ltmp282-Ltmp281                ;   Call between Ltmp281 and Ltmp282
	.uleb128 Ltmp322-Lfunc_begin10          ;     jumps to Ltmp322
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp283-Lfunc_begin10          ; >> Call Site 19 <<
	.uleb128 Ltmp284-Ltmp283                ;   Call between Ltmp283 and Ltmp284
	.uleb128 Ltmp285-Lfunc_begin10          ;     jumps to Ltmp285
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp284-Lfunc_begin10          ; >> Call Site 20 <<
	.uleb128 Ltmp286-Ltmp284                ;   Call between Ltmp284 and Ltmp286
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp286-Lfunc_begin10          ; >> Call Site 21 <<
	.uleb128 Ltmp287-Ltmp286                ;   Call between Ltmp286 and Ltmp287
	.uleb128 Ltmp322-Lfunc_begin10          ;     jumps to Ltmp322
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp288-Lfunc_begin10          ; >> Call Site 22 <<
	.uleb128 Ltmp289-Ltmp288                ;   Call between Ltmp288 and Ltmp289
	.uleb128 Ltmp290-Lfunc_begin10          ;     jumps to Ltmp290
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp289-Lfunc_begin10          ; >> Call Site 23 <<
	.uleb128 Ltmp291-Ltmp289                ;   Call between Ltmp289 and Ltmp291
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp291-Lfunc_begin10          ; >> Call Site 24 <<
	.uleb128 Ltmp292-Ltmp291                ;   Call between Ltmp291 and Ltmp292
	.uleb128 Ltmp322-Lfunc_begin10          ;     jumps to Ltmp322
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp293-Lfunc_begin10          ; >> Call Site 25 <<
	.uleb128 Ltmp294-Ltmp293                ;   Call between Ltmp293 and Ltmp294
	.uleb128 Ltmp295-Lfunc_begin10          ;     jumps to Ltmp295
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp294-Lfunc_begin10          ; >> Call Site 26 <<
	.uleb128 Ltmp296-Ltmp294                ;   Call between Ltmp294 and Ltmp296
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp296-Lfunc_begin10          ; >> Call Site 27 <<
	.uleb128 Ltmp297-Ltmp296                ;   Call between Ltmp296 and Ltmp297
	.uleb128 Ltmp322-Lfunc_begin10          ;     jumps to Ltmp322
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp297-Lfunc_begin10          ; >> Call Site 28 <<
	.uleb128 Ltmp298-Ltmp297                ;   Call between Ltmp297 and Ltmp298
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp298-Lfunc_begin10          ; >> Call Site 29 <<
	.uleb128 Ltmp301-Ltmp298                ;   Call between Ltmp298 and Ltmp301
	.uleb128 Ltmp302-Lfunc_begin10          ;     jumps to Ltmp302
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp303-Lfunc_begin10          ; >> Call Site 30 <<
	.uleb128 Ltmp304-Ltmp303                ;   Call between Ltmp303 and Ltmp304
	.uleb128 Ltmp305-Lfunc_begin10          ;     jumps to Ltmp305
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp304-Lfunc_begin10          ; >> Call Site 31 <<
	.uleb128 Ltmp306-Ltmp304                ;   Call between Ltmp304 and Ltmp306
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp306-Lfunc_begin10          ; >> Call Site 32 <<
	.uleb128 Ltmp307-Ltmp306                ;   Call between Ltmp306 and Ltmp307
	.uleb128 Ltmp322-Lfunc_begin10          ;     jumps to Ltmp322
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp308-Lfunc_begin10          ; >> Call Site 33 <<
	.uleb128 Ltmp309-Ltmp308                ;   Call between Ltmp308 and Ltmp309
	.uleb128 Ltmp310-Lfunc_begin10          ;     jumps to Ltmp310
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp309-Lfunc_begin10          ; >> Call Site 34 <<
	.uleb128 Ltmp311-Ltmp309                ;   Call between Ltmp309 and Ltmp311
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp311-Lfunc_begin10          ; >> Call Site 35 <<
	.uleb128 Ltmp314-Ltmp311                ;   Call between Ltmp311 and Ltmp314
	.uleb128 Ltmp322-Lfunc_begin10          ;     jumps to Ltmp322
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp314-Lfunc_begin10          ; >> Call Site 36 <<
	.uleb128 Lfunc_end10-Ltmp314            ;   Call between Ltmp314 and Lfunc_end10
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end10:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL69_logos_method$_ungrouped$SBIconView$_atriaGenerateItemWithTitle$type$P10SBIconViewP13objc_selectorP8NSStringS4_
__ZL69_logos_method$_ungrouped$SBIconView$_atriaGenerateItemWithTitle$type$P10SBIconViewP13objc_selectorP8NSStringS4_: ; @"_ZL69_logos_method$_ungrouped$SBIconView$_atriaGenerateItemWithTitle$type$P10SBIconViewP13objc_selectorP8NSStringS4_"
Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception11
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
	mov	x20, x3
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
Ltmp326:
Lloh418:
	adrp	x0, l_.str.185@PAGE
Lloh419:
	add	x0, x0, l_.str.185@PAGEOFF
	bl	_rl_getClass
Ltmp327:
; %bb.1:
Ltmp328:
	bl	_objc_alloc_init
Ltmp329:
; %bb.2:
	mov	x21, x0
Lloh420:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.187@PAGE
Lloh421:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.187@PAGEOFF]
Ltmp331:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp332:
; %bb.3:
Lloh422:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.189@PAGE
Lloh423:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.189@PAGEOFF]
Ltmp333:
	mov	x0, x21
	mov	x2, x20
	bl	_objc_msgSend
Ltmp334:
; %bb.4:
Lloh424:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.190@PAGE
Lloh425:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.190@PAGEOFF]
Lloh426:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.195@PAGE
Lloh427:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.195@PAGEOFF]
Ltmp336:
Lloh428:
	adrp	x2, l__unnamed_cfstring_.193@PAGE
Lloh429:
	add	x2, x2, l__unnamed_cfstring_.193@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp337:
; %bb.5:
	mov	x23, x0
Lloh430:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.176@PAGE
Lloh431:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.176@PAGEOFF]
Lloh432:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.197@PAGE
Lloh433:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.197@PAGEOFF]
Ltmp339:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp340:
; %bb.6:
	mov	x24, x0
Lloh434:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.199@PAGE
Lloh435:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.199@PAGEOFF]
Ltmp342:
	mov	x0, x23
	mov	x2, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp343:
; %bb.7:
	mov	x22, x0
	mov	x0, x23
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
Ltmp345:
	mov	x0, x22
	bl	_rl_UIImagePNGRepresentation
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp346:
; %bb.8:
Ltmp348:
	mov	x23, x0
Lloh436:
	adrp	x0, l_.str.200@PAGE
Lloh437:
	add	x0, x0, l_.str.200@PAGEOFF
	bl	_rl_getClass
Ltmp349:
; %bb.9:
Ltmp350:
	bl	_objc_alloc
Ltmp351:
; %bb.10:
Lloh438:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.202@PAGE
Lloh439:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.202@PAGEOFF]
Ltmp352:
	mov	x2, x23
	bl	_objc_msgSend
Ltmp353:
; %bb.11:
	mov	x24, x0
Lloh440:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.204@PAGE
Lloh441:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.204@PAGEOFF]
Ltmp355:
	mov	x0, x21
	mov	x2, x24
	bl	_objc_msgSend
Ltmp356:
; %bb.12:
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp609
	brk	#0xc471
Ltmp609:
	b	_objc_autoreleaseReturnValue
LBB17_13:
Ltmp357:
	mov	x1, x24
	mov	x24, x0
	mov	x0, x1
	bl	_objc_release
	b	LBB17_23
LBB17_14:
Ltmp347:
	mov	x24, x0
	b	LBB17_24
LBB17_15:
Ltmp344:
	mov	x1, x24
	mov	x24, x0
	mov	x0, x1
	bl	_objc_release
	b	LBB17_17
LBB17_16:
Ltmp341:
	mov	x24, x0
LBB17_17:
	mov	x22, x23
	b	LBB17_24
LBB17_18:
Ltmp338:
	b	LBB17_20
LBB17_19:
Ltmp335:
LBB17_20:
	mov	x24, x0
	b	LBB17_25
LBB17_21:
Ltmp330:
	mov	x24, x0
	b	LBB17_26
LBB17_22:
Ltmp354:
	mov	x24, x0
LBB17_23:
	mov	x0, x23
	bl	_objc_release
LBB17_24:
	mov	x0, x22
	bl	_objc_release
LBB17_25:
	mov	x0, x21
	bl	_objc_release
LBB17_26:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x24
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh418, Lloh419
	.loh AdrpLdr	Lloh420, Lloh421
	.loh AdrpLdr	Lloh422, Lloh423
	.loh AdrpAdd	Lloh428, Lloh429
	.loh AdrpLdr	Lloh426, Lloh427
	.loh AdrpAdrp	Lloh424, Lloh426
	.loh AdrpLdr	Lloh424, Lloh425
	.loh AdrpLdr	Lloh432, Lloh433
	.loh AdrpAdrp	Lloh430, Lloh432
	.loh AdrpLdr	Lloh430, Lloh431
	.loh AdrpLdr	Lloh434, Lloh435
	.loh AdrpAdd	Lloh436, Lloh437
	.loh AdrpLdr	Lloh438, Lloh439
	.loh AdrpLdr	Lloh440, Lloh441
Lfunc_end11:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table17:
Lexception11:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end11-Lcst_begin11
Lcst_begin11:
	.uleb128 Lfunc_begin11-Lfunc_begin11    ; >> Call Site 1 <<
	.uleb128 Ltmp326-Lfunc_begin11          ;   Call between Lfunc_begin11 and Ltmp326
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp326-Lfunc_begin11          ; >> Call Site 2 <<
	.uleb128 Ltmp329-Ltmp326                ;   Call between Ltmp326 and Ltmp329
	.uleb128 Ltmp330-Lfunc_begin11          ;     jumps to Ltmp330
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp331-Lfunc_begin11          ; >> Call Site 3 <<
	.uleb128 Ltmp334-Ltmp331                ;   Call between Ltmp331 and Ltmp334
	.uleb128 Ltmp335-Lfunc_begin11          ;     jumps to Ltmp335
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp336-Lfunc_begin11          ; >> Call Site 4 <<
	.uleb128 Ltmp337-Ltmp336                ;   Call between Ltmp336 and Ltmp337
	.uleb128 Ltmp338-Lfunc_begin11          ;     jumps to Ltmp338
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp339-Lfunc_begin11          ; >> Call Site 5 <<
	.uleb128 Ltmp340-Ltmp339                ;   Call between Ltmp339 and Ltmp340
	.uleb128 Ltmp341-Lfunc_begin11          ;     jumps to Ltmp341
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp342-Lfunc_begin11          ; >> Call Site 6 <<
	.uleb128 Ltmp343-Ltmp342                ;   Call between Ltmp342 and Ltmp343
	.uleb128 Ltmp344-Lfunc_begin11          ;     jumps to Ltmp344
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp343-Lfunc_begin11          ; >> Call Site 7 <<
	.uleb128 Ltmp345-Ltmp343                ;   Call between Ltmp343 and Ltmp345
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp345-Lfunc_begin11          ; >> Call Site 8 <<
	.uleb128 Ltmp346-Ltmp345                ;   Call between Ltmp345 and Ltmp346
	.uleb128 Ltmp347-Lfunc_begin11          ;     jumps to Ltmp347
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp348-Lfunc_begin11          ; >> Call Site 9 <<
	.uleb128 Ltmp353-Ltmp348                ;   Call between Ltmp348 and Ltmp353
	.uleb128 Ltmp354-Lfunc_begin11          ;     jumps to Ltmp354
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp355-Lfunc_begin11          ; >> Call Site 10 <<
	.uleb128 Ltmp356-Ltmp355                ;   Call between Ltmp355 and Ltmp356
	.uleb128 Ltmp357-Lfunc_begin11          ;     jumps to Ltmp357
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp356-Lfunc_begin11          ; >> Call Site 11 <<
	.uleb128 Lfunc_end11-Ltmp356            ;   Call between Ltmp356 and Lfunc_end11
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end11:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL60_logos_method$_ungrouped$SBIconView$applicationShortcutItemsP10SBIconViewP13objc_selector
__ZL60_logos_method$_ungrouped$SBIconView$applicationShortcutItemsP10SBIconViewP13objc_selector: ; @"_ZL60_logos_method$_ungrouped$SBIconView$applicationShortcutItemsP10SBIconViewP13objc_selector"
Lfunc_begin12:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception12
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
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
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x23, x1
	mov	x20, x0
Lloh442:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh443:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh444:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh445:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh446:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh447:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp358:
Lloh448:
	adrp	x2, l__unnamed_cfstring_.207@PAGE
Lloh449:
	add	x2, x2, l__unnamed_cfstring_.207@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
Ltmp359:
; %bb.1:
	tbz	w0, #0, LBB18_3
; %bb.2:
	mov	x0, x19
	bl	_objc_release
	b	LBB18_5
LBB18_3:
Lloh450:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.80@PAGE
Lloh451:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.80@PAGEOFF]
Ltmp360:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp361:
; %bb.4:
	mov	x24, x0
	mov	x0, x19
	bl	_objc_release
	tbz	w24, #0, LBB18_6
LBB18_5:
Lloh452:
	adrp	x8, __ZL58_logos_orig$_ungrouped$SBIconView$applicationShortcutItems@PAGE
Lloh453:
	ldr	x8, [x8, __ZL58_logos_orig$_ungrouped$SBIconView$applicationShortcutItems@PAGEOFF]
	mov	x0, x20
	mov	x1, x23
	blraaz	x8
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	b	LBB18_46
LBB18_6:
Lloh454:
	adrp	x8, __ZL58_logos_orig$_ungrouped$SBIconView$applicationShortcutItems@PAGE
Lloh455:
	ldr	x8, [x8, __ZL58_logos_orig$_ungrouped$SBIconView$applicationShortcutItems@PAGEOFF]
	mov	x0, x20
	mov	x1, x23
	blraaz	x8
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh456:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.209@PAGE
Lloh457:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.209@PAGEOFF]
Ltmp363:
	bl	_objc_msgSend
Ltmp364:
; %bb.7:
	mov	x19, x0
	mov	x0, x23
	bl	_objc_release
Lloh458:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.82@PAGE
Lloh459:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.82@PAGEOFF]
Ltmp366:
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp367:
; %bb.8:
	mov	x25, x0
Lloh460:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh461:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
Ltmp368:
Lloh462:
	adrp	x2, l__unnamed_cfstring_.85@PAGE
Lloh463:
	add	x2, x2, l__unnamed_cfstring_.85@PAGEOFF
	mov	x1, x24
	bl	_objc_msgSend
Ltmp369:
; %bb.9:
	tbnz	w0, #0, LBB18_14
; %bb.10:
Ltmp370:
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp371:
; %bb.11:
	mov	x26, x0
Lloh464:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh465:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Ltmp373:
Lloh466:
	adrp	x2, l__unnamed_cfstring_.95@PAGE
Lloh467:
	add	x2, x2, l__unnamed_cfstring_.95@PAGEOFF
	mov	x1, x27
	bl	_objc_msgSend
Ltmp374:
; %bb.12:
	cbz	w0, LBB18_36
; %bb.13:
	mov	x0, x26
	bl	_objc_release
LBB18_14:
	mov	x0, x25
	bl	_objc_release
LBB18_15:
	cbnz	x19, LBB18_18
; %bb.16:
Lloh468:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.210@PAGE
Lloh469:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.210@PAGEOFF]
Ltmp381:
	bl	_objc_opt_new
Ltmp382:
; %bb.17:
	mov	x19, x0
LBB18_18:
Ltmp383:
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp384:
; %bb.19:
Ltmp385:
	mov	x25, x0
Lloh470:
	adrp	x2, l__unnamed_cfstring_.85@PAGE
Lloh471:
	add	x2, x2, l__unnamed_cfstring_.85@PAGEOFF
	mov	x1, x24
	bl	_objc_msgSend
Ltmp386:
; %bb.20:
	mov	x24, x0
	mov	x0, x25
	bl	_objc_release
	cbz	w24, LBB18_32
; %bb.21:
Lloh472:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh473:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
Ltmp403:
Lloh474:
	adrp	x2, l__unnamed_cfstring_.213@PAGE
Lloh475:
	add	x2, x2, l__unnamed_cfstring_.213@PAGEOFF
Lloh476:
	adrp	x3, l__unnamed_cfstring_.216@PAGE
Lloh477:
	add	x3, x3, l__unnamed_cfstring_.216@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp404:
; %bb.22:
	mov	x25, x0
Lloh478:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.218@PAGE
Lloh479:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.218@PAGEOFF]
Ltmp405:
	mov	x0, x19
	mov	x1, x24
	mov	x2, x25
	bl	_objc_msgSend
Ltmp406:
; %bb.23:
	mov	x0, x25
	bl	_objc_release
Ltmp408:
Lloh480:
	adrp	x2, l__unnamed_cfstring_.221@PAGE
Lloh481:
	add	x2, x2, l__unnamed_cfstring_.221@PAGEOFF
Lloh482:
	adrp	x3, l__unnamed_cfstring_.224@PAGE
Lloh483:
	add	x3, x3, l__unnamed_cfstring_.224@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp409:
; %bb.24:
Ltmp410:
	mov	x25, x0
	mov	x0, x19
	mov	x1, x24
	mov	x2, x25
	bl	_objc_msgSend
Ltmp411:
; %bb.25:
	mov	x0, x25
	bl	_objc_release
Ltmp413:
Lloh484:
	adrp	x2, l__unnamed_cfstring_.227@PAGE
Lloh485:
	add	x2, x2, l__unnamed_cfstring_.227@PAGEOFF
Lloh486:
	adrp	x3, l__unnamed_cfstring_.230@PAGE
Lloh487:
	add	x3, x3, l__unnamed_cfstring_.230@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp414:
; %bb.26:
Ltmp415:
	mov	x25, x0
	mov	x0, x19
	mov	x1, x24
	mov	x2, x25
	bl	_objc_msgSend
Ltmp416:
; %bb.27:
	mov	x0, x25
	bl	_objc_release
Lloh488:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh489:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp418:
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp419:
; %bb.28:
Ltmp420:
	mov	x22, x0
Lloh490:
	adrp	x2, l__unnamed_cfstring_.233@PAGE
Lloh491:
	add	x2, x2, l__unnamed_cfstring_.233@PAGEOFF
	mov	x1, x21
	bl	_objc_msgSend
Ltmp421:
; %bb.29:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
	cbz	w21, LBB18_45
; %bb.30:
Ltmp423:
Lloh492:
	adrp	x2, l__unnamed_cfstring_.236@PAGE
Lloh493:
	add	x2, x2, l__unnamed_cfstring_.236@PAGEOFF
Lloh494:
	adrp	x3, l__unnamed_cfstring_.239@PAGE
Lloh495:
	add	x3, x3, l__unnamed_cfstring_.239@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp424:
; %bb.31:
Ltmp426:
	mov	x21, x0
	mov	x0, x19
	mov	x1, x24
	mov	x2, x21
	bl	_objc_msgSend
Ltmp427:
	b	LBB18_44
LBB18_32:
Ltmp388:
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp389:
; %bb.33:
	mov	x21, x0
Lloh496:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh497:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Ltmp390:
Lloh498:
	adrp	x2, l__unnamed_cfstring_.95@PAGE
Lloh499:
	add	x2, x2, l__unnamed_cfstring_.95@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
Ltmp391:
; %bb.34:
	cbz	w0, LBB18_39
; %bb.35:
	mov	x0, x21
	bl	_objc_release
	b	LBB18_42
LBB18_36:
Ltmp375:
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp376:
; %bb.37:
Ltmp378:
	mov	x28, x0
Lloh500:
	adrp	x2, l__unnamed_cfstring_.100@PAGE
Lloh501:
	add	x2, x2, l__unnamed_cfstring_.100@PAGEOFF
	mov	x1, x27
	bl	_objc_msgSend
Ltmp379:
; %bb.38:
	mov	x27, x0
	mov	x0, x28
	bl	_objc_release
	mov	x0, x26
	bl	_objc_release
	mov	x0, x25
	bl	_objc_release
	tbnz	w27, #0, LBB18_15
	b	LBB18_45
LBB18_39:
Ltmp392:
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp393:
; %bb.40:
Ltmp395:
	mov	x23, x0
Lloh502:
	adrp	x2, l__unnamed_cfstring_.100@PAGE
Lloh503:
	add	x2, x2, l__unnamed_cfstring_.100@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
Ltmp396:
; %bb.41:
	mov	x22, x0
	mov	x0, x23
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	cbz	w22, LBB18_45
LBB18_42:
Lloh504:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.64@PAGE
Lloh505:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.64@PAGEOFF]
Ltmp398:
Lloh506:
	adrp	x2, l__unnamed_cfstring_.242@PAGE
Lloh507:
	add	x2, x2, l__unnamed_cfstring_.242@PAGEOFF
Lloh508:
	adrp	x3, l__unnamed_cfstring_.245@PAGE
Lloh509:
	add	x3, x3, l__unnamed_cfstring_.245@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp399:
; %bb.43:
	mov	x21, x0
Lloh510:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.218@PAGE
Lloh511:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.218@PAGEOFF]
Ltmp400:
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
Ltmp401:
LBB18_44:
	mov	x0, x21
	bl	_objc_release
LBB18_45:
	mov	x0, x19
	bl	_objc_retain
	mov	x19, x0
	bl	_objc_release
LBB18_46:
	mov	x0, x19
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp610
	brk	#0xc471
Ltmp610:
	b	_objc_autoreleaseReturnValue
LBB18_47:
Ltmp428:
	b	LBB18_56
LBB18_48:
Ltmp397:
	mov	x20, x0
	mov	x0, x23
	bl	_objc_release
	b	LBB18_57
LBB18_49:
Ltmp380:
	mov	x20, x0
	mov	x0, x28
	bl	_objc_release
	b	LBB18_59
LBB18_50:
Ltmp402:
	b	LBB18_56
LBB18_51:
Ltmp422:
	mov	x20, x0
	mov	x0, x22
	b	LBB18_65
LBB18_52:
Ltmp417:
	b	LBB18_63
LBB18_53:
Ltmp412:
	b	LBB18_63
LBB18_54:
Ltmp407:
	b	LBB18_63
LBB18_55:
Ltmp394:
LBB18_56:
	mov	x20, x0
LBB18_57:
	mov	x0, x21
	b	LBB18_65
LBB18_58:
Ltmp377:
	mov	x20, x0
LBB18_59:
	mov	x0, x26
	bl	_objc_release
	b	LBB18_64
LBB18_60:
Ltmp387:
	b	LBB18_63
LBB18_61:
Ltmp365:
	mov	x20, x0
	mov	x19, x23
	b	LBB18_69
LBB18_62:
Ltmp372:
LBB18_63:
	mov	x20, x0
LBB18_64:
	mov	x0, x25
LBB18_65:
	bl	_objc_release
	b	LBB18_69
LBB18_66:
Ltmp425:
	b	LBB18_68
LBB18_67:
Ltmp362:
LBB18_68:
	mov	x20, x0
LBB18_69:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh448, Lloh449
	.loh AdrpLdr	Lloh446, Lloh447
	.loh AdrpLdr	Lloh444, Lloh445
	.loh AdrpAdrp	Lloh442, Lloh444
	.loh AdrpLdr	Lloh442, Lloh443
	.loh AdrpLdr	Lloh450, Lloh451
	.loh AdrpLdr	Lloh452, Lloh453
	.loh AdrpLdr	Lloh456, Lloh457
	.loh AdrpLdr	Lloh454, Lloh455
	.loh AdrpLdr	Lloh458, Lloh459
	.loh AdrpAdd	Lloh462, Lloh463
	.loh AdrpLdr	Lloh460, Lloh461
	.loh AdrpAdd	Lloh466, Lloh467
	.loh AdrpLdr	Lloh464, Lloh465
	.loh AdrpLdr	Lloh468, Lloh469
	.loh AdrpAdd	Lloh470, Lloh471
	.loh AdrpAdd	Lloh476, Lloh477
	.loh AdrpAdd	Lloh474, Lloh475
	.loh AdrpLdr	Lloh472, Lloh473
	.loh AdrpLdr	Lloh478, Lloh479
	.loh AdrpAdd	Lloh482, Lloh483
	.loh AdrpAdd	Lloh480, Lloh481
	.loh AdrpAdd	Lloh486, Lloh487
	.loh AdrpAdd	Lloh484, Lloh485
	.loh AdrpLdr	Lloh488, Lloh489
	.loh AdrpAdd	Lloh490, Lloh491
	.loh AdrpAdd	Lloh494, Lloh495
	.loh AdrpAdd	Lloh492, Lloh493
	.loh AdrpAdd	Lloh498, Lloh499
	.loh AdrpLdr	Lloh496, Lloh497
	.loh AdrpAdd	Lloh500, Lloh501
	.loh AdrpAdd	Lloh502, Lloh503
	.loh AdrpAdd	Lloh508, Lloh509
	.loh AdrpAdd	Lloh506, Lloh507
	.loh AdrpLdr	Lloh504, Lloh505
	.loh AdrpLdr	Lloh510, Lloh511
Lfunc_end12:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table18:
Lexception12:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end12-Lcst_begin12
Lcst_begin12:
	.uleb128 Lfunc_begin12-Lfunc_begin12    ; >> Call Site 1 <<
	.uleb128 Ltmp358-Lfunc_begin12          ;   Call between Lfunc_begin12 and Ltmp358
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp358-Lfunc_begin12          ; >> Call Site 2 <<
	.uleb128 Ltmp359-Ltmp358                ;   Call between Ltmp358 and Ltmp359
	.uleb128 Ltmp362-Lfunc_begin12          ;     jumps to Ltmp362
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp359-Lfunc_begin12          ; >> Call Site 3 <<
	.uleb128 Ltmp360-Ltmp359                ;   Call between Ltmp359 and Ltmp360
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp360-Lfunc_begin12          ; >> Call Site 4 <<
	.uleb128 Ltmp361-Ltmp360                ;   Call between Ltmp360 and Ltmp361
	.uleb128 Ltmp362-Lfunc_begin12          ;     jumps to Ltmp362
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp361-Lfunc_begin12          ; >> Call Site 5 <<
	.uleb128 Ltmp363-Ltmp361                ;   Call between Ltmp361 and Ltmp363
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp363-Lfunc_begin12          ; >> Call Site 6 <<
	.uleb128 Ltmp364-Ltmp363                ;   Call between Ltmp363 and Ltmp364
	.uleb128 Ltmp365-Lfunc_begin12          ;     jumps to Ltmp365
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp364-Lfunc_begin12          ; >> Call Site 7 <<
	.uleb128 Ltmp366-Ltmp364                ;   Call between Ltmp364 and Ltmp366
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp366-Lfunc_begin12          ; >> Call Site 8 <<
	.uleb128 Ltmp367-Ltmp366                ;   Call between Ltmp366 and Ltmp367
	.uleb128 Ltmp425-Lfunc_begin12          ;     jumps to Ltmp425
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp368-Lfunc_begin12          ; >> Call Site 9 <<
	.uleb128 Ltmp371-Ltmp368                ;   Call between Ltmp368 and Ltmp371
	.uleb128 Ltmp372-Lfunc_begin12          ;     jumps to Ltmp372
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp373-Lfunc_begin12          ; >> Call Site 10 <<
	.uleb128 Ltmp374-Ltmp373                ;   Call between Ltmp373 and Ltmp374
	.uleb128 Ltmp377-Lfunc_begin12          ;     jumps to Ltmp377
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp374-Lfunc_begin12          ; >> Call Site 11 <<
	.uleb128 Ltmp381-Ltmp374                ;   Call between Ltmp374 and Ltmp381
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp381-Lfunc_begin12          ; >> Call Site 12 <<
	.uleb128 Ltmp384-Ltmp381                ;   Call between Ltmp381 and Ltmp384
	.uleb128 Ltmp425-Lfunc_begin12          ;     jumps to Ltmp425
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp385-Lfunc_begin12          ; >> Call Site 13 <<
	.uleb128 Ltmp386-Ltmp385                ;   Call between Ltmp385 and Ltmp386
	.uleb128 Ltmp387-Lfunc_begin12          ;     jumps to Ltmp387
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp386-Lfunc_begin12          ; >> Call Site 14 <<
	.uleb128 Ltmp403-Ltmp386                ;   Call between Ltmp386 and Ltmp403
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp403-Lfunc_begin12          ; >> Call Site 15 <<
	.uleb128 Ltmp404-Ltmp403                ;   Call between Ltmp403 and Ltmp404
	.uleb128 Ltmp425-Lfunc_begin12          ;     jumps to Ltmp425
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp405-Lfunc_begin12          ; >> Call Site 16 <<
	.uleb128 Ltmp406-Ltmp405                ;   Call between Ltmp405 and Ltmp406
	.uleb128 Ltmp407-Lfunc_begin12          ;     jumps to Ltmp407
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp406-Lfunc_begin12          ; >> Call Site 17 <<
	.uleb128 Ltmp408-Ltmp406                ;   Call between Ltmp406 and Ltmp408
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp408-Lfunc_begin12          ; >> Call Site 18 <<
	.uleb128 Ltmp409-Ltmp408                ;   Call between Ltmp408 and Ltmp409
	.uleb128 Ltmp425-Lfunc_begin12          ;     jumps to Ltmp425
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp410-Lfunc_begin12          ; >> Call Site 19 <<
	.uleb128 Ltmp411-Ltmp410                ;   Call between Ltmp410 and Ltmp411
	.uleb128 Ltmp412-Lfunc_begin12          ;     jumps to Ltmp412
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp411-Lfunc_begin12          ; >> Call Site 20 <<
	.uleb128 Ltmp413-Ltmp411                ;   Call between Ltmp411 and Ltmp413
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp413-Lfunc_begin12          ; >> Call Site 21 <<
	.uleb128 Ltmp414-Ltmp413                ;   Call between Ltmp413 and Ltmp414
	.uleb128 Ltmp425-Lfunc_begin12          ;     jumps to Ltmp425
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp415-Lfunc_begin12          ; >> Call Site 22 <<
	.uleb128 Ltmp416-Ltmp415                ;   Call between Ltmp415 and Ltmp416
	.uleb128 Ltmp417-Lfunc_begin12          ;     jumps to Ltmp417
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp416-Lfunc_begin12          ; >> Call Site 23 <<
	.uleb128 Ltmp418-Ltmp416                ;   Call between Ltmp416 and Ltmp418
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp418-Lfunc_begin12          ; >> Call Site 24 <<
	.uleb128 Ltmp419-Ltmp418                ;   Call between Ltmp418 and Ltmp419
	.uleb128 Ltmp425-Lfunc_begin12          ;     jumps to Ltmp425
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp420-Lfunc_begin12          ; >> Call Site 25 <<
	.uleb128 Ltmp421-Ltmp420                ;   Call between Ltmp420 and Ltmp421
	.uleb128 Ltmp422-Lfunc_begin12          ;     jumps to Ltmp422
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp421-Lfunc_begin12          ; >> Call Site 26 <<
	.uleb128 Ltmp423-Ltmp421                ;   Call between Ltmp421 and Ltmp423
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp423-Lfunc_begin12          ; >> Call Site 27 <<
	.uleb128 Ltmp424-Ltmp423                ;   Call between Ltmp423 and Ltmp424
	.uleb128 Ltmp425-Lfunc_begin12          ;     jumps to Ltmp425
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp426-Lfunc_begin12          ; >> Call Site 28 <<
	.uleb128 Ltmp427-Ltmp426                ;   Call between Ltmp426 and Ltmp427
	.uleb128 Ltmp428-Lfunc_begin12          ;     jumps to Ltmp428
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp388-Lfunc_begin12          ; >> Call Site 29 <<
	.uleb128 Ltmp389-Ltmp388                ;   Call between Ltmp388 and Ltmp389
	.uleb128 Ltmp425-Lfunc_begin12          ;     jumps to Ltmp425
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp390-Lfunc_begin12          ; >> Call Site 30 <<
	.uleb128 Ltmp391-Ltmp390                ;   Call between Ltmp390 and Ltmp391
	.uleb128 Ltmp394-Lfunc_begin12          ;     jumps to Ltmp394
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp391-Lfunc_begin12          ; >> Call Site 31 <<
	.uleb128 Ltmp375-Ltmp391                ;   Call between Ltmp391 and Ltmp375
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp375-Lfunc_begin12          ; >> Call Site 32 <<
	.uleb128 Ltmp376-Ltmp375                ;   Call between Ltmp375 and Ltmp376
	.uleb128 Ltmp377-Lfunc_begin12          ;     jumps to Ltmp377
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp378-Lfunc_begin12          ; >> Call Site 33 <<
	.uleb128 Ltmp379-Ltmp378                ;   Call between Ltmp378 and Ltmp379
	.uleb128 Ltmp380-Lfunc_begin12          ;     jumps to Ltmp380
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp379-Lfunc_begin12          ; >> Call Site 34 <<
	.uleb128 Ltmp392-Ltmp379                ;   Call between Ltmp379 and Ltmp392
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp392-Lfunc_begin12          ; >> Call Site 35 <<
	.uleb128 Ltmp393-Ltmp392                ;   Call between Ltmp392 and Ltmp393
	.uleb128 Ltmp394-Lfunc_begin12          ;     jumps to Ltmp394
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp395-Lfunc_begin12          ; >> Call Site 36 <<
	.uleb128 Ltmp396-Ltmp395                ;   Call between Ltmp395 and Ltmp396
	.uleb128 Ltmp397-Lfunc_begin12          ;     jumps to Ltmp397
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp396-Lfunc_begin12          ; >> Call Site 37 <<
	.uleb128 Ltmp398-Ltmp396                ;   Call between Ltmp396 and Ltmp398
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp398-Lfunc_begin12          ; >> Call Site 38 <<
	.uleb128 Ltmp399-Ltmp398                ;   Call between Ltmp398 and Ltmp399
	.uleb128 Ltmp425-Lfunc_begin12          ;     jumps to Ltmp425
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp400-Lfunc_begin12          ; >> Call Site 39 <<
	.uleb128 Ltmp401-Ltmp400                ;   Call between Ltmp400 and Ltmp401
	.uleb128 Ltmp402-Lfunc_begin12          ;     jumps to Ltmp402
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp401-Lfunc_begin12          ; >> Call Site 40 <<
	.uleb128 Lfunc_end12-Ltmp401            ;   Call between Ltmp401 and Lfunc_end12
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end12:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL91_logos_meta_method$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$P10objc_classP13objc_selectorP26SBSApplicationShortcutItemP8NSStringP10SBIconView
__ZL91_logos_meta_method$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$P10objc_classP13objc_selectorP26SBSApplicationShortcutItemP8NSStringP10SBIconView: ; @"_ZL91_logos_meta_method$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$P10objc_classP13objc_selectorP26SBSApplicationShortcutItemP8NSStringP10SBIconView"
Lfunc_begin13:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception13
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
	mov	x21, x4
	mov	x20, x3
	mov	x22, x1
	mov	x23, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	mov	x0, x21
	bl	_objc_retain
	mov	x21, x0
Lloh512:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.250@PAGE
Lloh513:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.250@PAGEOFF]
Ltmp429:
	mov	x0, x19
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp430:
; %bb.1:
	mov	x25, x0
Lloh514:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh515:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
Ltmp431:
Lloh516:
	adrp	x2, l__unnamed_cfstring_.248@PAGE
Lloh517:
	add	x2, x2, l__unnamed_cfstring_.248@PAGEOFF
	bl	_objc_msgSend
Ltmp432:
; %bb.2:
	mov	x26, x0
	mov	x0, x25
	bl	_objc_release
	cbz	w26, LBB19_8
; %bb.3:
Ltmp437:
	mov	x0, x19
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp438:
; %bb.4:
	mov	x24, x0
Lloh518:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.255@PAGE
Lloh519:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.255@PAGEOFF]
Ltmp440:
Lloh520:
	adrp	x2, l__unnamed_cfstring_.248@PAGE
Lloh521:
	add	x2, x2, l__unnamed_cfstring_.248@PAGEOFF
Lloh522:
	adrp	x3, l__unnamed_cfstring_.253@PAGE
Lloh523:
	add	x3, x3, l__unnamed_cfstring_.253@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp441:
; %bb.5:
	mov	x22, x0
	mov	x0, x24
	bl	_objc_release
Lloh524:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.256@PAGE
Lloh525:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.256@PAGEOFF]
Lloh526:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh527:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp443:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp444:
; %bb.6:
	mov	x24, x0
Lloh528:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.258@PAGE
Lloh529:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.258@PAGEOFF]
Ltmp446:
	mov	w2, #1                          ; =0x1
	mov	x3, x22
	bl	_objc_msgSend
Ltmp447:
; %bb.7:
	mov	x0, x24
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	b	LBB19_9
LBB19_8:
Lloh530:
	adrp	x8, __ZL89_logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$@PAGE
Lloh531:
	ldr	x8, [x8, __ZL89_logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$@PAGEOFF]
Ltmp434:
	mov	x0, x23
	mov	x1, x22
	mov	x2, x19
	mov	x3, x20
	mov	x4, x21
	blraaz	x8
Ltmp435:
LBB19_9:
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
	tbz	x16, #62, Ltmp611
	brk	#0xc471
Ltmp611:
	b	_objc_release
LBB19_10:
Ltmp448:
	mov	x23, x0
	mov	x0, x24
	bl	_objc_release
	b	LBB19_12
LBB19_11:
Ltmp445:
	mov	x23, x0
LBB19_12:
	mov	x0, x22
	b	LBB19_16
LBB19_13:
Ltmp442:
	mov	x23, x0
	mov	x0, x24
	b	LBB19_16
LBB19_14:
Ltmp439:
	b	LBB19_18
LBB19_15:
Ltmp433:
	mov	x23, x0
	mov	x0, x25
LBB19_16:
	bl	_objc_release
	b	LBB19_19
LBB19_17:
Ltmp436:
LBB19_18:
	mov	x23, x0
LBB19_19:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x23
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh512, Lloh513
	.loh AdrpAdd	Lloh516, Lloh517
	.loh AdrpLdr	Lloh514, Lloh515
	.loh AdrpAdd	Lloh522, Lloh523
	.loh AdrpAdd	Lloh520, Lloh521
	.loh AdrpLdr	Lloh518, Lloh519
	.loh AdrpLdr	Lloh526, Lloh527
	.loh AdrpAdrp	Lloh524, Lloh526
	.loh AdrpLdr	Lloh524, Lloh525
	.loh AdrpLdr	Lloh528, Lloh529
	.loh AdrpLdr	Lloh530, Lloh531
Lfunc_end13:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table19:
Lexception13:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end13-Lcst_begin13
Lcst_begin13:
	.uleb128 Lfunc_begin13-Lfunc_begin13    ; >> Call Site 1 <<
	.uleb128 Ltmp429-Lfunc_begin13          ;   Call between Lfunc_begin13 and Ltmp429
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp429-Lfunc_begin13          ; >> Call Site 2 <<
	.uleb128 Ltmp430-Ltmp429                ;   Call between Ltmp429 and Ltmp430
	.uleb128 Ltmp436-Lfunc_begin13          ;     jumps to Ltmp436
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp431-Lfunc_begin13          ; >> Call Site 3 <<
	.uleb128 Ltmp432-Ltmp431                ;   Call between Ltmp431 and Ltmp432
	.uleb128 Ltmp433-Lfunc_begin13          ;     jumps to Ltmp433
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp432-Lfunc_begin13          ; >> Call Site 4 <<
	.uleb128 Ltmp437-Ltmp432                ;   Call between Ltmp432 and Ltmp437
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp437-Lfunc_begin13          ; >> Call Site 5 <<
	.uleb128 Ltmp438-Ltmp437                ;   Call between Ltmp437 and Ltmp438
	.uleb128 Ltmp439-Lfunc_begin13          ;     jumps to Ltmp439
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp440-Lfunc_begin13          ; >> Call Site 6 <<
	.uleb128 Ltmp441-Ltmp440                ;   Call between Ltmp440 and Ltmp441
	.uleb128 Ltmp442-Lfunc_begin13          ;     jumps to Ltmp442
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp441-Lfunc_begin13          ; >> Call Site 7 <<
	.uleb128 Ltmp443-Ltmp441                ;   Call between Ltmp441 and Ltmp443
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp443-Lfunc_begin13          ; >> Call Site 8 <<
	.uleb128 Ltmp444-Ltmp443                ;   Call between Ltmp443 and Ltmp444
	.uleb128 Ltmp445-Lfunc_begin13          ;     jumps to Ltmp445
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp446-Lfunc_begin13          ; >> Call Site 9 <<
	.uleb128 Ltmp447-Ltmp446                ;   Call between Ltmp446 and Ltmp447
	.uleb128 Ltmp448-Lfunc_begin13          ;     jumps to Ltmp448
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp447-Lfunc_begin13          ; >> Call Site 10 <<
	.uleb128 Ltmp434-Ltmp447                ;   Call between Ltmp447 and Ltmp434
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp434-Lfunc_begin13          ; >> Call Site 11 <<
	.uleb128 Ltmp435-Ltmp434                ;   Call between Ltmp434 and Ltmp435
	.uleb128 Ltmp436-Lfunc_begin13          ;     jumps to Ltmp436
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp435-Lfunc_begin13          ; >> Call Site 12 <<
	.uleb128 Lfunc_end13-Ltmp435            ;   Call between Ltmp435 and Lfunc_end13
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end13:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL65_logos_method$_ungrouped$SBFolderIconImageView$setBackgroundView$P21SBFolderIconImageViewP13objc_selectorP11objc_object
__ZL65_logos_method$_ungrouped$SBFolderIconImageView$setBackgroundView$P21SBFolderIconImageViewP13objc_selectorP11objc_object: ; @"_ZL65_logos_method$_ungrouped$SBFolderIconImageView$setBackgroundView$P21SBFolderIconImageViewP13objc_selectorP11objc_object"
Lfunc_begin14:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception14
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
Lloh532:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh533:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh534:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh535:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp449:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp450:
; %bb.1:
	mov	x22, x0
Lloh536:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.13@PAGE
Lloh537:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.13@PAGEOFF]
Ltmp451:
Lloh538:
	adrp	x2, l__unnamed_cfstring_.261@PAGE
Lloh539:
	add	x2, x2, l__unnamed_cfstring_.261@PAGEOFF
	bl	_objc_msgSend
Ltmp452:
; %bb.2:
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
Lloh540:
	adrp	x8, __ZL63_logos_orig$_ungrouped$SBFolderIconImageView$setBackgroundView$@PAGE
Lloh541:
	ldr	x24, [x8, __ZL63_logos_orig$_ungrouped$SBFolderIconImageView$setBackgroundView$@PAGEOFF]
	cbz	w23, LBB20_6
; %bb.3:
Lloh542:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.262@PAGE
Lloh543:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.262@PAGEOFF]
Ltmp456:
	bl	_objc_opt_new
Ltmp457:
; %bb.4:
Ltmp459:
	mov	x22, x0
	mov	x0, x21
	mov	x1, x20
	mov	x2, x22
	blraaz	x24
Ltmp460:
; %bb.5:
	mov	x0, x22
	bl	_objc_release
	b	LBB20_7
LBB20_6:
Ltmp454:
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blraaz	x24
Ltmp455:
LBB20_7:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp612
	brk	#0xc471
Ltmp612:
	b	_objc_release
LBB20_8:
Ltmp461:
	b	LBB20_10
LBB20_9:
Ltmp453:
LBB20_10:
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
	b	LBB20_12
LBB20_11:
Ltmp458:
	mov	x20, x0
LBB20_12:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh534, Lloh535
	.loh AdrpAdrp	Lloh532, Lloh534
	.loh AdrpLdr	Lloh532, Lloh533
	.loh AdrpAdd	Lloh538, Lloh539
	.loh AdrpLdr	Lloh536, Lloh537
	.loh AdrpLdr	Lloh540, Lloh541
	.loh AdrpLdr	Lloh542, Lloh543
Lfunc_end14:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table20:
Lexception14:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end14-Lcst_begin14
Lcst_begin14:
	.uleb128 Lfunc_begin14-Lfunc_begin14    ; >> Call Site 1 <<
	.uleb128 Ltmp449-Lfunc_begin14          ;   Call between Lfunc_begin14 and Ltmp449
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp449-Lfunc_begin14          ; >> Call Site 2 <<
	.uleb128 Ltmp450-Ltmp449                ;   Call between Ltmp449 and Ltmp450
	.uleb128 Ltmp458-Lfunc_begin14          ;     jumps to Ltmp458
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp451-Lfunc_begin14          ; >> Call Site 3 <<
	.uleb128 Ltmp452-Ltmp451                ;   Call between Ltmp451 and Ltmp452
	.uleb128 Ltmp453-Lfunc_begin14          ;     jumps to Ltmp453
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp452-Lfunc_begin14          ; >> Call Site 4 <<
	.uleb128 Ltmp456-Ltmp452                ;   Call between Ltmp452 and Ltmp456
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp456-Lfunc_begin14          ; >> Call Site 5 <<
	.uleb128 Ltmp457-Ltmp456                ;   Call between Ltmp456 and Ltmp457
	.uleb128 Ltmp458-Lfunc_begin14          ;     jumps to Ltmp458
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp459-Lfunc_begin14          ; >> Call Site 6 <<
	.uleb128 Ltmp460-Ltmp459                ;   Call between Ltmp459 and Ltmp460
	.uleb128 Ltmp461-Lfunc_begin14          ;     jumps to Ltmp461
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp460-Lfunc_begin14          ; >> Call Site 7 <<
	.uleb128 Ltmp454-Ltmp460                ;   Call between Ltmp460 and Ltmp454
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp454-Lfunc_begin14          ; >> Call Site 8 <<
	.uleb128 Ltmp455-Ltmp454                ;   Call between Ltmp454 and Ltmp455
	.uleb128 Ltmp458-Lfunc_begin14          ;     jumps to Ltmp458
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp455-Lfunc_begin14          ; >> Call Site 9 <<
	.uleb128 Lfunc_end14-Ltmp455            ;   Call between Ltmp455 and Lfunc_end14
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end14:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL129_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP10SBIconView
__ZL129_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP10SBIconView: ; @"_ZL129_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP10SBIconView"
Lfunc_begin15:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception15
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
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
	mov	x19, x1
	mov	x20, x0
Lloh544:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh545:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh546:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	mov	x0, x2
	bl	_objc_retain
	mov	x2, x0
Lloh547:
	adrp	x8, __ZL127_logos_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$@PAGE
Lloh548:
	ldr	x8, [x8, __ZL127_logos_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$@PAGEOFF]
Ltmp462:
	mov	x0, x20
	mov	x1, x19
	str	x2, [sp, #32]                   ; 8-byte Folded Spill
	blraaz	x8
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
Ltmp463:
; %bb.1:
Ltmp465:
Lloh549:
	adrp	x0, l_.str@PAGE
Lloh550:
	add	x0, x0, l_.str@PAGEOFF
	bl	_rl_getClass
	mov	x1, x0
Ltmp466:
; %bb.2:
Ltmp467:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_opt_isKindOfClass
Ltmp468:
; %bb.3:
	tbz	w0, #0, LBB21_12
; %bb.4:
Lloh551:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh552:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
Ltmp470:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp471:
; %bb.5:
	mov	x21, x0
Lloh553:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.263@PAGE
Lloh554:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.263@PAGEOFF]
Lloh555:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.268@PAGE
Lloh556:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.268@PAGEOFF]
Ltmp473:
Lloh557:
	adrp	x2, ___block_literal_global@PAGE
Lloh558:
	add	x2, x2, ___block_literal_global@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp474:
; %bb.6:
	mov	x20, x0
Lloh559:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.270@PAGE
Lloh560:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.270@PAGEOFF]
Ltmp476:
	mov	x0, x21
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp477:
; %bb.7:
	mov	x19, x0
	mov	x0, x20
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
Lloh561:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.272@PAGE
Lloh562:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.272@PAGEOFF]
Ltmp479:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp480:
; %bb.8:
	cbz	x0, LBB21_13
; %bb.9:
Lloh563:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.209@PAGE
Lloh564:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.209@PAGEOFF]
Ltmp482:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	str	x19, [sp, #16]                  ; 8-byte Folded Spill
	bl	_objc_msgSend
Ltmp483:
; %bb.10:
	mov	x20, x0
	cbz	x0, LBB21_14
; %bb.11:
	mov	x0, x20
	bl	_objc_retain
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
	b	LBB21_15
LBB21_12:
	ldr	x19, [sp, #24]                  ; 8-byte Folded Reload
	mov	x0, x19
	bl	_objc_retain
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	b	LBB21_53
LBB21_13:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_retain
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
	b	LBB21_51
LBB21_14:
Lloh565:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.210@PAGE
Lloh566:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.210@PAGEOFF]
Ltmp485:
	bl	_objc_opt_new
	str	x0, [sp, #8]                    ; 8-byte Folded Spill
Ltmp486:
LBB21_15:
	mov	x0, x20
	bl	_objc_release
Lloh567:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.273@PAGE
Lloh568:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.273@PAGEOFF]
Ltmp488:
	bl	_objc_opt_new
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
Ltmp489:
; %bb.16:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #128]
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_retain
Lloh569:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.275@PAGE
Lloh570:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.275@PAGEOFF]
Ltmp491:
	add	x2, sp, #128
	sub	x3, x29, #224
	stp	x1, x0, [sp, #40]               ; 16-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp492:
; %bb.17:
	mov	x26, x0
	cbz	x0, LBB21_33
; %bb.18:
	ldr	x8, [sp, #144]
	ldr	x20, [x8]
LBB21_19:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB21_20 Depth 2
	mov	x22, #0                         ; =0x0
Lloh571:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.250@PAGE
Lloh572:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.250@PAGEOFF]
Lloh573:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.218@PAGE
Lloh574:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.218@PAGEOFF]
LBB21_20:                               ;   Parent Loop BB21_19 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #144]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	LBB21_22
; %bb.21:                               ;   in Loop: Header=BB21_20 Depth=2
Ltmp494:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_enumerationMutation
Ltmp495:
LBB21_22:                               ;   in Loop: Header=BB21_20 Depth=2
	ldr	x8, [sp, #136]
	ldr	x21, [x8, x22, lsl #3]
Ltmp496:
	mov	x0, x21
	mov	x1, x27
	bl	_objc_opt_respondsToSelector
Ltmp497:
; %bb.23:                               ;   in Loop: Header=BB21_20 Depth=2
	tbz	w0, #0, LBB21_30
; %bb.24:                               ;   in Loop: Header=BB21_20 Depth=2
Ltmp498:
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp499:
; %bb.25:                               ;   in Loop: Header=BB21_20 Depth=2
	cmp	x0, #0
	cset	w19, eq
Ltmp500:
	bl	_objc_release
Ltmp501:
; %bb.26:                               ;   in Loop: Header=BB21_20 Depth=2
	tbnz	w19, #0, LBB21_30
; %bb.27:                               ;   in Loop: Header=BB21_20 Depth=2
Ltmp502:
	mov	x0, x21
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp503:
; %bb.28:                               ;   in Loop: Header=BB21_20 Depth=2
Ltmp505:
	mov	x19, x0
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	mov	x1, x28
	mov	x2, x19
	bl	_objc_msgSend
Ltmp506:
; %bb.29:                               ;   in Loop: Header=BB21_20 Depth=2
Ltmp510:
	mov	x0, x19
	bl	_objc_release
Ltmp511:
LBB21_30:                               ;   in Loop: Header=BB21_20 Depth=2
	add	x22, x22, #1
	subs	x26, x26, #1
	b.ne	LBB21_20
; %bb.31:                               ;   in Loop: Header=BB21_19 Depth=1
Ltmp512:
	add	x2, sp, #128
	sub	x3, x29, #224
	ldp	x1, x0, [sp, #40]               ; 16-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp513:
; %bb.32:                               ;   in Loop: Header=BB21_19 Depth=1
	mov	x26, x0
	cbnz	x0, LBB21_19
LBB21_33:
Ltmp515:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp516:
; %bb.34:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #96]
	stp	q0, q0, [sp, #64]
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_retain
Ltmp517:
	add	x2, sp, #64
	add	x3, sp, #192
	mov	x24, x0
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp518:
; %bb.35:
	mov	x27, x0
	cbz	x0, LBB21_48
; %bb.36:
	ldr	x8, [sp, #80]
	ldr	x23, [x8]
LBB21_37:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB21_38 Depth 2
	mov	x26, #0                         ; =0x0
Lloh575:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.250@PAGE
Lloh576:
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.250@PAGEOFF]
Lloh577:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.277@PAGE
Lloh578:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.277@PAGEOFF]
Lloh579:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.218@PAGE
Lloh580:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.218@PAGEOFF]
LBB21_38:                               ;   Parent Loop BB21_37 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #80]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	LBB21_40
; %bb.39:                               ;   in Loop: Header=BB21_38 Depth=2
Ltmp520:
	mov	x0, x24
	bl	_objc_enumerationMutation
Ltmp521:
LBB21_40:                               ;   in Loop: Header=BB21_38 Depth=2
	ldr	x8, [sp, #72]
	ldr	x20, [x8, x26, lsl #3]
Ltmp522:
	mov	x0, x20
	mov	x1, x28
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp523:
; %bb.41:                               ;   in Loop: Header=BB21_38 Depth=2
Ltmp524:
	mov	x19, x0
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	mov	x1, x22
	mov	x2, x19
	bl	_objc_msgSend
Ltmp525:
; %bb.42:                               ;   in Loop: Header=BB21_38 Depth=2
Ltmp529:
	mov	x25, x0
	mov	x0, x19
	bl	_objc_release
Ltmp530:
; %bb.43:                               ;   in Loop: Header=BB21_38 Depth=2
	tbnz	w25, #0, LBB21_45
; %bb.44:                               ;   in Loop: Header=BB21_38 Depth=2
Ltmp531:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	mov	x1, x21
	mov	x2, x20
	bl	_objc_msgSend
Ltmp532:
LBB21_45:                               ;   in Loop: Header=BB21_38 Depth=2
	add	x26, x26, #1
	subs	x27, x27, #1
	b.ne	LBB21_38
; %bb.46:                               ;   in Loop: Header=BB21_37 Depth=1
Ltmp534:
	add	x2, sp, #64
	add	x3, sp, #192
	mov	x0, x24
	ldr	x1, [sp, #40]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp535:
; %bb.47:                               ;   in Loop: Header=BB21_37 Depth=1
	mov	x27, x0
	cbnz	x0, LBB21_37
LBB21_48:
Ltmp549:
	mov	x0, x24
	bl	_objc_release
Ltmp550:
; %bb.49:
Ltmp551:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp552:
; %bb.50:
	ldr	x19, [sp, #16]                  ; 8-byte Folded Reload
LBB21_51:
Ltmp553:
	mov	x0, x19
	bl	_objc_release
Ltmp554:
; %bb.52:
	ldr	x19, [sp, #24]                  ; 8-byte Folded Reload
LBB21_53:
Ltmp555:
	mov	x0, x19
	bl	_objc_release
Ltmp556:
; %bb.54:
Ltmp557:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp558:
; %bb.55:
	ldur	x8, [x29, #-96]
Lloh581:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh582:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh583:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB21_57
; %bb.56:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	add	sp, sp, #464
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp613
	brk	#0xc471
Ltmp613:
	b	_objc_autoreleaseReturnValue
LBB21_57:
	bl	___stack_chk_fail
LBB21_58:
Ltmp487:
	b	LBB21_64
LBB21_59:
Ltmp519:
	b	LBB21_77
LBB21_60:
Ltmp493:
	b	LBB21_80
LBB21_61:
Ltmp490:
	mov	x25, x0
	b	LBB21_84
LBB21_62:
Ltmp484:
	b	LBB21_64
LBB21_63:
Ltmp481:
	str	x19, [sp, #16]                  ; 8-byte Folded Spill
LBB21_64:
	mov	x25, x0
	b	LBB21_85
LBB21_65:
Ltmp478:
	mov	x25, x0
	mov	x0, x20
	bl	_objc_release
	b	LBB21_67
LBB21_66:
Ltmp475:
	mov	x25, x0
LBB21_67:
	mov	x0, x21
	bl	_objc_release
	b	LBB21_86
LBB21_68:
Ltmp472:
	b	LBB21_71
LBB21_69:
Ltmp464:
	mov	x25, x0
	b	LBB21_87
LBB21_70:
Ltmp469:
LBB21_71:
	mov	x25, x0
	b	LBB21_86
LBB21_72:
Ltmp536:
	b	LBB21_77
LBB21_73:
Ltmp514:
	b	LBB21_80
LBB21_74:
Ltmp507:
	mov	x25, x0
Ltmp508:
	mov	x0, x19
	bl	_objc_release
Ltmp509:
	b	LBB21_81
LBB21_75:
Ltmp526:
	mov	x25, x0
Ltmp527:
	mov	x0, x19
	bl	_objc_release
Ltmp528:
	b	LBB21_78
LBB21_76:
Ltmp533:
LBB21_77:
	mov	x25, x0
LBB21_78:
	mov	x0, x24
	b	LBB21_82
LBB21_79:
Ltmp504:
LBB21_80:
	mov	x25, x0
LBB21_81:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
LBB21_82:
Ltmp537:
	bl	_objc_release
Ltmp538:
; %bb.83:
Ltmp539:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp540:
LBB21_84:
Ltmp541:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp542:
LBB21_85:
Ltmp543:
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp544:
LBB21_86:
Ltmp545:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp546:
LBB21_87:
Ltmp547:
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp548:
	b	LBB21_89
LBB21_88:
Ltmp559:
	mov	x25, x0
LBB21_89:
	mov	x0, x25
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh547, Lloh548
	.loh AdrpLdrGotLdr	Lloh544, Lloh545, Lloh546
	.loh AdrpAdd	Lloh549, Lloh550
	.loh AdrpLdr	Lloh551, Lloh552
	.loh AdrpAdd	Lloh557, Lloh558
	.loh AdrpLdr	Lloh555, Lloh556
	.loh AdrpAdrp	Lloh553, Lloh555
	.loh AdrpLdr	Lloh553, Lloh554
	.loh AdrpLdr	Lloh559, Lloh560
	.loh AdrpLdr	Lloh561, Lloh562
	.loh AdrpLdr	Lloh563, Lloh564
	.loh AdrpLdr	Lloh565, Lloh566
	.loh AdrpLdr	Lloh567, Lloh568
	.loh AdrpLdr	Lloh569, Lloh570
	.loh AdrpLdr	Lloh573, Lloh574
	.loh AdrpAdrp	Lloh571, Lloh573
	.loh AdrpLdr	Lloh571, Lloh572
	.loh AdrpLdr	Lloh579, Lloh580
	.loh AdrpAdrp	Lloh577, Lloh579
	.loh AdrpLdr	Lloh577, Lloh578
	.loh AdrpAdrp	Lloh575, Lloh577
	.loh AdrpLdr	Lloh575, Lloh576
	.loh AdrpLdrGotLdr	Lloh581, Lloh582, Lloh583
Lfunc_end15:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table21:
Lexception15:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end15-Lcst_begin15
Lcst_begin15:
	.uleb128 Lfunc_begin15-Lfunc_begin15    ; >> Call Site 1 <<
	.uleb128 Ltmp462-Lfunc_begin15          ;   Call between Lfunc_begin15 and Ltmp462
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp462-Lfunc_begin15          ; >> Call Site 2 <<
	.uleb128 Ltmp463-Ltmp462                ;   Call between Ltmp462 and Ltmp463
	.uleb128 Ltmp464-Lfunc_begin15          ;     jumps to Ltmp464
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp465-Lfunc_begin15          ; >> Call Site 3 <<
	.uleb128 Ltmp468-Ltmp465                ;   Call between Ltmp465 and Ltmp468
	.uleb128 Ltmp469-Lfunc_begin15          ;     jumps to Ltmp469
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp470-Lfunc_begin15          ; >> Call Site 4 <<
	.uleb128 Ltmp471-Ltmp470                ;   Call between Ltmp470 and Ltmp471
	.uleb128 Ltmp472-Lfunc_begin15          ;     jumps to Ltmp472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp473-Lfunc_begin15          ; >> Call Site 5 <<
	.uleb128 Ltmp474-Ltmp473                ;   Call between Ltmp473 and Ltmp474
	.uleb128 Ltmp475-Lfunc_begin15          ;     jumps to Ltmp475
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp476-Lfunc_begin15          ; >> Call Site 6 <<
	.uleb128 Ltmp477-Ltmp476                ;   Call between Ltmp476 and Ltmp477
	.uleb128 Ltmp478-Lfunc_begin15          ;     jumps to Ltmp478
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp477-Lfunc_begin15          ; >> Call Site 7 <<
	.uleb128 Ltmp479-Ltmp477                ;   Call between Ltmp477 and Ltmp479
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp479-Lfunc_begin15          ; >> Call Site 8 <<
	.uleb128 Ltmp480-Ltmp479                ;   Call between Ltmp479 and Ltmp480
	.uleb128 Ltmp481-Lfunc_begin15          ;     jumps to Ltmp481
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp482-Lfunc_begin15          ; >> Call Site 9 <<
	.uleb128 Ltmp483-Ltmp482                ;   Call between Ltmp482 and Ltmp483
	.uleb128 Ltmp484-Lfunc_begin15          ;     jumps to Ltmp484
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp483-Lfunc_begin15          ; >> Call Site 10 <<
	.uleb128 Ltmp485-Ltmp483                ;   Call between Ltmp483 and Ltmp485
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp485-Lfunc_begin15          ; >> Call Site 11 <<
	.uleb128 Ltmp486-Ltmp485                ;   Call between Ltmp485 and Ltmp486
	.uleb128 Ltmp487-Lfunc_begin15          ;     jumps to Ltmp487
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp486-Lfunc_begin15          ; >> Call Site 12 <<
	.uleb128 Ltmp488-Ltmp486                ;   Call between Ltmp486 and Ltmp488
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp488-Lfunc_begin15          ; >> Call Site 13 <<
	.uleb128 Ltmp489-Ltmp488                ;   Call between Ltmp488 and Ltmp489
	.uleb128 Ltmp490-Lfunc_begin15          ;     jumps to Ltmp490
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp489-Lfunc_begin15          ; >> Call Site 14 <<
	.uleb128 Ltmp491-Ltmp489                ;   Call between Ltmp489 and Ltmp491
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp491-Lfunc_begin15          ; >> Call Site 15 <<
	.uleb128 Ltmp492-Ltmp491                ;   Call between Ltmp491 and Ltmp492
	.uleb128 Ltmp493-Lfunc_begin15          ;     jumps to Ltmp493
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp494-Lfunc_begin15          ; >> Call Site 16 <<
	.uleb128 Ltmp499-Ltmp494                ;   Call between Ltmp494 and Ltmp499
	.uleb128 Ltmp504-Lfunc_begin15          ;     jumps to Ltmp504
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp500-Lfunc_begin15          ; >> Call Site 17 <<
	.uleb128 Ltmp501-Ltmp500                ;   Call between Ltmp500 and Ltmp501
	.uleb128 Ltmp559-Lfunc_begin15          ;     jumps to Ltmp559
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp502-Lfunc_begin15          ; >> Call Site 18 <<
	.uleb128 Ltmp503-Ltmp502                ;   Call between Ltmp502 and Ltmp503
	.uleb128 Ltmp504-Lfunc_begin15          ;     jumps to Ltmp504
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp505-Lfunc_begin15          ; >> Call Site 19 <<
	.uleb128 Ltmp506-Ltmp505                ;   Call between Ltmp505 and Ltmp506
	.uleb128 Ltmp507-Lfunc_begin15          ;     jumps to Ltmp507
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp510-Lfunc_begin15          ; >> Call Site 20 <<
	.uleb128 Ltmp511-Ltmp510                ;   Call between Ltmp510 and Ltmp511
	.uleb128 Ltmp559-Lfunc_begin15          ;     jumps to Ltmp559
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp512-Lfunc_begin15          ; >> Call Site 21 <<
	.uleb128 Ltmp513-Ltmp512                ;   Call between Ltmp512 and Ltmp513
	.uleb128 Ltmp514-Lfunc_begin15          ;     jumps to Ltmp514
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp515-Lfunc_begin15          ; >> Call Site 22 <<
	.uleb128 Ltmp516-Ltmp515                ;   Call between Ltmp515 and Ltmp516
	.uleb128 Ltmp559-Lfunc_begin15          ;     jumps to Ltmp559
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp516-Lfunc_begin15          ; >> Call Site 23 <<
	.uleb128 Ltmp517-Ltmp516                ;   Call between Ltmp516 and Ltmp517
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp517-Lfunc_begin15          ; >> Call Site 24 <<
	.uleb128 Ltmp518-Ltmp517                ;   Call between Ltmp517 and Ltmp518
	.uleb128 Ltmp519-Lfunc_begin15          ;     jumps to Ltmp519
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp520-Lfunc_begin15          ; >> Call Site 25 <<
	.uleb128 Ltmp523-Ltmp520                ;   Call between Ltmp520 and Ltmp523
	.uleb128 Ltmp533-Lfunc_begin15          ;     jumps to Ltmp533
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp524-Lfunc_begin15          ; >> Call Site 26 <<
	.uleb128 Ltmp525-Ltmp524                ;   Call between Ltmp524 and Ltmp525
	.uleb128 Ltmp526-Lfunc_begin15          ;     jumps to Ltmp526
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp529-Lfunc_begin15          ; >> Call Site 27 <<
	.uleb128 Ltmp530-Ltmp529                ;   Call between Ltmp529 and Ltmp530
	.uleb128 Ltmp559-Lfunc_begin15          ;     jumps to Ltmp559
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp531-Lfunc_begin15          ; >> Call Site 28 <<
	.uleb128 Ltmp532-Ltmp531                ;   Call between Ltmp531 and Ltmp532
	.uleb128 Ltmp533-Lfunc_begin15          ;     jumps to Ltmp533
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp534-Lfunc_begin15          ; >> Call Site 29 <<
	.uleb128 Ltmp535-Ltmp534                ;   Call between Ltmp534 and Ltmp535
	.uleb128 Ltmp536-Lfunc_begin15          ;     jumps to Ltmp536
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp549-Lfunc_begin15          ; >> Call Site 30 <<
	.uleb128 Ltmp558-Ltmp549                ;   Call between Ltmp549 and Ltmp558
	.uleb128 Ltmp559-Lfunc_begin15          ;     jumps to Ltmp559
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp558-Lfunc_begin15          ; >> Call Site 31 <<
	.uleb128 Ltmp508-Ltmp558                ;   Call between Ltmp558 and Ltmp508
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp508-Lfunc_begin15          ; >> Call Site 32 <<
	.uleb128 Ltmp548-Ltmp508                ;   Call between Ltmp508 and Ltmp548
	.uleb128 Ltmp559-Lfunc_begin15          ;     jumps to Ltmp559
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp548-Lfunc_begin15          ; >> Call Site 33 <<
	.uleb128 Lfunc_end15-Ltmp548            ;   Call between Ltmp548 and Lfunc_end15
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end15:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL142_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP26SBSApplicationShortcutItemmP10SBIconView
__ZL142_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP26SBSApplicationShortcutItemmP10SBIconView: ; @"_ZL142_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP26SBSApplicationShortcutItemmP10SBIconView"
Lfunc_begin16:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception16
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
	mov	x20, x4
	mov	x21, x3
	mov	x22, x1
	mov	x23, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
Ltmp560:
	mov	x0, x19
	bl	__ZL21ARIHandleShortcutItemP26SBSApplicationShortcutItem
Ltmp561:
; %bb.1:
	tbz	w0, #0, LBB22_3
; %bb.2:
	mov	w21, #0                         ; =0x0
	b	LBB22_5
LBB22_3:
Lloh584:
	adrp	x8, __ZL140_logos_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$@PAGE
Lloh585:
	ldr	x8, [x8, __ZL140_logos_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$@PAGEOFF]
Ltmp562:
	mov	x0, x23
	mov	x1, x22
	mov	x2, x19
	mov	x3, x21
	mov	x4, x20
	blraaz	x8
Ltmp563:
; %bb.4:
	mov	x21, x0
LBB22_5:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	retab
LBB22_6:
Ltmp564:
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh584, Lloh585
Lfunc_end16:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table22:
Lexception16:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end16-Lcst_begin16
Lcst_begin16:
	.uleb128 Lfunc_begin16-Lfunc_begin16    ; >> Call Site 1 <<
	.uleb128 Ltmp560-Lfunc_begin16          ;   Call between Lfunc_begin16 and Ltmp560
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp560-Lfunc_begin16          ; >> Call Site 2 <<
	.uleb128 Ltmp563-Ltmp560                ;   Call between Ltmp560 and Ltmp563
	.uleb128 Ltmp564-Lfunc_begin16          ;     jumps to Ltmp564
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp563-Lfunc_begin16          ; >> Call Site 3 <<
	.uleb128 Lfunc_end16-Ltmp563            ;   Call between Ltmp563 and Lfunc_end16
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end16:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL139_logos_meta_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$P10objc_classP13objc_selectorP26SBSApplicationShortcutItemP8NSStringP10SBIconView
__ZL139_logos_meta_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$P10objc_classP13objc_selectorP26SBSApplicationShortcutItemP8NSStringP10SBIconView: ; @"_ZL139_logos_meta_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$P10objc_classP13objc_selectorP26SBSApplicationShortcutItemP8NSStringP10SBIconView"
Lfunc_begin17:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception17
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
	mov	x23, x4
	mov	x20, x3
	mov	x21, x1
	mov	x22, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	mov	x0, x23
	bl	_objc_retain
	mov	x23, x0
Ltmp565:
	mov	x0, x19
	bl	__ZL21ARIHandleShortcutItemP26SBSApplicationShortcutItem
Ltmp566:
; %bb.1:
	tbnz	w0, #0, LBB23_3
; %bb.2:
Lloh586:
	adrp	x8, __ZL137_logos_meta_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$@PAGE
Lloh587:
	ldr	x8, [x8, __ZL137_logos_meta_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$@PAGEOFF]
Ltmp567:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	mov	x3, x20
	mov	x4, x23
	blraaz	x8
Ltmp568:
LBB23_3:
	mov	x0, x23
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp614
	brk	#0xc471
Ltmp614:
	b	_objc_release
LBB23_4:
Ltmp569:
	mov	x21, x0
	mov	x0, x23
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh586, Lloh587
Lfunc_end17:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table23:
Lexception17:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end17-Lcst_begin17
Lcst_begin17:
	.uleb128 Lfunc_begin17-Lfunc_begin17    ; >> Call Site 1 <<
	.uleb128 Ltmp565-Lfunc_begin17          ;   Call between Lfunc_begin17 and Ltmp565
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp565-Lfunc_begin17          ; >> Call Site 2 <<
	.uleb128 Ltmp568-Ltmp565                ;   Call between Ltmp565 and Ltmp568
	.uleb128 Ltmp569-Lfunc_begin17          ;     jumps to Ltmp569
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp568-Lfunc_begin17          ; >> Call Site 3 <<
	.uleb128 Lfunc_end17-Ltmp568            ;   Call between Ltmp568 and Lfunc_end17
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end17:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function ___ZL129_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP10SBIconView_block_invoke
____ZL129_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP10SBIconView_block_invoke: ; @"___ZL129_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP10SBIconView_block_invoke"
Lfunc_begin18:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception18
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
	mov	x0, x1
	bl	_objc_retain
	mov	x19, x0
Lloh588:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.250@PAGE
Lloh589:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.250@PAGEOFF]
Ltmp570:
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
Ltmp571:
; %bb.1:
	tbz	w0, #0, LBB24_5
; %bb.2:
Ltmp572:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp573:
; %bb.3:
	mov	x20, x0
Lloh590:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.266@PAGE
Lloh591:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.266@PAGEOFF]
Ltmp575:
Lloh592:
	adrp	x2, l__unnamed_cfstring_.248@PAGE
Lloh593:
	add	x2, x2, l__unnamed_cfstring_.248@PAGEOFF
	bl	_objc_msgSend
Ltmp576:
; %bb.4:
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
	b	LBB24_6
LBB24_5:
	mov	w21, #0                         ; =0x0
LBB24_6:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB24_7:
Ltmp577:
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
	b	LBB24_9
LBB24_8:
Ltmp574:
	mov	x21, x0
LBB24_9:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh588, Lloh589
	.loh AdrpAdd	Lloh592, Lloh593
	.loh AdrpLdr	Lloh590, Lloh591
Lfunc_end18:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table24:
Lexception18:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end18-Lcst_begin18
Lcst_begin18:
	.uleb128 Lfunc_begin18-Lfunc_begin18    ; >> Call Site 1 <<
	.uleb128 Ltmp570-Lfunc_begin18          ;   Call between Lfunc_begin18 and Ltmp570
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp570-Lfunc_begin18          ; >> Call Site 2 <<
	.uleb128 Ltmp573-Ltmp570                ;   Call between Ltmp570 and Ltmp573
	.uleb128 Ltmp574-Lfunc_begin18          ;     jumps to Ltmp574
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp575-Lfunc_begin18          ; >> Call Site 3 <<
	.uleb128 Ltmp576-Ltmp575                ;   Call between Ltmp575 and Ltmp576
	.uleb128 Ltmp577-Lfunc_begin18          ;     jumps to Ltmp577
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp576-Lfunc_begin18          ; >> Call Site 4 <<
	.uleb128 Lfunc_end18-Ltmp576            ;   Call between Ltmp576 and Lfunc_end18
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end18:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function _ZL21ARIHandleShortcutItemP26SBSApplicationShortcutItem
lCPI25_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__ZL21ARIHandleShortcutItemP26SBSApplicationShortcutItem: ; @_ZL21ARIHandleShortcutItemP26SBSApplicationShortcutItem
Lfunc_begin19:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception19
; %bb.0:
	pacibsp
	sub	sp, sp, #128
	stp	x26, x25, [sp, #48]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #64]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
	add	x29, sp, #112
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
	bl	_objc_retain
	mov	x19, x0
Lloh594:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.250@PAGE
Lloh595:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.250@PAGEOFF]
Ltmp578:
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
Ltmp579:
; %bb.1:
	tbz	w0, #0, LBB25_4
; %bb.2:
Ltmp580:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp581:
; %bb.3:
	mov	x20, x0
	b	LBB25_5
LBB25_4:
	mov	x20, #0                         ; =0x0
LBB25_5:
Lloh596:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.266@PAGE
Lloh597:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.266@PAGEOFF]
Ltmp583:
Lloh598:
	adrp	x2, l__unnamed_cfstring_.248@PAGE
Lloh599:
	add	x2, x2, l__unnamed_cfstring_.248@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
Ltmp584:
; %bb.6:
	mov	x21, x0
	tbz	w0, #0, LBB25_11
; %bb.7:
Lloh600:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.255@PAGE
Lloh601:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.255@PAGEOFF]
Ltmp586:
Lloh602:
	adrp	x2, l__unnamed_cfstring_.248@PAGE
Lloh603:
	add	x2, x2, l__unnamed_cfstring_.248@PAGEOFF
Lloh604:
	adrp	x3, l__unnamed_cfstring_.253@PAGE
Lloh605:
	add	x3, x3, l__unnamed_cfstring_.253@PAGEOFF
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp587:
; %bb.8:
Ltmp589:
	mov	x22, x0
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp590:
; %bb.9:
	mov	x23, x0
	add	x8, sp, #8
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #8]
Lloh606:
	adrp	x9, lCPI25_0@PAGE
Lloh607:
	ldr	d0, [x9, lCPI25_0@PAGEOFF]
	str	d0, [sp, #16]
	add	x8, x8, #16
	adrp	x16, ____ZL21ARIHandleShortcutItemP26SBSApplicationShortcutItem_block_invoke@PAGE
	add	x16, x16, ____ZL21ARIHandleShortcutItemP26SBSApplicationShortcutItem_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh608:
	adrp	x8, "___block_descriptor_40_ea8_32s_e5_v8?0l"@PAGE
Lloh609:
	add	x8, x8, "___block_descriptor_40_ea8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #24]
	mov	x0, x22
	bl	_objc_retain
	mov	x24, x0
	str	x0, [sp, #40]
Ltmp592:
	add	x0, sp, #8
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp593:
; %bb.10:
	mov	x25, x0
	mov	x0, x23
	mov	x1, x25
	bl	_dispatch_async
	mov	x0, x25
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [sp, #40]
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
LBB25_11:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #128
	retab
LBB25_12:
Ltmp594:
	mov	x21, x0
	ldr	x0, [sp, #40]
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	b	LBB25_14
LBB25_13:
Ltmp591:
	mov	x21, x0
LBB25_14:
	mov	x0, x22
	bl	_objc_release
	b	LBB25_18
LBB25_15:
Ltmp588:
	b	LBB25_17
LBB25_16:
Ltmp585:
LBB25_17:
	mov	x21, x0
LBB25_18:
	mov	x0, x20
	bl	_objc_release
	b	LBB25_20
LBB25_19:
Ltmp582:
	mov	x21, x0
LBB25_20:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh594, Lloh595
	.loh AdrpAdd	Lloh598, Lloh599
	.loh AdrpLdr	Lloh596, Lloh597
	.loh AdrpAdd	Lloh604, Lloh605
	.loh AdrpAdd	Lloh602, Lloh603
	.loh AdrpLdr	Lloh600, Lloh601
	.loh AdrpAdd	Lloh608, Lloh609
	.loh AdrpLdr	Lloh606, Lloh607
Lfunc_end19:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table25:
Lexception19:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end19-Lcst_begin19
Lcst_begin19:
	.uleb128 Lfunc_begin19-Lfunc_begin19    ; >> Call Site 1 <<
	.uleb128 Ltmp578-Lfunc_begin19          ;   Call between Lfunc_begin19 and Ltmp578
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp578-Lfunc_begin19          ; >> Call Site 2 <<
	.uleb128 Ltmp581-Ltmp578                ;   Call between Ltmp578 and Ltmp581
	.uleb128 Ltmp582-Lfunc_begin19          ;     jumps to Ltmp582
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp583-Lfunc_begin19          ; >> Call Site 3 <<
	.uleb128 Ltmp584-Ltmp583                ;   Call between Ltmp583 and Ltmp584
	.uleb128 Ltmp585-Lfunc_begin19          ;     jumps to Ltmp585
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp586-Lfunc_begin19          ; >> Call Site 4 <<
	.uleb128 Ltmp587-Ltmp586                ;   Call between Ltmp586 and Ltmp587
	.uleb128 Ltmp588-Lfunc_begin19          ;     jumps to Ltmp588
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp589-Lfunc_begin19          ; >> Call Site 5 <<
	.uleb128 Ltmp590-Ltmp589                ;   Call between Ltmp589 and Ltmp590
	.uleb128 Ltmp591-Lfunc_begin19          ;     jumps to Ltmp591
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp590-Lfunc_begin19          ; >> Call Site 6 <<
	.uleb128 Ltmp592-Ltmp590                ;   Call between Ltmp590 and Ltmp592
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp592-Lfunc_begin19          ; >> Call Site 7 <<
	.uleb128 Ltmp593-Ltmp592                ;   Call between Ltmp592 and Ltmp593
	.uleb128 Ltmp594-Lfunc_begin19          ;     jumps to Ltmp594
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp593-Lfunc_begin19          ; >> Call Site 8 <<
	.uleb128 Lfunc_end19-Ltmp593            ;   Call between Ltmp593 and Lfunc_end19
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end19:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function ___ZL21ARIHandleShortcutItemP26SBSApplicationShortcutItem_block_invoke
____ZL21ARIHandleShortcutItemP26SBSApplicationShortcutItem_block_invoke: ; @___ZL21ARIHandleShortcutItemP26SBSApplicationShortcutItem_block_invoke
Lfunc_begin20:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception20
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
	mov	x20, x0
Lloh610:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.256@PAGE
Lloh611:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.256@PAGEOFF]
Lloh612:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh613:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x3, [x20, #32]
Lloh614:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.258@PAGE
Lloh615:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.258@PAGEOFF]
Ltmp595:
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp596:
; %bb.1:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp615
	brk	#0xc471
Ltmp615:
	b	_objc_release
LBB26_2:
Ltmp597:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh614, Lloh615
	.loh AdrpLdr	Lloh612, Lloh613
	.loh AdrpAdrp	Lloh610, Lloh612
	.loh AdrpLdr	Lloh610, Lloh611
Lfunc_end20:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table26:
Lexception20:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end20-Lcst_begin20
Lcst_begin20:
	.uleb128 Lfunc_begin20-Lfunc_begin20    ; >> Call Site 1 <<
	.uleb128 Ltmp595-Lfunc_begin20          ;   Call between Lfunc_begin20 and Ltmp595
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp595-Lfunc_begin20          ; >> Call Site 2 <<
	.uleb128 Ltmp596-Ltmp595                ;   Call between Ltmp595 and Ltmp596
	.uleb128 Ltmp597-Lfunc_begin20          ;     jumps to Ltmp597
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp596-Lfunc_begin20          ; >> Call Site 3 <<
	.uleb128 Lfunc_end20-Ltmp596            ;   Call between Ltmp596 and Lfunc_end20
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end20:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	___copy_helper_block_ea8_32s ; -- Begin function __copy_helper_block_ea8_32s
	.globl	___copy_helper_block_ea8_32s
	.weak_def_can_be_hidden	___copy_helper_block_ea8_32s
	.p2align	2
___copy_helper_block_ea8_32s:           ; @__copy_helper_block_ea8_32s
	.cfi_startproc
; %bb.0:
	ldr	x0, [x1, #32]
	b	_objc_retain
	.cfi_endproc
                                        ; -- End function
	.private_extern	___destroy_helper_block_ea8_32s ; -- Begin function __destroy_helper_block_ea8_32s
	.globl	___destroy_helper_block_ea8_32s
	.weak_def_can_be_hidden	___destroy_helper_block_ea8_32s
	.p2align	2
___destroy_helper_block_ea8_32s:        ; @__destroy_helper_block_ea8_32s
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #32]
	b	_objc_release
	.cfi_endproc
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
	.asciz	"installsEveryHook"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.2
_OBJC_SELECTOR_REFERENCES_.2:
	.quad	l_OBJC_METH_VAR_NAME_.1

.zerofill __DATA,__bss,__ZL14ariScaleHooked,1,0 ; @_ZL14ariScaleHooked
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.3:                ; @OBJC_METH_VAR_NAME_.3
	.asciz	"wantsIconScale"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.4
_OBJC_SELECTOR_REFERENCES_.4:
	.quad	l_OBJC_METH_VAR_NAME_.3

	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"SBIconView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.5:                ; @OBJC_METH_VAR_NAME_.5
	.asciz	"iconContentScale"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.6
_OBJC_SELECTOR_REFERENCES_.6:
	.quad	l_OBJC_METH_VAR_NAME_.5

.zerofill __DATA,__bss,__ZL49_logos_orig$IconScale$SBIconView$iconContentScale,8,3 ; @"_ZL49_logos_orig$IconScale$SBIconView$iconContentScale"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.7:                ; @OBJC_METH_VAR_NAME_.7
	.asciz	"_updateIconImageViewAnimated:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.8
_OBJC_SELECTOR_REFERENCES_.8:
	.quad	l_OBJC_METH_VAR_NAME_.7

.zerofill __DATA,__bss,__ZL62_logos_orig$IconScale$SBIconView$_updateIconImageViewAnimated$,8,3 ; @"_ZL62_logos_orig$IconScale$SBIconView$_updateIconImageViewAnimated$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.9:                ; @OBJC_METH_VAR_NAME_.9
	.asciz	"setIconContentScale:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.10
_OBJC_SELECTOR_REFERENCES_.10:
	.quad	l_OBJC_METH_VAR_NAME_.9

.zerofill __DATA,__bss,__ZL53_logos_orig$IconScale$SBIconView$setIconContentScale$,8,3 ; @"_ZL53_logos_orig$IconScale$SBIconView$setIconContentScale$"
.zerofill __DATA,__bss,__ZL15ariShadowHooked,1,0 ; @_ZL15ariShadowHooked
	.section	__TEXT,__cstring,cstring_literals
l_.str.11:                              ; @.str.11
	.asciz	"dropShadow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.11
	.quad	10                              ; 0xa

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.12:               ; @OBJC_METH_VAR_NAME_.12
	.asciz	"boolValueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.13
_OBJC_SELECTOR_REFERENCES_.13:
	.quad	l_OBJC_METH_VAR_NAME_.12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.14:               ; @OBJC_METH_VAR_NAME_.14
	.asciz	"setEditing:animated:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.15
_OBJC_SELECTOR_REFERENCES_.15:
	.quad	l_OBJC_METH_VAR_NAME_.14

.zerofill __DATA,__bss,__ZL54_logos_orig$DropShadow$SBIconView$setEditing$animated$,8,3 ; @"_ZL54_logos_orig$DropShadow$SBIconView$setEditing$animated$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.16:               ; @OBJC_METH_VAR_NAME_.16
	.asciz	"setBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.17
_OBJC_SELECTOR_REFERENCES_.17:
	.quad	l_OBJC_METH_VAR_NAME_.16

.zerofill __DATA,__bss,__ZL44_logos_orig$DropShadow$SBIconView$setBounds$,8,3 ; @"_ZL44_logos_orig$DropShadow$SBIconView$setBounds$"
.zerofill __DATA,__bss,__ZL14ariBadgeHooked,1,0 ; @_ZL14ariBadgeHooked
	.section	__TEXT,__cstring,cstring_literals
l_.str.19:                              ; @.str.19
	.asciz	"hideBadges"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.20
l__unnamed_cfstring_.20:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.19
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.21:                              ; @.str.21
	.asciz	"SBIconBadgeView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.22:               ; @OBJC_METH_VAR_NAME_.22
	.asciz	"alpha"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.23
_OBJC_SELECTOR_REFERENCES_.23:
	.quad	l_OBJC_METH_VAR_NAME_.22

.zerofill __DATA,__bss,__ZL44_logos_orig$HideBadges$SBIconBadgeView$alpha,8,3 ; @"_ZL44_logos_orig$HideBadges$SBIconBadgeView$alpha"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.24:               ; @OBJC_METH_VAR_NAME_.24
	.asciz	"setAlpha:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.25
_OBJC_SELECTOR_REFERENCES_.25:
	.quad	l_OBJC_METH_VAR_NAME_.24

.zerofill __DATA,__bss,__ZL48_logos_orig$HideBadges$SBIconBadgeView$setAlpha$,8,3 ; @"_ZL48_logos_orig$HideBadges$SBIconBadgeView$setAlpha$"
.zerofill __DATA,__bss,__ZL13ariDotsHooked,1,0 ; @_ZL13ariDotsHooked
	.section	__TEXT,__cstring,cstring_literals
l_.str.27:                              ; @.str.27
	.asciz	"hidePageDots"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.28
l__unnamed_cfstring_.28:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.27
	.quad	12                              ; 0xc

	.section	__TEXT,__cstring,cstring_literals
l_.str.29:                              ; @.str.29
	.asciz	"SBIconListPageControl"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.30:               ; @OBJC_METH_VAR_NAME_.30
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.31
_OBJC_SELECTOR_REFERENCES_.31:
	.quad	l_OBJC_METH_VAR_NAME_.30

.zerofill __DATA,__bss,__ZL57_logos_orig$HidePageDots$SBIconListPageControl$setHidden$,8,3 ; @"_ZL57_logos_orig$HidePageDots$SBIconListPageControl$setHidden$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.32:               ; @OBJC_METH_VAR_NAME_.32
	.asciz	"isEnabled"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.33
_OBJC_SELECTOR_REFERENCES_.33:
	.quad	l_OBJC_METH_VAR_NAME_.32

	.section	__TEXT,__cstring,cstring_literals
l_.str.35:                              ; @.str.35
	.asciz	"[Atria]: Loading hooks from %s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.36
l__unnamed_cfstring_.36:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.35
	.quad	30                              ; 0x1e

	.section	__TEXT,__cstring,cstring_literals
l_.str.37:                              ; @.str.37
	.asciz	"src/Hooks/IconView.xm"

l_.str.38:                              ; @.str.38
	.asciz	"T"

l_.str.39:                              ; @.str.39
	.asciz	"@\"SBIconListView\""

l_.str.40:                              ; @.str.40
	.asciz	"&"

l_.str.41:                              ; @.str.41
	.space	1

l_.str.42:                              ; @.str.42
	.asciz	"N"

l_.str.43:                              ; @.str.43
	.asciz	"_atriaLastIconListView"

l_.str.44:                              ; @.str.44
	.asciz	"%s@:"

l_.str.45:                              ; @.str.45
	.asciz	"@"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.46:               ; @OBJC_METH_VAR_NAME_.46
	.asciz	"_atriaLastIconListView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.47
_OBJC_SELECTOR_REFERENCES_.47:
	.quad	l_OBJC_METH_VAR_NAME_.46

	.section	__TEXT,__cstring,cstring_literals
l_.str.48:                              ; @.str.48
	.asciz	"v@:%s"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.49:               ; @OBJC_METH_VAR_NAME_.49
	.asciz	"set_atriaLastIconListView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.50
_OBJC_SELECTOR_REFERENCES_.50:
	.quad	l_OBJC_METH_VAR_NAME_.49

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.51:               ; @OBJC_METH_VAR_NAME_.51
	.asciz	"setAllowsLabelArea:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.52
_OBJC_SELECTOR_REFERENCES_.52:
	.quad	l_OBJC_METH_VAR_NAME_.51

.zerofill __DATA,__bss,__ZL53_logos_orig$_ungrouped$SBIconView$setAllowsLabelArea$,8,3 ; @"_ZL53_logos_orig$_ungrouped$SBIconView$setAllowsLabelArea$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.53:               ; @OBJC_METH_VAR_NAME_.53
	.asciz	"_atriaUpdateIconContentScale"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.54
_OBJC_SELECTOR_REFERENCES_.54:
	.quad	l_OBJC_METH_VAR_NAME_.53

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.55:               ; @OBJC_METH_VAR_NAME_.55
	.asciz	"didMoveToSuperview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.56
_OBJC_SELECTOR_REFERENCES_.56:
	.quad	l_OBJC_METH_VAR_NAME_.55

.zerofill __DATA,__bss,__ZL52_logos_orig$_ungrouped$SBIconView$didMoveToSuperview,8,3 ; @"_ZL52_logos_orig$_ungrouped$SBIconView$didMoveToSuperview"
	.section	__TEXT,__cstring,cstring_literals
l_.str.57:                              ; @.str.57
	.asciz	"{CGRect={CGPoint=dd}{CGSize=dd}}"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.58:               ; @OBJC_METH_VAR_NAME_.58
	.asciz	"_atriaGenerateDropShadow:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.59
_OBJC_SELECTOR_REFERENCES_.59:
	.quad	l_OBJC_METH_VAR_NAME_.58

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.61:               ; @OBJC_METH_VAR_NAME_.61
	.asciz	"_atriaSetupDropShadow:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.62
_OBJC_SELECTOR_REFERENCES_.62:
	.quad	l_OBJC_METH_VAR_NAME_.61

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.63:               ; @OBJC_METH_VAR_NAME_.63
	.asciz	"_atriaGenerateItemWithTitle:type:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.64
_OBJC_SELECTOR_REFERENCES_.64:
	.quad	l_OBJC_METH_VAR_NAME_.63

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.65:               ; @OBJC_METH_VAR_NAME_.65
	.asciz	"applicationShortcutItems"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.66
_OBJC_SELECTOR_REFERENCES_.66:
	.quad	l_OBJC_METH_VAR_NAME_.65

.zerofill __DATA,__bss,__ZL58_logos_orig$_ungrouped$SBIconView$applicationShortcutItems,8,3 ; @"_ZL58_logos_orig$_ungrouped$SBIconView$applicationShortcutItems"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.67:               ; @OBJC_METH_VAR_NAME_.67
	.asciz	"activateShortcut:withBundleIdentifier:forIconView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.68
_OBJC_SELECTOR_REFERENCES_.68:
	.quad	l_OBJC_METH_VAR_NAME_.67

.zerofill __DATA,__bss,__ZL89_logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$,8,3 ; @"_ZL89_logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.69:                              ; @.str.69
	.asciz	"SBFolderIconImageView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.70:               ; @OBJC_METH_VAR_NAME_.70
	.asciz	"setBackgroundView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.71
_OBJC_SELECTOR_REFERENCES_.71:
	.quad	l_OBJC_METH_VAR_NAME_.70

.zerofill __DATA,__bss,__ZL63_logos_orig$_ungrouped$SBFolderIconImageView$setBackgroundView$,8,3 ; @"_ZL63_logos_orig$_ungrouped$SBFolderIconImageView$setBackgroundView$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.72:               ; @OBJC_METH_VAR_NAME_.72
	.asciz	"registerOptionalHooks:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.73
_OBJC_SELECTOR_REFERENCES_.73:
	.quad	l_OBJC_METH_VAR_NAME_.72

	.section	__TEXT,__cstring,cstring_literals
l_.str.74:                              ; @.str.74
	.asciz	"SBHIconViewApplicationShortcutsContextMenuProvider"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.75:               ; @OBJC_METH_VAR_NAME_.75
	.asciz	"effectiveApplicationShortcutItemsForIconView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.76
_OBJC_SELECTOR_REFERENCES_.76:
	.quad	l_OBJC_METH_VAR_NAME_.75

.zerofill __DATA,__bss,__ZL127_logos_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$,8,3 ; @"_ZL127_logos_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.77:               ; @OBJC_METH_VAR_NAME_.77
	.asciz	"shouldActivateApplicationShortcutItem:atIndex:forIconView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.78
_OBJC_SELECTOR_REFERENCES_.78:
	.quad	l_OBJC_METH_VAR_NAME_.77

.zerofill __DATA,__bss,__ZL140_logos_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$,8,3 ; @"_ZL140_logos_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$"
.zerofill __DATA,__bss,__ZL137_logos_meta_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$,8,3 ; @"_ZL137_logos_meta_orig$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.79:               ; @OBJC_METH_VAR_NAME_.79
	.asciz	"isFolderIcon"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.80
_OBJC_SELECTOR_REFERENCES_.80:
	.quad	l_OBJC_METH_VAR_NAME_.79

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.81:               ; @OBJC_METH_VAR_NAME_.81
	.asciz	"location"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.82
_OBJC_SELECTOR_REFERENCES_.82:
	.quad	l_OBJC_METH_VAR_NAME_.81

	.section	__TEXT,__cstring,cstring_literals
l_.str.84:                              ; @.str.84
	.asciz	"SBIconLocationRoot"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.85
l__unnamed_cfstring_.85:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.84
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.86:               ; @OBJC_METH_VAR_NAME_.86
	.asciz	"containsString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.87
_OBJC_SELECTOR_REFERENCES_.87:
	.quad	l_OBJC_METH_VAR_NAME_.86

	.section	__TEXT,__cstring,cstring_literals
l_.str.89:                              ; @.str.89
	.asciz	"hs_iconScale"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.90
l__unnamed_cfstring_.90:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.89
	.quad	12                              ; 0xc

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.91:               ; @OBJC_METH_VAR_NAME_.91
	.asciz	"floatValueForKey:forListView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.92
_OBJC_SELECTOR_REFERENCES_.92:
	.quad	l_OBJC_METH_VAR_NAME_.91

	.section	__TEXT,__cstring,cstring_literals
l_.str.94:                              ; @.str.94
	.asciz	"SBIconLocationDock"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.95
l__unnamed_cfstring_.95:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.94
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.96:               ; @OBJC_METH_VAR_NAME_.96
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.97
_OBJC_SELECTOR_REFERENCES_.97:
	.quad	l_OBJC_METH_VAR_NAME_.96

	.section	__TEXT,__cstring,cstring_literals
l_.str.99:                              ; @.str.99
	.asciz	"SBIconLocationFloatingDock"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.100
l__unnamed_cfstring_.100:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.99
	.quad	26                              ; 0x1a

	.section	__TEXT,__cstring,cstring_literals
l_.str.102:                             ; @.str.102
	.asciz	"dock_iconScale"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.103
l__unnamed_cfstring_.103:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.102
	.quad	14                              ; 0xe

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.104:              ; @OBJC_METH_VAR_NAME_.104
	.asciz	"floatValueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.105
_OBJC_SELECTOR_REFERENCES_.105:
	.quad	l_OBJC_METH_VAR_NAME_.104

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.106:              ; @OBJC_METH_VAR_NAME_.106
	.asciz	"isShyLabelsInstalled"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.107
_OBJC_SELECTOR_REFERENCES_.107:
	.quad	l_OBJC_METH_VAR_NAME_.106

	.section	__TEXT,__cstring,cstring_literals
l_.str.109:                             ; @.str.109
	.asciz	"hideLabels"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.110
l__unnamed_cfstring_.110:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.109
	.quad	10                              ; 0xa

	.section	__TEXT,__cstring,cstring_literals
l_.str.112:                             ; @.str.112
	.asciz	"SBIconLocationAppLibrary"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.113
l__unnamed_cfstring_.113:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.112
	.quad	24                              ; 0x18

	.section	__TEXT,__cstring,cstring_literals
l_.str.115:                             ; @.str.115
	.asciz	"SBIconLocationAppLibraryCategoryPod"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.116
l__unnamed_cfstring_.116:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.115
	.quad	35                              ; 0x23

	.section	__TEXT,__cstring,cstring_literals
l_.str.118:                             ; @.str.118
	.asciz	"hideLabelsAppLibrary"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.119
l__unnamed_cfstring_.119:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.118
	.quad	20                              ; 0x14

	.section	__TEXT,__cstring,cstring_literals
l_.str.121:                             ; @.str.121
	.asciz	"SBIconLocationFolder"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.122
l__unnamed_cfstring_.122:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.121
	.quad	20                              ; 0x14

	.section	__TEXT,__cstring,cstring_literals
l_.str.124:                             ; @.str.124
	.asciz	"hideLabelsFolders"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.125
l__unnamed_cfstring_.125:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.124
	.quad	17                              ; 0x11

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.126:              ; @OBJC_METH_VAR_NAME_.126
	.asciz	"layer"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.127
_OBJC_SELECTOR_REFERENCES_.127:
	.quad	l_OBJC_METH_VAR_NAME_.126

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.128:              ; @OBJC_METH_VAR_NAME_.128
	.asciz	"sublayerTransform"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.129
_OBJC_SELECTOR_REFERENCES_.129:
	.quad	l_OBJC_METH_VAR_NAME_.128

	.section	__TEXT,__cstring,cstring_literals
l_.str.131:                             ; @.str.131
	.asciz	"Floating"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.132
l__unnamed_cfstring_.132:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.131
	.quad	8                               ; 0x8

	.section	__TEXT,__cstring,cstring_literals
l_.str.134:                             ; @.str.134
	.asciz	"scaleInsideFolders"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.135
l__unnamed_cfstring_.135:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.134
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.136:              ; @OBJC_METH_VAR_NAME_.136
	.asciz	"setSublayerTransform:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.137
_OBJC_SELECTOR_REFERENCES_.137:
	.quad	l_OBJC_METH_VAR_NAME_.136

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.138:              ; @OBJC_METH_VAR_NAME_.138
	.asciz	"icon"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.139
_OBJC_SELECTOR_REFERENCES_.139:
	.quad	l_OBJC_METH_VAR_NAME_.138

	.section	__TEXT,__cstring,cstring_literals
l_.str.140:                             ; @.str.140
	.asciz	"SBWidgetIcon"

l_.str.142:                             ; @.str.142
	.asciz	"hs_widgetIconScale"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.143
l__unnamed_cfstring_.143:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.142
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.144:              ; @OBJC_METH_VAR_NAME_.144
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.145
_OBJC_SELECTOR_REFERENCES_.145:
	.quad	l_OBJC_METH_VAR_NAME_.144

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.146:              ; @OBJC_METH_VAR_NAME_.146
	.asciz	"superview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.147
_OBJC_SELECTOR_REFERENCES_.147:
	.quad	l_OBJC_METH_VAR_NAME_.146

	.section	__TEXT,__cstring,cstring_literals
l_.str.148:                             ; @.str.148
	.asciz	"SBIconListView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.149:              ; @OBJC_METH_VAR_NAME_.149
	.asciz	"allowsLabelArea"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.150
_OBJC_SELECTOR_REFERENCES_.150:
	.quad	l_OBJC_METH_VAR_NAME_.149

	.section	__TEXT,__cstring,cstring_literals
l_.str.151:                             ; @.str.151
	.asciz	"SBIconController"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.152:              ; @OBJC_METH_VAR_NAME_.152
	.asciz	"iconManager"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.153
_OBJC_SELECTOR_REFERENCES_.153:
	.quad	l_OBJC_METH_VAR_NAME_.152

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.154:              ; @OBJC_METH_VAR_NAME_.154
	.asciz	"isEditing"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.155
_OBJC_SELECTOR_REFERENCES_.155:
	.quad	l_OBJC_METH_VAR_NAME_.154

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.156:              ; @OBJC_METH_VAR_NAME_.156
	.asciz	"shadowRadius"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.157
_OBJC_SELECTOR_REFERENCES_.157:
	.quad	l_OBJC_METH_VAR_NAME_.156

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.158"
_OBJC_CLASSLIST_REFERENCES_$_.158:
	.quad	_OBJC_CLASS_$_UIBezierPath

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.159:              ; @OBJC_METH_VAR_NAME_.159
	.asciz	"iconImageCornerRadius"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.160
_OBJC_SELECTOR_REFERENCES_.160:
	.quad	l_OBJC_METH_VAR_NAME_.159

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.161:              ; @OBJC_METH_VAR_NAME_.161
	.asciz	"bezierPathWithRoundedRect:cornerRadius:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.162
_OBJC_SELECTOR_REFERENCES_.162:
	.quad	l_OBJC_METH_VAR_NAME_.161

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.163:              ; @OBJC_METH_VAR_NAME_.163
	.asciz	"CGPath"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.164
_OBJC_SELECTOR_REFERENCES_.164:
	.quad	l_OBJC_METH_VAR_NAME_.163

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.165:              ; @OBJC_METH_VAR_NAME_.165
	.asciz	"setShadowPath:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.166
_OBJC_SELECTOR_REFERENCES_.166:
	.quad	l_OBJC_METH_VAR_NAME_.165

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.167:              ; @OBJC_METH_VAR_NAME_.167
	.asciz	"application"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.168
_OBJC_SELECTOR_REFERENCES_.168:
	.quad	l_OBJC_METH_VAR_NAME_.167

	.section	__TEXT,__cstring,cstring_literals
l_.str.169:                             ; @.str.169
	.asciz	"SBBookmarkIcon"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.170:              ; @OBJC_METH_VAR_NAME_.170
	.asciz	"setMasksToBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.171
_OBJC_SELECTOR_REFERENCES_.171:
	.quad	l_OBJC_METH_VAR_NAME_.170

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.172:              ; @OBJC_METH_VAR_NAME_.172
	.asciz	"setShadowOpacity:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.173
_OBJC_SELECTOR_REFERENCES_.173:
	.quad	l_OBJC_METH_VAR_NAME_.172

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.174:              ; @OBJC_METH_VAR_NAME_.174
	.asciz	"setShadowRadius:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.175
_OBJC_SELECTOR_REFERENCES_.175:
	.quad	l_OBJC_METH_VAR_NAME_.174

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.176"
_OBJC_CLASSLIST_REFERENCES_$_.176:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.177:              ; @OBJC_METH_VAR_NAME_.177
	.asciz	"blackColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.178
_OBJC_SELECTOR_REFERENCES_.178:
	.quad	l_OBJC_METH_VAR_NAME_.177

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.179:              ; @OBJC_METH_VAR_NAME_.179
	.asciz	"CGColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.180
_OBJC_SELECTOR_REFERENCES_.180:
	.quad	l_OBJC_METH_VAR_NAME_.179

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.181:              ; @OBJC_METH_VAR_NAME_.181
	.asciz	"setShadowColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.182
_OBJC_SELECTOR_REFERENCES_.182:
	.quad	l_OBJC_METH_VAR_NAME_.181

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.183:              ; @OBJC_METH_VAR_NAME_.183
	.asciz	"setDrawsAsynchronously:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.184
_OBJC_SELECTOR_REFERENCES_.184:
	.quad	l_OBJC_METH_VAR_NAME_.183

	.section	__TEXT,__cstring,cstring_literals
l_.str.185:                             ; @.str.185
	.asciz	"SBSApplicationShortcutItem"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.186:              ; @OBJC_METH_VAR_NAME_.186
	.asciz	"setLocalizedTitle:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.187
_OBJC_SELECTOR_REFERENCES_.187:
	.quad	l_OBJC_METH_VAR_NAME_.186

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.188:              ; @OBJC_METH_VAR_NAME_.188
	.asciz	"setType:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.189
_OBJC_SELECTOR_REFERENCES_.189:
	.quad	l_OBJC_METH_VAR_NAME_.188

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.190"
_OBJC_CLASSLIST_REFERENCES_$_.190:
	.quad	_OBJC_CLASS_$_UIImage

	.section	__TEXT,__cstring,cstring_literals
l_.str.192:                             ; @.str.192
	.asciz	"gear"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.193
l__unnamed_cfstring_.193:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.192
	.quad	4                               ; 0x4

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.194:              ; @OBJC_METH_VAR_NAME_.194
	.asciz	"systemImageNamed:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.195
_OBJC_SELECTOR_REFERENCES_.195:
	.quad	l_OBJC_METH_VAR_NAME_.194

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.196:              ; @OBJC_METH_VAR_NAME_.196
	.asciz	"labelColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.197
_OBJC_SELECTOR_REFERENCES_.197:
	.quad	l_OBJC_METH_VAR_NAME_.196

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.198:              ; @OBJC_METH_VAR_NAME_.198
	.asciz	"imageWithTintColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.199
_OBJC_SELECTOR_REFERENCES_.199:
	.quad	l_OBJC_METH_VAR_NAME_.198

	.section	__TEXT,__cstring,cstring_literals
l_.str.200:                             ; @.str.200
	.asciz	"SBSApplicationShortcutCustomImageIcon"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.201:              ; @OBJC_METH_VAR_NAME_.201
	.asciz	"initWithImagePNGData:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.202
_OBJC_SELECTOR_REFERENCES_.202:
	.quad	l_OBJC_METH_VAR_NAME_.201

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.203:              ; @OBJC_METH_VAR_NAME_.203
	.asciz	"setIcon:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.204
_OBJC_SELECTOR_REFERENCES_.204:
	.quad	l_OBJC_METH_VAR_NAME_.203

	.section	__TEXT,__cstring,cstring_literals
l_.str.206:                             ; @.str.206
	.asciz	"hide3DTouchActions"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.207
l__unnamed_cfstring_.207:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.206
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.208:              ; @OBJC_METH_VAR_NAME_.208
	.asciz	"mutableCopy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.209
_OBJC_SELECTOR_REFERENCES_.209:
	.quad	l_OBJC_METH_VAR_NAME_.208

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.210"
_OBJC_CLASSLIST_REFERENCES_$_.210:
	.quad	_OBJC_CLASS_$_NSMutableArray

	.section	__TEXT,__cstring,cstring_literals
l_.str.212:                             ; @.str.212
	.asciz	"Edit Layout"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.213
l__unnamed_cfstring_.213:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.212
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.215:                             ; @.str.215
	.asciz	"me.lau.atria.edit.hs"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.216
l__unnamed_cfstring_.216:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.215
	.quad	20                              ; 0x14

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.217:              ; @OBJC_METH_VAR_NAME_.217
	.asciz	"addObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.218
_OBJC_SELECTOR_REFERENCES_.218:
	.quad	l_OBJC_METH_VAR_NAME_.217

	.section	__TEXT,__cstring,cstring_literals
l_.str.220:                             ; @.str.220
	.asciz	"Edit Page Dots"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.221
l__unnamed_cfstring_.221:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.220
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.223:                             ; @.str.223
	.asciz	"me.lau.atria.edit.pagedot"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.224
l__unnamed_cfstring_.224:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.223
	.quad	25                              ; 0x19

	.section	__TEXT,__cstring,cstring_literals
l_.str.226:                             ; @.str.226
	.asciz	"Edit Page Labels"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.227
l__unnamed_cfstring_.227:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.226
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.229:                             ; @.str.229
	.asciz	"me.lau.atria.edit.label"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.230
l__unnamed_cfstring_.230:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.229
	.quad	23                              ; 0x17

	.section	__TEXT,__cstring,cstring_literals
l_.str.232:                             ; @.str.232
	.asciz	"showBackground"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.233
l__unnamed_cfstring_.233:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.232
	.quad	14                              ; 0xe

	.section	__TEXT,__cstring,cstring_literals
l_.str.235:                             ; @.str.235
	.asciz	"Edit Background Blur"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.236
l__unnamed_cfstring_.236:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.235
	.quad	20                              ; 0x14

	.section	__TEXT,__cstring,cstring_literals
l_.str.238:                             ; @.str.238
	.asciz	"me.lau.atria.edit.blur"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.239
l__unnamed_cfstring_.239:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.238
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.241:                             ; @.str.241
	.asciz	"Edit Dock"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.242
l__unnamed_cfstring_.242:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.241
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.244:                             ; @.str.244
	.asciz	"me.lau.atria.edit.dock"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.245
l__unnamed_cfstring_.245:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.244
	.quad	22                              ; 0x16

	.section	__TEXT,__cstring,cstring_literals
l_.str.247:                             ; @.str.247
	.asciz	"me.lau.atria.edit."

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.248
l__unnamed_cfstring_.248:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.247
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.249:              ; @OBJC_METH_VAR_NAME_.249
	.asciz	"type"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.250
_OBJC_SELECTOR_REFERENCES_.250:
	.quad	l_OBJC_METH_VAR_NAME_.249

	.section	__TEXT,__cstring,cstring_literals
l_.str.252:                             ; @.str.252
	.space	1

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.253
l__unnamed_cfstring_.253:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.252
	.quad	0                               ; 0x0

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.254:              ; @OBJC_METH_VAR_NAME_.254
	.asciz	"stringByReplacingOccurrencesOfString:withString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.255
_OBJC_SELECTOR_REFERENCES_.255:
	.quad	l_OBJC_METH_VAR_NAME_.254

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.256"
_OBJC_CLASSLIST_REFERENCES_$_.256:
	.quad	_OBJC_CLASS_$_ARIEditManager

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.257:              ; @OBJC_METH_VAR_NAME_.257
	.asciz	"toggleEditView:withTargetLocation:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.258
_OBJC_SELECTOR_REFERENCES_.258:
	.quad	l_OBJC_METH_VAR_NAME_.257

	.section	__TEXT,__cstring,cstring_literals
l_.str.260:                             ; @.str.260
	.asciz	"hideFolderIconBG"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.261
l__unnamed_cfstring_.261:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.260
	.quad	16                              ; 0x10

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.262"
_OBJC_CLASSLIST_REFERENCES_$_.262:
	.quad	_OBJC_CLASS_$_UIView

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.263"
_OBJC_CLASSLIST_REFERENCES_$_.263:
	.quad	_OBJC_CLASS_$_NSPredicate

	.section	__TEXT,__cstring,cstring_literals
l_.str.264:                             ; @.str.264
	.asciz	"B24@?0@8@\"NSDictionary\"16"

	.private_extern	"___block_descriptor_32_e25_B24?08\"NSDictionary\"16l" ; @"__block_descriptor_32_e25_B24\01?0\018\01\22NSDictionary\2216l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e25_B24?08\"NSDictionary\"16l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e25_B24?08\"NSDictionary\"16l"
	.p2align	3, 0x0
"___block_descriptor_32_e25_B24?08\"NSDictionary\"16l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.264
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	____ZL129_logos_method$ShortcutProvider17$SBHIconViewApplicationShortcutsContextMenuProvider$effectiveApplicationShortcutItemsForIconView$P50SBHIconViewApplicationShortcutsContextMenuProviderP13objc_selectorP10SBIconView_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e25_B24?08\"NSDictionary\"16l"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.265:              ; @OBJC_METH_VAR_NAME_.265
	.asciz	"hasPrefix:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.266
_OBJC_SELECTOR_REFERENCES_.266:
	.quad	l_OBJC_METH_VAR_NAME_.265

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.267:              ; @OBJC_METH_VAR_NAME_.267
	.asciz	"predicateWithBlock:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.268
_OBJC_SELECTOR_REFERENCES_.268:
	.quad	l_OBJC_METH_VAR_NAME_.267

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.269:              ; @OBJC_METH_VAR_NAME_.269
	.asciz	"filteredArrayUsingPredicate:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.270
_OBJC_SELECTOR_REFERENCES_.270:
	.quad	l_OBJC_METH_VAR_NAME_.269

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.271:              ; @OBJC_METH_VAR_NAME_.271
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.272
_OBJC_SELECTOR_REFERENCES_.272:
	.quad	l_OBJC_METH_VAR_NAME_.271

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.273"
_OBJC_CLASSLIST_REFERENCES_$_.273:
	.quad	_OBJC_CLASS_$_NSMutableSet

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.274:              ; @OBJC_METH_VAR_NAME_.274
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.275
_OBJC_SELECTOR_REFERENCES_.275:
	.quad	l_OBJC_METH_VAR_NAME_.274

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.276:              ; @OBJC_METH_VAR_NAME_.276
	.asciz	"containsObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.277
_OBJC_SELECTOR_REFERENCES_.277:
	.quad	l_OBJC_METH_VAR_NAME_.276

	.section	__TEXT,__cstring,cstring_literals
l_.str.278:                             ; @.str.278
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_40_ea8_32s_e5_v8?0l" ; @"__block_descriptor_40_ea8_32s_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_40_ea8_32s_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_40_ea8_32s_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_40_ea8_32s_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	40                              ; 0x28
	.quad	___copy_helper_block_ea8_32s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_ea8_32s@AUTH(ia,0,addr)
	.quad	l_.str.278
	.quad	256                             ; 0x100

	.section	__DATA,__rl_ctors,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_tweak_name
	.quad	__ZL24_logosLocalCtor_eb899c71iPPcS0_
	.no_dead_strip	__ZL60_logos_property$_ungrouped$SBIconView$_atriaLastIconListViewP10SBIconViewP13objc_selector
	.no_dead_strip	__ZL63_logos_property$_ungrouped$SBIconView$set_atriaLastIconListViewP10SBIconViewP13objc_selectorP14SBIconListView
	.section	__DATA,__objc_imageinfo,regular,no_dead_strip
L_OBJC_IMAGE_INFO:
	.long	0
	.long	80

	.section	__TEXT,__cstring,cstring_literals
l_rl_tweak_name:
	.asciz	"Atria"
.subsections_via_symbols
