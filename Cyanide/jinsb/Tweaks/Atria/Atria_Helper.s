	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
                                        ; Start of file scope inline assembly


                                        ; End of file scope inline assembly
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL24_logosLocalCtor_b2edea14iPPcS0_
__ZL24_logosLocalCtor_b2edea14iPPcS0_:  ; @_ZL24_logosLocalCtor_b2edea14iPPcS0_
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception0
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
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.5@PAGE
Lloh5:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.5@PAGEOFF]
Ltmp0:
	bl	_objc_msgSend
Ltmp1:
; %bb.1:
	cbz	w0, LBB0_34
; %bb.2:
Ltmp2:
Lloh6:
	adrp	x8, l_.str.9@PAGE
Lloh7:
	add	x8, x8, l_.str.9@PAGEOFF
	str	x8, [sp]
Lloh8:
	adrp	x0, l__unnamed_cfstring_.8@PAGE
Lloh9:
	add	x0, x0, l__unnamed_cfstring_.8@PAGEOFF
	bl	_rl_log
Ltmp3:
; %bb.3:
Ltmp4:
Lloh10:
	adrp	x0, l_.str.10@PAGE
Lloh11:
	add	x0, x0, l_.str.10@PAGEOFF
	bl	_rl_getClass
Ltmp5:
; %bb.4:
	mov	x23, x0
Lloh12:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.12@PAGE
Lloh13:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.12@PAGEOFF]
Ltmp6:
Lloh14:
	adrp	x3, __ZL54_logos_orig$_ungrouped$SBIconController$viewDidAppear$@PAGE
Lloh15:
	add	x3, x3, __ZL54_logos_orig$_ungrouped$SBIconController$viewDidAppear$@PAGEOFF
	adrp	x16, __ZL56_logos_method$_ungrouped$SBIconController$viewDidAppear$P16SBIconControllerP13objc_selectorb@PAGE
	add	x16, x16, __ZL56_logos_method$_ungrouped$SBIconController$viewDidAppear$P16SBIconControllerP13objc_selectorb@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x1, x21
	bl	_MSHookMessageEx
Ltmp7:
; %bb.5:
Lloh16:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.14@PAGE
Lloh17:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.14@PAGEOFF]
Ltmp8:
Lloh18:
	adrp	x3, __ZL57_logos_orig$_ungrouped$SBIconController$viewDidDisappear$@PAGE
Lloh19:
	add	x3, x3, __ZL57_logos_orig$_ungrouped$SBIconController$viewDidDisappear$@PAGEOFF
	adrp	x16, __ZL59_logos_method$_ungrouped$SBIconController$viewDidDisappear$P16SBIconControllerP13objc_selectorb@PAGE
	add	x16, x16, __ZL59_logos_method$_ungrouped$SBIconController$viewDidDisappear$P16SBIconControllerP13objc_selectorb@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x23
	mov	x1, x20
	bl	_MSHookMessageEx
Ltmp9:
; %bb.6:
Lloh20:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.16@PAGE
Lloh21:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.16@PAGEOFF]
Ltmp10:
Lloh22:
	adrp	x3, __ZL91_logos_orig$_ungrouped$SBIconController$viewWillTransitionToSize$withTransitionCoordinator$@PAGE
Lloh23:
	add	x3, x3, __ZL91_logos_orig$_ungrouped$SBIconController$viewWillTransitionToSize$withTransitionCoordinator$@PAGEOFF
	adrp	x16, __ZL93_logos_method$_ungrouped$SBIconController$viewWillTransitionToSize$withTransitionCoordinator$P16SBIconControllerP13objc_selector6CGSizeP11objc_object@PAGE
	add	x16, x16, __ZL93_logos_method$_ungrouped$SBIconController$viewWillTransitionToSize$withTransitionCoordinator$P16SBIconControllerP13objc_selector6CGSizeP11objc_object@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x23
	mov	x1, x22
	bl	_MSHookMessageEx
Ltmp11:
; %bb.7:
Ltmp13:
Lloh24:
	adrp	x0, l_.str.17@PAGE
Lloh25:
	add	x0, x0, l_.str.17@PAGEOFF
	bl	_rl_getClass
Ltmp14:
; %bb.8:
Lloh26:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.19@PAGE
Lloh27:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.19@PAGEOFF]
Ltmp15:
Lloh28:
	adrp	x3, __ZL54_logos_orig$_ungrouped$SBMainSwitcherWindow$setHidden$@PAGE
Lloh29:
	add	x3, x3, __ZL54_logos_orig$_ungrouped$SBMainSwitcherWindow$setHidden$@PAGEOFF
	adrp	x16, __ZL56_logos_method$_ungrouped$SBMainSwitcherWindow$setHidden$P20SBMainSwitcherWindowP13objc_selectorb@PAGE
	add	x16, x16, __ZL56_logos_method$_ungrouped$SBMainSwitcherWindow$setHidden$P20SBMainSwitcherWindowP13objc_selectorb@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp16:
; %bb.9:
Ltmp18:
Lloh30:
	adrp	x0, l_.str.20@PAGE
Lloh31:
	add	x0, x0, l_.str.20@PAGEOFF
	bl	_rl_getClass
Ltmp19:
; %bb.10:
Lloh32:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.22@PAGE
Lloh33:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.22@PAGEOFF]
Ltmp20:
Lloh34:
	adrp	x3, __ZL69_logos_orig$_ungrouped$SBIconScrollView$scrollRectToVisible$animated$@PAGE
Lloh35:
	add	x3, x3, __ZL69_logos_orig$_ungrouped$SBIconScrollView$scrollRectToVisible$animated$@PAGEOFF
	adrp	x16, __ZL71_logos_method$_ungrouped$SBIconScrollView$scrollRectToVisible$animated$P16SBIconScrollViewP13objc_selector6CGRectb@PAGE
	add	x16, x16, __ZL71_logos_method$_ungrouped$SBIconScrollView$scrollRectToVisible$animated$P16SBIconScrollViewP13objc_selector6CGRectb@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp21:
; %bb.11:
Ltmp23:
Lloh36:
	adrp	x0, l_.str.23@PAGE
Lloh37:
	add	x0, x0, l_.str.23@PAGEOFF
	bl	_rl_getClass
Ltmp24:
; %bb.12:
Lloh38:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.25@PAGE
Lloh39:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.25@PAGEOFF]
Ltmp25:
Lloh40:
	adrp	x3, __ZL65_logos_orig$_ungrouped$SpringBoard$applicationDidFinishLaunching$@PAGE
Lloh41:
	add	x3, x3, __ZL65_logos_orig$_ungrouped$SpringBoard$applicationDidFinishLaunching$@PAGEOFF
	adrp	x16, __ZL67_logos_method$_ungrouped$SpringBoard$applicationDidFinishLaunching$P11SpringBoardP13objc_selectorP11objc_object@PAGE
	add	x16, x16, __ZL67_logos_method$_ungrouped$SpringBoard$applicationDidFinishLaunching$P11SpringBoardP13objc_selectorP11objc_object@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp26:
; %bb.13:
Ltmp28:
Lloh42:
	adrp	x0, l_.str.10@PAGE
Lloh43:
	add	x0, x0, l_.str.10@PAGEOFF
	bl	_rl_getClass
Ltmp29:
; %bb.14:
	mov	x23, x0
Lloh44:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.26@PAGE
Lloh45:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.26@PAGEOFF]
Ltmp30:
	bl	_objc_opt_class
Ltmp31:
; %bb.15:
	mov	x2, x0
Lloh46:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh47:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
Ltmp32:
	mov	x0, x23
	bl	_objc_msgSend
Ltmp33:
; %bb.16:
	tbnz	w0, #0, LBB0_21
; %bb.17:
Ltmp34:
Lloh48:
	adrp	x0, l_.str.29@PAGE
Lloh49:
	add	x0, x0, l_.str.29@PAGEOFF
	bl	_rl_getClass
Ltmp35:
; %bb.18:
Ltmp36:
	mov	x23, x0
Lloh50:
	adrp	x3, __ZL71_logos_orig$HomeScreenCallbacks17$SBRootFolderController$viewDidAppear$@PAGE
Lloh51:
	add	x3, x3, __ZL71_logos_orig$HomeScreenCallbacks17$SBRootFolderController$viewDidAppear$@PAGEOFF
	adrp	x16, __ZL73_logos_method$HomeScreenCallbacks17$SBRootFolderController$viewDidAppear$P22SBRootFolderControllerP13objc_selectorb@PAGE
	add	x16, x16, __ZL73_logos_method$HomeScreenCallbacks17$SBRootFolderController$viewDidAppear$P22SBRootFolderControllerP13objc_selectorb@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x1, x21
	bl	_MSHookMessageEx
Ltmp37:
; %bb.19:
Ltmp38:
Lloh52:
	adrp	x3, __ZL74_logos_orig$HomeScreenCallbacks17$SBRootFolderController$viewDidDisappear$@PAGE
Lloh53:
	add	x3, x3, __ZL74_logos_orig$HomeScreenCallbacks17$SBRootFolderController$viewDidDisappear$@PAGEOFF
	adrp	x16, __ZL76_logos_method$HomeScreenCallbacks17$SBRootFolderController$viewDidDisappear$P22SBRootFolderControllerP13objc_selectorb@PAGE
	add	x16, x16, __ZL76_logos_method$HomeScreenCallbacks17$SBRootFolderController$viewDidDisappear$P22SBRootFolderControllerP13objc_selectorb@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x23
	mov	x1, x20
	bl	_MSHookMessageEx
Ltmp39:
; %bb.20:
Ltmp40:
Lloh54:
	adrp	x3, __ZL108_logos_orig$HomeScreenCallbacks17$SBRootFolderController$viewWillTransitionToSize$withTransitionCoordinator$@PAGE
Lloh55:
	add	x3, x3, __ZL108_logos_orig$HomeScreenCallbacks17$SBRootFolderController$viewWillTransitionToSize$withTransitionCoordinator$@PAGEOFF
	adrp	x16, __ZL110_logos_method$HomeScreenCallbacks17$SBRootFolderController$viewWillTransitionToSize$withTransitionCoordinator$P22SBRootFolderControllerP13objc_selector6CGSizeP11objc_object@PAGE
	add	x16, x16, __ZL110_logos_method$HomeScreenCallbacks17$SBRootFolderController$viewWillTransitionToSize$withTransitionCoordinator$P22SBRootFolderControllerP13objc_selector6CGSizeP11objc_object@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x23
	mov	x1, x22
	bl	_MSHookMessageEx
Ltmp41:
LBB0_21:
Lloh56:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.31@PAGE
Lloh57:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.31@PAGEOFF]
Ltmp43:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp44:
; %bb.22:
	cbz	w0, LBB0_26
; %bb.23:
Ltmp46:
Lloh58:
	adrp	x0, l_.str.32@PAGE
Lloh59:
	add	x0, x0, l_.str.32@PAGEOFF
	bl	_rl_getClass
Ltmp47:
; %bb.24:
	mov	x21, x0
Lloh60:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.34@PAGE
Lloh61:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
Ltmp48:
Lloh62:
	adrp	x3, __ZL66_logos_orig$TodayViewFixiPad$SBTodayViewController$viewWillAppear$@PAGE
Lloh63:
	add	x3, x3, __ZL66_logos_orig$TodayViewFixiPad$SBTodayViewController$viewWillAppear$@PAGEOFF
	adrp	x16, __ZL68_logos_method$TodayViewFixiPad$SBTodayViewController$viewWillAppear$P21SBTodayViewControllerP13objc_selectorb@PAGE
	add	x16, x16, __ZL68_logos_method$TodayViewFixiPad$SBTodayViewController$viewWillAppear$P21SBTodayViewControllerP13objc_selectorb@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp49:
; %bb.25:
Ltmp50:
Lloh64:
	adrp	x3, __ZL68_logos_orig$TodayViewFixiPad$SBTodayViewController$viewDidDisappear$@PAGE
Lloh65:
	add	x3, x3, __ZL68_logos_orig$TodayViewFixiPad$SBTodayViewController$viewDidDisappear$@PAGEOFF
	adrp	x16, __ZL70_logos_method$TodayViewFixiPad$SBTodayViewController$viewDidDisappear$P21SBTodayViewControllerP13objc_selectorb@PAGE
	add	x16, x16, __ZL70_logos_method$TodayViewFixiPad$SBTodayViewController$viewDidDisappear$P21SBTodayViewControllerP13objc_selectorb@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x21
	mov	x1, x20
	bl	_MSHookMessageEx
Ltmp51:
LBB0_26:
Lloh66:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.38@PAGE
Lloh67:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.38@PAGEOFF]
Lloh68:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.40@PAGE
Lloh69:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.40@PAGEOFF]
Ltmp53:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp54:
; %bb.27:
	mov	x21, x0
Lloh70:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh71:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
Ltmp55:
Lloh72:
	adrp	x2, l__unnamed_cfstring_.37@PAGE
Lloh73:
	add	x2, x2, l__unnamed_cfstring_.37@PAGEOFF
	bl	_objc_msgSend
Ltmp56:
; %bb.28:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
	cbz	w20, LBB0_34
; %bb.29:
Lloh74:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.44@PAGE
Lloh75:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.44@PAGEOFF]
Ltmp58:
Lloh76:
	adrp	x0, l__unnamed_cfstring_.37@PAGE
Lloh77:
	add	x0, x0, l__unnamed_cfstring_.37@PAGEOFF
	bl	_objc_msgSend
Ltmp59:
; %bb.30:
Ltmp60:
	mov	w1, #2                          ; =0x2
	bl	_dlopen
Ltmp61:
; %bb.31:
Ltmp63:
Lloh78:
	adrp	x0, l_.str.45@PAGE
Lloh79:
	add	x0, x0, l_.str.45@PAGEOFF
	bl	_rl_getClass
Ltmp64:
; %bb.32:
	mov	x20, x0
Lloh80:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh81:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
Ltmp65:
Lloh82:
	adrp	x3, __ZL66_logos_orig$ZenithFix$SBIconListModel$insertIcons$atIndex$options$@PAGE
Lloh83:
	add	x3, x3, __ZL66_logos_orig$ZenithFix$SBIconListModel$insertIcons$atIndex$options$@PAGEOFF
	adrp	x16, __ZL68_logos_method$ZenithFix$SBIconListModel$insertIcons$atIndex$options$P15SBIconListModelP13objc_selectorP11objc_objectmm@PAGE
	add	x16, x16, __ZL68_logos_method$ZenithFix$SBIconListModel$insertIcons$atIndex$options$P15SBIconListModelP13objc_selectorP11objc_objectmm@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp66:
; %bb.33:
Lloh84:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.49@PAGE
Lloh85:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.49@PAGEOFF]
Ltmp67:
Lloh86:
	adrp	x3, __ZL57_logos_orig$ZenithFix$SBIconListModel$insertIcon$atIndex$@PAGE
Lloh87:
	add	x3, x3, __ZL57_logos_orig$ZenithFix$SBIconListModel$insertIcon$atIndex$@PAGEOFF
	adrp	x16, __ZL59_logos_method$ZenithFix$SBIconListModel$insertIcon$atIndex$P15SBIconListModelP13objc_selectorP11objc_objectm@PAGE
	add	x16, x16, __ZL59_logos_method$ZenithFix$SBIconListModel$insertIcon$atIndex$P15SBIconListModelP13objc_selectorP11objc_objectm@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x20
	bl	_MSHookMessageEx
Ltmp68:
LBB0_34:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp170
	brk	#0xc471
Ltmp170:
	b	_objc_release
LBB0_35:
Ltmp57:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
	b	LBB0_46
LBB0_36:
Ltmp69:
	b	LBB0_45
LBB0_37:
Ltmp52:
	b	LBB0_45
LBB0_38:
Ltmp62:
	b	LBB0_45
LBB0_39:
Ltmp42:
	b	LBB0_45
LBB0_40:
Ltmp27:
	b	LBB0_45
LBB0_41:
Ltmp22:
	b	LBB0_45
LBB0_42:
Ltmp17:
	b	LBB0_45
LBB0_43:
Ltmp12:
	b	LBB0_45
LBB0_44:
Ltmp45:
LBB0_45:
	mov	x20, x0
LBB0_46:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh4, Lloh5
	.loh AdrpLdr	Lloh2, Lloh3
	.loh AdrpAdrp	Lloh0, Lloh2
	.loh AdrpLdr	Lloh0, Lloh1
	.loh AdrpAdd	Lloh8, Lloh9
	.loh AdrpAdd	Lloh6, Lloh7
	.loh AdrpAdd	Lloh10, Lloh11
	.loh AdrpAdd	Lloh14, Lloh15
	.loh AdrpLdr	Lloh12, Lloh13
	.loh AdrpAdd	Lloh18, Lloh19
	.loh AdrpLdr	Lloh16, Lloh17
	.loh AdrpAdd	Lloh22, Lloh23
	.loh AdrpLdr	Lloh20, Lloh21
	.loh AdrpAdd	Lloh24, Lloh25
	.loh AdrpAdd	Lloh28, Lloh29
	.loh AdrpLdr	Lloh26, Lloh27
	.loh AdrpAdd	Lloh30, Lloh31
	.loh AdrpAdd	Lloh34, Lloh35
	.loh AdrpLdr	Lloh32, Lloh33
	.loh AdrpAdd	Lloh36, Lloh37
	.loh AdrpAdd	Lloh40, Lloh41
	.loh AdrpLdr	Lloh38, Lloh39
	.loh AdrpAdd	Lloh42, Lloh43
	.loh AdrpLdr	Lloh44, Lloh45
	.loh AdrpLdr	Lloh46, Lloh47
	.loh AdrpAdd	Lloh48, Lloh49
	.loh AdrpAdd	Lloh50, Lloh51
	.loh AdrpAdd	Lloh52, Lloh53
	.loh AdrpAdd	Lloh54, Lloh55
	.loh AdrpLdr	Lloh56, Lloh57
	.loh AdrpAdd	Lloh58, Lloh59
	.loh AdrpAdd	Lloh62, Lloh63
	.loh AdrpLdr	Lloh60, Lloh61
	.loh AdrpAdd	Lloh64, Lloh65
	.loh AdrpLdr	Lloh68, Lloh69
	.loh AdrpAdrp	Lloh66, Lloh68
	.loh AdrpLdr	Lloh66, Lloh67
	.loh AdrpAdd	Lloh72, Lloh73
	.loh AdrpLdr	Lloh70, Lloh71
	.loh AdrpAdd	Lloh76, Lloh77
	.loh AdrpLdr	Lloh74, Lloh75
	.loh AdrpAdd	Lloh78, Lloh79
	.loh AdrpAdd	Lloh82, Lloh83
	.loh AdrpLdr	Lloh80, Lloh81
	.loh AdrpAdd	Lloh86, Lloh87
	.loh AdrpLdr	Lloh84, Lloh85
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
	.uleb128 Ltmp45-Lfunc_begin0            ;     jumps to Ltmp45
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp4-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Ltmp11-Ltmp4                   ;   Call between Ltmp4 and Ltmp11
	.uleb128 Ltmp12-Lfunc_begin0            ;     jumps to Ltmp12
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp13-Lfunc_begin0            ; >> Call Site 4 <<
	.uleb128 Ltmp16-Ltmp13                  ;   Call between Ltmp13 and Ltmp16
	.uleb128 Ltmp17-Lfunc_begin0            ;     jumps to Ltmp17
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp18-Lfunc_begin0            ; >> Call Site 5 <<
	.uleb128 Ltmp21-Ltmp18                  ;   Call between Ltmp18 and Ltmp21
	.uleb128 Ltmp22-Lfunc_begin0            ;     jumps to Ltmp22
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp23-Lfunc_begin0            ; >> Call Site 6 <<
	.uleb128 Ltmp26-Ltmp23                  ;   Call between Ltmp23 and Ltmp26
	.uleb128 Ltmp27-Lfunc_begin0            ;     jumps to Ltmp27
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp28-Lfunc_begin0            ; >> Call Site 7 <<
	.uleb128 Ltmp33-Ltmp28                  ;   Call between Ltmp28 and Ltmp33
	.uleb128 Ltmp45-Lfunc_begin0            ;     jumps to Ltmp45
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp34-Lfunc_begin0            ; >> Call Site 8 <<
	.uleb128 Ltmp41-Ltmp34                  ;   Call between Ltmp34 and Ltmp41
	.uleb128 Ltmp42-Lfunc_begin0            ;     jumps to Ltmp42
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp43-Lfunc_begin0            ; >> Call Site 9 <<
	.uleb128 Ltmp44-Ltmp43                  ;   Call between Ltmp43 and Ltmp44
	.uleb128 Ltmp45-Lfunc_begin0            ;     jumps to Ltmp45
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp46-Lfunc_begin0            ; >> Call Site 10 <<
	.uleb128 Ltmp51-Ltmp46                  ;   Call between Ltmp46 and Ltmp51
	.uleb128 Ltmp52-Lfunc_begin0            ;     jumps to Ltmp52
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp53-Lfunc_begin0            ; >> Call Site 11 <<
	.uleb128 Ltmp54-Ltmp53                  ;   Call between Ltmp53 and Ltmp54
	.uleb128 Ltmp62-Lfunc_begin0            ;     jumps to Ltmp62
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp55-Lfunc_begin0            ; >> Call Site 12 <<
	.uleb128 Ltmp56-Ltmp55                  ;   Call between Ltmp55 and Ltmp56
	.uleb128 Ltmp57-Lfunc_begin0            ;     jumps to Ltmp57
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp56-Lfunc_begin0            ; >> Call Site 13 <<
	.uleb128 Ltmp58-Ltmp56                  ;   Call between Ltmp56 and Ltmp58
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp58-Lfunc_begin0            ; >> Call Site 14 <<
	.uleb128 Ltmp61-Ltmp58                  ;   Call between Ltmp58 and Ltmp61
	.uleb128 Ltmp62-Lfunc_begin0            ;     jumps to Ltmp62
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp63-Lfunc_begin0            ; >> Call Site 15 <<
	.uleb128 Ltmp68-Ltmp63                  ;   Call between Ltmp63 and Ltmp68
	.uleb128 Ltmp69-Lfunc_begin0            ;     jumps to Ltmp69
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp68-Lfunc_begin0            ; >> Call Site 16 <<
	.uleb128 Lfunc_end0-Ltmp68              ;   Call between Ltmp68 and Lfunc_end0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL56_logos_method$_ungrouped$SBIconController$viewDidAppear$P16SBIconControllerP13objc_selectorb
__ZL56_logos_method$_ungrouped$SBIconController$viewDidAppear$P16SBIconControllerP13objc_selectorb: ; @"_ZL56_logos_method$_ungrouped$SBIconController$viewDidAppear$P16SBIconControllerP13objc_selectorb"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh88:
	adrp	x8, __ZL54_logos_orig$_ungrouped$SBIconController$viewDidAppear$@PAGE
Lloh89:
	ldr	x8, [x8, __ZL54_logos_orig$_ungrouped$SBIconController$viewDidAppear$@PAGEOFF]
	blraaz	x8
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp171
	brk	#0xc471
Ltmp171:
	b	__ZL22ARIHomeScreenDidAppearv
	.loh AdrpLdr	Lloh88, Lloh89
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZL59_logos_method$_ungrouped$SBIconController$viewDidDisappear$P16SBIconControllerP13objc_selectorb
__ZL59_logos_method$_ungrouped$SBIconController$viewDidDisappear$P16SBIconControllerP13objc_selectorb: ; @"_ZL59_logos_method$_ungrouped$SBIconController$viewDidDisappear$P16SBIconControllerP13objc_selectorb"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh90:
	adrp	x8, __ZL57_logos_orig$_ungrouped$SBIconController$viewDidDisappear$@PAGE
Lloh91:
	ldr	x8, [x8, __ZL57_logos_orig$_ungrouped$SBIconController$viewDidDisappear$@PAGEOFF]
	blraaz	x8
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp172
	brk	#0xc471
Ltmp172:
	b	__ZL20ARIHomeScreenDidHidev
	.loh AdrpLdr	Lloh90, Lloh91
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZL93_logos_method$_ungrouped$SBIconController$viewWillTransitionToSize$withTransitionCoordinator$P16SBIconControllerP13objc_selector6CGSizeP11objc_object
__ZL93_logos_method$_ungrouped$SBIconController$viewWillTransitionToSize$withTransitionCoordinator$P16SBIconControllerP13objc_selector6CGSizeP11objc_object: ; @"_ZL93_logos_method$_ungrouped$SBIconController$viewWillTransitionToSize$withTransitionCoordinator$P16SBIconControllerP13objc_selector6CGSizeP11objc_object"
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception1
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
	mov.16b	v8, v1
	mov.16b	v9, v0
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh92:
	adrp	x8, __ZL91_logos_orig$_ungrouped$SBIconController$viewWillTransitionToSize$withTransitionCoordinator$@PAGE
Lloh93:
	ldr	x8, [x8, __ZL91_logos_orig$_ungrouped$SBIconController$viewWillTransitionToSize$withTransitionCoordinator$@PAGEOFF]
Ltmp70:
	mov	x0, x21
	mov	x1, x20
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov	x2, x19
	blraaz	x8
Ltmp71:
; %bb.1:
Ltmp72:
	bl	__ZL20ARIHomeScreenDidHidev
Ltmp73:
; %bb.2:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #64               ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp173
	brk	#0xc471
Ltmp173:
	b	_objc_release
LBB3_3:
Ltmp74:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh92, Lloh93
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
	.uleb128 Ltmp70-Lfunc_begin1            ;   Call between Lfunc_begin1 and Ltmp70
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp70-Lfunc_begin1            ; >> Call Site 2 <<
	.uleb128 Ltmp73-Ltmp70                  ;   Call between Ltmp70 and Ltmp73
	.uleb128 Ltmp74-Lfunc_begin1            ;     jumps to Ltmp74
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp73-Lfunc_begin1            ; >> Call Site 3 <<
	.uleb128 Lfunc_end1-Ltmp73              ;   Call between Ltmp73 and Lfunc_end1
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL56_logos_method$_ungrouped$SBMainSwitcherWindow$setHidden$P20SBMainSwitcherWindowP13objc_selectorb
__ZL56_logos_method$_ungrouped$SBMainSwitcherWindow$setHidden$P20SBMainSwitcherWindowP13objc_selectorb: ; @"_ZL56_logos_method$_ungrouped$SBMainSwitcherWindow$setHidden$P20SBMainSwitcherWindowP13objc_selectorb"
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception2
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
Lloh94:
	adrp	x8, __ZL54_logos_orig$_ungrouped$SBMainSwitcherWindow$setHidden$@PAGE
Lloh95:
	ldr	x8, [x8, __ZL54_logos_orig$_ungrouped$SBMainSwitcherWindow$setHidden$@PAGEOFF]
	blraaz	x8
Lloh96:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.50@PAGE
Lloh97:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.50@PAGEOFF]
Lloh98:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh99:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh100:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh101:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
Ltmp75:
	mov	w2, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp76:
; %bb.1:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp174
	brk	#0xc471
Ltmp174:
	b	_objc_release
LBB4_2:
Ltmp77:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh100, Lloh101
	.loh AdrpLdr	Lloh98, Lloh99
	.loh AdrpAdrp	Lloh96, Lloh98
	.loh AdrpLdr	Lloh96, Lloh97
	.loh AdrpLdr	Lloh94, Lloh95
Lfunc_end2:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table4:
Lexception2:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end2-Lcst_begin2
Lcst_begin2:
	.uleb128 Lfunc_begin2-Lfunc_begin2      ; >> Call Site 1 <<
	.uleb128 Ltmp75-Lfunc_begin2            ;   Call between Lfunc_begin2 and Ltmp75
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp75-Lfunc_begin2            ; >> Call Site 2 <<
	.uleb128 Ltmp76-Ltmp75                  ;   Call between Ltmp75 and Ltmp76
	.uleb128 Ltmp77-Lfunc_begin2            ;     jumps to Ltmp77
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp76-Lfunc_begin2            ; >> Call Site 3 <<
	.uleb128 Lfunc_end2-Ltmp76              ;   Call between Ltmp76 and Lfunc_end2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL71_logos_method$_ungrouped$SBIconScrollView$scrollRectToVisible$animated$P16SBIconScrollViewP13objc_selector6CGRectb
__ZL71_logos_method$_ungrouped$SBIconScrollView$scrollRectToVisible$animated$P16SBIconScrollViewP13objc_selector6CGRectb: ; @"_ZL71_logos_method$_ungrouped$SBIconScrollView$scrollRectToVisible$animated$P16SBIconScrollViewP13objc_selector6CGRectb"
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZL67_logos_method$_ungrouped$SpringBoard$applicationDidFinishLaunching$P11SpringBoardP13objc_selectorP11objc_object
__ZL67_logos_method$_ungrouped$SpringBoard$applicationDidFinishLaunching$P11SpringBoardP13objc_selectorP11objc_object: ; @"_ZL67_logos_method$_ungrouped$SpringBoard$applicationDidFinishLaunching$P11SpringBoardP13objc_selectorP11objc_object"
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception3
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
Lloh102:
	adrp	x8, __ZL65_logos_orig$_ungrouped$SpringBoard$applicationDidFinishLaunching$@PAGE
Lloh103:
	ldr	x8, [x8, __ZL65_logos_orig$_ungrouped$SpringBoard$applicationDidFinishLaunching$@PAGEOFF]
Ltmp78:
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blraaz	x8
Ltmp79:
; %bb.1:
Lloh104:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh105:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh106:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh107:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp80:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp81:
; %bb.2:
	mov	x20, x0
Lloh108:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.125@PAGE
Lloh109:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.125@PAGEOFF]
Ltmp83:
	bl	_objc_msgSend
Ltmp84:
; %bb.3:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp175
	brk	#0xc471
Ltmp175:
	b	_objc_release
LBB6_4:
Ltmp85:
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
	b	LBB6_6
LBB6_5:
Ltmp82:
	mov	x21, x0
LBB6_6:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh102, Lloh103
	.loh AdrpLdr	Lloh106, Lloh107
	.loh AdrpAdrp	Lloh104, Lloh106
	.loh AdrpLdr	Lloh104, Lloh105
	.loh AdrpLdr	Lloh108, Lloh109
Lfunc_end3:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table6:
Lexception3:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end3-Lcst_begin3
Lcst_begin3:
	.uleb128 Lfunc_begin3-Lfunc_begin3      ; >> Call Site 1 <<
	.uleb128 Ltmp78-Lfunc_begin3            ;   Call between Lfunc_begin3 and Ltmp78
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp78-Lfunc_begin3            ; >> Call Site 2 <<
	.uleb128 Ltmp81-Ltmp78                  ;   Call between Ltmp78 and Ltmp81
	.uleb128 Ltmp82-Lfunc_begin3            ;     jumps to Ltmp82
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp83-Lfunc_begin3            ; >> Call Site 3 <<
	.uleb128 Ltmp84-Ltmp83                  ;   Call between Ltmp83 and Ltmp84
	.uleb128 Ltmp85-Lfunc_begin3            ;     jumps to Ltmp85
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp84-Lfunc_begin3            ; >> Call Site 4 <<
	.uleb128 Lfunc_end3-Ltmp84              ;   Call between Ltmp84 and Lfunc_end3
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL73_logos_method$HomeScreenCallbacks17$SBRootFolderController$viewDidAppear$P22SBRootFolderControllerP13objc_selectorb
__ZL73_logos_method$HomeScreenCallbacks17$SBRootFolderController$viewDidAppear$P22SBRootFolderControllerP13objc_selectorb: ; @"_ZL73_logos_method$HomeScreenCallbacks17$SBRootFolderController$viewDidAppear$P22SBRootFolderControllerP13objc_selectorb"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh110:
	adrp	x8, __ZL71_logos_orig$HomeScreenCallbacks17$SBRootFolderController$viewDidAppear$@PAGE
Lloh111:
	ldr	x8, [x8, __ZL71_logos_orig$HomeScreenCallbacks17$SBRootFolderController$viewDidAppear$@PAGEOFF]
	blraaz	x8
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp176
	brk	#0xc471
Ltmp176:
	b	__ZL22ARIHomeScreenDidAppearv
	.loh AdrpLdr	Lloh110, Lloh111
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZL76_logos_method$HomeScreenCallbacks17$SBRootFolderController$viewDidDisappear$P22SBRootFolderControllerP13objc_selectorb
__ZL76_logos_method$HomeScreenCallbacks17$SBRootFolderController$viewDidDisappear$P22SBRootFolderControllerP13objc_selectorb: ; @"_ZL76_logos_method$HomeScreenCallbacks17$SBRootFolderController$viewDidDisappear$P22SBRootFolderControllerP13objc_selectorb"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh112:
	adrp	x8, __ZL74_logos_orig$HomeScreenCallbacks17$SBRootFolderController$viewDidDisappear$@PAGE
Lloh113:
	ldr	x8, [x8, __ZL74_logos_orig$HomeScreenCallbacks17$SBRootFolderController$viewDidDisappear$@PAGEOFF]
	blraaz	x8
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp177
	brk	#0xc471
Ltmp177:
	b	__ZL20ARIHomeScreenDidHidev
	.loh AdrpLdr	Lloh112, Lloh113
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZL110_logos_method$HomeScreenCallbacks17$SBRootFolderController$viewWillTransitionToSize$withTransitionCoordinator$P22SBRootFolderControllerP13objc_selector6CGSizeP11objc_object
__ZL110_logos_method$HomeScreenCallbacks17$SBRootFolderController$viewWillTransitionToSize$withTransitionCoordinator$P22SBRootFolderControllerP13objc_selector6CGSizeP11objc_object: ; @"_ZL110_logos_method$HomeScreenCallbacks17$SBRootFolderController$viewWillTransitionToSize$withTransitionCoordinator$P22SBRootFolderControllerP13objc_selector6CGSizeP11objc_object"
Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception4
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
	mov.16b	v8, v1
	mov.16b	v9, v0
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh114:
	adrp	x8, __ZL108_logos_orig$HomeScreenCallbacks17$SBRootFolderController$viewWillTransitionToSize$withTransitionCoordinator$@PAGE
Lloh115:
	ldr	x8, [x8, __ZL108_logos_orig$HomeScreenCallbacks17$SBRootFolderController$viewWillTransitionToSize$withTransitionCoordinator$@PAGEOFF]
Ltmp86:
	mov	x0, x21
	mov	x1, x20
	mov.16b	v0, v9
	mov.16b	v1, v8
	mov	x2, x19
	blraaz	x8
Ltmp87:
; %bb.1:
Ltmp88:
	bl	__ZL20ARIHomeScreenDidHidev
Ltmp89:
; %bb.2:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #64               ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp178
	brk	#0xc471
Ltmp178:
	b	_objc_release
LBB9_3:
Ltmp90:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh114, Lloh115
Lfunc_end4:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table9:
Lexception4:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end4-Lcst_begin4
Lcst_begin4:
	.uleb128 Lfunc_begin4-Lfunc_begin4      ; >> Call Site 1 <<
	.uleb128 Ltmp86-Lfunc_begin4            ;   Call between Lfunc_begin4 and Ltmp86
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp86-Lfunc_begin4            ; >> Call Site 2 <<
	.uleb128 Ltmp89-Ltmp86                  ;   Call between Ltmp86 and Ltmp89
	.uleb128 Ltmp90-Lfunc_begin4            ;     jumps to Ltmp90
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp89-Lfunc_begin4            ; >> Call Site 3 <<
	.uleb128 Lfunc_end4-Ltmp89              ;   Call between Ltmp89 and Lfunc_end4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL68_logos_method$TodayViewFixiPad$SBTodayViewController$viewWillAppear$P21SBTodayViewControllerP13objc_selectorb
__ZL68_logos_method$TodayViewFixiPad$SBTodayViewController$viewWillAppear$P21SBTodayViewControllerP13objc_selectorb: ; @"_ZL68_logos_method$TodayViewFixiPad$SBTodayViewController$viewWillAppear$P21SBTodayViewControllerP13objc_selectorb"
Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception5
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
Lloh116:
	adrp	x8, __ZL66_logos_orig$TodayViewFixiPad$SBTodayViewController$viewWillAppear$@PAGE
Lloh117:
	ldr	x8, [x8, __ZL66_logos_orig$TodayViewFixiPad$SBTodayViewController$viewWillAppear$@PAGEOFF]
	blraaz	x8
Lloh118:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh119:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh120:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh121:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh122:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.139@PAGE
Lloh123:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.139@PAGEOFF]
Ltmp91:
Lloh124:
	adrp	x2, l__unnamed_cfstring_.3@PAGE
Lloh125:
	add	x2, x2, l__unnamed_cfstring_.3@PAGEOFF
Lloh126:
	adrp	x4, l__unnamed_nsdictionary_@PAGE
Lloh127:
	add	x4, x4, l__unnamed_nsdictionary_@PAGEOFF
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp92:
; %bb.1:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp179
	brk	#0xc471
Ltmp179:
	b	_objc_release
LBB10_2:
Ltmp93:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh126, Lloh127
	.loh AdrpAdd	Lloh124, Lloh125
	.loh AdrpLdr	Lloh122, Lloh123
	.loh AdrpLdr	Lloh120, Lloh121
	.loh AdrpAdrp	Lloh118, Lloh120
	.loh AdrpLdr	Lloh118, Lloh119
	.loh AdrpLdr	Lloh116, Lloh117
Lfunc_end5:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table10:
Lexception5:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end5-Lcst_begin5
Lcst_begin5:
	.uleb128 Lfunc_begin5-Lfunc_begin5      ; >> Call Site 1 <<
	.uleb128 Ltmp91-Lfunc_begin5            ;   Call between Lfunc_begin5 and Ltmp91
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp91-Lfunc_begin5            ; >> Call Site 2 <<
	.uleb128 Ltmp92-Ltmp91                  ;   Call between Ltmp91 and Ltmp92
	.uleb128 Ltmp93-Lfunc_begin5            ;     jumps to Ltmp93
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp92-Lfunc_begin5            ; >> Call Site 3 <<
	.uleb128 Lfunc_end5-Ltmp92              ;   Call between Ltmp92 and Lfunc_end5
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end5:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL70_logos_method$TodayViewFixiPad$SBTodayViewController$viewDidDisappear$P21SBTodayViewControllerP13objc_selectorb
__ZL70_logos_method$TodayViewFixiPad$SBTodayViewController$viewDidDisappear$P21SBTodayViewControllerP13objc_selectorb: ; @"_ZL70_logos_method$TodayViewFixiPad$SBTodayViewController$viewDidDisappear$P21SBTodayViewControllerP13objc_selectorb"
Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception6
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
Lloh128:
	adrp	x8, __ZL68_logos_orig$TodayViewFixiPad$SBTodayViewController$viewDidDisappear$@PAGE
Lloh129:
	ldr	x8, [x8, __ZL68_logos_orig$TodayViewFixiPad$SBTodayViewController$viewDidDisappear$@PAGEOFF]
	blraaz	x8
Lloh130:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGE
Lloh131:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.126@PAGEOFF]
Lloh132:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.128@PAGE
Lloh133:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.128@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh134:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.139@PAGE
Lloh135:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.139@PAGEOFF]
Ltmp94:
Lloh136:
	adrp	x2, l__unnamed_cfstring_.3@PAGE
Lloh137:
	add	x2, x2, l__unnamed_cfstring_.3@PAGEOFF
Lloh138:
	adrp	x4, l__unnamed_nsdictionary_.145@PAGE
Lloh139:
	add	x4, x4, l__unnamed_nsdictionary_.145@PAGEOFF
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp95:
; %bb.1:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp180
	brk	#0xc471
Ltmp180:
	b	_objc_release
LBB11_2:
Ltmp96:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh138, Lloh139
	.loh AdrpAdd	Lloh136, Lloh137
	.loh AdrpLdr	Lloh134, Lloh135
	.loh AdrpLdr	Lloh132, Lloh133
	.loh AdrpAdrp	Lloh130, Lloh132
	.loh AdrpLdr	Lloh130, Lloh131
	.loh AdrpLdr	Lloh128, Lloh129
Lfunc_end6:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table11:
Lexception6:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end6-Lcst_begin6
Lcst_begin6:
	.uleb128 Lfunc_begin6-Lfunc_begin6      ; >> Call Site 1 <<
	.uleb128 Ltmp94-Lfunc_begin6            ;   Call between Lfunc_begin6 and Ltmp94
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp94-Lfunc_begin6            ; >> Call Site 2 <<
	.uleb128 Ltmp95-Ltmp94                  ;   Call between Ltmp94 and Ltmp95
	.uleb128 Ltmp96-Lfunc_begin6            ;     jumps to Ltmp96
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp95-Lfunc_begin6            ; >> Call Site 3 <<
	.uleb128 Lfunc_end6-Ltmp95              ;   Call between Ltmp95 and Lfunc_end6
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end6:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL68_logos_method$ZenithFix$SBIconListModel$insertIcons$atIndex$options$P15SBIconListModelP13objc_selectorP11objc_objectmm
__ZL68_logos_method$ZenithFix$SBIconListModel$insertIcons$atIndex$options$P15SBIconListModelP13objc_selectorP11objc_objectmm: ; @"_ZL68_logos_method$ZenithFix$SBIconListModel$insertIcons$atIndex$options$P15SBIconListModelP13objc_selectorP11objc_objectmm"
Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception7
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
Lloh140:
	adrp	x8, __ZL66_logos_orig$ZenithFix$SBIconListModel$insertIcons$atIndex$options$@PAGE
Lloh141:
	ldr	x8, [x8, __ZL66_logos_orig$ZenithFix$SBIconListModel$insertIcons$atIndex$options$@PAGEOFF]
Ltmp97:
	mov	x0, x23
	mov	x1, x22
	mov	x2, x19
	mov	x3, x21
	mov	x4, x20
	blraaz	x8
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp98:
; %bb.1:
	mov	x20, x0
LBB12_2:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp181
	brk	#0xc471
Ltmp181:
	b	_objc_autoreleaseReturnValue
LBB12_3:
Ltmp99:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB12_5
; %bb.4:
	mov	x0, x20
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x20, #0                         ; =0x0
	b	LBB12_2
LBB12_5:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh140, Lloh141
Lfunc_end7:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table12:
Lexception7:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase0-Lttbaseref0
Lttbaseref0:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end7-Lcst_begin7
Lcst_begin7:
	.uleb128 Lfunc_begin7-Lfunc_begin7      ; >> Call Site 1 <<
	.uleb128 Ltmp97-Lfunc_begin7            ;   Call between Lfunc_begin7 and Ltmp97
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp97-Lfunc_begin7            ; >> Call Site 2 <<
	.uleb128 Ltmp98-Ltmp97                  ;   Call between Ltmp97 and Ltmp98
	.uleb128 Ltmp99-Lfunc_begin7            ;     jumps to Ltmp99
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp98-Lfunc_begin7            ; >> Call Site 3 <<
	.uleb128 Lfunc_end7-Ltmp98              ;   Call between Ltmp98 and Lfunc_end7
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end7:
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
Ltmp182:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp182
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL59_logos_method$ZenithFix$SBIconListModel$insertIcon$atIndex$P15SBIconListModelP13objc_selectorP11objc_objectm
__ZL59_logos_method$ZenithFix$SBIconListModel$insertIcon$atIndex$P15SBIconListModelP13objc_selectorP11objc_objectm: ; @"_ZL59_logos_method$ZenithFix$SBIconListModel$insertIcon$atIndex$P15SBIconListModelP13objc_selectorP11objc_objectm"
Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception8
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
	mov	x20, x3
	mov	x21, x1
	mov	x22, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh142:
	adrp	x8, __ZL57_logos_orig$ZenithFix$SBIconListModel$insertIcon$atIndex$@PAGE
Lloh143:
	ldr	x8, [x8, __ZL57_logos_orig$ZenithFix$SBIconListModel$insertIcon$atIndex$@PAGEOFF]
Ltmp100:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	mov	x3, x20
	blraaz	x8
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp101:
; %bb.1:
	mov	x20, x0
LBB13_2:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp183
	brk	#0xc471
Ltmp183:
	b	_objc_autoreleaseReturnValue
LBB13_3:
Ltmp102:
	mov	x20, x0
	cmp	w1, #1
	b.ne	LBB13_5
; %bb.4:
	mov	x0, x20
	bl	_objc_begin_catch
	bl	_objc_end_catch
	mov	x20, #0                         ; =0x0
	b	LBB13_2
LBB13_5:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh142, Lloh143
Lfunc_end8:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table13:
Lexception8:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase1-Lttbaseref1
Lttbaseref1:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end8-Lcst_begin8
Lcst_begin8:
	.uleb128 Lfunc_begin8-Lfunc_begin8      ; >> Call Site 1 <<
	.uleb128 Ltmp100-Lfunc_begin8           ;   Call between Lfunc_begin8 and Ltmp100
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp100-Lfunc_begin8           ; >> Call Site 2 <<
	.uleb128 Ltmp101-Ltmp100                ;   Call between Ltmp100 and Ltmp101
	.uleb128 Ltmp102-Lfunc_begin8           ;     jumps to Ltmp102
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp101-Lfunc_begin8           ; >> Call Site 3 <<
	.uleb128 Lfunc_end8-Ltmp101             ;   Call between Ltmp101 and Lfunc_end8
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end8:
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
Ltmp184:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp184
Lttbase1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function _ZL22ARIHomeScreenDidAppearv
lCPI14_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__ZL22ARIHomeScreenDidAppearv:          ; @_ZL22ARIHomeScreenDidAppearv
Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception9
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
Lloh144:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.50@PAGE
Lloh145:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.50@PAGEOFF]
Lloh146:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh147:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh148:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh149:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
Ltmp103:
	mov	w2, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp104:
; %bb.1:
	mov	x0, x20
	bl	_objc_release
Lloh150:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh151:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh152:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.54@PAGE
Lloh153:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.54@PAGEOFF]
Ltmp106:
Lloh154:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh155:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
	bl	_objc_msgSend
Ltmp107:
; %bb.2:
	adrp	x8, __ZL18ariSplashScheduled@PAGE
	ldrb	w9, [x8, __ZL18ariSplashScheduled@PAGEOFF]
	orr	w9, w0, w9
	tbnz	w9, #0, LBB14_23
; %bb.3:
	mov	w9, #1                          ; =0x1
	strb	w9, [x8, __ZL18ariSplashScheduled@PAGEOFF]
Lloh156:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.55@PAGE
Lloh157:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.55@PAGEOFF]
Ltmp109:
	bl	_objc_alloc
Ltmp110:
; %bb.4:
Lloh158:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.60@PAGE
Lloh159:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.60@PAGEOFF]
Ltmp111:
Lloh160:
	adrp	x2, l__unnamed_cfstring_.58@PAGE
Lloh161:
	add	x2, x2, l__unnamed_cfstring_.58@PAGEOFF
	bl	_objc_msgSend
Ltmp112:
; %bb.5:
	mov	x20, x0
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_.64@PAGE
	ldr	x23, [x25, _OBJC_CLASSLIST_REFERENCES_$_.64@PAGEOFF]
Lloh162:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.66@PAGE
Lloh163:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.66@PAGEOFF]
Ltmp114:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
Ltmp115:
; %bb.6:
Lloh164:
	adrp	x8, l__unnamed_cfstring_.72@PAGE
Lloh165:
	add	x8, x8, l__unnamed_cfstring_.72@PAGEOFF
Lloh166:
	adrp	x9, l__unnamed_cfstring_.69@PAGE
Lloh167:
	add	x9, x9, l__unnamed_cfstring_.69@PAGEOFF
	cmp	x0, #13
	csel	x2, x9, x8, hi
Lloh168:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.74@PAGE
Lloh169:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.74@PAGEOFF]
Ltmp116:
	mov	x0, x23
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp117:
; %bb.7:
	mov	x24, x0
Lloh170:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.76@PAGE
Lloh171:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.76@PAGEOFF]
Ltmp118:
Lloh172:
	adrp	x2, l__unnamed_cfstring_.63@PAGE
Lloh173:
	add	x2, x2, l__unnamed_cfstring_.63@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	mov	x3, x24
	bl	_objc_msgSend
Ltmp119:
; %bb.8:
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.64@PAGEOFF]
Ltmp121:
Lloh174:
	adrp	x2, l__unnamed_cfstring_.82@PAGE
Lloh175:
	add	x2, x2, l__unnamed_cfstring_.82@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp122:
; %bb.9:
Ltmp123:
	mov	x24, x0
Lloh176:
	adrp	x2, l__unnamed_cfstring_.79@PAGE
Lloh177:
	add	x2, x2, l__unnamed_cfstring_.79@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	mov	x3, x24
	bl	_objc_msgSend
Ltmp124:
; %bb.10:
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.64@PAGEOFF]
Ltmp126:
Lloh178:
	adrp	x2, l__unnamed_cfstring_.88@PAGE
Lloh179:
	add	x2, x2, l__unnamed_cfstring_.88@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp127:
; %bb.11:
Ltmp128:
	mov	x24, x0
Lloh180:
	adrp	x2, l__unnamed_cfstring_.85@PAGE
Lloh181:
	add	x2, x2, l__unnamed_cfstring_.85@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	mov	x3, x24
	bl	_objc_msgSend
Ltmp129:
; %bb.12:
	mov	x0, x24
	bl	_objc_release
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.64@PAGEOFF]
Ltmp131:
Lloh182:
	adrp	x2, l__unnamed_cfstring_.94@PAGE
Lloh183:
	add	x2, x2, l__unnamed_cfstring_.94@PAGEOFF
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp132:
; %bb.13:
Ltmp133:
	mov	x24, x0
Lloh184:
	adrp	x2, l__unnamed_cfstring_.91@PAGE
Lloh185:
	add	x2, x2, l__unnamed_cfstring_.91@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	mov	x3, x24
	bl	_objc_msgSend
Ltmp134:
; %bb.14:
	mov	x0, x24
	bl	_objc_release
	ldr	x24, [x25, _OBJC_CLASSLIST_REFERENCES_$_.64@PAGEOFF]
Ltmp136:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
Ltmp137:
; %bb.15:
Lloh186:
	adrp	x8, l__unnamed_cfstring_.103@PAGE
Lloh187:
	add	x8, x8, l__unnamed_cfstring_.103@PAGEOFF
Lloh188:
	adrp	x9, l__unnamed_cfstring_.100@PAGE
Lloh189:
	add	x9, x9, l__unnamed_cfstring_.100@PAGEOFF
	cmp	x0, #13
	csel	x2, x9, x8, hi
Ltmp138:
	mov	x0, x24
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp139:
; %bb.16:
Ltmp140:
	mov	x24, x0
Lloh190:
	adrp	x2, l__unnamed_cfstring_.97@PAGE
Lloh191:
	add	x2, x2, l__unnamed_cfstring_.97@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	mov	x3, x24
	bl	_objc_msgSend
Ltmp141:
; %bb.17:
	mov	x0, x24
	bl	_objc_release
	ldr	x24, [x25, _OBJC_CLASSLIST_REFERENCES_$_.64@PAGEOFF]
Ltmp143:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
Ltmp144:
; %bb.18:
Lloh192:
	adrp	x8, l__unnamed_cfstring_.112@PAGE
Lloh193:
	add	x8, x8, l__unnamed_cfstring_.112@PAGEOFF
Lloh194:
	adrp	x9, l__unnamed_cfstring_.109@PAGE
Lloh195:
	add	x9, x9, l__unnamed_cfstring_.109@PAGEOFF
	cmp	x0, #13
	csel	x2, x9, x8, hi
Ltmp145:
	mov	x0, x24
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp146:
; %bb.19:
Ltmp147:
	mov	x22, x0
Lloh196:
	adrp	x2, l__unnamed_cfstring_.106@PAGE
Lloh197:
	add	x2, x2, l__unnamed_cfstring_.106@PAGEOFF
	mov	x0, x20
	mov	x1, x23
	mov	x3, x22
	bl	_objc_msgSend
Ltmp148:
; %bb.20:
	mov	x0, x22
	bl	_objc_release
	mov	x0, #0                          ; =0x0
	mov	w1, #51712                      ; =0xca00
	movk	w1, #15258, lsl #16
	bl	_dispatch_time
	mov	x21, x0
Ltmp150:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp151:
; %bb.21:
	mov	x22, x0
	mov	x8, sp
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp]
Lloh198:
	adrp	x9, lCPI14_0@PAGE
Lloh199:
	ldr	d0, [x9, lCPI14_0@PAGEOFF]
	str	d0, [sp, #8]
	add	x8, x8, #16
	adrp	x16, ____ZL22ARIHomeScreenDidAppearv_block_invoke@PAGE
	add	x16, x16, ____ZL22ARIHomeScreenDidAppearv_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh200:
	adrp	x8, "___block_descriptor_48_ea8_32s40s_e5_v8?0l"@PAGE
Lloh201:
	add	x8, x8, "___block_descriptor_48_ea8_32s40s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #16]
	mov	x0, x19
	bl	_objc_retain
	str	x0, [sp, #32]
	mov	x0, x20
	bl	_objc_retain
	mov	x23, x0
	str	x0, [sp, #40]
Ltmp153:
	mov	x0, sp
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp154:
; %bb.22:
	mov	x24, x0
	mov	x0, x21
	mov	x1, x22
	mov	x2, x24
	bl	_dispatch_after
	mov	x0, x24
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [sp, #40]
	bl	_objc_release
	ldr	x0, [sp, #32]
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
LBB14_23:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #128
	retab
LBB14_24:
Ltmp155:
	mov	x21, x0
	ldr	x0, [sp, #40]
	bl	_objc_release
	ldr	x0, [sp, #32]
	bl	_objc_release
	b	LBB14_26
LBB14_25:
Ltmp149:
	mov	x21, x0
LBB14_26:
	mov	x0, x22
	b	LBB14_33
LBB14_27:
Ltmp142:
	b	LBB14_32
LBB14_28:
Ltmp135:
	b	LBB14_32
LBB14_29:
Ltmp130:
	b	LBB14_32
LBB14_30:
Ltmp125:
	b	LBB14_32
LBB14_31:
Ltmp120:
LBB14_32:
	mov	x21, x0
	mov	x0, x24
LBB14_33:
	bl	_objc_release
	b	LBB14_39
LBB14_34:
Ltmp113:
	b	LBB14_36
LBB14_35:
Ltmp108:
LBB14_36:
	mov	x21, x0
	b	LBB14_40
LBB14_37:
Ltmp105:
	mov	x21, x0
	mov	x0, x20
	b	LBB14_41
LBB14_38:
Ltmp152:
	mov	x21, x0
LBB14_39:
	mov	x0, x20
	bl	_objc_release
LBB14_40:
	mov	x0, x19
LBB14_41:
	bl	_objc_release
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh148, Lloh149
	.loh AdrpLdr	Lloh146, Lloh147
	.loh AdrpAdrp	Lloh144, Lloh146
	.loh AdrpLdr	Lloh144, Lloh145
	.loh AdrpAdd	Lloh154, Lloh155
	.loh AdrpLdr	Lloh152, Lloh153
	.loh AdrpLdr	Lloh150, Lloh151
	.loh AdrpLdr	Lloh156, Lloh157
	.loh AdrpAdd	Lloh160, Lloh161
	.loh AdrpLdr	Lloh158, Lloh159
	.loh AdrpLdr	Lloh162, Lloh163
	.loh AdrpLdr	Lloh168, Lloh169
	.loh AdrpAdd	Lloh166, Lloh167
	.loh AdrpAdd	Lloh164, Lloh165
	.loh AdrpAdd	Lloh172, Lloh173
	.loh AdrpLdr	Lloh170, Lloh171
	.loh AdrpAdd	Lloh174, Lloh175
	.loh AdrpAdd	Lloh176, Lloh177
	.loh AdrpAdd	Lloh178, Lloh179
	.loh AdrpAdd	Lloh180, Lloh181
	.loh AdrpAdd	Lloh182, Lloh183
	.loh AdrpAdd	Lloh184, Lloh185
	.loh AdrpAdd	Lloh188, Lloh189
	.loh AdrpAdd	Lloh186, Lloh187
	.loh AdrpAdd	Lloh190, Lloh191
	.loh AdrpAdd	Lloh194, Lloh195
	.loh AdrpAdd	Lloh192, Lloh193
	.loh AdrpAdd	Lloh196, Lloh197
	.loh AdrpAdd	Lloh200, Lloh201
	.loh AdrpLdr	Lloh198, Lloh199
Lfunc_end9:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table14:
Lexception9:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end9-Lcst_begin9
Lcst_begin9:
	.uleb128 Lfunc_begin9-Lfunc_begin9      ; >> Call Site 1 <<
	.uleb128 Ltmp103-Lfunc_begin9           ;   Call between Lfunc_begin9 and Ltmp103
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp103-Lfunc_begin9           ; >> Call Site 2 <<
	.uleb128 Ltmp104-Ltmp103                ;   Call between Ltmp103 and Ltmp104
	.uleb128 Ltmp105-Lfunc_begin9           ;     jumps to Ltmp105
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp104-Lfunc_begin9           ; >> Call Site 3 <<
	.uleb128 Ltmp106-Ltmp104                ;   Call between Ltmp104 and Ltmp106
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp106-Lfunc_begin9           ; >> Call Site 4 <<
	.uleb128 Ltmp107-Ltmp106                ;   Call between Ltmp106 and Ltmp107
	.uleb128 Ltmp108-Lfunc_begin9           ;     jumps to Ltmp108
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp109-Lfunc_begin9           ; >> Call Site 5 <<
	.uleb128 Ltmp112-Ltmp109                ;   Call between Ltmp109 and Ltmp112
	.uleb128 Ltmp113-Lfunc_begin9           ;     jumps to Ltmp113
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp114-Lfunc_begin9           ; >> Call Site 6 <<
	.uleb128 Ltmp117-Ltmp114                ;   Call between Ltmp114 and Ltmp117
	.uleb128 Ltmp152-Lfunc_begin9           ;     jumps to Ltmp152
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp118-Lfunc_begin9           ; >> Call Site 7 <<
	.uleb128 Ltmp119-Ltmp118                ;   Call between Ltmp118 and Ltmp119
	.uleb128 Ltmp120-Lfunc_begin9           ;     jumps to Ltmp120
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp119-Lfunc_begin9           ; >> Call Site 8 <<
	.uleb128 Ltmp121-Ltmp119                ;   Call between Ltmp119 and Ltmp121
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp121-Lfunc_begin9           ; >> Call Site 9 <<
	.uleb128 Ltmp122-Ltmp121                ;   Call between Ltmp121 and Ltmp122
	.uleb128 Ltmp152-Lfunc_begin9           ;     jumps to Ltmp152
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp123-Lfunc_begin9           ; >> Call Site 10 <<
	.uleb128 Ltmp124-Ltmp123                ;   Call between Ltmp123 and Ltmp124
	.uleb128 Ltmp125-Lfunc_begin9           ;     jumps to Ltmp125
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp124-Lfunc_begin9           ; >> Call Site 11 <<
	.uleb128 Ltmp126-Ltmp124                ;   Call between Ltmp124 and Ltmp126
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp126-Lfunc_begin9           ; >> Call Site 12 <<
	.uleb128 Ltmp127-Ltmp126                ;   Call between Ltmp126 and Ltmp127
	.uleb128 Ltmp152-Lfunc_begin9           ;     jumps to Ltmp152
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp128-Lfunc_begin9           ; >> Call Site 13 <<
	.uleb128 Ltmp129-Ltmp128                ;   Call between Ltmp128 and Ltmp129
	.uleb128 Ltmp130-Lfunc_begin9           ;     jumps to Ltmp130
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp129-Lfunc_begin9           ; >> Call Site 14 <<
	.uleb128 Ltmp131-Ltmp129                ;   Call between Ltmp129 and Ltmp131
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp131-Lfunc_begin9           ; >> Call Site 15 <<
	.uleb128 Ltmp132-Ltmp131                ;   Call between Ltmp131 and Ltmp132
	.uleb128 Ltmp152-Lfunc_begin9           ;     jumps to Ltmp152
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp133-Lfunc_begin9           ; >> Call Site 16 <<
	.uleb128 Ltmp134-Ltmp133                ;   Call between Ltmp133 and Ltmp134
	.uleb128 Ltmp135-Lfunc_begin9           ;     jumps to Ltmp135
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp134-Lfunc_begin9           ; >> Call Site 17 <<
	.uleb128 Ltmp136-Ltmp134                ;   Call between Ltmp134 and Ltmp136
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp136-Lfunc_begin9           ; >> Call Site 18 <<
	.uleb128 Ltmp139-Ltmp136                ;   Call between Ltmp136 and Ltmp139
	.uleb128 Ltmp152-Lfunc_begin9           ;     jumps to Ltmp152
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp140-Lfunc_begin9           ; >> Call Site 19 <<
	.uleb128 Ltmp141-Ltmp140                ;   Call between Ltmp140 and Ltmp141
	.uleb128 Ltmp142-Lfunc_begin9           ;     jumps to Ltmp142
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp141-Lfunc_begin9           ; >> Call Site 20 <<
	.uleb128 Ltmp143-Ltmp141                ;   Call between Ltmp141 and Ltmp143
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp143-Lfunc_begin9           ; >> Call Site 21 <<
	.uleb128 Ltmp146-Ltmp143                ;   Call between Ltmp143 and Ltmp146
	.uleb128 Ltmp152-Lfunc_begin9           ;     jumps to Ltmp152
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp147-Lfunc_begin9           ; >> Call Site 22 <<
	.uleb128 Ltmp148-Ltmp147                ;   Call between Ltmp147 and Ltmp148
	.uleb128 Ltmp149-Lfunc_begin9           ;     jumps to Ltmp149
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp148-Lfunc_begin9           ; >> Call Site 23 <<
	.uleb128 Ltmp150-Ltmp148                ;   Call between Ltmp148 and Ltmp150
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp150-Lfunc_begin9           ; >> Call Site 24 <<
	.uleb128 Ltmp151-Ltmp150                ;   Call between Ltmp150 and Ltmp151
	.uleb128 Ltmp152-Lfunc_begin9           ;     jumps to Ltmp152
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp151-Lfunc_begin9           ; >> Call Site 25 <<
	.uleb128 Ltmp153-Ltmp151                ;   Call between Ltmp151 and Ltmp153
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp153-Lfunc_begin9           ; >> Call Site 26 <<
	.uleb128 Ltmp154-Ltmp153                ;   Call between Ltmp153 and Ltmp154
	.uleb128 Ltmp155-Lfunc_begin9           ;     jumps to Ltmp155
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp154-Lfunc_begin9           ; >> Call Site 27 <<
	.uleb128 Lfunc_end9-Ltmp154             ;   Call between Ltmp154 and Lfunc_end9
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end9:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function ___ZL22ARIHomeScreenDidAppearv_block_invoke
____ZL22ARIHomeScreenDidAppearv_block_invoke: ; @___ZL22ARIHomeScreenDidAppearv_block_invoke
Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception10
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
	ldr	x0, [x0, #32]
Lloh202:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.114@PAGE
Lloh203:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.114@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh204:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.116@PAGE
Lloh205:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.116@PAGEOFF]
Ltmp156:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp157:
; %bb.1:
	mov	x21, x0
Lloh206:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.118@PAGE
Lloh207:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.118@PAGEOFF]
Ltmp158:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp159:
; %bb.2:
	mov	x22, x0
	cbz	x0, LBB15_6
; %bb.3:
Lloh208:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.120@PAGE
Lloh209:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.120@PAGEOFF]
Ltmp161:
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp162:
; %bb.4:
	mov	x23, x0
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	cbnz	x23, LBB15_7
; %bb.5:
	ldr	x2, [x20, #40]
Lloh210:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.122@PAGE
Lloh211:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.122@PAGEOFF]
Ltmp164:
	mov	x0, x19
	mov	w3, #1                          ; =0x1
	mov	x4, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp165:
	b	LBB15_8
LBB15_6:
	mov	x0, x21
	bl	_objc_release
LBB15_7:
	adrp	x8, __ZL18ariSplashScheduled@PAGE
	strb	wzr, [x8, __ZL18ariSplashScheduled@PAGEOFF]
LBB15_8:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp185
	brk	#0xc471
Ltmp185:
	b	_objc_release
LBB15_9:
Ltmp163:
	mov	x20, x0
	mov	x0, x22
	bl	_objc_release
	b	LBB15_11
LBB15_10:
Ltmp160:
	mov	x20, x0
LBB15_11:
	mov	x0, x21
	bl	_objc_release
	b	LBB15_13
LBB15_12:
Ltmp166:
	mov	x20, x0
LBB15_13:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh204, Lloh205
	.loh AdrpLdr	Lloh202, Lloh203
	.loh AdrpLdr	Lloh206, Lloh207
	.loh AdrpLdr	Lloh208, Lloh209
	.loh AdrpLdr	Lloh210, Lloh211
Lfunc_end10:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table15:
Lexception10:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end10-Lcst_begin10
Lcst_begin10:
	.uleb128 Lfunc_begin10-Lfunc_begin10    ; >> Call Site 1 <<
	.uleb128 Ltmp156-Lfunc_begin10          ;   Call between Lfunc_begin10 and Ltmp156
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp156-Lfunc_begin10          ; >> Call Site 2 <<
	.uleb128 Ltmp157-Ltmp156                ;   Call between Ltmp156 and Ltmp157
	.uleb128 Ltmp166-Lfunc_begin10          ;     jumps to Ltmp166
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp158-Lfunc_begin10          ; >> Call Site 3 <<
	.uleb128 Ltmp159-Ltmp158                ;   Call between Ltmp158 and Ltmp159
	.uleb128 Ltmp160-Lfunc_begin10          ;     jumps to Ltmp160
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp161-Lfunc_begin10          ; >> Call Site 4 <<
	.uleb128 Ltmp162-Ltmp161                ;   Call between Ltmp161 and Ltmp162
	.uleb128 Ltmp163-Lfunc_begin10          ;     jumps to Ltmp163
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp162-Lfunc_begin10          ; >> Call Site 5 <<
	.uleb128 Ltmp164-Ltmp162                ;   Call between Ltmp162 and Ltmp164
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp164-Lfunc_begin10          ; >> Call Site 6 <<
	.uleb128 Ltmp165-Ltmp164                ;   Call between Ltmp164 and Ltmp165
	.uleb128 Ltmp166-Lfunc_begin10          ;     jumps to Ltmp166
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp165-Lfunc_begin10          ; >> Call Site 7 <<
	.uleb128 Lfunc_end10-Ltmp165            ;   Call between Ltmp165 and Lfunc_end10
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end10:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	___copy_helper_block_ea8_32s40s ; -- Begin function __copy_helper_block_ea8_32s40s
	.globl	___copy_helper_block_ea8_32s40s
	.weak_def_can_be_hidden	___copy_helper_block_ea8_32s40s
	.p2align	2
___copy_helper_block_ea8_32s40s:        ; @__copy_helper_block_ea8_32s40s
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
	tbz	x16, #62, Ltmp186
	brk	#0xc471
Ltmp186:
	b	_objc_retain
	.cfi_endproc
                                        ; -- End function
	.private_extern	___destroy_helper_block_ea8_32s40s ; -- Begin function __destroy_helper_block_ea8_32s40s
	.globl	___destroy_helper_block_ea8_32s40s
	.weak_def_can_be_hidden	___destroy_helper_block_ea8_32s40s
	.p2align	2
___destroy_helper_block_ea8_32s40s:     ; @__destroy_helper_block_ea8_32s40s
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
	tbz	x16, #62, Ltmp187
	brk	#0xc471
Ltmp187:
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZL20ARIHomeScreenDidHidev
__ZL20ARIHomeScreenDidHidev:            ; @_ZL20ARIHomeScreenDidHidev
Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception11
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
Lloh212:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.50@PAGE
Lloh213:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.50@PAGEOFF]
Lloh214:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh215:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh216:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.52@PAGE
Lloh217:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.52@PAGEOFF]
Ltmp167:
	mov	w2, #0                          ; =0x0
	mov	x3, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp168:
; %bb.1:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp188
	brk	#0xc471
Ltmp188:
	b	_objc_release
LBB18_2:
Ltmp169:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh216, Lloh217
	.loh AdrpLdr	Lloh214, Lloh215
	.loh AdrpAdrp	Lloh212, Lloh214
	.loh AdrpLdr	Lloh212, Lloh213
Lfunc_end11:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table18:
Lexception11:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end11-Lcst_begin11
Lcst_begin11:
	.uleb128 Lfunc_begin11-Lfunc_begin11    ; >> Call Site 1 <<
	.uleb128 Ltmp167-Lfunc_begin11          ;   Call between Lfunc_begin11 and Ltmp167
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp167-Lfunc_begin11          ; >> Call Site 2 <<
	.uleb128 Ltmp168-Ltmp167                ;   Call between Ltmp167 and Ltmp168
	.uleb128 Ltmp169-Lfunc_begin11          ;     jumps to Ltmp169
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp168-Lfunc_begin11          ; >> Call Site 3 <<
	.uleb128 Lfunc_end11-Ltmp168            ;   Call between Ltmp168 and Lfunc_end11
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end11:
	.p2align	2, 0x0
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

	.section	__TEXT,__cstring,cstring_literals
l_.str.2:                               ; @.str.2
	.asciz	"me.lau.Atria/UpdateLabelVisibility"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.3
l__unnamed_cfstring_.3:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.2
	.quad	34                              ; 0x22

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
l_OBJC_METH_VAR_NAME_.4:                ; @OBJC_METH_VAR_NAME_.4
	.asciz	"isEnabled"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.5
_OBJC_SELECTOR_REFERENCES_.5:
	.quad	l_OBJC_METH_VAR_NAME_.4

	.section	__TEXT,__cstring,cstring_literals
l_.str.7:                               ; @.str.7
	.asciz	"[Atria]: Loading hooks from %s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.8
l__unnamed_cfstring_.8:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.7
	.quad	30                              ; 0x1e

	.section	__TEXT,__cstring,cstring_literals
l_.str.9:                               ; @.str.9
	.asciz	"src/Hooks/Helper.xm"

l_.str.10:                              ; @.str.10
	.asciz	"SBIconController"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.11:               ; @OBJC_METH_VAR_NAME_.11
	.asciz	"viewDidAppear:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.12
_OBJC_SELECTOR_REFERENCES_.12:
	.quad	l_OBJC_METH_VAR_NAME_.11

.zerofill __DATA,__bss,__ZL54_logos_orig$_ungrouped$SBIconController$viewDidAppear$,8,3 ; @"_ZL54_logos_orig$_ungrouped$SBIconController$viewDidAppear$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.13:               ; @OBJC_METH_VAR_NAME_.13
	.asciz	"viewDidDisappear:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.14
_OBJC_SELECTOR_REFERENCES_.14:
	.quad	l_OBJC_METH_VAR_NAME_.13

.zerofill __DATA,__bss,__ZL57_logos_orig$_ungrouped$SBIconController$viewDidDisappear$,8,3 ; @"_ZL57_logos_orig$_ungrouped$SBIconController$viewDidDisappear$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.15:               ; @OBJC_METH_VAR_NAME_.15
	.asciz	"viewWillTransitionToSize:withTransitionCoordinator:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.16
_OBJC_SELECTOR_REFERENCES_.16:
	.quad	l_OBJC_METH_VAR_NAME_.15

.zerofill __DATA,__bss,__ZL91_logos_orig$_ungrouped$SBIconController$viewWillTransitionToSize$withTransitionCoordinator$,8,3 ; @"_ZL91_logos_orig$_ungrouped$SBIconController$viewWillTransitionToSize$withTransitionCoordinator$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.17:                              ; @.str.17
	.asciz	"SBMainSwitcherWindow"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.18:               ; @OBJC_METH_VAR_NAME_.18
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.19
_OBJC_SELECTOR_REFERENCES_.19:
	.quad	l_OBJC_METH_VAR_NAME_.18

.zerofill __DATA,__bss,__ZL54_logos_orig$_ungrouped$SBMainSwitcherWindow$setHidden$,8,3 ; @"_ZL54_logos_orig$_ungrouped$SBMainSwitcherWindow$setHidden$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.20:                              ; @.str.20
	.asciz	"SBIconScrollView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.21:               ; @OBJC_METH_VAR_NAME_.21
	.asciz	"scrollRectToVisible:animated:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.22
_OBJC_SELECTOR_REFERENCES_.22:
	.quad	l_OBJC_METH_VAR_NAME_.21

.zerofill __DATA,__bss,__ZL69_logos_orig$_ungrouped$SBIconScrollView$scrollRectToVisible$animated$,8,3 ; @"_ZL69_logos_orig$_ungrouped$SBIconScrollView$scrollRectToVisible$animated$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.23:                              ; @.str.23
	.asciz	"SpringBoard"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.24:               ; @OBJC_METH_VAR_NAME_.24
	.asciz	"applicationDidFinishLaunching:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.25
_OBJC_SELECTOR_REFERENCES_.25:
	.quad	l_OBJC_METH_VAR_NAME_.24

.zerofill __DATA,__bss,__ZL65_logos_orig$_ungrouped$SpringBoard$applicationDidFinishLaunching$,8,3 ; @"_ZL65_logos_orig$_ungrouped$SpringBoard$applicationDidFinishLaunching$"
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.26"
_OBJC_CLASSLIST_REFERENCES_$_.26:
	.quad	_OBJC_CLASS_$_UIViewController

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.27:               ; @OBJC_METH_VAR_NAME_.27
	.asciz	"isSubclassOfClass:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.28
_OBJC_SELECTOR_REFERENCES_.28:
	.quad	l_OBJC_METH_VAR_NAME_.27

	.section	__TEXT,__cstring,cstring_literals
l_.str.29:                              ; @.str.29
	.asciz	"SBRootFolderController"

.zerofill __DATA,__bss,__ZL71_logos_orig$HomeScreenCallbacks17$SBRootFolderController$viewDidAppear$,8,3 ; @"_ZL71_logos_orig$HomeScreenCallbacks17$SBRootFolderController$viewDidAppear$"
.zerofill __DATA,__bss,__ZL74_logos_orig$HomeScreenCallbacks17$SBRootFolderController$viewDidDisappear$,8,3 ; @"_ZL74_logos_orig$HomeScreenCallbacks17$SBRootFolderController$viewDidDisappear$"
.zerofill __DATA,__bss,__ZL108_logos_orig$HomeScreenCallbacks17$SBRootFolderController$viewWillTransitionToSize$withTransitionCoordinator$,8,3 ; @"_ZL108_logos_orig$HomeScreenCallbacks17$SBRootFolderController$viewWillTransitionToSize$withTransitionCoordinator$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.30:               ; @OBJC_METH_VAR_NAME_.30
	.asciz	"isDeviceIPad"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.31
_OBJC_SELECTOR_REFERENCES_.31:
	.quad	l_OBJC_METH_VAR_NAME_.30

	.section	__TEXT,__cstring,cstring_literals
l_.str.32:                              ; @.str.32
	.asciz	"SBTodayViewController"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.33:               ; @OBJC_METH_VAR_NAME_.33
	.asciz	"viewWillAppear:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.34
_OBJC_SELECTOR_REFERENCES_.34:
	.quad	l_OBJC_METH_VAR_NAME_.33

.zerofill __DATA,__bss,__ZL66_logos_orig$TodayViewFixiPad$SBTodayViewController$viewWillAppear$,8,3 ; @"_ZL66_logos_orig$TodayViewFixiPad$SBTodayViewController$viewWillAppear$"
.zerofill __DATA,__bss,__ZL68_logos_orig$TodayViewFixiPad$SBTodayViewController$viewDidDisappear$,8,3 ; @"_ZL68_logos_orig$TodayViewFixiPad$SBTodayViewController$viewDidDisappear$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.36:                              ; @.str.36
	.asciz	"/var/jb/Library/MobileSubstrate/DynamicLibraries/Zenith.dylib"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.37
l__unnamed_cfstring_.37:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.36
	.quad	61                              ; 0x3d

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.38"
_OBJC_CLASSLIST_REFERENCES_$_.38:
	.quad	_OBJC_CLASS_$_NSFileManager

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.39:               ; @OBJC_METH_VAR_NAME_.39
	.asciz	"defaultManager"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.40
_OBJC_SELECTOR_REFERENCES_.40:
	.quad	l_OBJC_METH_VAR_NAME_.39

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.41:               ; @OBJC_METH_VAR_NAME_.41
	.asciz	"fileExistsAtPath:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.42
_OBJC_SELECTOR_REFERENCES_.42:
	.quad	l_OBJC_METH_VAR_NAME_.41

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.43:               ; @OBJC_METH_VAR_NAME_.43
	.asciz	"UTF8String"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.44
_OBJC_SELECTOR_REFERENCES_.44:
	.quad	l_OBJC_METH_VAR_NAME_.43

	.section	__TEXT,__cstring,cstring_literals
l_.str.45:                              ; @.str.45
	.asciz	"SBIconListModel"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.46:               ; @OBJC_METH_VAR_NAME_.46
	.asciz	"insertIcons:atIndex:options:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.47
_OBJC_SELECTOR_REFERENCES_.47:
	.quad	l_OBJC_METH_VAR_NAME_.46

.zerofill __DATA,__bss,__ZL66_logos_orig$ZenithFix$SBIconListModel$insertIcons$atIndex$options$,8,3 ; @"_ZL66_logos_orig$ZenithFix$SBIconListModel$insertIcons$atIndex$options$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.48:               ; @OBJC_METH_VAR_NAME_.48
	.asciz	"insertIcon:atIndex:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.49
_OBJC_SELECTOR_REFERENCES_.49:
	.quad	l_OBJC_METH_VAR_NAME_.48

.zerofill __DATA,__bss,__ZL57_logos_orig$ZenithFix$SBIconListModel$insertIcon$atIndex$,8,3 ; @"_ZL57_logos_orig$ZenithFix$SBIconListModel$insertIcon$atIndex$"
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.50"
_OBJC_CLASSLIST_REFERENCES_$_.50:
	.quad	_OBJC_CLASS_$_ARIEditManager

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.51:               ; @OBJC_METH_VAR_NAME_.51
	.asciz	"toggleEditView:withTargetLocation:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.52
_OBJC_SELECTOR_REFERENCES_.52:
	.quad	l_OBJC_METH_VAR_NAME_.51

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.53:               ; @OBJC_METH_VAR_NAME_.53
	.asciz	"boolValueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.54
_OBJC_SELECTOR_REFERENCES_.54:
	.quad	l_OBJC_METH_VAR_NAME_.53

.zerofill __DATA,__bss,__ZL18ariSplashScheduled,1,0 ; @_ZL18ariSplashScheduled
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.55"
_OBJC_CLASSLIST_REFERENCES_$_.55:
	.quad	_OBJC_CLASS_$_ARISplashViewController

	.section	__TEXT,__cstring,cstring_literals
l_.str.57:                              ; @.str.57
	.asciz	"Getting started"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.58
l__unnamed_cfstring_.58:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.57
	.quad	15                              ; 0xf

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.59:               ; @OBJC_METH_VAR_NAME_.59
	.asciz	"initWithSubtitle:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.60
_OBJC_SELECTOR_REFERENCES_.60:
	.quad	l_OBJC_METH_VAR_NAME_.59

	.section	__TEXT,__cstring,cstring_literals
l_.str.62:                              ; @.str.62
	.asciz	"3D touch an icon or triple tap your wallpaper to edit layout"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.63
l__unnamed_cfstring_.63:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.62
	.quad	60                              ; 0x3c

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.64"
_OBJC_CLASSLIST_REFERENCES_$_.64:
	.quad	_OBJC_CLASS_$_UIImage

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.65:               ; @OBJC_METH_VAR_NAME_.65
	.asciz	"firmwareVersion"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.66
_OBJC_SELECTOR_REFERENCES_.66:
	.quad	l_OBJC_METH_VAR_NAME_.65

	.section	__TEXT,__cstring,cstring_literals
l_.str.68:                              ; @.str.68
	.asciz	"square.grid.3x3.fill.square"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.69
l__unnamed_cfstring_.69:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.68
	.quad	27                              ; 0x1b

	.section	__TEXT,__cstring,cstring_literals
l_.str.71:                              ; @.str.71
	.asciz	"square"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.72
l__unnamed_cfstring_.72:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.71
	.quad	6                               ; 0x6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.73:               ; @OBJC_METH_VAR_NAME_.73
	.asciz	"systemImageNamed:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.74
_OBJC_SELECTOR_REFERENCES_.74:
	.quad	l_OBJC_METH_VAR_NAME_.73

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.75:               ; @OBJC_METH_VAR_NAME_.75
	.asciz	"addEntry:image:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.76
_OBJC_SELECTOR_REFERENCES_.76:
	.quad	l_OBJC_METH_VAR_NAME_.75

	.section	__TEXT,__cstring,cstring_literals
l_.str.78:                              ; @.str.78
	.asciz	"Drag the slider on the editor to see changes in real-time"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.79
l__unnamed_cfstring_.79:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.78
	.quad	57                              ; 0x39

	.section	__TEXT,__cstring,cstring_literals
l_.str.81:                              ; @.str.81
	.asciz	"slider.horizontal.3"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.82
l__unnamed_cfstring_.82:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.81
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.84:                              ; @.str.84
	.asciz	"Tap the label underneath the slider and type in a value for precise control"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.85
l__unnamed_cfstring_.85:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.84
	.quad	75                              ; 0x4b

	.section	__TEXT,__cstring,cstring_literals
l_.str.87:                              ; @.str.87
	.asciz	"wand.and.rays"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.88
l__unnamed_cfstring_.88:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.87
	.quad	13                              ; 0xd

	.section	__TEXT,__cstring,cstring_literals
l_.str.90:                              ; @.str.90
	.asciz	"Tap this icon on the editor to edit layout for the current page only"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.91
l__unnamed_cfstring_.91:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.90
	.quad	68                              ; 0x44

	.section	__TEXT,__cstring,cstring_literals
l_.str.93:                              ; @.str.93
	.asciz	"doc"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.94
l__unnamed_cfstring_.94:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.93
	.quad	3                               ; 0x3

	.section	__TEXT,__cstring,cstring_literals
l_.str.96:                              ; @.str.96
	.asciz	"See the preference pane in the Settings app for even more options"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.97
l__unnamed_cfstring_.97:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.96
	.quad	65                              ; 0x41

	.section	__TEXT,__cstring,cstring_literals
l_.str.99:                              ; @.str.99
	.asciz	"gearshape"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.100
l__unnamed_cfstring_.100:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.99
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.102:                             ; @.str.102
	.asciz	"gear"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.103
l__unnamed_cfstring_.103:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.102
	.quad	4                               ; 0x4

	.section	__TEXT,__cstring,cstring_literals
l_.str.105:                             ; @.str.105
	.asciz	"If you encounter a bug, don't hesitate to report it! Please include your device and iOS version."

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.106
l__unnamed_cfstring_.106:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.105
	.quad	96                              ; 0x60

	.section	__TEXT,__cstring,cstring_literals
l_.str.108:                             ; @.str.108
	.asciz	"ladybug"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.109
l__unnamed_cfstring_.109:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.108
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.111:                             ; @.str.111
	.asciz	"ant"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.112
l__unnamed_cfstring_.112:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.111
	.quad	3                               ; 0x3

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.113:              ; @OBJC_METH_VAR_NAME_.113
	.asciz	"homeScreenViewController"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.114
_OBJC_SELECTOR_REFERENCES_.114:
	.quad	l_OBJC_METH_VAR_NAME_.113

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.115:              ; @OBJC_METH_VAR_NAME_.115
	.asciz	"view"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.116
_OBJC_SELECTOR_REFERENCES_.116:
	.quad	l_OBJC_METH_VAR_NAME_.115

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.117:              ; @OBJC_METH_VAR_NAME_.117
	.asciz	"window"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.118
_OBJC_SELECTOR_REFERENCES_.118:
	.quad	l_OBJC_METH_VAR_NAME_.117

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.119:              ; @OBJC_METH_VAR_NAME_.119
	.asciz	"presentedViewController"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.120
_OBJC_SELECTOR_REFERENCES_.120:
	.quad	l_OBJC_METH_VAR_NAME_.119

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.121:              ; @OBJC_METH_VAR_NAME_.121
	.asciz	"presentViewController:animated:completion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.122
_OBJC_SELECTOR_REFERENCES_.122:
	.quad	l_OBJC_METH_VAR_NAME_.121

	.section	__TEXT,__cstring,cstring_literals
l_.str.123:                             ; @.str.123
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_48_ea8_32s40s_e5_v8?0l" ; @"__block_descriptor_48_ea8_32s40s_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_48_ea8_32s40s_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_48_ea8_32s40s_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_48_ea8_32s40s_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	48                              ; 0x30
	.quad	___copy_helper_block_ea8_32s40s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_ea8_32s40s@AUTH(ia,0,addr)
	.quad	l_.str.123
	.quad	512                             ; 0x200

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.124:              ; @OBJC_METH_VAR_NAME_.124
	.asciz	"onSpringboardLaunched"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.125
_OBJC_SELECTOR_REFERENCES_.125:
	.quad	l_OBJC_METH_VAR_NAME_.124

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.126"
_OBJC_CLASSLIST_REFERENCES_$_.126:
	.quad	_OBJC_CLASS_$_NSNotificationCenter

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.127:              ; @OBJC_METH_VAR_NAME_.127
	.asciz	"defaultCenter"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.128
_OBJC_SELECTOR_REFERENCES_.128:
	.quad	l_OBJC_METH_VAR_NAME_.127

	.section	__TEXT,__cstring,cstring_literals
l_.str.130:                             ; @.str.130
	.asciz	"alpha"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.131
l__unnamed_cfstring_.131:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.130
	.quad	5                               ; 0x5

	.section	__DATA,__objc_floatobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantfloatnumber_
l__unnamed_nsconstantfloatnumber_:
	.quad	_OBJC_CLASS_$_NSConstantFloatNumber@AUTH(da,27361,addr)
	.long	0x00000000                      ; float 0
	.space	4

	.section	__TEXT,__cstring,cstring_literals
l_.str.133:                             ; @.str.133
	.asciz	"animationDuration"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.134
l__unnamed_cfstring_.134:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.133
	.quad	17                              ; 0x11

	.section	__DATA,__objc_floatobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantfloatnumber_.136
l__unnamed_nsconstantfloatnumber_.136:
	.quad	_OBJC_CLASS_$_NSConstantFloatNumber@AUTH(da,27361,addr)
	.long	0x3e99999a                      ; float 0.300000012
	.space	4

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage
__unnamed_array_storage:
	.quad	l__unnamed_cfstring_.131
	.quad	l__unnamed_cfstring_.134

	.p2align	3, 0x0                          ; @_unnamed_array_storage.137
__unnamed_array_storage.137:
	.quad	l__unnamed_nsconstantfloatnumber_
	.quad	l__unnamed_nsconstantfloatnumber_.136

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_
l__unnamed_nsdictionary_:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage
	.quad	__unnamed_array_storage.137

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.138:              ; @OBJC_METH_VAR_NAME_.138
	.asciz	"postNotificationName:object:userInfo:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.139
_OBJC_SELECTOR_REFERENCES_.139:
	.quad	l_OBJC_METH_VAR_NAME_.138

	.section	__DATA,__objc_floatobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsconstantfloatnumber_.141
l__unnamed_nsconstantfloatnumber_.141:
	.quad	_OBJC_CLASS_$_NSConstantFloatNumber@AUTH(da,27361,addr)
	.long	0x3f800000                      ; float 1
	.space	4

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage.143
__unnamed_array_storage.143:
	.quad	l__unnamed_cfstring_.131
	.quad	l__unnamed_cfstring_.134

	.p2align	3, 0x0                          ; @_unnamed_array_storage.144
__unnamed_array_storage.144:
	.quad	l__unnamed_nsconstantfloatnumber_.141
	.quad	l__unnamed_nsconstantfloatnumber_.136

	.section	__DATA,__objc_dictobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsdictionary_.145
l__unnamed_nsdictionary_.145:
	.quad	_OBJC_CLASS_$_NSConstantDictionary@AUTH(da,27361,addr)
	.quad	1                               ; 0x1
	.quad	2                               ; 0x2
	.quad	__unnamed_array_storage.143
	.quad	__unnamed_array_storage.144

	.section	__DATA,__rl_ctors,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_tweak_name
	.quad	__ZL24_logosLocalCtor_b2edea14iPPcS0_
	.section	__DATA,__objc_imageinfo,regular,no_dead_strip
L_OBJC_IMAGE_INFO:
	.long	0
	.long	80

	.section	__TEXT,__cstring,cstring_literals
l_rl_tweak_name:
	.asciz	"Atria"
.subsections_via_symbols
