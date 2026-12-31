	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
                                        ; Start of file scope inline assembly


                                        ; End of file scope inline assembly
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL57_logos_property$_ungrouped$SBIconListModel$_atriaLocationP15SBIconListModelP13objc_selector
__ZL57_logos_property$_ungrouped$SBIconListModel$_atriaLocationP15SBIconListModelP13objc_selector: ; @"_ZL57_logos_property$_ungrouped$SBIconListModel$_atriaLocationP15SBIconListModelP13objc_selector"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	adrp	x16, __ZL57_logos_property$_ungrouped$SBIconListModel$_atriaLocationP15SBIconListModelP13objc_selector@PAGE
	add	x16, x16, __ZL57_logos_property$_ungrouped$SBIconListModel$_atriaLocationP15SBIconListModelP13objc_selector@PAGEOFF
	paciza	x16
	mov	x1, x16
	bl	_rl_objc_getAssociatedObject
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp226
	brk	#0xc471
Ltmp226:
	b	_objc_autoreleaseReturnValue
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZL60_logos_property$_ungrouped$SBIconListModel$set_atriaLocationP15SBIconListModelP13objc_selectorP8NSString
__ZL60_logos_property$_ungrouped$SBIconListModel$set_atriaLocationP15SBIconListModelP13objc_selectorP8NSString: ; @"_ZL60_logos_property$_ungrouped$SBIconListModel$set_atriaLocationP15SBIconListModelP13objc_selectorP8NSString"
	.cfi_startproc
; %bb.0:
	adrp	x16, __ZL57_logos_property$_ungrouped$SBIconListModel$_atriaLocationP15SBIconListModelP13objc_selector@PAGE
	add	x16, x16, __ZL57_logos_property$_ungrouped$SBIconListModel$_atriaLocationP15SBIconListModelP13objc_selector@PAGEOFF
	paciza	x16
	mov	x1, x16
	mov	w3, #1                          ; =0x1
	b	_rl_objc_setAssociatedObject
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function _ZL24_logosLocalCtor_e6aabc04iPPcS0_
lCPI2_0:
	.byte	64                              ; 0x40
	.byte	64                              ; 0x40
	.byte	58                              ; 0x3a
	.byte	0                               ; 0x0
	.space	1
	.space	1
	.space	1
	.space	1
lCPI2_1:
	.byte	118                             ; 0x76
	.byte	64                              ; 0x40
	.byte	58                              ; 0x3a
	.byte	0                               ; 0x0
	.space	1
	.space	1
	.space	1
	.space	1
lCPI2_2:
	.byte	64                              ; 0x40
	.byte	58                              ; 0x3a
	.byte	81                              ; 0x51
	.byte	0                               ; 0x0
	.space	1
	.space	1
	.space	1
	.space	1
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__ZL24_logosLocalCtor_e6aabc04iPPcS0_:  ; @_ZL24_logosLocalCtor_e6aabc04iPPcS0_
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception0
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-64]!           ; 16-byte Folded Spill
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	sub	sp, sp, #1312
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w27, -56
	.cfi_offset w28, -64
Lloh0:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh1:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh2:
	ldr	x8, [x8]
	stur	x8, [x29, #-56]
	adrp	x21, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh3:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh4:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp0:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp1:
; %bb.1:
	mov	x19, x0
Lloh5:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.2@PAGE
Lloh6:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.2@PAGEOFF]
Ltmp2:
	bl	_objc_msgSend
Ltmp3:
; %bb.2:
	cbz	w0, LBB2_40
; %bb.3:
Lloh7:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.4@PAGE
Lloh8:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.4@PAGEOFF]
Ltmp4:
Lloh9:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh10:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
Ltmp5:
; %bb.4:
	cbz	w0, LBB2_40
; %bb.5:
Ltmp6:
Lloh11:
	adrp	x8, l_.str.8@PAGE
Lloh12:
	add	x8, x8, l_.str.8@PAGEOFF
	str	x8, [sp]
Lloh13:
	adrp	x0, l__unnamed_cfstring_.7@PAGE
Lloh14:
	add	x0, x0, l__unnamed_cfstring_.7@PAGEOFF
	bl	_rl_log
Ltmp7:
; %bb.6:
Ltmp9:
Lloh15:
	adrp	x0, l_.str.9@PAGE
Lloh16:
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_rl_getClass
Ltmp10:
; %bb.7:
	mov	x20, x0
Lloh17:
	adrp	x8, l_.str.10@PAGE
Lloh18:
	add	x8, x8, l_.str.10@PAGEOFF
Lloh19:
	adrp	x9, l_.str.11@PAGE
Lloh20:
	add	x9, x9, l_.str.11@PAGEOFF
	str	x8, [sp, #1048]
	str	x9, [sp, #1056]
Lloh21:
	adrp	x8, l_.str.12@PAGE
Lloh22:
	add	x8, x8, l_.str.12@PAGEOFF
Lloh23:
	adrp	x9, l_.str.13@PAGE
Lloh24:
	add	x9, x9, l_.str.13@PAGEOFF
	str	x8, [sp, #1064]
	str	x9, [sp, #1072]
Lloh25:
	adrp	x8, l_.str.14@PAGE
Lloh26:
	add	x8, x8, l_.str.14@PAGEOFF
	str	x8, [sp, #1080]
	str	x9, [sp, #1088]
Ltmp12:
Lloh27:
	adrp	x1, l_.str.15@PAGE
Lloh28:
	add	x1, x1, l_.str.15@PAGEOFF
	add	x2, sp, #1048
	mov	w3, #3                          ; =0x3
	bl	_rl_class_addProperty
Ltmp13:
; %bb.8:
Lloh29:
	adrp	x22, l_.str.17@PAGE
Lloh30:
	add	x22, x22, l_.str.17@PAGEOFF
	str	x22, [sp]
Lloh31:
	adrp	x2, l_.str.16@PAGE
Lloh32:
	add	x2, x2, l_.str.16@PAGEOFF
	add	x0, sp, #16
	mov	w1, #1024                       ; =0x400
	bl	_snprintf
Lloh33:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.19@PAGE
Lloh34:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.19@PAGEOFF]
Ltmp15:
	adrp	x16, __ZL57_logos_property$_ungrouped$SBIconListModel$_atriaLocationP15SBIconListModelP13objc_selector@PAGE
	add	x16, x16, __ZL57_logos_property$_ungrouped$SBIconListModel$_atriaLocationP15SBIconListModelP13objc_selector@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #16
	mov	x0, x20
	bl	_rl_class_addMethod
Ltmp16:
; %bb.9:
	str	x22, [sp]
Lloh35:
	adrp	x2, l_.str.20@PAGE
Lloh36:
	add	x2, x2, l_.str.20@PAGEOFF
	add	x0, sp, #16
	mov	w1, #1024                       ; =0x400
	bl	_snprintf
Lloh37:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.22@PAGE
Lloh38:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.22@PAGEOFF]
Ltmp17:
	adrp	x16, __ZL60_logos_property$_ungrouped$SBIconListModel$set_atriaLocationP15SBIconListModelP13objc_selectorP8NSString@PAGE
	add	x16, x16, __ZL60_logos_property$_ungrouped$SBIconListModel$set_atriaLocationP15SBIconListModelP13objc_selectorP8NSString@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #16
	mov	x0, x20
	bl	_rl_class_addMethod
Ltmp18:
; %bb.10:
Lloh39:
	adrp	x8, lCPI2_0@PAGE
Lloh40:
	ldr	d0, [x8, lCPI2_0@PAGEOFF]
	str	s0, [sp, #16]
Lloh41:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh42:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
Ltmp20:
	adrp	x16, __ZL55_logos_method$_ungrouped$SBIconListModel$_atriaListViewP15SBIconListModelP13objc_selector@PAGE
	add	x16, x16, __ZL55_logos_method$_ungrouped$SBIconListModel$_atriaListViewP15SBIconListModelP13objc_selector@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #16
	mov	x0, x20
	bl	_rl_class_addMethod
Ltmp21:
; %bb.11:
Lloh43:
	adrp	x8, lCPI2_1@PAGE
Lloh44:
	ldr	d0, [x8, lCPI2_1@PAGEOFF]
	str	s0, [sp, #16]
Lloh45:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.26@PAGE
Lloh46:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.26@PAGEOFF]
Ltmp23:
	adrp	x16, __ZL67_logos_method$_ungrouped$SBIconListModel$_atriaUpdateModelGridSizesP15SBIconListModelP13objc_selector@PAGE
	add	x16, x16, __ZL67_logos_method$_ungrouped$SBIconListModel$_atriaUpdateModelGridSizesP15SBIconListModelP13objc_selector@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #16
	mov	x0, x20
	bl	_rl_class_addMethod
Ltmp24:
; %bb.12:
	ldr	x0, [x21, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh47:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh48:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
Ltmp26:
	bl	_objc_msgSend
Ltmp27:
; %bb.13:
	mov	x21, x0
	tbnz	w0, #0, LBB2_19
; %bb.14:
Ltmp28:
Lloh49:
	adrp	x0, l_.str.9@PAGE
Lloh50:
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_rl_getClass
Ltmp29:
; %bb.15:
	mov	x20, x0
Lloh51:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.30@PAGE
Lloh52:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.30@PAGEOFF]
Ltmp30:
Lloh53:
	adrp	x3, __ZL53_logos_orig$ModelLimits$SBIconListModel$copyWithZone$@PAGE
Lloh54:
	add	x3, x3, __ZL53_logos_orig$ModelLimits$SBIconListModel$copyWithZone$@PAGEOFF
	adrp	x16, __ZL55_logos_method$ModelLimits$SBIconListModel$copyWithZone$P15SBIconListModelP13objc_selectorP7_NSZone@PAGE
	add	x16, x16, __ZL55_logos_method$ModelLimits$SBIconListModel$copyWithZone$P15SBIconListModelP13objc_selectorP7_NSZone@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp31:
; %bb.16:
Lloh55:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh56:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp32:
Lloh57:
	adrp	x3, __ZL48_logos_orig$ModelLimits$SBIconListModel$gridSize@PAGE
Lloh58:
	add	x3, x3, __ZL48_logos_orig$ModelLimits$SBIconListModel$gridSize@PAGEOFF
	adrp	x16, __ZL50_logos_method$ModelLimits$SBIconListModel$gridSizeP15SBIconListModelP13objc_selector@PAGE
	add	x16, x16, __ZL50_logos_method$ModelLimits$SBIconListModel$gridSizeP15SBIconListModelP13objc_selector@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x20
	bl	_MSHookMessageEx
Ltmp33:
; %bb.17:
Lloh59:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.34@PAGE
Lloh60:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
Ltmp34:
Lloh61:
	adrp	x3, __ZL56_logos_orig$ModelLimits$SBIconListModel$maxNumberOfIcons@PAGE
Lloh62:
	add	x3, x3, __ZL56_logos_orig$ModelLimits$SBIconListModel$maxNumberOfIcons@PAGEOFF
	adrp	x16, __ZL58_logos_method$ModelLimits$SBIconListModel$maxNumberOfIconsP15SBIconListModelP13objc_selector@PAGE
	add	x16, x16, __ZL58_logos_method$ModelLimits$SBIconListModel$maxNumberOfIconsP15SBIconListModelP13objc_selector@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x20
	bl	_MSHookMessageEx
Ltmp35:
; %bb.18:
Lloh63:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.36@PAGE
Lloh64:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.36@PAGEOFF]
Ltmp36:
Lloh65:
	adrp	x3, __ZL57_logos_orig$ModelLimits$SBIconListModel$numberOfFreeSlots@PAGE
Lloh66:
	add	x3, x3, __ZL57_logos_orig$ModelLimits$SBIconListModel$numberOfFreeSlots@PAGEOFF
	adrp	x16, __ZL59_logos_method$ModelLimits$SBIconListModel$numberOfFreeSlotsP15SBIconListModelP13objc_selector@PAGE
	add	x16, x16, __ZL59_logos_method$ModelLimits$SBIconListModel$numberOfFreeSlotsP15SBIconListModelP13objc_selector@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x20
	bl	_MSHookMessageEx
Ltmp37:
LBB2_19:
Lloh67:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.38@PAGE
Lloh68:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.38@PAGEOFF]
Ltmp39:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp40:
; %bb.20:
	cmp	x0, #14
	b.lo	LBB2_40
; %bb.21:
Ltmp41:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp42:
; %bb.22:
	cmp	x0, #14
	b.hi	LBB2_25
; %bb.23:
Ltmp43:
Lloh69:
	adrp	x0, l_.str.9@PAGE
Lloh70:
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_rl_getClass
Ltmp44:
; %bb.24:
	mov	w8, #29501                      ; =0x733d
	movk	w8, #32115, lsl #16
	str	w8, [sp, #32]
Lloh71:
	adrp	x8, l_.str.39@PAGE
Lloh72:
	add	x8, x8, l_.str.39@PAGEOFF
Lloh73:
	ldr	q0, [x8]
	str	q0, [sp, #16]
Lloh74:
	adrp	x8, lCPI2_2@PAGE
Lloh75:
	ldr	d0, [x8, lCPI2_2@PAGEOFF]
	str	s0, [sp, #36]
Lloh76:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh77:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
Ltmp46:
	adrp	x16, __ZL74_logos_method$IconListModelFix14$SBIconListModel$gridSizeForGridSizeClass$P15SBIconListModelP13objc_selectorm@PAGE
	add	x16, x16, __ZL74_logos_method$IconListModelFix14$SBIconListModel$gridSizeForGridSizeClass$P15SBIconListModelP13objc_selectorm@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #16
	bl	_rl_class_addMethod
Ltmp47:
LBB2_25:
	cbz	w21, LBB2_34
; %bb.26:
Lloh78:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.47@PAGE
Lloh79:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.47@PAGEOFF]
Ltmp49:
Lloh80:
	adrp	x2, l__unnamed_cfstring_.45@PAGE
Lloh81:
	add	x2, x2, l__unnamed_cfstring_.45@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
Ltmp50:
; %bb.27:
	cmp	w0, #4
	b.ne	LBB2_34
; %bb.28:
Ltmp51:
Lloh82:
	adrp	x2, l__unnamed_cfstring_.50@PAGE
Lloh83:
	add	x2, x2, l__unnamed_cfstring_.50@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
Ltmp52:
; %bb.29:
	cmp	w0, #6
	b.ne	LBB2_34
; %bb.30:
Lloh84:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.55@PAGE
Lloh85:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.55@PAGEOFF]
Ltmp53:
Lloh86:
	adrp	x2, l__unnamed_cfstring_.53@PAGE
Lloh87:
	add	x2, x2, l__unnamed_cfstring_.53@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
Ltmp54:
; %bb.31:
	fcmp	s0, #0.0
	b.ne	LBB2_34
; %bb.32:
Ltmp55:
Lloh88:
	adrp	x2, l__unnamed_cfstring_.58@PAGE
Lloh89:
	add	x2, x2, l__unnamed_cfstring_.58@PAGEOFF
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
Ltmp56:
; %bb.33:
	fcmp	s0, #0.0
	b.eq	LBB2_36
LBB2_34:
Ltmp57:
Lloh90:
	adrp	x0, l_.str.59@PAGE
Lloh91:
	add	x0, x0, l_.str.59@PAGEOFF
	bl	_rl_getClass
Ltmp58:
; %bb.35:
Lloh92:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.61@PAGE
Lloh93:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.61@PAGEOFF]
Ltmp59:
Lloh94:
	adrp	x3, __ZL71_logos_orig$Widgets14$SBIconListView$originForIconAtCoordinate$metrics$@PAGE
Lloh95:
	add	x3, x3, __ZL71_logos_orig$Widgets14$SBIconListView$originForIconAtCoordinate$metrics$@PAGEOFF
	adrp	x16, __ZL73_logos_method$Widgets14$SBIconListView$originForIconAtCoordinate$metrics$P14SBIconListViewP13objc_selector16SBIconCoordinateP27SBIconListViewLayoutMetrics@PAGE
	add	x16, x16, __ZL73_logos_method$Widgets14$SBIconListView$originForIconAtCoordinate$metrics$P14SBIconListViewP13objc_selector16SBIconCoordinateP27SBIconListViewLayoutMetrics@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp60:
LBB2_36:
Ltmp62:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
Ltmp63:
; %bb.37:
	cmp	x0, #16
	b.hi	LBB2_40
; %bb.38:
Ltmp65:
Lloh96:
	adrp	x0, l_.str.59@PAGE
Lloh97:
	add	x0, x0, l_.str.59@PAGEOFF
	bl	_rl_getClass
Ltmp66:
; %bb.39:
Lloh98:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh99:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp67:
Lloh100:
	adrp	x3, __ZL62_logos_orig$WidgetSizes14$SBIconListView$iconGridSizeForClass$@PAGE
Lloh101:
	add	x3, x3, __ZL62_logos_orig$WidgetSizes14$SBIconListView$iconGridSizeForClass$@PAGEOFF
	adrp	x16, __ZL64_logos_method$WidgetSizes14$SBIconListView$iconGridSizeForClass$P14SBIconListViewP13objc_selectorm@PAGE
	add	x16, x16, __ZL64_logos_method$WidgetSizes14$SBIconListView$iconGridSizeForClass$P14SBIconListViewP13objc_selectorm@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Ltmp68:
LBB2_40:
Ltmp72:
	mov	x0, x19
	bl	_objc_release
Ltmp73:
; %bb.41:
	ldur	x8, [x29, #-56]
Lloh102:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh103:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh104:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB2_43
; %bb.42:
	add	sp, sp, #1312
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #64             ; 16-byte Folded Reload
	retab
LBB2_43:
	bl	___stack_chk_fail
LBB2_44:
Ltmp48:
	b	LBB2_56
LBB2_45:
Ltmp45:
	b	LBB2_56
LBB2_46:
Ltmp69:
	b	LBB2_56
LBB2_47:
Ltmp61:
	b	LBB2_56
LBB2_48:
Ltmp25:
	b	LBB2_56
LBB2_49:
Ltmp22:
	b	LBB2_56
LBB2_50:
Ltmp14:
	b	LBB2_56
LBB2_51:
Ltmp11:
	b	LBB2_56
LBB2_52:
Ltmp19:
	b	LBB2_56
LBB2_53:
Ltmp38:
	b	LBB2_56
LBB2_54:
Ltmp64:
	b	LBB2_56
LBB2_55:
Ltmp8:
LBB2_56:
	mov	x20, x0
Ltmp70:
	mov	x0, x19
	bl	_objc_release
Ltmp71:
	b	LBB2_58
LBB2_57:
Ltmp74:
	mov	x20, x0
LBB2_58:
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh3, Lloh4
	.loh AdrpLdrGotLdr	Lloh0, Lloh1, Lloh2
	.loh AdrpLdr	Lloh5, Lloh6
	.loh AdrpAdd	Lloh9, Lloh10
	.loh AdrpLdr	Lloh7, Lloh8
	.loh AdrpAdd	Lloh13, Lloh14
	.loh AdrpAdd	Lloh11, Lloh12
	.loh AdrpAdd	Lloh15, Lloh16
	.loh AdrpAdd	Lloh27, Lloh28
	.loh AdrpAdd	Lloh25, Lloh26
	.loh AdrpAdd	Lloh23, Lloh24
	.loh AdrpAdd	Lloh21, Lloh22
	.loh AdrpAdd	Lloh19, Lloh20
	.loh AdrpAdd	Lloh17, Lloh18
	.loh AdrpLdr	Lloh33, Lloh34
	.loh AdrpAdd	Lloh31, Lloh32
	.loh AdrpAdd	Lloh29, Lloh30
	.loh AdrpLdr	Lloh37, Lloh38
	.loh AdrpAdd	Lloh35, Lloh36
	.loh AdrpLdr	Lloh41, Lloh42
	.loh AdrpAdrp	Lloh39, Lloh41
	.loh AdrpLdr	Lloh39, Lloh40
	.loh AdrpLdr	Lloh45, Lloh46
	.loh AdrpAdrp	Lloh43, Lloh45
	.loh AdrpLdr	Lloh43, Lloh44
	.loh AdrpLdr	Lloh47, Lloh48
	.loh AdrpAdd	Lloh49, Lloh50
	.loh AdrpAdd	Lloh53, Lloh54
	.loh AdrpLdr	Lloh51, Lloh52
	.loh AdrpAdd	Lloh57, Lloh58
	.loh AdrpLdr	Lloh55, Lloh56
	.loh AdrpAdd	Lloh61, Lloh62
	.loh AdrpLdr	Lloh59, Lloh60
	.loh AdrpAdd	Lloh65, Lloh66
	.loh AdrpLdr	Lloh63, Lloh64
	.loh AdrpLdr	Lloh67, Lloh68
	.loh AdrpAdd	Lloh69, Lloh70
	.loh AdrpLdr	Lloh76, Lloh77
	.loh AdrpAdrp	Lloh74, Lloh76
	.loh AdrpLdr	Lloh74, Lloh75
	.loh AdrpAddLdr	Lloh71, Lloh72, Lloh73
	.loh AdrpAdd	Lloh80, Lloh81
	.loh AdrpLdr	Lloh78, Lloh79
	.loh AdrpAdd	Lloh82, Lloh83
	.loh AdrpAdd	Lloh86, Lloh87
	.loh AdrpLdr	Lloh84, Lloh85
	.loh AdrpAdd	Lloh88, Lloh89
	.loh AdrpAdd	Lloh90, Lloh91
	.loh AdrpAdd	Lloh94, Lloh95
	.loh AdrpLdr	Lloh92, Lloh93
	.loh AdrpAdd	Lloh96, Lloh97
	.loh AdrpAdd	Lloh100, Lloh101
	.loh AdrpLdr	Lloh98, Lloh99
	.loh AdrpLdrGotLdr	Lloh102, Lloh103, Lloh104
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
	.uleb128 Ltmp0-Lfunc_begin0             ; >> Call Site 1 <<
	.uleb128 Ltmp1-Ltmp0                    ;   Call between Ltmp0 and Ltmp1
	.uleb128 Ltmp74-Lfunc_begin0            ;     jumps to Ltmp74
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp2-Lfunc_begin0             ; >> Call Site 2 <<
	.uleb128 Ltmp7-Ltmp2                    ;   Call between Ltmp2 and Ltmp7
	.uleb128 Ltmp8-Lfunc_begin0             ;     jumps to Ltmp8
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp9-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Ltmp10-Ltmp9                   ;   Call between Ltmp9 and Ltmp10
	.uleb128 Ltmp11-Lfunc_begin0            ;     jumps to Ltmp11
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp12-Lfunc_begin0            ; >> Call Site 4 <<
	.uleb128 Ltmp13-Ltmp12                  ;   Call between Ltmp12 and Ltmp13
	.uleb128 Ltmp14-Lfunc_begin0            ;     jumps to Ltmp14
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp15-Lfunc_begin0            ; >> Call Site 5 <<
	.uleb128 Ltmp18-Ltmp15                  ;   Call between Ltmp15 and Ltmp18
	.uleb128 Ltmp19-Lfunc_begin0            ;     jumps to Ltmp19
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp20-Lfunc_begin0            ; >> Call Site 6 <<
	.uleb128 Ltmp21-Ltmp20                  ;   Call between Ltmp20 and Ltmp21
	.uleb128 Ltmp22-Lfunc_begin0            ;     jumps to Ltmp22
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp23-Lfunc_begin0            ; >> Call Site 7 <<
	.uleb128 Ltmp24-Ltmp23                  ;   Call between Ltmp23 and Ltmp24
	.uleb128 Ltmp25-Lfunc_begin0            ;     jumps to Ltmp25
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp26-Lfunc_begin0            ; >> Call Site 8 <<
	.uleb128 Ltmp27-Ltmp26                  ;   Call between Ltmp26 and Ltmp27
	.uleb128 Ltmp64-Lfunc_begin0            ;     jumps to Ltmp64
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp28-Lfunc_begin0            ; >> Call Site 9 <<
	.uleb128 Ltmp37-Ltmp28                  ;   Call between Ltmp28 and Ltmp37
	.uleb128 Ltmp38-Lfunc_begin0            ;     jumps to Ltmp38
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp39-Lfunc_begin0            ; >> Call Site 10 <<
	.uleb128 Ltmp42-Ltmp39                  ;   Call between Ltmp39 and Ltmp42
	.uleb128 Ltmp64-Lfunc_begin0            ;     jumps to Ltmp64
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp43-Lfunc_begin0            ; >> Call Site 11 <<
	.uleb128 Ltmp44-Ltmp43                  ;   Call between Ltmp43 and Ltmp44
	.uleb128 Ltmp45-Lfunc_begin0            ;     jumps to Ltmp45
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp46-Lfunc_begin0            ; >> Call Site 12 <<
	.uleb128 Ltmp47-Ltmp46                  ;   Call between Ltmp46 and Ltmp47
	.uleb128 Ltmp48-Lfunc_begin0            ;     jumps to Ltmp48
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp49-Lfunc_begin0            ; >> Call Site 13 <<
	.uleb128 Ltmp56-Ltmp49                  ;   Call between Ltmp49 and Ltmp56
	.uleb128 Ltmp64-Lfunc_begin0            ;     jumps to Ltmp64
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp57-Lfunc_begin0            ; >> Call Site 14 <<
	.uleb128 Ltmp60-Ltmp57                  ;   Call between Ltmp57 and Ltmp60
	.uleb128 Ltmp61-Lfunc_begin0            ;     jumps to Ltmp61
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp62-Lfunc_begin0            ; >> Call Site 15 <<
	.uleb128 Ltmp63-Ltmp62                  ;   Call between Ltmp62 and Ltmp63
	.uleb128 Ltmp64-Lfunc_begin0            ;     jumps to Ltmp64
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp65-Lfunc_begin0            ; >> Call Site 16 <<
	.uleb128 Ltmp68-Ltmp65                  ;   Call between Ltmp65 and Ltmp68
	.uleb128 Ltmp69-Lfunc_begin0            ;     jumps to Ltmp69
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp72-Lfunc_begin0            ; >> Call Site 17 <<
	.uleb128 Ltmp73-Ltmp72                  ;   Call between Ltmp72 and Ltmp73
	.uleb128 Ltmp74-Lfunc_begin0            ;     jumps to Ltmp74
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp73-Lfunc_begin0            ; >> Call Site 18 <<
	.uleb128 Ltmp70-Ltmp73                  ;   Call between Ltmp73 and Ltmp70
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp70-Lfunc_begin0            ; >> Call Site 19 <<
	.uleb128 Ltmp71-Ltmp70                  ;   Call between Ltmp70 and Ltmp71
	.uleb128 Ltmp74-Lfunc_begin0            ;     jumps to Ltmp74
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp71-Lfunc_begin0            ; >> Call Site 20 <<
	.uleb128 Lfunc_end0-Ltmp71              ;   Call between Ltmp71 and Lfunc_end0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL55_logos_method$_ungrouped$SBIconListModel$_atriaListViewP15SBIconListModelP13objc_selector
__ZL55_logos_method$_ungrouped$SBIconListModel$_atriaListViewP15SBIconListModelP13objc_selector: ; @"_ZL55_logos_method$_ungrouped$SBIconListModel$_atriaListViewP15SBIconListModelP13objc_selector"
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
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
	mov	x20, x0
Lloh105:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh106:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh107:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh108:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh109:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.65@PAGE
Lloh110:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.65@PAGEOFF]
Ltmp75:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp76:
; %bb.1:
	mov	x21, x0
Lloh111:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.67@PAGE
Lloh112:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.67@PAGEOFF]
Ltmp78:
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp79:
; %bb.2:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp227
	brk	#0xc471
Ltmp227:
	b	_objc_autoreleaseReturnValue
LBB3_3:
Ltmp80:
	mov	x20, x0
	mov	x0, x21
	bl	_objc_release
	b	LBB3_5
LBB3_4:
Ltmp77:
	mov	x20, x0
LBB3_5:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh109, Lloh110
	.loh AdrpLdr	Lloh107, Lloh108
	.loh AdrpAdrp	Lloh105, Lloh107
	.loh AdrpLdr	Lloh105, Lloh106
	.loh AdrpLdr	Lloh111, Lloh112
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
	.uleb128 Ltmp75-Lfunc_begin1            ;   Call between Lfunc_begin1 and Ltmp75
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp75-Lfunc_begin1            ; >> Call Site 2 <<
	.uleb128 Ltmp76-Ltmp75                  ;   Call between Ltmp75 and Ltmp76
	.uleb128 Ltmp77-Lfunc_begin1            ;     jumps to Ltmp77
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp78-Lfunc_begin1            ; >> Call Site 3 <<
	.uleb128 Ltmp79-Ltmp78                  ;   Call between Ltmp78 and Ltmp79
	.uleb128 Ltmp80-Lfunc_begin1            ;     jumps to Ltmp80
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp79-Lfunc_begin1            ; >> Call Site 4 <<
	.uleb128 Lfunc_end1-Ltmp79              ;   Call between Ltmp79 and Lfunc_end1
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL67_logos_method$_ungrouped$SBIconListModel$_atriaUpdateModelGridSizesP15SBIconListModelP13objc_selector
__ZL67_logos_method$_ungrouped$SBIconListModel$_atriaUpdateModelGridSizesP15SBIconListModelP13objc_selector: ; @"_ZL67_logos_method$_ungrouped$SBIconListModel$_atriaUpdateModelGridSizesP15SBIconListModelP13objc_selector"
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception2
; %bb.0:
	pacibsp
	sub	sp, sp, #128
	stp	d9, d8, [sp, #32]               ; 16-byte Folded Spill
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
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	mov	x20, x0
	adrp	x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh113:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh114:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh115:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.38@PAGE
Lloh116:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.38@PAGEOFF]
Ltmp81:
	bl	_objc_msgSend
Ltmp82:
; %bb.1:
	cmp	x0, #14
	b.lo	LBB4_26
; %bb.2:
Lloh117:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.19@PAGE
Lloh118:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.19@PAGEOFF]
Ltmp83:
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp84:
; %bb.3:
	mov	x22, x0
	cbz	x0, LBB4_26
; %bb.4:
Ltmp86:
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp87:
; %bb.5:
	mov	x23, x0
Lloh119:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.72@PAGE
Lloh120:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.72@PAGEOFF]
Ltmp89:
Lloh121:
	adrp	x2, l__unnamed_cfstring_.70@PAGE
Lloh122:
	add	x2, x2, l__unnamed_cfstring_.70@PAGEOFF
	bl	_objc_msgSend
Ltmp90:
; %bb.6:
	mov	x24, x0
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	tbz	w24, #0, LBB4_26
; %bb.7:
Lloh123:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.32@PAGE
Lloh124:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.32@PAGEOFF]
Ltmp92:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp93:
; %bb.8:
Lloh125:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.24@PAGE
Lloh126:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.24@PAGEOFF]
Ltmp95:
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp96:
; %bb.9:
	mov	x25, x0
Lloh127:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.74@PAGE
Lloh128:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.74@PAGEOFF]
Ltmp98:
Lloh129:
	adrp	x2, l__unnamed_cfstring_.45@PAGE
Lloh130:
	add	x2, x2, l__unnamed_cfstring_.45@PAGEOFF
	mov	x0, x19
	mov	x1, x24
	mov	x3, x25
	bl	_objc_msgSend
Ltmp99:
; %bb.10:
	mov	x22, x0
	mov	x0, x25
	bl	_objc_release
Ltmp101:
	mov	x0, x20
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp102:
; %bb.11:
Ltmp103:
	mov	x25, x0
Lloh131:
	adrp	x2, l__unnamed_cfstring_.50@PAGE
Lloh132:
	add	x2, x2, l__unnamed_cfstring_.50@PAGEOFF
	mov	x0, x19
	mov	x1, x24
	mov	x3, x25
	bl	_objc_msgSend
Ltmp104:
; %bb.12:
	mov	x23, x0
	mov	x0, x25
	bl	_objc_release
	strh	w23, [sp, #30]
	strh	w22, [sp, #28]
Ltmp106:
Lloh133:
	adrp	x1, l_.str.75@PAGE
Lloh134:
	add	x1, x1, l_.str.75@PAGEOFF
Lloh135:
	adrp	x2, l_.str.76@PAGE
Lloh136:
	add	x2, x2, l_.str.76@PAGEOFF
	mov	x0, x20
	bl	__ZL14ARIIvarHasTypeP11objc_objectPKcS2_
Ltmp107:
; %bb.13:
	cbz	w0, LBB4_15
; %bb.14:
Ltmp108:
Lloh137:
	adrp	x1, l_.str.75@PAGE
Lloh138:
	add	x1, x1, l_.str.75@PAGEOFF
	add	x2, sp, #28
	mov	x0, x20
	mov	w3, #4                          ; =0x4
	mov	w4, #1                          ; =0x1
	bl	_rl_ivar_bytes
Ltmp109:
LBB4_15:
Lloh139:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.4@PAGE
Lloh140:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.4@PAGEOFF]
Ltmp111:
Lloh141:
	adrp	x2, l__unnamed_cfstring_.79@PAGE
Lloh142:
	add	x2, x2, l__unnamed_cfstring_.79@PAGEOFF
	mov	x0, x19
	bl	_objc_msgSend
Ltmp112:
; %bb.16:
	cbz	w0, LBB4_26
; %bb.17:
Ltmp113:
Lloh143:
	adrp	x1, l_.str.80@PAGE
Lloh144:
	add	x1, x1, l_.str.80@PAGEOFF
Lloh145:
	adrp	x2, l_.str.81@PAGE
Lloh146:
	add	x2, x2, l_.str.81@PAGEOFF
	mov	x0, x20
	bl	__ZL14ARIIvarHasTypeP11objc_objectPKcS2_
Ltmp114:
; %bb.18:
	cbz	w0, LBB4_26
; %bb.19:
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh147:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.83@PAGE
Lloh148:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.83@PAGEOFF]
Ltmp116:
	bl	_objc_msgSend
Ltmp117:
; %bb.20:
	mov	x24, x0
	ldr	x0, [x26, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp118:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp119:
; %bb.21:
	mov	x21, x0
Lloh149:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.85@PAGE
Lloh150:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.85@PAGEOFF]
Ltmp121:
	bl	_objc_msgSend
Ltmp122:
; %bb.22:
	mov	x25, x0
	sxtw	x8, w22
	sxtw	x9, w23
	ucvtf	d8, x9
	ucvtf	d9, x8
	mov	x0, x21
	bl	_objc_release
	cbz	w25, LBB4_24
; %bb.23:
	sub	x8, x24, #3
	cmp	x8, #1
	fmov	d0, #0.25000000
	fmul	d1, d9, d0
	fmov	d0, #5.00000000
	fdiv	d0, d8, d0
	fmov	d2, #0.50000000
	fmul	d2, d9, d2
	fmov	d3, #3.00000000
	fdiv	d3, d8, d3
	fmov	d4, #1.50000000
	fdiv	d5, d8, d4
	fmov	d6, #6.00000000
	fdiv	d6, d8, d6
	fdiv	d4, d9, d4
	fcsel	d8, d5, d4, hi
	fcsel	d9, d2, d3, hi
	fcsel	d2, d3, d2, hi
	fcsel	d0, d0, d1, hi
	fcsel	d1, d1, d6, hi
	b	LBB4_25
LBB4_24:
	fmov	d0, #0.50000000
	fmul	d1, d9, d0
	fmov	d2, #3.00000000
	fdiv	d0, d8, d2
	fadd	d3, d8, d8
	fdiv	d2, d3, d2
LBB4_25:
	fmov	d3, #0.50000000
	fadd	d2, d2, d3
	fcvtzs	w8, d2
	lsl	w8, w8, #16
	fadd	d2, d9, d3
	fcvtzs	w9, d2
	and	x10, x9, #0xffff
	fadd	d2, d8, d3
	fcvtzs	w11, d2
	orr	x8, x8, x11, lsl #48
	bfi	x8, x9, #32, #16
	bfxil	x8, x9, #0, #16
	fadd	d1, d1, d3
	fcvtzs	w9, d1
	fadd	d0, d0, d3
	fcvtzs	w11, d0
	lsl	w12, w11, #16
	orr	x11, x12, x11, lsl #48
	bfxil	x11, x9, #0, #16
	add	x9, x11, x10, lsl #32
	stp	x9, x8, [sp, #8]
Ltmp124:
Lloh151:
	adrp	x1, l_.str.80@PAGE
Lloh152:
	add	x1, x1, l_.str.80@PAGEOFF
	add	x2, sp, #8
	mov	x0, x20
	mov	w3, #16                         ; =0x10
	mov	w4, #1                          ; =0x1
	bl	_rl_ivar_bytes
Ltmp125:
LBB4_26:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #32]               ; 16-byte Folded Reload
	add	sp, sp, #128
	retab
LBB4_27:
Ltmp126:
	b	LBB4_42
LBB4_28:
Ltmp123:
	mov	x20, x0
	mov	x0, x21
	b	LBB4_39
LBB4_29:
Ltmp120:
	b	LBB4_42
LBB4_30:
Ltmp110:
	b	LBB4_42
LBB4_31:
Ltmp105:
	b	LBB4_33
LBB4_32:
Ltmp100:
LBB4_33:
	mov	x20, x0
	mov	x0, x25
	b	LBB4_39
LBB4_34:
Ltmp97:
	b	LBB4_42
LBB4_35:
Ltmp94:
	b	LBB4_42
LBB4_36:
Ltmp91:
	mov	x20, x0
	mov	x0, x23
	bl	_objc_release
	b	LBB4_38
LBB4_37:
Ltmp88:
	mov	x20, x0
LBB4_38:
	mov	x0, x22
LBB4_39:
	bl	_objc_release
	b	LBB4_43
LBB4_40:
Ltmp115:
	b	LBB4_42
LBB4_41:
Ltmp85:
LBB4_42:
	mov	x20, x0
LBB4_43:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh115, Lloh116
	.loh AdrpLdr	Lloh113, Lloh114
	.loh AdrpLdr	Lloh117, Lloh118
	.loh AdrpAdd	Lloh121, Lloh122
	.loh AdrpLdr	Lloh119, Lloh120
	.loh AdrpLdr	Lloh123, Lloh124
	.loh AdrpLdr	Lloh125, Lloh126
	.loh AdrpAdd	Lloh129, Lloh130
	.loh AdrpLdr	Lloh127, Lloh128
	.loh AdrpAdd	Lloh131, Lloh132
	.loh AdrpAdd	Lloh135, Lloh136
	.loh AdrpAdd	Lloh133, Lloh134
	.loh AdrpAdd	Lloh137, Lloh138
	.loh AdrpAdd	Lloh141, Lloh142
	.loh AdrpLdr	Lloh139, Lloh140
	.loh AdrpAdd	Lloh145, Lloh146
	.loh AdrpAdd	Lloh143, Lloh144
	.loh AdrpLdr	Lloh147, Lloh148
	.loh AdrpLdr	Lloh149, Lloh150
	.loh AdrpAdd	Lloh151, Lloh152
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
	.uleb128 Ltmp81-Lfunc_begin2            ;   Call between Lfunc_begin2 and Ltmp81
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp81-Lfunc_begin2            ; >> Call Site 2 <<
	.uleb128 Ltmp84-Ltmp81                  ;   Call between Ltmp81 and Ltmp84
	.uleb128 Ltmp85-Lfunc_begin2            ;     jumps to Ltmp85
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp86-Lfunc_begin2            ; >> Call Site 3 <<
	.uleb128 Ltmp87-Ltmp86                  ;   Call between Ltmp86 and Ltmp87
	.uleb128 Ltmp88-Lfunc_begin2            ;     jumps to Ltmp88
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp89-Lfunc_begin2            ; >> Call Site 4 <<
	.uleb128 Ltmp90-Ltmp89                  ;   Call between Ltmp89 and Ltmp90
	.uleb128 Ltmp91-Lfunc_begin2            ;     jumps to Ltmp91
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp90-Lfunc_begin2            ; >> Call Site 5 <<
	.uleb128 Ltmp92-Ltmp90                  ;   Call between Ltmp90 and Ltmp92
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp92-Lfunc_begin2            ; >> Call Site 6 <<
	.uleb128 Ltmp93-Ltmp92                  ;   Call between Ltmp92 and Ltmp93
	.uleb128 Ltmp94-Lfunc_begin2            ;     jumps to Ltmp94
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp95-Lfunc_begin2            ; >> Call Site 7 <<
	.uleb128 Ltmp96-Ltmp95                  ;   Call between Ltmp95 and Ltmp96
	.uleb128 Ltmp97-Lfunc_begin2            ;     jumps to Ltmp97
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp98-Lfunc_begin2            ; >> Call Site 8 <<
	.uleb128 Ltmp99-Ltmp98                  ;   Call between Ltmp98 and Ltmp99
	.uleb128 Ltmp100-Lfunc_begin2           ;     jumps to Ltmp100
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp99-Lfunc_begin2            ; >> Call Site 9 <<
	.uleb128 Ltmp101-Ltmp99                 ;   Call between Ltmp99 and Ltmp101
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp101-Lfunc_begin2           ; >> Call Site 10 <<
	.uleb128 Ltmp102-Ltmp101                ;   Call between Ltmp101 and Ltmp102
	.uleb128 Ltmp115-Lfunc_begin2           ;     jumps to Ltmp115
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp103-Lfunc_begin2           ; >> Call Site 11 <<
	.uleb128 Ltmp104-Ltmp103                ;   Call between Ltmp103 and Ltmp104
	.uleb128 Ltmp105-Lfunc_begin2           ;     jumps to Ltmp105
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp104-Lfunc_begin2           ; >> Call Site 12 <<
	.uleb128 Ltmp106-Ltmp104                ;   Call between Ltmp104 and Ltmp106
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp106-Lfunc_begin2           ; >> Call Site 13 <<
	.uleb128 Ltmp107-Ltmp106                ;   Call between Ltmp106 and Ltmp107
	.uleb128 Ltmp115-Lfunc_begin2           ;     jumps to Ltmp115
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp108-Lfunc_begin2           ; >> Call Site 14 <<
	.uleb128 Ltmp109-Ltmp108                ;   Call between Ltmp108 and Ltmp109
	.uleb128 Ltmp110-Lfunc_begin2           ;     jumps to Ltmp110
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp111-Lfunc_begin2           ; >> Call Site 15 <<
	.uleb128 Ltmp114-Ltmp111                ;   Call between Ltmp111 and Ltmp114
	.uleb128 Ltmp115-Lfunc_begin2           ;     jumps to Ltmp115
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp116-Lfunc_begin2           ; >> Call Site 16 <<
	.uleb128 Ltmp119-Ltmp116                ;   Call between Ltmp116 and Ltmp119
	.uleb128 Ltmp120-Lfunc_begin2           ;     jumps to Ltmp120
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp121-Lfunc_begin2           ; >> Call Site 17 <<
	.uleb128 Ltmp122-Ltmp121                ;   Call between Ltmp121 and Ltmp122
	.uleb128 Ltmp123-Lfunc_begin2           ;     jumps to Ltmp123
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp122-Lfunc_begin2           ; >> Call Site 18 <<
	.uleb128 Ltmp124-Ltmp122                ;   Call between Ltmp122 and Ltmp124
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp124-Lfunc_begin2           ; >> Call Site 19 <<
	.uleb128 Ltmp125-Ltmp124                ;   Call between Ltmp124 and Ltmp125
	.uleb128 Ltmp126-Lfunc_begin2           ;     jumps to Ltmp126
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp125-Lfunc_begin2           ; >> Call Site 20 <<
	.uleb128 Lfunc_end2-Ltmp125             ;   Call between Ltmp125 and Lfunc_end2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL55_logos_method$ModelLimits$SBIconListModel$copyWithZone$P15SBIconListModelP13objc_selectorP7_NSZone
__ZL55_logos_method$ModelLimits$SBIconListModel$copyWithZone$P15SBIconListModelP13objc_selectorP7_NSZone: ; @"_ZL55_logos_method$ModelLimits$SBIconListModel$copyWithZone$P15SBIconListModelP13objc_selectorP7_NSZone"
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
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
	mov	x20, x0
Lloh153:
	adrp	x8, __ZL53_logos_orig$ModelLimits$SBIconListModel$copyWithZone$@PAGE
Lloh154:
	ldr	x8, [x8, __ZL53_logos_orig$ModelLimits$SBIconListModel$copyWithZone$@PAGEOFF]
	blraaz	x8
	mov	x19, x0
Ltmp127:
Lloh155:
	adrp	x0, l_.str.9@PAGE
Lloh156:
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_rl_getClass
	mov	x1, x0
Ltmp128:
; %bb.1:
Ltmp129:
	mov	x0, x19
	bl	_objc_opt_isKindOfClass
Ltmp130:
; %bb.2:
	tbz	w0, #0, LBB5_8
; %bb.3:
Lloh157:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.19@PAGE
Lloh158:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.19@PAGEOFF]
Ltmp131:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp132:
; %bb.4:
	mov	x22, x0
	bl	_objc_release
	cbz	x22, LBB5_8
; %bb.5:
Ltmp133:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp134:
; %bb.6:
	mov	x20, x0
Lloh159:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.22@PAGE
Lloh160:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.22@PAGEOFF]
Ltmp136:
	mov	x0, x19
	mov	x2, x20
	bl	_objc_msgSend
Ltmp137:
; %bb.7:
	mov	x0, x20
	bl	_objc_release
LBB5_8:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB5_9:
Ltmp138:
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
	b	LBB5_11
LBB5_10:
Ltmp135:
	mov	x21, x0
LBB5_11:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh155, Lloh156
	.loh AdrpLdr	Lloh153, Lloh154
	.loh AdrpLdr	Lloh157, Lloh158
	.loh AdrpLdr	Lloh159, Lloh160
Lfunc_end3:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table5:
Lexception3:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end3-Lcst_begin3
Lcst_begin3:
	.uleb128 Lfunc_begin3-Lfunc_begin3      ; >> Call Site 1 <<
	.uleb128 Ltmp127-Lfunc_begin3           ;   Call between Lfunc_begin3 and Ltmp127
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp127-Lfunc_begin3           ; >> Call Site 2 <<
	.uleb128 Ltmp132-Ltmp127                ;   Call between Ltmp127 and Ltmp132
	.uleb128 Ltmp135-Lfunc_begin3           ;     jumps to Ltmp135
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp132-Lfunc_begin3           ; >> Call Site 3 <<
	.uleb128 Ltmp133-Ltmp132                ;   Call between Ltmp132 and Ltmp133
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp133-Lfunc_begin3           ; >> Call Site 4 <<
	.uleb128 Ltmp134-Ltmp133                ;   Call between Ltmp133 and Ltmp134
	.uleb128 Ltmp135-Lfunc_begin3           ;     jumps to Ltmp135
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp136-Lfunc_begin3           ; >> Call Site 5 <<
	.uleb128 Ltmp137-Ltmp136                ;   Call between Ltmp136 and Ltmp137
	.uleb128 Ltmp138-Lfunc_begin3           ;     jumps to Ltmp138
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp137-Lfunc_begin3           ; >> Call Site 6 <<
	.uleb128 Lfunc_end3-Ltmp137             ;   Call between Ltmp137 and Lfunc_end3
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL50_logos_method$ModelLimits$SBIconListModel$gridSizeP15SBIconListModelP13objc_selector
__ZL50_logos_method$ModelLimits$SBIconListModel$gridSizeP15SBIconListModelP13objc_selector: ; @"_ZL50_logos_method$ModelLimits$SBIconListModel$gridSizeP15SBIconListModelP13objc_selector"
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
	mov	x20, x0
Lloh161:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.19@PAGE
Lloh162:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.19@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB6_2
; %bb.1:
	bl	_objc_release
	b	LBB6_3
LBB6_2:
	mov	x0, x20
	bl	__ZL18ARIModelIsInFolderP15SBIconListModel
	tbz	w0, #0, LBB6_5
LBB6_3:
Lloh163:
	adrp	x8, __ZL48_logos_orig$ModelLimits$SBIconListModel$gridSize@PAGE
Lloh164:
	ldr	x8, [x8, __ZL48_logos_orig$ModelLimits$SBIconListModel$gridSize@PAGEOFF]
	mov	x0, x20
	mov	x1, x19
	blraaz	x8
	lsr	w8, w0, #16
LBB6_4:
	bfi	w0, w8, #16, #16
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
LBB6_5:
	bl	__ZL14ARIBoundedGridv
	cbz	w0, LBB6_7
; %bb.6:
Lloh165:
	adrp	x8, __ZL48_logos_orig$ModelLimits$SBIconListModel$gridSize@PAGE
Lloh166:
	ldr	x8, [x8, __ZL48_logos_orig$ModelLimits$SBIconListModel$gridSize@PAGEOFF]
	mov	x0, x20
	mov	x1, x19
	blraaz	x8
	mov	x8, x0
	sxth	w9, w0
	cmp	w9, #20
	mov	w10, #20                        ; =0x14
	csel	w0, w9, w10, gt
	asr	w8, w8, #16
	cmp	w8, #20
	csel	w8, w8, w10, gt
	b	LBB6_4
LBB6_7:
	mov	w0, #32767                      ; =0x7fff
	mov	w8, #32767                      ; =0x7fff
	b	LBB6_4
	.loh AdrpLdr	Lloh161, Lloh162
	.loh AdrpLdr	Lloh163, Lloh164
	.loh AdrpLdr	Lloh165, Lloh166
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZL58_logos_method$ModelLimits$SBIconListModel$maxNumberOfIconsP15SBIconListModelP13objc_selector
__ZL58_logos_method$ModelLimits$SBIconListModel$maxNumberOfIconsP15SBIconListModelP13objc_selector: ; @"_ZL58_logos_method$ModelLimits$SBIconListModel$maxNumberOfIconsP15SBIconListModelP13objc_selector"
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
	mov	x20, x0
Lloh167:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.19@PAGE
Lloh168:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.19@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB7_2
; %bb.1:
	bl	_objc_release
	b	LBB7_3
LBB7_2:
	mov	x0, x20
	bl	__ZL18ARIModelIsInFolderP15SBIconListModel
	tbz	w0, #0, LBB7_4
LBB7_3:
Lloh169:
	adrp	x8, __ZL56_logos_orig$ModelLimits$SBIconListModel$maxNumberOfIcons@PAGE
Lloh170:
	ldr	x2, [x8, __ZL56_logos_orig$ModelLimits$SBIconListModel$maxNumberOfIcons@PAGEOFF]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp228
	brk	#0xc471
Ltmp228:
	braaz	x2
LBB7_4:
	bl	__ZL14ARIBoundedGridv
	cbz	w0, LBB7_6
; %bb.5:
Lloh171:
	adrp	x8, __ZL56_logos_orig$ModelLimits$SBIconListModel$maxNumberOfIcons@PAGE
Lloh172:
	ldr	x8, [x8, __ZL56_logos_orig$ModelLimits$SBIconListModel$maxNumberOfIcons@PAGEOFF]
	mov	x0, x20
	mov	x1, x19
	blraaz	x8
	cmp	x0, #400
	mov	w8, #400                        ; =0x190
	csel	x0, x0, x8, hi
	b	LBB7_7
LBB7_6:
	mov	x0, #-1                         ; =0xffffffffffffffff
LBB7_7:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh167, Lloh168
	.loh AdrpLdr	Lloh169, Lloh170
	.loh AdrpLdr	Lloh171, Lloh172
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZL59_logos_method$ModelLimits$SBIconListModel$numberOfFreeSlotsP15SBIconListModelP13objc_selector
__ZL59_logos_method$ModelLimits$SBIconListModel$numberOfFreeSlotsP15SBIconListModelP13objc_selector: ; @"_ZL59_logos_method$ModelLimits$SBIconListModel$numberOfFreeSlotsP15SBIconListModelP13objc_selector"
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
	mov	x19, x1
	mov	x20, x0
Lloh173:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.19@PAGE
Lloh174:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.19@PAGEOFF]
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbnz	x0, LBB8_3
; %bb.1:
Ltmp139:
	mov	x0, x20
	bl	__ZL18ARIModelIsInFolderP15SBIconListModel
Ltmp140:
; %bb.2:
	cbz	w0, LBB8_6
LBB8_3:
Ltmp141:
	mov	x0, x20
	mov	x1, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp142:
; %bb.4:
	mov	x22, x0
Lloh175:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.72@PAGE
Lloh176:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.72@PAGEOFF]
Ltmp144:
Lloh177:
	adrp	x2, l__unnamed_cfstring_.70@PAGE
Lloh178:
	add	x2, x2, l__unnamed_cfstring_.70@PAGEOFF
	bl	_objc_msgSend
Ltmp145:
; %bb.5:
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	cbz	w23, LBB8_8
LBB8_6:
	bl	__ZL14ARIBoundedGridv
	cbz	w0, LBB8_9
; %bb.7:
Lloh179:
	adrp	x8, __ZL57_logos_orig$ModelLimits$SBIconListModel$numberOfFreeSlots@PAGE
Lloh180:
	ldr	x8, [x8, __ZL57_logos_orig$ModelLimits$SBIconListModel$numberOfFreeSlots@PAGEOFF]
	mov	x0, x20
	mov	x1, x19
	blraaz	x8
	cmp	x0, #400
	mov	w8, #400                        ; =0x190
	csel	x0, x0, x8, hi
	b	LBB8_10
LBB8_8:
Lloh181:
	adrp	x8, __ZL57_logos_orig$ModelLimits$SBIconListModel$numberOfFreeSlots@PAGE
Lloh182:
	ldr	x2, [x8, __ZL57_logos_orig$ModelLimits$SBIconListModel$numberOfFreeSlots@PAGEOFF]
	mov	x0, x20
	mov	x1, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp229
	brk	#0xc471
Ltmp229:
	braaz	x2
LBB8_9:
	mov	x0, #-1                         ; =0xffffffffffffffff
LBB8_10:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	retab
LBB8_11:
Ltmp146:
	mov	x19, x0
	mov	x0, x22
	bl	_objc_release
	b	LBB8_13
LBB8_12:
Ltmp143:
	mov	x19, x0
LBB8_13:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh173, Lloh174
	.loh AdrpAdd	Lloh177, Lloh178
	.loh AdrpLdr	Lloh175, Lloh176
	.loh AdrpLdr	Lloh179, Lloh180
	.loh AdrpLdr	Lloh181, Lloh182
Lfunc_end4:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table8:
Lexception4:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end4-Lcst_begin4
Lcst_begin4:
	.uleb128 Lfunc_begin4-Lfunc_begin4      ; >> Call Site 1 <<
	.uleb128 Ltmp139-Lfunc_begin4           ;   Call between Lfunc_begin4 and Ltmp139
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp139-Lfunc_begin4           ; >> Call Site 2 <<
	.uleb128 Ltmp142-Ltmp139                ;   Call between Ltmp139 and Ltmp142
	.uleb128 Ltmp143-Lfunc_begin4           ;     jumps to Ltmp143
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp144-Lfunc_begin4           ; >> Call Site 3 <<
	.uleb128 Ltmp145-Ltmp144                ;   Call between Ltmp144 and Ltmp145
	.uleb128 Ltmp146-Lfunc_begin4           ;     jumps to Ltmp146
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp145-Lfunc_begin4           ; >> Call Site 4 <<
	.uleb128 Lfunc_end4-Ltmp145             ;   Call between Ltmp145 and Lfunc_end4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL74_logos_method$IconListModelFix14$SBIconListModel$gridSizeForGridSizeClass$P15SBIconListModelP13objc_selectorm
__ZL74_logos_method$IconListModelFix14$SBIconListModel$gridSizeForGridSizeClass$P15SBIconListModelP13objc_selectorm: ; @"_ZL74_logos_method$IconListModelFix14$SBIconListModel$gridSizeForGridSizeClass$P15SBIconListModelP13objc_selectorm"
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
	mov	x19, x2
Lloh183:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.90@PAGE
Lloh184:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.90@PAGEOFF]
	bl	_objc_msgSend
	cmp	x19, #2
	b.gt	LBB9_3
; %bb.1:
	cmp	x19, #1
	b.eq	LBB9_4
; %bb.2:
	cmp	x19, #2
	lsr	x8, x0, #32
	csel	w0, w8, w8, eq
	b	LBB9_4
LBB9_3:
	cmp	x19, #4
	lsr	x8, x1, #32
	csel	w8, w8, w8, eq
	cmp	x19, #3
	csel	w0, w1, w8, eq
LBB9_4:
                                        ; kill: def $w0 killed $w0 killed $x0
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh183, Lloh184
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZL73_logos_method$Widgets14$SBIconListView$originForIconAtCoordinate$metrics$P14SBIconListViewP13objc_selector16SBIconCoordinateP27SBIconListViewLayoutMetrics
__ZL73_logos_method$Widgets14$SBIconListView$originForIconAtCoordinate$metrics$P14SBIconListViewP13objc_selector16SBIconCoordinateP27SBIconListViewLayoutMetrics: ; @"_ZL73_logos_method$Widgets14$SBIconListView$originForIconAtCoordinate$metrics$P14SBIconListViewP13objc_selector16SBIconCoordinateP27SBIconListViewLayoutMetrics"
Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception5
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
	mov	x21, x3
	mov	x22, x2
	mov	x20, x1
	mov	x23, x0
	mov	x0, x4
	bl	_objc_retain
	mov	x19, x0
Lloh185:
	adrp	x8, __ZL71_logos_orig$Widgets14$SBIconListView$originForIconAtCoordinate$metrics$@PAGE
Lloh186:
	ldr	x8, [x8, __ZL71_logos_orig$Widgets14$SBIconListView$originForIconAtCoordinate$metrics$@PAGEOFF]
Ltmp147:
	mov	x0, x23
	mov	x1, x20
	mov	x2, x22
	mov	x3, x21
	mov	x4, x19
	blraaz	x8
Ltmp148:
; %bb.1:
	mov.16b	v9, v0
	mov.16b	v8, v1
Lloh187:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.92@PAGE
Lloh188:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.92@PAGEOFF]
Ltmp150:
	mov	x0, x23
	mov	x2, x22
	mov	x3, x21
	mov	x4, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp151:
; %bb.2:
Ltmp153:
	mov	x20, x0
Lloh189:
	adrp	x0, l_.str.93@PAGE
Lloh190:
	add	x0, x0, l_.str.93@PAGEOFF
	bl	_rl_getClass
	mov	x1, x0
Ltmp154:
; %bb.3:
Ltmp155:
	mov	x0, x20
	bl	_objc_opt_isKindOfClass
Ltmp156:
; %bb.4:
	tbz	w0, #0, LBB10_19
; %bb.5:
Lloh191:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.95@PAGE
Lloh192:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.95@PAGEOFF]
Ltmp157:
	mov	x0, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp158:
; %bb.6:
	mov	x24, x0
Lloh193:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.72@PAGE
Lloh194:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.72@PAGEOFF]
Ltmp160:
Lloh195:
	adrp	x2, l__unnamed_cfstring_.70@PAGE
Lloh196:
	add	x2, x2, l__unnamed_cfstring_.70@PAGEOFF
	bl	_objc_msgSend
Ltmp161:
; %bb.7:
	mov	x25, x0
	mov	x0, x24
	bl	_objc_release
	cbz	w25, LBB10_19
; %bb.8:
Lloh197:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh198:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh199:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh200:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp163:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp164:
; %bb.9:
	mov	x24, x0
Lloh201:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.97@PAGE
Lloh202:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.97@PAGEOFF]
Ltmp166:
	mov	x0, x20
	bl	_objc_msgSend
Ltmp167:
; %bb.10:
	mov	x25, x0
Lloh203:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.99@PAGE
Lloh204:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.99@PAGEOFF]
Ltmp169:
	mov	x0, x23
	mov	x2, x25
	bl	_objc_msgSend
Ltmp170:
; %bb.11:
	mov.16b	v9, v0
Lloh205:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.101@PAGE
Lloh206:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.101@PAGEOFF]
Ltmp172:
	mov	x0, x23
	bl	_objc_msgSend
Ltmp173:
; %bb.12:
	mov.16b	v10, v0
Lloh207:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.103@PAGE
Lloh208:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.103@PAGEOFF]
Ltmp175:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp176:
; %bb.13:
	mov.16b	v11, v0
Lloh209:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.63@PAGE
Lloh210:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.63@PAGEOFF]
Ltmp178:
	mov	x0, x23
	mov	x2, x25
	bl	_objc_msgSend
Ltmp179:
; %bb.14:
	mov	x25, x0
Lloh211:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.38@PAGE
Lloh212:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.38@PAGEOFF]
Ltmp181:
	mov	x0, x24
	bl	_objc_msgSend
Ltmp182:
; %bb.15:
	mov	x26, x0
Lloh213:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.105@PAGE
Lloh214:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.105@PAGEOFF]
Ltmp184:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp185:
; %bb.16:
	mov.16b	v12, v1
Lloh215:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.107@PAGE
Lloh216:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.107@PAGEOFF]
Ltmp187:
Lloh217:
	adrp	x2, l__unnamed_cfstring_.53@PAGE
Lloh218:
	add	x2, x2, l__unnamed_cfstring_.53@PAGEOFF
	mov	x0, x24
	mov	x1, x27
	mov	x3, x23
	bl	_objc_msgSend
Ltmp188:
; %bb.17:
Ltmp189:
	mov.16b	v13, v0
Lloh219:
	adrp	x2, l__unnamed_cfstring_.58@PAGE
Lloh220:
	add	x2, x2, l__unnamed_cfstring_.58@PAGEOFF
	mov	x0, x24
	mov	x1, x27
	mov	x3, x23
	bl	_objc_msgSend
Ltmp190:
; %bb.18:
	fadd	d1, d10, d11
	sxth	w8, w25
	scvtf	d2, w8
	fmul	d2, d1, d2
	cmp	x26, #15
	csel	x8, x22, x21, hi
	sub	x8, x8, #1
	ucvtf	d3, x8
	fmov	d4, #-0.50000000
	fmul	d4, d10, d4
	fmadd	d1, d1, d3, d4
	fadd	d1, d1, d12
	fsub	d2, d2, d9
	fmov	d3, #0.50000000
	fmul	d2, d2, d3
	fadd	d1, d2, d1
	fcvt	d2, s13
	fadd	d9, d1, d2
	fcvt	d0, s0
	fadd	d8, d8, d0
	mov	x0, x24
	bl	_objc_release
LBB10_19:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov.16b	v0, v9
	mov.16b	v1, v8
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
LBB10_20:
Ltmp186:
	b	LBB10_30
LBB10_21:
Ltmp183:
	b	LBB10_30
LBB10_22:
Ltmp180:
	b	LBB10_30
LBB10_23:
Ltmp177:
	b	LBB10_30
LBB10_24:
Ltmp174:
	b	LBB10_30
LBB10_25:
Ltmp171:
	b	LBB10_30
LBB10_26:
Ltmp168:
	b	LBB10_30
LBB10_27:
Ltmp165:
	b	LBB10_35
LBB10_28:
Ltmp191:
	b	LBB10_30
LBB10_29:
Ltmp162:
LBB10_30:
	mov	x21, x0
	mov	x0, x24
	bl	_objc_release
	b	LBB10_36
LBB10_31:
Ltmp152:
	b	LBB10_33
LBB10_32:
Ltmp149:
LBB10_33:
	mov	x21, x0
	b	LBB10_37
LBB10_34:
Ltmp159:
LBB10_35:
	mov	x21, x0
LBB10_36:
	mov	x0, x20
	bl	_objc_release
LBB10_37:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh185, Lloh186
	.loh AdrpLdr	Lloh187, Lloh188
	.loh AdrpAdd	Lloh189, Lloh190
	.loh AdrpLdr	Lloh191, Lloh192
	.loh AdrpAdd	Lloh195, Lloh196
	.loh AdrpLdr	Lloh193, Lloh194
	.loh AdrpLdr	Lloh199, Lloh200
	.loh AdrpAdrp	Lloh197, Lloh199
	.loh AdrpLdr	Lloh197, Lloh198
	.loh AdrpLdr	Lloh201, Lloh202
	.loh AdrpLdr	Lloh203, Lloh204
	.loh AdrpLdr	Lloh205, Lloh206
	.loh AdrpLdr	Lloh207, Lloh208
	.loh AdrpLdr	Lloh209, Lloh210
	.loh AdrpLdr	Lloh211, Lloh212
	.loh AdrpLdr	Lloh213, Lloh214
	.loh AdrpAdd	Lloh217, Lloh218
	.loh AdrpLdr	Lloh215, Lloh216
	.loh AdrpAdd	Lloh219, Lloh220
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
	.uleb128 Ltmp147-Lfunc_begin5           ;   Call between Lfunc_begin5 and Ltmp147
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp147-Lfunc_begin5           ; >> Call Site 2 <<
	.uleb128 Ltmp148-Ltmp147                ;   Call between Ltmp147 and Ltmp148
	.uleb128 Ltmp149-Lfunc_begin5           ;     jumps to Ltmp149
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp150-Lfunc_begin5           ; >> Call Site 3 <<
	.uleb128 Ltmp151-Ltmp150                ;   Call between Ltmp150 and Ltmp151
	.uleb128 Ltmp152-Lfunc_begin5           ;     jumps to Ltmp152
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp153-Lfunc_begin5           ; >> Call Site 4 <<
	.uleb128 Ltmp158-Ltmp153                ;   Call between Ltmp153 and Ltmp158
	.uleb128 Ltmp159-Lfunc_begin5           ;     jumps to Ltmp159
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp160-Lfunc_begin5           ; >> Call Site 5 <<
	.uleb128 Ltmp161-Ltmp160                ;   Call between Ltmp160 and Ltmp161
	.uleb128 Ltmp162-Lfunc_begin5           ;     jumps to Ltmp162
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp161-Lfunc_begin5           ; >> Call Site 6 <<
	.uleb128 Ltmp163-Ltmp161                ;   Call between Ltmp161 and Ltmp163
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp163-Lfunc_begin5           ; >> Call Site 7 <<
	.uleb128 Ltmp164-Ltmp163                ;   Call between Ltmp163 and Ltmp164
	.uleb128 Ltmp165-Lfunc_begin5           ;     jumps to Ltmp165
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp166-Lfunc_begin5           ; >> Call Site 8 <<
	.uleb128 Ltmp167-Ltmp166                ;   Call between Ltmp166 and Ltmp167
	.uleb128 Ltmp168-Lfunc_begin5           ;     jumps to Ltmp168
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp169-Lfunc_begin5           ; >> Call Site 9 <<
	.uleb128 Ltmp170-Ltmp169                ;   Call between Ltmp169 and Ltmp170
	.uleb128 Ltmp171-Lfunc_begin5           ;     jumps to Ltmp171
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp172-Lfunc_begin5           ; >> Call Site 10 <<
	.uleb128 Ltmp173-Ltmp172                ;   Call between Ltmp172 and Ltmp173
	.uleb128 Ltmp174-Lfunc_begin5           ;     jumps to Ltmp174
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp175-Lfunc_begin5           ; >> Call Site 11 <<
	.uleb128 Ltmp176-Ltmp175                ;   Call between Ltmp175 and Ltmp176
	.uleb128 Ltmp177-Lfunc_begin5           ;     jumps to Ltmp177
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp178-Lfunc_begin5           ; >> Call Site 12 <<
	.uleb128 Ltmp179-Ltmp178                ;   Call between Ltmp178 and Ltmp179
	.uleb128 Ltmp180-Lfunc_begin5           ;     jumps to Ltmp180
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp181-Lfunc_begin5           ; >> Call Site 13 <<
	.uleb128 Ltmp182-Ltmp181                ;   Call between Ltmp181 and Ltmp182
	.uleb128 Ltmp183-Lfunc_begin5           ;     jumps to Ltmp183
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp184-Lfunc_begin5           ; >> Call Site 14 <<
	.uleb128 Ltmp185-Ltmp184                ;   Call between Ltmp184 and Ltmp185
	.uleb128 Ltmp186-Lfunc_begin5           ;     jumps to Ltmp186
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp187-Lfunc_begin5           ; >> Call Site 15 <<
	.uleb128 Ltmp190-Ltmp187                ;   Call between Ltmp187 and Ltmp190
	.uleb128 Ltmp191-Lfunc_begin5           ;     jumps to Ltmp191
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp190-Lfunc_begin5           ; >> Call Site 16 <<
	.uleb128 Lfunc_end5-Ltmp190             ;   Call between Ltmp190 and Lfunc_end5
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end5:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL64_logos_method$WidgetSizes14$SBIconListView$iconGridSizeForClass$P14SBIconListViewP13objc_selectorm
__ZL64_logos_method$WidgetSizes14$SBIconListView$iconGridSizeForClass$P14SBIconListViewP13objc_selectorm: ; @"_ZL64_logos_method$WidgetSizes14$SBIconListView$iconGridSizeForClass$P14SBIconListViewP13objc_selectorm"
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
	mov	x19, x2
	mov	x21, x1
	mov	x20, x0
Lloh221:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.95@PAGE
Lloh222:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.95@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh223:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.72@PAGE
Lloh224:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.72@PAGEOFF]
Ltmp192:
Lloh225:
	adrp	x2, l__unnamed_cfstring_.70@PAGE
Lloh226:
	add	x2, x2, l__unnamed_cfstring_.70@PAGEOFF
	bl	_objc_msgSend
Ltmp193:
; %bb.1:
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
	tbz	w23, #0, LBB11_8
; %bb.2:
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh227:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh228:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh229:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.38@PAGE
Lloh230:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.38@PAGEOFF]
Ltmp195:
	bl	_objc_msgSend
Ltmp196:
; %bb.3:
	mov	x24, x0
	mov	x0, x22
	bl	_objc_release
	cmp	x24, #17
	b.hs	LBB11_8
; %bb.4:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh231:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.4@PAGE
Lloh232:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.4@PAGEOFF]
Ltmp198:
Lloh233:
	adrp	x2, l__unnamed_cfstring_.79@PAGE
Lloh234:
	add	x2, x2, l__unnamed_cfstring_.79@PAGEOFF
	bl	_objc_msgSend
Ltmp199:
; %bb.5:
	cmp	x19, #0
	csel	w23, wzr, w0, eq
	mov	x0, x22
	bl	_objc_release
	tbz	w23, #0, LBB11_8
; %bb.6:
Lloh235:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.109@PAGE
Lloh236:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.109@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh237:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.42@PAGE
Lloh238:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.42@PAGEOFF]
Ltmp201:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp202:
; %bb.7:
	mov	x19, x0
	mov	x0, x22
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	retab
LBB11_8:
Lloh239:
	adrp	x8, __ZL62_logos_orig$WidgetSizes14$SBIconListView$iconGridSizeForClass$@PAGE
Lloh240:
	ldr	x3, [x8, __ZL62_logos_orig$WidgetSizes14$SBIconListView$iconGridSizeForClass$@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	mov	x2, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp230
	brk	#0xc471
Ltmp230:
	braaz	x3
LBB11_9:
Ltmp203:
	b	LBB11_13
LBB11_10:
Ltmp200:
	b	LBB11_13
LBB11_11:
Ltmp197:
	b	LBB11_13
LBB11_12:
Ltmp194:
LBB11_13:
	mov	x19, x0
	mov	x0, x22
	bl	_objc_release
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh225, Lloh226
	.loh AdrpLdr	Lloh223, Lloh224
	.loh AdrpLdr	Lloh221, Lloh222
	.loh AdrpLdr	Lloh229, Lloh230
	.loh AdrpLdr	Lloh227, Lloh228
	.loh AdrpAdd	Lloh233, Lloh234
	.loh AdrpLdr	Lloh231, Lloh232
	.loh AdrpLdr	Lloh237, Lloh238
	.loh AdrpLdr	Lloh235, Lloh236
	.loh AdrpLdr	Lloh239, Lloh240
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
	.uleb128 Ltmp192-Lfunc_begin6           ;   Call between Lfunc_begin6 and Ltmp192
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp192-Lfunc_begin6           ; >> Call Site 2 <<
	.uleb128 Ltmp193-Ltmp192                ;   Call between Ltmp192 and Ltmp193
	.uleb128 Ltmp194-Lfunc_begin6           ;     jumps to Ltmp194
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp193-Lfunc_begin6           ; >> Call Site 3 <<
	.uleb128 Ltmp195-Ltmp193                ;   Call between Ltmp193 and Ltmp195
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp195-Lfunc_begin6           ; >> Call Site 4 <<
	.uleb128 Ltmp196-Ltmp195                ;   Call between Ltmp195 and Ltmp196
	.uleb128 Ltmp197-Lfunc_begin6           ;     jumps to Ltmp197
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp196-Lfunc_begin6           ; >> Call Site 5 <<
	.uleb128 Ltmp198-Ltmp196                ;   Call between Ltmp196 and Ltmp198
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp198-Lfunc_begin6           ; >> Call Site 6 <<
	.uleb128 Ltmp199-Ltmp198                ;   Call between Ltmp198 and Ltmp199
	.uleb128 Ltmp200-Lfunc_begin6           ;     jumps to Ltmp200
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp199-Lfunc_begin6           ; >> Call Site 7 <<
	.uleb128 Ltmp201-Ltmp199                ;   Call between Ltmp199 and Ltmp201
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp201-Lfunc_begin6           ; >> Call Site 8 <<
	.uleb128 Ltmp202-Ltmp201                ;   Call between Ltmp201 and Ltmp202
	.uleb128 Ltmp203-Lfunc_begin6           ;     jumps to Ltmp203
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp202-Lfunc_begin6           ; >> Call Site 9 <<
	.uleb128 Lfunc_end6-Ltmp202             ;   Call between Ltmp202 and Lfunc_end6
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end6:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL14ARIIvarHasTypeP11objc_objectPKcS2_
__ZL14ARIIvarHasTypeP11objc_objectPKcS2_: ; @_ZL14ARIIvarHasTypeP11objc_objectPKcS2_
Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception7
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
	mov	x20, x2
	mov	x21, x1
	bl	_objc_retain
	mov	x19, x0
Ltmp204:
	bl	_rl_object_getClass
Ltmp205:
; %bb.1:
Ltmp206:
	mov	x1, x21
	bl	_rl_class_getInstanceVariable
Ltmp207:
; %bb.2:
	cbz	x0, LBB12_6
; %bb.3:
Ltmp209:
	bl	_rl_ivar_getTypeEncoding
Ltmp210:
; %bb.4:
	mov	x21, x0
	cbz	x0, LBB12_6
; %bb.5:
	mov	x0, x20
	bl	_strlen
	mov	x2, x0
	mov	x0, x21
	mov	x1, x20
	bl	_strncmp
	cmp	w0, #0
	cset	w20, eq
	b	LBB12_7
LBB12_6:
	mov	w20, #0                         ; =0x0
LBB12_7:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB12_8:
Ltmp211:
	b	LBB12_10
LBB12_9:
Ltmp208:
LBB12_10:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
Lfunc_end7:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table12:
Lexception7:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end7-Lcst_begin7
Lcst_begin7:
	.uleb128 Lfunc_begin7-Lfunc_begin7      ; >> Call Site 1 <<
	.uleb128 Ltmp204-Lfunc_begin7           ;   Call between Lfunc_begin7 and Ltmp204
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp204-Lfunc_begin7           ; >> Call Site 2 <<
	.uleb128 Ltmp207-Ltmp204                ;   Call between Ltmp204 and Ltmp207
	.uleb128 Ltmp208-Lfunc_begin7           ;     jumps to Ltmp208
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp209-Lfunc_begin7           ; >> Call Site 3 <<
	.uleb128 Ltmp210-Ltmp209                ;   Call between Ltmp209 and Ltmp210
	.uleb128 Ltmp211-Lfunc_begin7           ;     jumps to Ltmp211
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp210-Lfunc_begin7           ; >> Call Site 4 <<
	.uleb128 Lfunc_end7-Ltmp210             ;   Call between Ltmp210 and Lfunc_end7
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end7:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL18ARIModelIsInFolderP15SBIconListModel
__ZL18ARIModelIsInFolderP15SBIconListModel: ; @_ZL18ARIModelIsInFolderP15SBIconListModel
Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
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
	bl	_objc_retain
	mov	x19, x0
Ltmp212:
Lloh241:
	adrp	x0, l_.str.86@PAGE
Lloh242:
	add	x0, x0, l_.str.86@PAGEOFF
	bl	_rl_getClass
Ltmp213:
; %bb.1:
	mov	x21, x0
Lloh243:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.88@PAGE
Lloh244:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.88@PAGEOFF]
Ltmp215:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
Ltmp216:
; %bb.2:
	tbz	w0, #0, LBB13_8
; %bb.3:
Ltmp217:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp218:
; %bb.4:
	mov	x20, x0
	mov	w22, #0                         ; =0x0
	cbz	x0, LBB13_9
; %bb.5:
	cbz	x21, LBB13_9
; %bb.6:
Ltmp220:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_opt_isKindOfClass
Ltmp221:
; %bb.7:
	eor	w22, w0, #0x1
	b	LBB13_9
LBB13_8:
	mov	x20, #0                         ; =0x0
	mov	w22, #0                         ; =0x0
LBB13_9:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	and	w0, w22, #0x1
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
LBB13_10:
Ltmp222:
	mov	x21, x0
	mov	x0, x20
	bl	_objc_release
	b	LBB13_14
LBB13_11:
Ltmp214:
	b	LBB13_13
LBB13_12:
Ltmp219:
LBB13_13:
	mov	x21, x0
LBB13_14:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh241, Lloh242
	.loh AdrpLdr	Lloh243, Lloh244
Lfunc_end8:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table13:
Lexception8:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end8-Lcst_begin8
Lcst_begin8:
	.uleb128 Lfunc_begin8-Lfunc_begin8      ; >> Call Site 1 <<
	.uleb128 Ltmp212-Lfunc_begin8           ;   Call between Lfunc_begin8 and Ltmp212
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp212-Lfunc_begin8           ; >> Call Site 2 <<
	.uleb128 Ltmp213-Ltmp212                ;   Call between Ltmp212 and Ltmp213
	.uleb128 Ltmp214-Lfunc_begin8           ;     jumps to Ltmp214
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp215-Lfunc_begin8           ; >> Call Site 3 <<
	.uleb128 Ltmp218-Ltmp215                ;   Call between Ltmp215 and Ltmp218
	.uleb128 Ltmp219-Lfunc_begin8           ;     jumps to Ltmp219
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp220-Lfunc_begin8           ; >> Call Site 4 <<
	.uleb128 Ltmp221-Ltmp220                ;   Call between Ltmp220 and Ltmp221
	.uleb128 Ltmp222-Lfunc_begin8           ;     jumps to Ltmp222
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp221-Lfunc_begin8           ; >> Call Site 5 <<
	.uleb128 Lfunc_end8-Ltmp221             ;   Call between Ltmp221 and Lfunc_end8
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end8:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL14ARIBoundedGridv
__ZL14ARIBoundedGridv:                  ; @_ZL14ARIBoundedGridv
Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception9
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
Lloh245:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh246:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Lloh247:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh248:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh249:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.38@PAGE
Lloh250:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.38@PAGEOFF]
Ltmp223:
	bl	_objc_msgSend
Ltmp224:
; %bb.1:
	cmp	x0, #16
	cset	w20, hi
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
LBB14_2:
Ltmp225:
	mov	x20, x0
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh249, Lloh250
	.loh AdrpLdr	Lloh247, Lloh248
	.loh AdrpAdrp	Lloh245, Lloh247
	.loh AdrpLdr	Lloh245, Lloh246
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
	.uleb128 Ltmp223-Lfunc_begin9           ;   Call between Lfunc_begin9 and Ltmp223
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp223-Lfunc_begin9           ; >> Call Site 2 <<
	.uleb128 Ltmp224-Ltmp223                ;   Call between Ltmp223 and Ltmp224
	.uleb128 Ltmp225-Lfunc_begin9           ;     jumps to Ltmp225
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp224-Lfunc_begin9           ; >> Call Site 3 <<
	.uleb128 Lfunc_end9-Ltmp224             ;   Call between Ltmp224 and Lfunc_end9
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end9:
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
	.asciz	"layoutEnabled"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	13                              ; 0xd

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.3:                ; @OBJC_METH_VAR_NAME_.3
	.asciz	"boolValueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.4
_OBJC_SELECTOR_REFERENCES_.4:
	.quad	l_OBJC_METH_VAR_NAME_.3

	.section	__TEXT,__cstring,cstring_literals
l_.str.6:                               ; @.str.6
	.asciz	"[Atria]: Loading hooks from %s"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.7
l__unnamed_cfstring_.7:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.6
	.quad	30                              ; 0x1e

	.section	__TEXT,__cstring,cstring_literals
l_.str.8:                               ; @.str.8
	.asciz	"src/Hooks/GridLayout.xm"

l_.str.9:                               ; @.str.9
	.asciz	"SBIconListModel"

l_.str.10:                              ; @.str.10
	.asciz	"T"

l_.str.11:                              ; @.str.11
	.asciz	"@\"NSString\""

l_.str.12:                              ; @.str.12
	.asciz	"&"

l_.str.13:                              ; @.str.13
	.space	1

l_.str.14:                              ; @.str.14
	.asciz	"N"

l_.str.15:                              ; @.str.15
	.asciz	"_atriaLocation"

l_.str.16:                              ; @.str.16
	.asciz	"%s@:"

l_.str.17:                              ; @.str.17
	.asciz	"@"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.18:               ; @OBJC_METH_VAR_NAME_.18
	.asciz	"_atriaLocation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.19
_OBJC_SELECTOR_REFERENCES_.19:
	.quad	l_OBJC_METH_VAR_NAME_.18

	.section	__TEXT,__cstring,cstring_literals
l_.str.20:                              ; @.str.20
	.asciz	"v@:%s"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.21:               ; @OBJC_METH_VAR_NAME_.21
	.asciz	"set_atriaLocation:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.22
_OBJC_SELECTOR_REFERENCES_.22:
	.quad	l_OBJC_METH_VAR_NAME_.21

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.23:               ; @OBJC_METH_VAR_NAME_.23
	.asciz	"_atriaListView"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.24
_OBJC_SELECTOR_REFERENCES_.24:
	.quad	l_OBJC_METH_VAR_NAME_.23

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.25:               ; @OBJC_METH_VAR_NAME_.25
	.asciz	"_atriaUpdateModelGridSizes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.26
_OBJC_SELECTOR_REFERENCES_.26:
	.quad	l_OBJC_METH_VAR_NAME_.25

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.27:               ; @OBJC_METH_VAR_NAME_.27
	.asciz	"usesNativeLayout"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.28
_OBJC_SELECTOR_REFERENCES_.28:
	.quad	l_OBJC_METH_VAR_NAME_.27

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.29:               ; @OBJC_METH_VAR_NAME_.29
	.asciz	"copyWithZone:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.30
_OBJC_SELECTOR_REFERENCES_.30:
	.quad	l_OBJC_METH_VAR_NAME_.29

.zerofill __DATA,__bss,__ZL53_logos_orig$ModelLimits$SBIconListModel$copyWithZone$,8,3 ; @"_ZL53_logos_orig$ModelLimits$SBIconListModel$copyWithZone$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.31:               ; @OBJC_METH_VAR_NAME_.31
	.asciz	"gridSize"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.32
_OBJC_SELECTOR_REFERENCES_.32:
	.quad	l_OBJC_METH_VAR_NAME_.31

.zerofill __DATA,__bss,__ZL48_logos_orig$ModelLimits$SBIconListModel$gridSize,8,3 ; @"_ZL48_logos_orig$ModelLimits$SBIconListModel$gridSize"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.33:               ; @OBJC_METH_VAR_NAME_.33
	.asciz	"maxNumberOfIcons"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.34
_OBJC_SELECTOR_REFERENCES_.34:
	.quad	l_OBJC_METH_VAR_NAME_.33

.zerofill __DATA,__bss,__ZL56_logos_orig$ModelLimits$SBIconListModel$maxNumberOfIcons,8,3 ; @"_ZL56_logos_orig$ModelLimits$SBIconListModel$maxNumberOfIcons"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.35:               ; @OBJC_METH_VAR_NAME_.35
	.asciz	"numberOfFreeSlots"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.36
_OBJC_SELECTOR_REFERENCES_.36:
	.quad	l_OBJC_METH_VAR_NAME_.35

.zerofill __DATA,__bss,__ZL57_logos_orig$ModelLimits$SBIconListModel$numberOfFreeSlots,8,3 ; @"_ZL57_logos_orig$ModelLimits$SBIconListModel$numberOfFreeSlots"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.37:               ; @OBJC_METH_VAR_NAME_.37
	.asciz	"firmwareVersion"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.38
_OBJC_SELECTOR_REFERENCES_.38:
	.quad	l_OBJC_METH_VAR_NAME_.37

	.section	__TEXT,__cstring,cstring_literals
l_.str.39:                              ; @.str.39
	.asciz	"{SBHIconGridSize=ss}"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.41:               ; @OBJC_METH_VAR_NAME_.41
	.asciz	"gridSizeForGridSizeClass:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.42
_OBJC_SELECTOR_REFERENCES_.42:
	.quad	l_OBJC_METH_VAR_NAME_.41

	.section	__TEXT,__cstring,cstring_literals
l_.str.44:                              ; @.str.44
	.asciz	"hs_columns"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.45
l__unnamed_cfstring_.45:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.44
	.quad	10                              ; 0xa

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.46:               ; @OBJC_METH_VAR_NAME_.46
	.asciz	"intValueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.47
_OBJC_SELECTOR_REFERENCES_.47:
	.quad	l_OBJC_METH_VAR_NAME_.46

	.section	__TEXT,__cstring,cstring_literals
l_.str.49:                              ; @.str.49
	.asciz	"hs_rows"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.50
l__unnamed_cfstring_.50:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.49
	.quad	7                               ; 0x7

	.section	__TEXT,__cstring,cstring_literals
l_.str.52:                              ; @.str.52
	.asciz	"hs_widgetXOffset"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.53
l__unnamed_cfstring_.53:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.52
	.quad	16                              ; 0x10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.54:               ; @OBJC_METH_VAR_NAME_.54
	.asciz	"floatValueForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.55
_OBJC_SELECTOR_REFERENCES_.55:
	.quad	l_OBJC_METH_VAR_NAME_.54

	.section	__TEXT,__cstring,cstring_literals
l_.str.57:                              ; @.str.57
	.asciz	"hs_widgetYOffset"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.58
l__unnamed_cfstring_.58:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.57
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.59:                              ; @.str.59
	.asciz	"SBIconListView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.60:               ; @OBJC_METH_VAR_NAME_.60
	.asciz	"originForIconAtCoordinate:metrics:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.61
_OBJC_SELECTOR_REFERENCES_.61:
	.quad	l_OBJC_METH_VAR_NAME_.60

.zerofill __DATA,__bss,__ZL71_logos_orig$Widgets14$SBIconListView$originForIconAtCoordinate$metrics$,8,3 ; @"_ZL71_logos_orig$Widgets14$SBIconListView$originForIconAtCoordinate$metrics$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.62:               ; @OBJC_METH_VAR_NAME_.62
	.asciz	"iconGridSizeForClass:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.63
_OBJC_SELECTOR_REFERENCES_.63:
	.quad	l_OBJC_METH_VAR_NAME_.62

.zerofill __DATA,__bss,__ZL62_logos_orig$WidgetSizes14$SBIconListView$iconGridSizeForClass$,8,3 ; @"_ZL62_logos_orig$WidgetSizes14$SBIconListView$iconGridSizeForClass$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.64:               ; @OBJC_METH_VAR_NAME_.64
	.asciz	"listViewModelMap"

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

	.section	__TEXT,__cstring,cstring_literals
l_.str.69:                              ; @.str.69
	.asciz	"SBIconLocationRoot"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.70
l__unnamed_cfstring_.70:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.69
	.quad	18                              ; 0x12

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.71:               ; @OBJC_METH_VAR_NAME_.71
	.asciz	"containsString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.72
_OBJC_SELECTOR_REFERENCES_.72:
	.quad	l_OBJC_METH_VAR_NAME_.71

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.73:               ; @OBJC_METH_VAR_NAME_.73
	.asciz	"intValueForKey:forListView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.74
_OBJC_SELECTOR_REFERENCES_.74:
	.quad	l_OBJC_METH_VAR_NAME_.73

	.section	__TEXT,__cstring,cstring_literals
l_.str.75:                              ; @.str.75
	.asciz	"_gridSize"

l_.str.76:                              ; @.str.76
	.asciz	"{SBHIconGridSize="

l_.str.78:                              ; @.str.78
	.asciz	"dynamicWidgetSizing"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.79
l__unnamed_cfstring_.79:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.78
	.quad	19                              ; 0x13

	.section	__TEXT,__cstring,cstring_literals
l_.str.80:                              ; @.str.80
	.asciz	"_gridSizeClassSizes"

l_.str.81:                              ; @.str.81
	.asciz	"{SBHIconGridSizeClassSizes="

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.82:               ; @OBJC_METH_VAR_NAME_.82
	.asciz	"currentDeviceOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.83
_OBJC_SELECTOR_REFERENCES_.83:
	.quad	l_OBJC_METH_VAR_NAME_.82

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.84:               ; @OBJC_METH_VAR_NAME_.84
	.asciz	"isDeviceIPad"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.85
_OBJC_SELECTOR_REFERENCES_.85:
	.quad	l_OBJC_METH_VAR_NAME_.84

	.section	__TEXT,__cstring,cstring_literals
l_.str.86:                              ; @.str.86
	.asciz	"SBRootFolder"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.87:               ; @OBJC_METH_VAR_NAME_.87
	.asciz	"folder"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.88
_OBJC_SELECTOR_REFERENCES_.88:
	.quad	l_OBJC_METH_VAR_NAME_.87

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.89:               ; @OBJC_METH_VAR_NAME_.89
	.asciz	"iconGridSizeClassSizes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.90
_OBJC_SELECTOR_REFERENCES_.90:
	.quad	l_OBJC_METH_VAR_NAME_.89

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.91:               ; @OBJC_METH_VAR_NAME_.91
	.asciz	"iconAtCoordinate:metrics:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.92
_OBJC_SELECTOR_REFERENCES_.92:
	.quad	l_OBJC_METH_VAR_NAME_.91

	.section	__TEXT,__cstring,cstring_literals
l_.str.93:                              ; @.str.93
	.asciz	"SBWidgetIcon"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.94:               ; @OBJC_METH_VAR_NAME_.94
	.asciz	"iconLocation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.95
_OBJC_SELECTOR_REFERENCES_.95:
	.quad	l_OBJC_METH_VAR_NAME_.94

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.96:               ; @OBJC_METH_VAR_NAME_.96
	.asciz	"gridSizeClass"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.97
_OBJC_SELECTOR_REFERENCES_.97:
	.quad	l_OBJC_METH_VAR_NAME_.96

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.98:               ; @OBJC_METH_VAR_NAME_.98
	.asciz	"iconImageSizeForGridSizeClass:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.99
_OBJC_SELECTOR_REFERENCES_.99:
	.quad	l_OBJC_METH_VAR_NAME_.98

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.100:              ; @OBJC_METH_VAR_NAME_.100
	.asciz	"effectiveIconSpacing"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.101
_OBJC_SELECTOR_REFERENCES_.101:
	.quad	l_OBJC_METH_VAR_NAME_.100

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.102:              ; @OBJC_METH_VAR_NAME_.102
	.asciz	"alignmentIconSize"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.103
_OBJC_SELECTOR_REFERENCES_.103:
	.quad	l_OBJC_METH_VAR_NAME_.102

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.104:              ; @OBJC_METH_VAR_NAME_.104
	.asciz	"iconInsets"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.105
_OBJC_SELECTOR_REFERENCES_.105:
	.quad	l_OBJC_METH_VAR_NAME_.104

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.106:              ; @OBJC_METH_VAR_NAME_.106
	.asciz	"floatValueForKey:forListView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.107
_OBJC_SELECTOR_REFERENCES_.107:
	.quad	l_OBJC_METH_VAR_NAME_.106

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.108:              ; @OBJC_METH_VAR_NAME_.108
	.asciz	"model"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.109
_OBJC_SELECTOR_REFERENCES_.109:
	.quad	l_OBJC_METH_VAR_NAME_.108

	.section	__DATA,__rl_ctors,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_tweak_name
	.quad	__ZL24_logosLocalCtor_e6aabc04iPPcS0_
	.no_dead_strip	__ZL57_logos_property$_ungrouped$SBIconListModel$_atriaLocationP15SBIconListModelP13objc_selector
	.no_dead_strip	__ZL60_logos_property$_ungrouped$SBIconListModel$set_atriaLocationP15SBIconListModelP13objc_selectorP8NSString
	.section	__DATA,__objc_imageinfo,regular,no_dead_strip
L_OBJC_IMAGE_INFO:
	.long	0
	.long	80

	.section	__TEXT,__cstring,cstring_literals
l_rl_tweak_name:
	.asciz	"Atria"
.subsections_via_symbols
