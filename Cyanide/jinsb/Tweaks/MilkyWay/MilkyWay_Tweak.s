	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
                                        ; Start of file scope inline assembly


                                        ; End of file scope inline assembly
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function _logosLocalCtor_394e3af7
lCPI0_0:
	.byte	64                              ; 0x40
	.byte	64                              ; 0x40
	.byte	58                              ; 0x3a
	.byte	0                               ; 0x0
	.space	1
	.space	1
	.space	1
	.space	1
lCPI0_1:
	.byte	118                             ; 0x76
	.byte	64                              ; 0x40
	.byte	58                              ; 0x3a
	.byte	64                              ; 0x40
	.space	1
	.space	1
	.space	1
	.space	1
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
__logosLocalCtor_394e3af7:              ; @_logosLocalCtor_394e3af7
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-64]!           ; 16-byte Folded Spill
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	sub	sp, sp, #1072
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
	bl	_objc_autoreleasePoolPush
	mov	x19, x0
Lloh3:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh4:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
	bl	_objc_opt_new
	adrp	x9, __activeAssertions@PAGE
	ldr	x8, [x9, __activeAssertions@PAGEOFF]
	str	x0, [x9, __activeAssertions@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
Lloh5:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1@PAGE
Lloh6:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1@PAGEOFF]
Lloh7:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh8:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
Lloh9:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.5@PAGE
Lloh10:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.5@PAGEOFF]
Lloh11:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.7@PAGE
Lloh12:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.7@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh13:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.9@PAGE
Lloh14:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.9@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	str	x0, [sp]
Lloh15:
	adrp	x0, l__unnamed_cfstring_.4@PAGE
Lloh16:
	add	x0, x0, l__unnamed_cfstring_.4@PAGEOFF
	bl	_rl_log
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
Lloh17:
	adrp	x0, l_.str.10@PAGE
Lloh18:
	add	x0, x0, l_.str.10@PAGEOFF
	bl	_rl_getClass
	mov	x20, x0
Lloh19:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.12@PAGE
Lloh20:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.12@PAGEOFF]
Lloh21:
	adrp	x3, __logos_orig$_ungrouped$SBApplication$isMedusaCapable@PAGE
Lloh22:
	add	x3, x3, __logos_orig$_ungrouped$SBApplication$isMedusaCapable@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBApplication$isMedusaCapable@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBApplication$isMedusaCapable@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Lloh23:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.14@PAGE
Lloh24:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.14@PAGEOFF]
Lloh25:
	adrp	x3, __logos_orig$_ungrouped$SBApplication$_didExitWithContext$@PAGE
Lloh26:
	add	x3, x3, __logos_orig$_ungrouped$SBApplication$_didExitWithContext$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBApplication$_didExitWithContext$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBApplication$_didExitWithContext$@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x20
	bl	_MSHookMessageEx
Lloh27:
	adrp	x0, l_.str.15@PAGE
Lloh28:
	add	x0, x0, l_.str.15@PAGEOFF
	bl	_rl_getClass
Lloh29:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.17@PAGE
Lloh30:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.17@PAGEOFF]
Lloh31:
	adrp	x3, __logos_orig$_ungrouped$SpringBoard$applicationDidFinishLaunching$@PAGE
Lloh32:
	add	x3, x3, __logos_orig$_ungrouped$SpringBoard$applicationDidFinishLaunching$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SpringBoard$applicationDidFinishLaunching$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SpringBoard$applicationDidFinishLaunching$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Lloh33:
	adrp	x0, l_.str.18@PAGE
Lloh34:
	add	x0, x0, l_.str.18@PAGEOFF
	bl	_rl_getClass
	mov	x20, x0
Lloh35:
	adrp	x8, lCPI0_0@PAGE
Lloh36:
	ldr	d0, [x8, lCPI0_0@PAGEOFF]
	str	q0, [sp, #16]                   ; 16-byte Folded Spill
	str	s0, [sp, #40]
Lloh37:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.21@PAGE
Lloh38:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.21@PAGEOFF]
	adrp	x16, __logos_method$_ungrouped$SBAppLayout$mw_bundleIdentifier@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBAppLayout$mw_bundleIdentifier@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #40
	bl	_rl_class_addMethod
	ldr	q0, [sp, #16]                   ; 16-byte Folded Reload
	str	s0, [sp, #40]
Lloh39:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.23@PAGE
Lloh40:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.23@PAGEOFF]
	adrp	x16, __logos_method$_ungrouped$SBAppLayout$mw_sceneIdentifier@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBAppLayout$mw_sceneIdentifier@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #40
	mov	x0, x20
	bl	_rl_class_addMethod
	ldr	q0, [sp, #16]                   ; 16-byte Folded Reload
	str	s0, [sp, #40]
Lloh41:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.25@PAGE
Lloh42:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.25@PAGEOFF]
	adrp	x16, __logos_method$_ungrouped$SBAppLayout$rolesToLayoutItemsMap@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBAppLayout$rolesToLayoutItemsMap@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #40
	mov	x0, x20
	bl	_rl_class_addMethod
Lloh43:
	adrp	x0, l_.str.26@PAGE
Lloh44:
	add	x0, x0, l_.str.26@PAGEOFF
	bl	_rl_getClass
	mov	x20, x0
Lloh45:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.28@PAGE
Lloh46:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.28@PAGEOFF]
Lloh47:
	adrp	x3, __logos_orig$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$@PAGE
Lloh48:
	add	x3, x3, __logos_orig$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x1, x21
	bl	_MSHookMessageEx
Lloh49:
	adrp	x8, lCPI0_1@PAGE
Lloh50:
	ldr	d0, [x8, lCPI0_1@PAGEOFF]
	str	q0, [sp, #16]                   ; 16-byte Folded Spill
	str	s0, [sp, #40]
	strb	wzr, [sp, #44]
Lloh51:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.30@PAGE
Lloh52:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.30@PAGEOFF]
	adrp	x16, __logos_method$_ungrouped$SBFluidSwitcherItemContainer$mw_longPressAction$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBFluidSwitcherItemContainer$mw_longPressAction$@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #40
	mov	x0, x20
	mov	x1, x22
	bl	_rl_class_addMethod
Lloh53:
	adrp	x0, l_.str.31@PAGE
Lloh54:
	add	x0, x0, l_.str.31@PAGEOFF
	bl	_rl_getClass
	mov	x20, x0
Lloh55:
	adrp	x3, __logos_orig$_ungrouped$SBAppSwitcherPageView$initWithFrame$@PAGE
Lloh56:
	add	x3, x3, __logos_orig$_ungrouped$SBAppSwitcherPageView$initWithFrame$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBAppSwitcherPageView$initWithFrame$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBAppSwitcherPageView$initWithFrame$@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x1, x21
	bl	_MSHookMessageEx
	ldr	q0, [sp, #16]                   ; 16-byte Folded Reload
	str	s0, [sp, #40]
	strb	wzr, [sp, #44]
	adrp	x16, __logos_method$_ungrouped$SBAppSwitcherPageView$mw_longPressAction$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBAppSwitcherPageView$mw_longPressAction$@PAGEOFF
	paciza	x16
	mov	x2, x16
	add	x3, sp, #40
	mov	x0, x20
	mov	x1, x22
	bl	_rl_class_addMethod
Lloh57:
	adrp	x0, l_.str.32@PAGE
Lloh58:
	add	x0, x0, l_.str.32@PAGEOFF
	bl	_rl_getClass
Lloh59:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.34@PAGE
Lloh60:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.34@PAGEOFF]
Lloh61:
	adrp	x3, __logos_orig$_ungrouped$FBScene$updateSettings$withTransitionContext$completion$@PAGE
Lloh62:
	add	x3, x3, __logos_orig$_ungrouped$FBScene$updateSettings$withTransitionContext$completion$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$FBScene$updateSettings$withTransitionContext$completion$@PAGE
	add	x16, x16, __logos_method$_ungrouped$FBScene$updateSettings$withTransitionContext$completion$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Lloh63:
	adrp	x0, l_.str.35@PAGE
Lloh64:
	add	x0, x0, l_.str.35@PAGEOFF
	bl	_rl_getClass
Lloh65:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.37@PAGE
Lloh66:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.37@PAGEOFF]
Lloh67:
	adrp	x3, __logos_orig$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGE
Lloh68:
	add	x3, x3, __logos_orig$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGE
	add	x16, x16, __logos_method$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Lloh69:
	adrp	x0, l_.str.38@PAGE
Lloh70:
	add	x0, x0, l_.str.38@PAGEOFF
	bl	_rl_getClass
Lloh71:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.40@PAGE
Lloh72:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.40@PAGEOFF]
Lloh73:
	adrp	x3, __logos_orig$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$@PAGE
Lloh74:
	add	x3, x3, __logos_orig$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$@PAGE
	add	x16, x16, __logos_method$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Lloh75:
	adrp	x0, l_.str.41@PAGE
Lloh76:
	add	x0, x0, l_.str.41@PAGEOFF
	bl	_rl_getClass
Lloh77:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.43@PAGE
Lloh78:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.43@PAGEOFF]
Lloh79:
	adrp	x3, __logos_orig$_ungrouped$FBSceneLayerManager$_setLayers$@PAGE
Lloh80:
	add	x3, x3, __logos_orig$_ungrouped$FBSceneLayerManager$_setLayers$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$FBSceneLayerManager$_setLayers$@PAGE
	add	x16, x16, __logos_method$_ungrouped$FBSceneLayerManager$_setLayers$@PAGEOFF
	paciza	x16
	mov	x2, x16
	bl	_MSHookMessageEx
Lloh81:
	adrp	x0, l_.str.44@PAGE
Lloh82:
	add	x0, x0, l_.str.44@PAGEOFF
	bl	_rl_getClass
	mov	x20, x0
	bl	_rl_object_getClass
	mov	x21, x0
Lloh83:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.46@PAGE
Lloh84:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.46@PAGEOFF]
Lloh85:
	adrp	x3, __logos_orig$_ungrouped$SBIconView$applicationShortcutItems@PAGE
Lloh86:
	add	x3, x3, __logos_orig$_ungrouped$SBIconView$applicationShortcutItems@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBIconView$applicationShortcutItems@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBIconView$applicationShortcutItems@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x20
	bl	_MSHookMessageEx
Lloh87:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.48@PAGE
Lloh88:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.48@PAGEOFF]
Lloh89:
	adrp	x3, __logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$@PAGE
Lloh90:
	add	x3, x3, __logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$@PAGEOFF
	adrp	x16, __logos_meta_method$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$@PAGE
	add	x16, x16, __logos_meta_method$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x21
	mov	x1, x20
	bl	_MSHookMessageEx
Lloh91:
	adrp	x0, l_.str.49@PAGE
Lloh92:
	add	x0, x0, l_.str.49@PAGEOFF
	bl	_rl_getClass
	mov	x21, x0
	bl	_rl_object_getClass
	mov	x22, x0
Lloh93:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.51@PAGE
Lloh94:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.51@PAGEOFF]
Lloh95:
	adrp	x3, __logos_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$@PAGE
Lloh96:
	add	x3, x3, __logos_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$@PAGEOFF
	adrp	x16, __logos_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$@PAGE
	add	x16, x16, __logos_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x21
	bl	_MSHookMessageEx
Lloh97:
	adrp	x3, __logos_meta_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$@PAGE
Lloh98:
	add	x3, x3, __logos_meta_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$@PAGEOFF
	adrp	x16, __logos_meta_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$@PAGE
	add	x16, x16, __logos_meta_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$@PAGEOFF
	paciza	x16
	mov	x2, x16
	mov	x0, x22
	mov	x1, x20
	bl	_MSHookMessageEx
Lloh99:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.52@PAGE
Lloh100:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.52@PAGEOFF]
Lloh101:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.54@PAGE
Lloh102:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.54@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh103:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh104:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh105:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.61@PAGE
Lloh106:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.61@PAGEOFF]
Lloh107:
	adrp	x2, l__unnamed_cfstring_.59@PAGE
Lloh108:
	add	x2, x2, l__unnamed_cfstring_.59@PAGEOFF
	bl	_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	cbz	w22, LBB0_2
; %bb.1:
	mov	x0, #0                          ; =0x0
	mov	w1, #37888                      ; =0x9400
	movk	w1, #30517, lsl #16
	bl	_dispatch_time
	mov	x20, x0
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh109:
	adrp	x0, ___block_literal_global@PAGE
Lloh110:
	add	x0, x0, ___block_literal_global@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	bl	_dispatch_after
	mov	x0, x22
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
LBB0_2:
	mov	x0, x19
	bl	_objc_autoreleasePoolPop
	ldur	x8, [x29, #-56]
Lloh111:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh112:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh113:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB0_4
; %bb.3:
	add	sp, sp, #1072
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #64             ; 16-byte Folded Reload
	retab
LBB0_4:
	bl	___stack_chk_fail
	.loh AdrpAdd	Lloh107, Lloh108
	.loh AdrpLdr	Lloh105, Lloh106
	.loh AdrpLdr	Lloh103, Lloh104
	.loh AdrpLdr	Lloh101, Lloh102
	.loh AdrpAdrp	Lloh99, Lloh101
	.loh AdrpLdr	Lloh99, Lloh100
	.loh AdrpAdd	Lloh97, Lloh98
	.loh AdrpAdd	Lloh95, Lloh96
	.loh AdrpLdr	Lloh93, Lloh94
	.loh AdrpAdd	Lloh91, Lloh92
	.loh AdrpAdd	Lloh89, Lloh90
	.loh AdrpLdr	Lloh87, Lloh88
	.loh AdrpAdd	Lloh85, Lloh86
	.loh AdrpLdr	Lloh83, Lloh84
	.loh AdrpAdd	Lloh81, Lloh82
	.loh AdrpAdd	Lloh79, Lloh80
	.loh AdrpLdr	Lloh77, Lloh78
	.loh AdrpAdd	Lloh75, Lloh76
	.loh AdrpAdd	Lloh73, Lloh74
	.loh AdrpLdr	Lloh71, Lloh72
	.loh AdrpAdd	Lloh69, Lloh70
	.loh AdrpAdd	Lloh67, Lloh68
	.loh AdrpLdr	Lloh65, Lloh66
	.loh AdrpAdd	Lloh63, Lloh64
	.loh AdrpAdd	Lloh61, Lloh62
	.loh AdrpLdr	Lloh59, Lloh60
	.loh AdrpAdd	Lloh57, Lloh58
	.loh AdrpAdd	Lloh55, Lloh56
	.loh AdrpAdd	Lloh53, Lloh54
	.loh AdrpLdr	Lloh51, Lloh52
	.loh AdrpAdrp	Lloh49, Lloh51
	.loh AdrpLdr	Lloh49, Lloh50
	.loh AdrpAdd	Lloh47, Lloh48
	.loh AdrpLdr	Lloh45, Lloh46
	.loh AdrpAdd	Lloh43, Lloh44
	.loh AdrpLdr	Lloh41, Lloh42
	.loh AdrpLdr	Lloh39, Lloh40
	.loh AdrpLdr	Lloh37, Lloh38
	.loh AdrpAdrp	Lloh35, Lloh37
	.loh AdrpLdr	Lloh35, Lloh36
	.loh AdrpAdd	Lloh33, Lloh34
	.loh AdrpAdd	Lloh31, Lloh32
	.loh AdrpLdr	Lloh29, Lloh30
	.loh AdrpAdd	Lloh27, Lloh28
	.loh AdrpAdd	Lloh25, Lloh26
	.loh AdrpLdr	Lloh23, Lloh24
	.loh AdrpAdd	Lloh21, Lloh22
	.loh AdrpLdr	Lloh19, Lloh20
	.loh AdrpAdd	Lloh17, Lloh18
	.loh AdrpAdd	Lloh15, Lloh16
	.loh AdrpLdr	Lloh13, Lloh14
	.loh AdrpLdr	Lloh11, Lloh12
	.loh AdrpAdrp	Lloh9, Lloh11
	.loh AdrpLdr	Lloh9, Lloh10
	.loh AdrpLdr	Lloh7, Lloh8
	.loh AdrpAdrp	Lloh5, Lloh7
	.loh AdrpLdr	Lloh5, Lloh6
	.loh AdrpLdr	Lloh3, Lloh4
	.loh AdrpLdrGotLdr	Lloh0, Lloh1, Lloh2
	.loh AdrpAdd	Lloh109, Lloh110
	.loh AdrpLdrGotLdr	Lloh111, Lloh112, Lloh113
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBApplication$isMedusaCapable
__logos_method$_ungrouped$SBApplication$isMedusaCapable: ; @"_logos_method$_ungrouped$SBApplication$isMedusaCapable"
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
	mov	x20, x1
	mov	x21, x0
Lloh114:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGE
Lloh115:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.63@PAGEOFF]
Lloh116:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.68@PAGE
Lloh117:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.68@PAGEOFF]
Lloh118:
	adrp	x2, l__unnamed_cfstring_.66@PAGE
Lloh119:
	add	x2, x2, l__unnamed_cfstring_.66@PAGEOFF
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	cbz	x0, LBB1_4
; %bb.1:
Lloh120:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh121:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
	mov	x0, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh122:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.70@PAGE
Lloh123:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.70@PAGEOFF]
	mov	x0, x19
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB1_3
; %bb.2:
	mov	x23, x0
Lloh124:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.72@PAGE
Lloh125:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.72@PAGEOFF]
	bl	_objc_msgSend
	mov	x20, x0
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	b	LBB1_5
LBB1_3:
	mov	x0, x22
	bl	_objc_release
LBB1_4:
Lloh126:
	adrp	x8, __logos_orig$_ungrouped$SBApplication$isMedusaCapable@PAGE
Lloh127:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBApplication$isMedusaCapable@PAGEOFF]
	mov	x0, x21
	mov	x1, x20
	blraaz	x8
	mov	x20, x0
LBB1_5:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	retab
	.loh AdrpAdd	Lloh118, Lloh119
	.loh AdrpLdr	Lloh116, Lloh117
	.loh AdrpAdrp	Lloh114, Lloh116
	.loh AdrpLdr	Lloh114, Lloh115
	.loh AdrpLdr	Lloh122, Lloh123
	.loh AdrpLdr	Lloh120, Lloh121
	.loh AdrpLdr	Lloh124, Lloh125
	.loh AdrpLdr	Lloh126, Lloh127
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBApplication$_didExitWithContext$
__logos_method$_ungrouped$SBApplication$_didExitWithContext$: ; @"_logos_method$_ungrouped$SBApplication$_didExitWithContext$"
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
	mov	x20, x1
	mov	x21, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
Lloh128:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1@PAGE
Lloh129:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1@PAGEOFF]
Lloh130:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh131:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh132:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh133:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
	mov	x0, x21
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB2_7
; %bb.1:
	mov	x0, x21
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, LBB2_6
; %bb.2:
Lloh134:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.74@PAGE
Lloh135:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.74@PAGEOFF]
	mov	x0, x22
	mov	x2, x23
	mov	w3, #0                          ; =0x0
	bl	_objc_msgSend
Lloh136:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGE
Lloh137:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGEOFF]
Lloh138:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.77@PAGE
Lloh139:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.77@PAGEOFF]
	mov	x2, x23
	bl	_objc_msgSend
	adrp	x26, __activeAssertions@PAGE
	ldr	x0, [x26, __activeAssertions@PAGEOFF]
Lloh140:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.70@PAGE
Lloh141:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.70@PAGEOFF]
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, LBB2_5
; %bb.3:
Lloh142:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.79@PAGE
Lloh143:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.79@PAGEOFF]
	mov	x0, x24
	mov	x1, x25
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB2_5
; %bb.4:
	mov	x0, x24
	mov	x1, x25
	bl	_objc_msgSend
LBB2_5:
	ldr	x0, [x26, __activeAssertions@PAGEOFF]
Lloh144:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.81@PAGE
Lloh145:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.81@PAGEOFF]
	mov	x2, x23
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
LBB2_6:
	mov	x0, x23
	bl	_objc_release
LBB2_7:
Lloh146:
	adrp	x8, __logos_orig$_ungrouped$SBApplication$_didExitWithContext$@PAGE
Lloh147:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBApplication$_didExitWithContext$@PAGEOFF]
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blraaz	x8
	mov	x0, x22
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp444
	brk	#0xc471
Ltmp444:
	b	_objc_release
	.loh AdrpLdr	Lloh132, Lloh133
	.loh AdrpLdr	Lloh130, Lloh131
	.loh AdrpAdrp	Lloh128, Lloh130
	.loh AdrpLdr	Lloh128, Lloh129
	.loh AdrpLdr	Lloh140, Lloh141
	.loh AdrpLdr	Lloh138, Lloh139
	.loh AdrpAdrp	Lloh136, Lloh138
	.loh AdrpLdr	Lloh136, Lloh137
	.loh AdrpLdr	Lloh134, Lloh135
	.loh AdrpLdr	Lloh142, Lloh143
	.loh AdrpLdr	Lloh144, Lloh145
	.loh AdrpLdr	Lloh146, Lloh147
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SpringBoard$applicationDidFinishLaunching$
__logos_method$_ungrouped$SpringBoard$applicationDidFinishLaunching$: ; @"_logos_method$_ungrouped$SpringBoard$applicationDidFinishLaunching$"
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
Lloh148:
	adrp	x8, __logos_orig$_ungrouped$SpringBoard$applicationDidFinishLaunching$@PAGE
Lloh149:
	ldr	x8, [x8, __logos_orig$_ungrouped$SpringBoard$applicationDidFinishLaunching$@PAGEOFF]
	blraaz	x8
Lloh150:
	adrp	x0, l__unnamed_cfstring_.84@PAGE
Lloh151:
	add	x0, x0, l__unnamed_cfstring_.84@PAGEOFF
	bl	_rl_log
Lloh152:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.85@PAGE
Lloh153:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.85@PAGEOFF]
Lloh154:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh155:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_unsafeClaimAutoreleasedReturnValue
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGE
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGEOFF]
	bl	_objc_alloc_init
	mov	x19, x0
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGEOFF]
Lloh156:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh157:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
Lloh158:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.89@PAGE
Lloh159:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.89@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh160:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.92@PAGE
Lloh161:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.92@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh162:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.94@PAGE
Lloh163:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.94@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh164:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.96@PAGE
Lloh165:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.96@PAGEOFF]
	mov	x0, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGEOFF]
Lloh166:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.98@PAGE
Lloh167:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.98@PAGEOFF]
	bl	_objc_msgSend
	cbz	w0, LBB3_2
; %bb.1:
Lloh168:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.99@PAGE
Lloh169:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.99@PAGEOFF]
	bl	_objc_alloc_init
	mov	x22, x0
Lloh170:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.101@PAGE
Lloh171:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.101@PAGEOFF]
	mov	x0, x19
	mov	x2, x22
	bl	_objc_msgSend
Lloh172:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.102@PAGE
Lloh173:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.102@PAGEOFF]
	bl	_objc_alloc_init
	mov	x23, x0
Lloh174:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.104@PAGE
Lloh175:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.104@PAGEOFF]
	mov	x0, x22
	mov	x2, x23
	bl	_objc_msgSend
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh176:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.106@PAGE
Lloh177:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.106@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
	mov	x0, x24
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
LBB3_2:
Lloh178:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh179:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh180:
	ldr	d0, [x8]
	fmov	d1, #-1.00000000
	fadd	d0, d0, d1
Lloh181:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh182:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGEOFF]
Lloh183:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.110@PAGE
Lloh184:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.110@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
Lloh185:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.112@PAGE
Lloh186:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.112@PAGEOFF]
	mov	x0, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
	bl	_mw_startFollowingDisplay
Lloh187:
	adrp	x0, l__unnamed_cfstring_.115@PAGE
Lloh188:
	add	x0, x0, l__unnamed_cfstring_.115@PAGEOFF
	bl	_rl_log
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp445
	brk	#0xc471
Ltmp445:
	b	_objc_release
	.loh AdrpLdr	Lloh166, Lloh167
	.loh AdrpLdr	Lloh164, Lloh165
	.loh AdrpLdr	Lloh162, Lloh163
	.loh AdrpLdr	Lloh160, Lloh161
	.loh AdrpLdr	Lloh158, Lloh159
	.loh AdrpLdr	Lloh156, Lloh157
	.loh AdrpLdr	Lloh154, Lloh155
	.loh AdrpAdrp	Lloh152, Lloh154
	.loh AdrpLdr	Lloh152, Lloh153
	.loh AdrpAdd	Lloh150, Lloh151
	.loh AdrpLdr	Lloh148, Lloh149
	.loh AdrpLdr	Lloh176, Lloh177
	.loh AdrpLdr	Lloh174, Lloh175
	.loh AdrpLdr	Lloh172, Lloh173
	.loh AdrpLdr	Lloh170, Lloh171
	.loh AdrpLdr	Lloh168, Lloh169
	.loh AdrpAdd	Lloh187, Lloh188
	.loh AdrpLdr	Lloh185, Lloh186
	.loh AdrpLdr	Lloh183, Lloh184
	.loh AdrpLdr	Lloh181, Lloh182
	.loh AdrpLdrGotLdr	Lloh178, Lloh179, Lloh180
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBAppLayout$mw_bundleIdentifier
__logos_method$_ungrouped$SBAppLayout$mw_bundleIdentifier: ; @"_logos_method$_ungrouped$SBAppLayout$mw_bundleIdentifier"
	.cfi_startproc
; %bb.0:
	b	_mw_bundleIDFromLayout
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBAppLayout$mw_sceneIdentifier
__logos_method$_ungrouped$SBAppLayout$mw_sceneIdentifier: ; @"_logos_method$_ungrouped$SBAppLayout$mw_sceneIdentifier"
	.cfi_startproc
; %bb.0:
	b	_mw_sceneIDFromLayout
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBAppLayout$rolesToLayoutItemsMap
__logos_method$_ungrouped$SBAppLayout$rolesToLayoutItemsMap: ; @"_logos_method$_ungrouped$SBAppLayout$rolesToLayoutItemsMap"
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
	bl	_objc_retain
	mov	x19, x0
	bl	_rl_object_getClass
Lloh189:
	adrp	x1, l_.str.148@PAGE
Lloh190:
	add	x1, x1, l_.str.148@PAGEOFF
	bl	_rl_class_getInstanceVariable
	cbz	x0, LBB6_2
; %bb.1:
	bl	_rl_ivar_getOffset
	ldr	x0, [x19, x0]
	bl	_objc_retain
	mov	x20, x0
	b	LBB6_3
LBB6_2:
	mov	x20, #0                         ; =0x0
LBB6_3:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x20
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp446
	brk	#0xc471
Ltmp446:
	b	_objc_autoreleaseReturnValue
	.loh AdrpAdd	Lloh189, Lloh190
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$
__logos_method$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$: ; @"_logos_method$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$"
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
Lloh191:
	adrp	x8, __logos_orig$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$@PAGE
Lloh192:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$@PAGEOFF]
	blraaz	x8
	mov	x19, x0
	cbz	x0, LBB7_2
; %bb.1:
Lloh193:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.157@PAGE
Lloh194:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.157@PAGEOFF]
	bl	_objc_alloc
Lloh195:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.30@PAGE
Lloh196:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.30@PAGEOFF]
Lloh197:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.159@PAGE
Lloh198:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.159@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x20, x0
Lloh199:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.161@PAGE
Lloh200:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.161@PAGEOFF]
	mov	x0, x19
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
LBB7_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh191, Lloh192
	.loh AdrpLdr	Lloh199, Lloh200
	.loh AdrpLdr	Lloh197, Lloh198
	.loh AdrpAdrp	Lloh195, Lloh197
	.loh AdrpLdr	Lloh195, Lloh196
	.loh AdrpLdr	Lloh193, Lloh194
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBFluidSwitcherItemContainer$mw_longPressAction$
__logos_method$_ungrouped$SBFluidSwitcherItemContainer$mw_longPressAction$: ; @"_logos_method$_ungrouped$SBFluidSwitcherItemContainer$mw_longPressAction$"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]             ; 16-byte Folded Spill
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
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x20, x0
Lloh201:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.163@PAGE
Lloh202:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.163@PAGEOFF]
	mov	x0, x2
	bl	_objc_msgSend
	cmp	x0, #1
	b.ne	LBB8_13
; %bb.1:
Lloh203:
	adrp	x0, l__unnamed_cfstring_.166@PAGE
Lloh204:
	add	x0, x0, l__unnamed_cfstring_.166@PAGEOFF
	bl	_rl_log
Lloh205:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.168@PAGE
Lloh206:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.168@PAGEOFF]
	mov	x0, x20
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB8_4
; %bb.2:
	mov	x0, x20
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB8_4
; %bb.3:
	mov	x19, x0
	str	x0, [sp]
Lloh207:
	adrp	x0, l__unnamed_cfstring_.171@PAGE
Lloh208:
	add	x0, x0, l__unnamed_cfstring_.171@PAGEOFF
	bl	_rl_log
	b	LBB8_5
LBB8_4:
	mov	x0, x20
	bl	_mw_findAppLayout
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp]
Lloh209:
	adrp	x0, l__unnamed_cfstring_.171@PAGE
Lloh210:
	add	x0, x0, l__unnamed_cfstring_.171@PAGEOFF
	bl	_rl_log
	cbz	x19, LBB8_13
LBB8_5:
	mov	x0, x19
	bl	_mw_bundleIDFromLayout
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	_mw_sceneIDFromLayout
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	stp	x20, x0, [sp]
Lloh211:
	adrp	x0, l__unnamed_cfstring_.174@PAGE
Lloh212:
	add	x0, x0, l__unnamed_cfstring_.174@PAGEOFF
	bl	_rl_log
	cbz	x20, LBB8_16
; %bb.6:
Lloh213:
	adrp	x0, l__unnamed_cfstring_.177@PAGE
Lloh214:
	add	x0, x0, l__unnamed_cfstring_.177@PAGEOFF
	bl	_rl_NSClassFromString
Lloh215:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh216:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh217:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.179@PAGE
Lloh218:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.179@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	_objc_release
Lloh219:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.181@PAGE
Lloh220:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.181@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, LBB8_14
; %bb.7:
Lloh221:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.183@PAGE
Lloh222:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.183@PAGEOFF]
	mov	x0, x23
	bl	_objc_msgSend
	tbz	w0, #0, LBB8_14
; %bb.8:
	mov	x0, x20
	mov	x1, x21
	bl	_mw_createWindowForApp
Lloh223:
	adrp	x0, l__unnamed_cfstring_.189@PAGE
Lloh224:
	add	x0, x0, l__unnamed_cfstring_.189@PAGEOFF
	bl	_rl_NSClassFromString
	cbz	x0, LBB8_15
; %bb.9:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh225:
	adrp	x0, l__unnamed_cfstring_.192@PAGE
Lloh226:
	add	x0, x0, l__unnamed_cfstring_.192@PAGEOFF
	bl	_rl_NSClassFromString
	mov	x26, x0
Lloh227:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.194@PAGE
Lloh228:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.194@PAGEOFF]
	mov	x0, x24
	mov	x1, x25
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB8_12
; %bb.10:
Lloh229:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.196@PAGE
Lloh230:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.196@PAGEOFF]
	mov	x0, x26
	mov	x1, x27
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB8_12
; %bb.11:
	mov	x0, x26
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x24
	mov	x1, x25
	mov	x2, x26
	mov	w3, #1                          ; =0x1
	mov	w4, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
LBB8_12:
	mov	x0, x24
	bl	_objc_release
	b	LBB8_15
LBB8_13:
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
LBB8_14:
	str	x20, [sp]
Lloh231:
	adrp	x0, l__unnamed_cfstring_.186@PAGE
Lloh232:
	add	x0, x0, l__unnamed_cfstring_.186@PAGEOFF
	bl	_rl_log
LBB8_15:
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
LBB8_16:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #112
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp447
	brk	#0xc471
Ltmp447:
	b	_objc_release
	.loh AdrpLdr	Lloh201, Lloh202
	.loh AdrpLdr	Lloh205, Lloh206
	.loh AdrpAdd	Lloh203, Lloh204
	.loh AdrpAdd	Lloh207, Lloh208
	.loh AdrpAdd	Lloh209, Lloh210
	.loh AdrpAdd	Lloh211, Lloh212
	.loh AdrpLdr	Lloh219, Lloh220
	.loh AdrpLdr	Lloh217, Lloh218
	.loh AdrpLdr	Lloh215, Lloh216
	.loh AdrpAdd	Lloh213, Lloh214
	.loh AdrpLdr	Lloh221, Lloh222
	.loh AdrpAdd	Lloh223, Lloh224
	.loh AdrpLdr	Lloh227, Lloh228
	.loh AdrpAdd	Lloh225, Lloh226
	.loh AdrpLdr	Lloh229, Lloh230
	.loh AdrpAdd	Lloh231, Lloh232
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBAppSwitcherPageView$initWithFrame$
__logos_method$_ungrouped$SBAppSwitcherPageView$initWithFrame$: ; @"_logos_method$_ungrouped$SBAppSwitcherPageView$initWithFrame$"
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
Lloh233:
	adrp	x8, __logos_orig$_ungrouped$SBAppSwitcherPageView$initWithFrame$@PAGE
Lloh234:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBAppSwitcherPageView$initWithFrame$@PAGEOFF]
	blraaz	x8
	mov	x19, x0
	cbz	x0, LBB9_2
; %bb.1:
Lloh235:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.157@PAGE
Lloh236:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.157@PAGEOFF]
	bl	_objc_alloc
Lloh237:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.30@PAGE
Lloh238:
	ldr	x3, [x8, _OBJC_SELECTOR_REFERENCES_.30@PAGEOFF]
Lloh239:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.159@PAGE
Lloh240:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.159@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
	mov	x20, x0
Lloh241:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.161@PAGE
Lloh242:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.161@PAGEOFF]
	mov	x0, x19
	mov	x2, x20
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
LBB9_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh233, Lloh234
	.loh AdrpLdr	Lloh241, Lloh242
	.loh AdrpLdr	Lloh239, Lloh240
	.loh AdrpAdrp	Lloh237, Lloh239
	.loh AdrpLdr	Lloh237, Lloh238
	.loh AdrpLdr	Lloh235, Lloh236
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBAppSwitcherPageView$mw_longPressAction$
__logos_method$_ungrouped$SBAppSwitcherPageView$mw_longPressAction$: ; @"_logos_method$_ungrouped$SBAppSwitcherPageView$mw_longPressAction$"
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #112
	stp	x28, x27, [sp, #16]             ; 16-byte Folded Spill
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
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x19, x0
Lloh243:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.163@PAGE
Lloh244:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.163@PAGEOFF]
	mov	x0, x2
	bl	_objc_msgSend
	cmp	x0, #1
	b.ne	LBB10_13
; %bb.1:
Lloh245:
	adrp	x0, l__unnamed_cfstring_.348@PAGE
Lloh246:
	add	x0, x0, l__unnamed_cfstring_.348@PAGEOFF
	bl	_rl_log
	mov	x0, x19
	bl	_mw_findAppLayout
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	str	x0, [sp]
Lloh247:
	adrp	x0, l__unnamed_cfstring_.351@PAGE
Lloh248:
	add	x0, x0, l__unnamed_cfstring_.351@PAGEOFF
	bl	_rl_log
	cbz	x19, LBB10_12
; %bb.2:
	mov	x0, x19
	bl	_mw_bundleIDFromLayout
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	bl	_mw_sceneIDFromLayout
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	stp	x20, x0, [sp]
Lloh249:
	adrp	x0, l__unnamed_cfstring_.174@PAGE
Lloh250:
	add	x0, x0, l__unnamed_cfstring_.174@PAGEOFF
	bl	_rl_log
	cbz	x20, LBB10_11
; %bb.3:
Lloh251:
	adrp	x0, l__unnamed_cfstring_.177@PAGE
Lloh252:
	add	x0, x0, l__unnamed_cfstring_.177@PAGEOFF
	bl	_rl_NSClassFromString
Lloh253:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh254:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh255:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.179@PAGE
Lloh256:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.179@PAGEOFF]
	mov	x2, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	mov	x0, x23
	bl	_objc_release
Lloh257:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.181@PAGE
Lloh258:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.181@PAGEOFF]
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	cbz	x0, LBB10_10
; %bb.4:
Lloh259:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.183@PAGE
Lloh260:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.183@PAGEOFF]
	mov	x0, x23
	bl	_objc_msgSend
	cbz	w0, LBB10_10
; %bb.5:
	mov	x0, x20
	mov	x1, x21
	bl	_mw_createWindowForApp
Lloh261:
	adrp	x0, l__unnamed_cfstring_.189@PAGE
Lloh262:
	add	x0, x0, l__unnamed_cfstring_.189@PAGEOFF
	bl	_rl_NSClassFromString
	cbz	x0, LBB10_10
; %bb.6:
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh263:
	adrp	x0, l__unnamed_cfstring_.192@PAGE
Lloh264:
	add	x0, x0, l__unnamed_cfstring_.192@PAGEOFF
	bl	_rl_NSClassFromString
	mov	x26, x0
Lloh265:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.194@PAGE
Lloh266:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.194@PAGEOFF]
	mov	x0, x24
	mov	x1, x25
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB10_9
; %bb.7:
Lloh267:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.196@PAGE
Lloh268:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.196@PAGEOFF]
	mov	x0, x26
	mov	x1, x27
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB10_9
; %bb.8:
	mov	x0, x26
	mov	x1, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x26, x0
	mov	x0, x24
	mov	x1, x25
	mov	x2, x26
	mov	w3, #1                          ; =0x1
	mov	w4, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x26
	bl	_objc_release
LBB10_9:
	mov	x0, x24
	bl	_objc_release
LBB10_10:
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
LBB10_11:
	mov	x0, x21
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
LBB10_12:
	mov	x0, x19
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #112
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp448
	brk	#0xc471
Ltmp448:
	b	_objc_release
LBB10_13:
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
	.loh AdrpLdr	Lloh243, Lloh244
	.loh AdrpAdd	Lloh247, Lloh248
	.loh AdrpAdd	Lloh245, Lloh246
	.loh AdrpAdd	Lloh249, Lloh250
	.loh AdrpLdr	Lloh257, Lloh258
	.loh AdrpLdr	Lloh255, Lloh256
	.loh AdrpLdr	Lloh253, Lloh254
	.loh AdrpAdd	Lloh251, Lloh252
	.loh AdrpLdr	Lloh259, Lloh260
	.loh AdrpAdd	Lloh261, Lloh262
	.loh AdrpLdr	Lloh265, Lloh266
	.loh AdrpAdd	Lloh263, Lloh264
	.loh AdrpLdr	Lloh267, Lloh268
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$FBScene$updateSettings$withTransitionContext$completion$
__logos_method$_ungrouped$FBScene$updateSettings$withTransitionContext$completion$: ; @"_logos_method$_ungrouped$FBScene$updateSettings$withTransitionContext$completion$"
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception0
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
Lloh269:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1@PAGE
Lloh270:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1@PAGEOFF]
Lloh271:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh272:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh273:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.353@PAGE
Lloh274:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.353@PAGEOFF]
	mov	x2, x23
	bl	_objc_msgSend
	adrp	x27, __logos_orig$_ungrouped$FBScene$updateSettings$withTransitionContext$completion$@PAGE
	cbz	w0, LBB11_9
; %bb.1:
Lloh275:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.355@PAGE
Lloh276:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.355@PAGEOFF]
Ltmp0:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp1:
; %bb.2:
	mov	x25, x0
	cbz	x0, LBB11_8
; %bb.3:
Lloh277:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.40@PAGE
Lloh278:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.40@PAGEOFF]
Ltmp2:
	mov	x0, x25
	mov	x1, x26
	bl	_objc_opt_respondsToSelector
Ltmp3:
; %bb.4:
	tbz	w0, #0, LBB11_8
; %bb.5:
Ltmp4:
	mov	x0, x25
	mov	x1, x26
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp5:
; %bb.6:
	ldr	x8, [x27, __logos_orig$_ungrouped$FBScene$updateSettings$withTransitionContext$completion$@PAGEOFF]
Ltmp6:
	mov	x0, x23
	mov	x1, x22
	mov	x2, x25
	mov	x3, x20
	mov	x4, x21
	blraaz	x8
Ltmp7:
; %bb.7:
	mov	x0, x25
	bl	_objc_release
	b	LBB11_10
LBB11_8:
	mov	x0, x25
	bl	_objc_release
LBB11_9:
	ldr	x8, [x27, __logos_orig$_ungrouped$FBScene$updateSettings$withTransitionContext$completion$@PAGEOFF]
	mov	x0, x23
	mov	x1, x22
	mov	x2, x19
	mov	x3, x20
	mov	x4, x21
	blraaz	x8
LBB11_10:
	mov	x0, x24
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
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp449
	brk	#0xc471
Ltmp449:
	b	_objc_release
LBB11_11:
Ltmp8:
	cmp	w1, #1
	b.ne	LBB11_13
; %bb.12:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB11_9
LBB11_13:
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh273, Lloh274
	.loh AdrpLdr	Lloh271, Lloh272
	.loh AdrpAdrp	Lloh269, Lloh271
	.loh AdrpLdr	Lloh269, Lloh270
	.loh AdrpLdr	Lloh275, Lloh276
	.loh AdrpLdr	Lloh277, Lloh278
Lfunc_end0:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table11:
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
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp7-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Lfunc_end0-Ltmp7               ;   Call between Ltmp7 and Lfunc_end0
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
Ltmp450:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp450
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$
__logos_method$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$: ; @"_logos_method$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	sub	sp, sp, #624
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
	mov	x21, x0
Lloh279:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh280:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh281:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	cbz	x2, LBB12_35
; %bb.1:
	stp	x2, x1, [sp, #8]                ; 16-byte Folded Spill
Lloh282:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1@PAGE
Lloh283:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1@PAGEOFF]
Lloh284:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh285:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #24]                   ; 8-byte Folded Spill
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #160]
	stp	q0, q0, [sp, #192]
Lloh286:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.140@PAGE
Lloh287:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.140@PAGEOFF]
Lloh288:
	adrp	x0, l__unnamed_nsarray_@PAGE
Lloh289:
	add	x0, x0, l__unnamed_nsarray_@PAGEOFF
	add	x2, sp, #160
	sub	x3, x29, #224
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB12_12
; %bb.2:
	mov	x26, x0
	ldr	x8, [sp, #176]
	ldr	x20, [x8]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.366@PAGE
Lloh290:
	adrp	x25, l__unnamed_nsarray_@PAGE
Lloh291:
	add	x25, x25, l__unnamed_nsarray_@PAGEOFF
LBB12_3:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB12_4 Depth 2
	mov	x19, #0                         ; =0x0
	mov	x22, x8
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.366@PAGEOFF]
LBB12_4:                                ;   Parent Loop BB12_3 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #176]
	ldr	x8, [x8]
	cmp	x8, x20
	b.eq	LBB12_6
; %bb.5:                                ;   in Loop: Header=BB12_4 Depth=2
	mov	x0, x25
	bl	_objc_enumerationMutation
LBB12_6:                                ;   in Loop: Header=BB12_4 Depth=2
	ldr	x8, [sp, #168]
	ldr	x0, [x8, x19, lsl #3]
	bl	_objc_retainAutorelease
	mov	x1, x27
	bl	_objc_msgSend
	mov	x24, x0
	mov	x0, x21
	bl	_objc_retain
	mov	x28, x0
	bl	_rl_object_getClass
	mov	x1, x24
	bl	_rl_class_getInstanceVariable
	cbz	x0, LBB12_8
; %bb.7:                                ;   in Loop: Header=BB12_4 Depth=2
	bl	_rl_ivar_getOffset
	ldr	x0, [x28, x0]
	bl	_objc_retain
	mov	x24, x0
	b	LBB12_9
LBB12_8:                                ;   in Loop: Header=BB12_4 Depth=2
	mov	x24, #0                         ; =0x0
LBB12_9:                                ;   in Loop: Header=BB12_4 Depth=2
	mov	x0, x28
	bl	_objc_release
	cbnz	x24, LBB12_14
; %bb.10:                               ;   in Loop: Header=BB12_4 Depth=2
	add	x19, x19, #1
	subs	x26, x26, #1
	b.ne	LBB12_4
; %bb.11:                               ;   in Loop: Header=BB12_3 Depth=1
	add	x2, sp, #160
	sub	x3, x29, #224
	mov	x0, x25
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x26, x0
	mov	x8, x22
	cbnz	x0, LBB12_3
LBB12_12:
Lloh292:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.368@PAGE
Lloh293:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
	mov	x0, x21
	mov	x1, x24
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB12_32
; %bb.13:
	mov	x0, x21
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	cbz	x0, LBB12_32
LBB12_14:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #128]
	stp	q0, q0, [sp, #96]
Lloh294:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.370@PAGE
Lloh295:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	add	x2, sp, #96
	add	x3, sp, #352
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB12_22
; %bb.15:
	mov	x26, x0
	ldr	x8, [sp, #112]
	ldr	x19, [x8]
	adrp	x22, _OBJC_SELECTOR_REFERENCES_.372@PAGE
LBB12_16:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB12_17 Depth 2
	mov	x20, #0                         ; =0x0
	ldr	x27, [x22, _OBJC_SELECTOR_REFERENCES_.372@PAGEOFF]
LBB12_17:                               ;   Parent Loop BB12_16 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #112]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB12_19
; %bb.18:                               ;   in Loop: Header=BB12_17 Depth=2
	mov	x0, x25
	bl	_objc_enumerationMutation
LBB12_19:                               ;   in Loop: Header=BB12_17 Depth=2
	ldr	x8, [sp, #104]
	ldr	x28, [x8, x20, lsl #3]
	mov	x0, x24
	mov	x1, x27
	mov	x2, x28
	bl	_objc_msgSend
	cbnz	w0, LBB12_31
; %bb.20:                               ;   in Loop: Header=BB12_17 Depth=2
	add	x20, x20, #1
	subs	x26, x26, #1
	b.ne	LBB12_17
; %bb.21:                               ;   in Loop: Header=BB12_16 Depth=1
	add	x2, sp, #96
	add	x3, sp, #352
	mov	x0, x25
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x26, x0
	cbnz	x0, LBB12_16
LBB12_22:
	mov	x0, x25
	bl	_objc_release
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #64]
	stp	q0, q0, [sp, #32]
Lloh296:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.377@PAGE
Lloh297:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x25, x0
	add	x2, sp, #32
	add	x3, sp, #224
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB12_30
; %bb.23:
	mov	x26, x0
	ldr	x8, [sp, #48]
	ldr	x19, [x8]
	adrp	x22, _OBJC_SELECTOR_REFERENCES_.61@PAGE
LBB12_24:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB12_25 Depth 2
	mov	x20, #0                         ; =0x0
	ldr	x27, [x22, _OBJC_SELECTOR_REFERENCES_.61@PAGEOFF]
LBB12_25:                               ;   Parent Loop BB12_24 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #48]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB12_27
; %bb.26:                               ;   in Loop: Header=BB12_25 Depth=2
	mov	x0, x25
	bl	_objc_enumerationMutation
LBB12_27:                               ;   in Loop: Header=BB12_25 Depth=2
	ldr	x8, [sp, #40]
	ldr	x28, [x8, x20, lsl #3]
	mov	x0, x28
	mov	x1, x27
	mov	x2, x24
	bl	_objc_msgSend
	cbnz	w0, LBB12_36
; %bb.28:                               ;   in Loop: Header=BB12_25 Depth=2
	add	x20, x20, #1
	subs	x26, x26, #1
	b.ne	LBB12_25
; %bb.29:                               ;   in Loop: Header=BB12_24 Depth=1
	add	x2, sp, #32
	add	x3, sp, #224
	mov	x0, x25
	mov	x1, x23
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x26, x0
	cbnz	x0, LBB12_24
LBB12_30:
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
	b	LBB12_34
LBB12_31:
	str	x28, [sp]
Lloh298:
	adrp	x0, l__unnamed_cfstring_.375@PAGE
Lloh299:
	add	x0, x0, l__unnamed_cfstring_.375@PAGEOFF
	b	LBB12_37
LBB12_32:
Lloh300:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.370@PAGE
Lloh301:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
Lloh302:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.152@PAGE
Lloh303:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.152@PAGEOFF]
	bl	_objc_msgSend
	mov	x24, x0
	mov	x0, x23
	bl	_objc_release
	cbz	x24, LBB12_34
; %bb.33:
Lloh304:
	adrp	x8, __logos_orig$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGE
Lloh305:
	ldr	x8, [x8, __logos_orig$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGEOFF]
	mov	x0, x21
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	x2, #0                          ; =0x0
	blraaz	x8
	b	LBB12_38
LBB12_34:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
	ldp	x2, x1, [sp, #8]                ; 16-byte Folded Reload
LBB12_35:
Lloh306:
	adrp	x8, __logos_orig$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGE
Lloh307:
	ldr	x8, [x8, __logos_orig$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGEOFF]
	mov	x0, x21
	blraaz	x8
	b	LBB12_39
LBB12_36:
	str	x28, [sp]
Lloh308:
	adrp	x0, l__unnamed_cfstring_.380@PAGE
Lloh309:
	add	x0, x0, l__unnamed_cfstring_.380@PAGEOFF
LBB12_37:
	bl	_rl_log
Lloh310:
	adrp	x8, __logos_orig$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGE
Lloh311:
	ldr	x8, [x8, __logos_orig$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$@PAGEOFF]
	mov	x0, x21
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	mov	x2, #0                          ; =0x0
	blraaz	x8
	mov	x0, x25
	bl	_objc_release
	mov	x0, x24
	bl	_objc_release
LBB12_38:
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	_objc_release
LBB12_39:
	ldur	x8, [x29, #-96]
Lloh312:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh313:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh314:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB12_41
; %bb.40:
	add	sp, sp, #624
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	retab
LBB12_41:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh279, Lloh280, Lloh281
	.loh AdrpAdd	Lloh288, Lloh289
	.loh AdrpLdr	Lloh286, Lloh287
	.loh AdrpLdr	Lloh284, Lloh285
	.loh AdrpAdrp	Lloh282, Lloh284
	.loh AdrpLdr	Lloh282, Lloh283
	.loh AdrpAdd	Lloh290, Lloh291
	.loh AdrpLdr	Lloh292, Lloh293
	.loh AdrpLdr	Lloh294, Lloh295
	.loh AdrpLdr	Lloh296, Lloh297
	.loh AdrpAdd	Lloh298, Lloh299
	.loh AdrpLdr	Lloh302, Lloh303
	.loh AdrpLdr	Lloh300, Lloh301
	.loh AdrpLdr	Lloh304, Lloh305
	.loh AdrpLdr	Lloh306, Lloh307
	.loh AdrpAdd	Lloh308, Lloh309
	.loh AdrpLdr	Lloh310, Lloh311
	.loh AdrpLdrGotLdr	Lloh312, Lloh313, Lloh314
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$
__logos_method$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$: ; @"_logos_method$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$"
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception1
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	sub	sp, sp, #416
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
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
Lloh315:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh316:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh317:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	tbnz	w2, #0, LBB13_52
; %bb.1:
Lloh318:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.1@PAGE
Lloh319:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.1@PAGEOFF]
Lloh320:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh321:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp9:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp10:
; %bb.2:
	mov	x22, x0
Lloh322:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.370@PAGE
Lloh323:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.370@PAGEOFF]
Ltmp11:
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp12:
; %bb.3:
	mov	x23, x0
Lloh324:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.152@PAGE
Lloh325:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.152@PAGEOFF]
	mov	x1, x24
	bl	_objc_msgSend
	cbz	x0, LBB13_5
; %bb.4:
	mov	x0, x23
	bl	_objc_release
	b	LBB13_7
LBB13_5:
Lloh326:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.377@PAGE
Lloh327:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
Ltmp13:
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp14:
; %bb.6:
	mov	x26, x0
	mov	x1, x24
	bl	_objc_msgSend
	mov	x24, x0
	mov	x0, x26
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	cbz	x24, LBB13_51
LBB13_7:
Lloh328:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.382@PAGE
Lloh329:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.382@PAGEOFF]
Ltmp15:
	mov	x0, x21
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
Ltmp16:
; %bb.8:
	tbz	w0, #0, LBB13_49
; %bb.9:
Ltmp17:
	mov	x0, x21
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp18:
; %bb.10:
	mov	x23, x0
	cbz	x0, LBB13_50
; %bb.11:
Lloh330:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.384@PAGE
Lloh331:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.384@PAGEOFF]
Ltmp20:
	mov	x0, x23
	mov	x1, x24
	bl	_objc_opt_respondsToSelector
Ltmp21:
; %bb.12:
	tbz	w0, #0, LBB13_15
; %bb.13:
Lloh332:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.386@PAGE
Lloh333:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.386@PAGEOFF]
Ltmp22:
	mov	x0, x23
	mov	x2, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp23:
; %bb.14:
	mov	x24, x0
	cbnz	x0, LBB13_22
LBB13_15:
Lloh334:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.388@PAGE
Lloh335:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.388@PAGEOFF]
Ltmp24:
	mov	x0, x23
	mov	x1, x26
	bl	_objc_opt_respondsToSelector
Ltmp25:
; %bb.16:
	tbz	w0, #0, LBB13_50
; %bb.17:
Lloh336:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.386@PAGE
Lloh337:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.386@PAGEOFF]
Ltmp27:
	mov	x0, x23
	mov	x1, x24
	mov	x2, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp28:
; %bb.18:
	mov	x26, x0
Lloh338:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.368@PAGE
Lloh339:
	ldr	x27, [x8, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
Ltmp29:
	mov	x1, x27
	bl	_objc_opt_respondsToSelector
Ltmp30:
; %bb.19:
	tbz	w0, #0, LBB13_56
; %bb.20:
Ltmp31:
	mov	x0, x26
	mov	x1, x24
	mov	x2, x27
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp32:
; %bb.21:
	mov	x24, x0
	mov	x0, x26
	bl	_objc_release
	cbz	x24, LBB13_50
LBB13_22:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
Ltmp34:
	mov	x0, x22
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp35:
; %bb.23:
	mov	x25, x0
Lloh340:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.140@PAGE
Lloh341:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.140@PAGEOFF]
Ltmp36:
	add	x2, sp, #80
	sub	x3, x29, #224
	str	x1, [sp]                        ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp37:
; %bb.24:
	mov	x27, x0
	cbz	x0, LBB13_34
; %bb.25:
	ldr	x8, [sp, #96]
	ldr	x26, [x8]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.372@PAGE
	str	x22, [sp, #8]                   ; 8-byte Folded Spill
LBB13_26:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB13_27 Depth 2
	mov	x22, #0                         ; =0x0
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.372@PAGEOFF]
LBB13_27:                               ;   Parent Loop BB13_26 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	LBB13_29
; %bb.28:                               ;   in Loop: Header=BB13_27 Depth=2
Ltmp38:
	mov	x0, x25
	bl	_objc_enumerationMutation
Ltmp39:
LBB13_29:                               ;   in Loop: Header=BB13_27 Depth=2
	ldr	x8, [sp, #88]
	ldr	x2, [x8, x22, lsl #3]
Ltmp40:
	mov	x0, x24
	mov	x1, x28
	bl	_objc_msgSend
Ltmp41:
; %bb.30:                               ;   in Loop: Header=BB13_27 Depth=2
	cbnz	w0, LBB13_55
; %bb.31:                               ;   in Loop: Header=BB13_27 Depth=2
	add	x22, x22, #1
	subs	x27, x27, #1
	b.ne	LBB13_27
; %bb.32:                               ;   in Loop: Header=BB13_26 Depth=1
Ltmp43:
	add	x2, sp, #80
	sub	x3, x29, #224
	mov	x0, x25
	ldr	x1, [sp]                        ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp44:
; %bb.33:                               ;   in Loop: Header=BB13_26 Depth=1
	mov	x27, x0
	ldr	x22, [sp, #8]                   ; 8-byte Folded Reload
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.372@PAGE
	cbnz	x0, LBB13_26
LBB13_34:
Ltmp49:
	mov	x0, x25
	bl	_objc_release
Ltmp50:
; %bb.35:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
Lloh342:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.377@PAGE
Lloh343:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.377@PAGEOFF]
Ltmp51:
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp52:
; %bb.36:
Ltmp53:
	mov	x25, x0
	add	x2, sp, #16
	add	x3, sp, #144
	ldr	x1, [sp]                        ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp54:
; %bb.37:
	mov	x27, x0
	cbz	x0, LBB13_47
; %bb.38:
	ldr	x8, [sp, #32]
	ldr	x26, [x8]
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.372@PAGE
	str	x22, [sp, #8]                   ; 8-byte Folded Spill
LBB13_39:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB13_40 Depth 2
	mov	x22, #0                         ; =0x0
	ldr	x28, [x8, _OBJC_SELECTOR_REFERENCES_.372@PAGEOFF]
LBB13_40:                               ;   Parent Loop BB13_39 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	LBB13_42
; %bb.41:                               ;   in Loop: Header=BB13_40 Depth=2
Ltmp55:
	mov	x0, x25
	bl	_objc_enumerationMutation
Ltmp56:
LBB13_42:                               ;   in Loop: Header=BB13_40 Depth=2
	ldr	x8, [sp, #24]
	ldr	x2, [x8, x22, lsl #3]
Ltmp57:
	mov	x0, x24
	mov	x1, x28
	bl	_objc_msgSend
Ltmp58:
; %bb.43:                               ;   in Loop: Header=BB13_40 Depth=2
	cbnz	w0, LBB13_57
; %bb.44:                               ;   in Loop: Header=BB13_40 Depth=2
	add	x22, x22, #1
	subs	x27, x27, #1
	b.ne	LBB13_40
; %bb.45:                               ;   in Loop: Header=BB13_39 Depth=1
Ltmp60:
	add	x2, sp, #16
	add	x3, sp, #144
	mov	x0, x25
	ldr	x1, [sp]                        ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp61:
; %bb.46:                               ;   in Loop: Header=BB13_39 Depth=1
	mov	x27, x0
	ldr	x22, [sp, #8]                   ; 8-byte Folded Reload
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.372@PAGE
	cbnz	x0, LBB13_39
LBB13_47:
Ltmp74:
	mov	x0, x25
	bl	_objc_release
Ltmp75:
; %bb.48:
Ltmp76:
	mov	x0, x24
	bl	_objc_release
Ltmp77:
	b	LBB13_50
LBB13_49:
	mov	x23, #0                         ; =0x0
LBB13_50:
Ltmp78:
	mov	x0, x23
	bl	_objc_release
Ltmp79:
LBB13_51:
Ltmp80:
	mov	x0, x22
	bl	_objc_release
Ltmp81:
LBB13_52:
Lloh344:
	adrp	x8, __logos_orig$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$@PAGE
Lloh345:
	ldr	x8, [x8, __logos_orig$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$@PAGEOFF]
Ltmp82:
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	blraaz	x8
Ltmp83:
LBB13_53:
	ldur	x8, [x29, #-96]
Lloh346:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh347:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh348:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB13_62
; %bb.54:
	add	sp, sp, #416
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	retab
LBB13_55:
Lloh349:
	adrp	x8, __logos_orig$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$@PAGE
Lloh350:
	ldr	x8, [x8, __logos_orig$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$@PAGEOFF]
Ltmp46:
	mov	x0, x21
	mov	x1, x20
	mov	w2, #1                          ; =0x1
	ldr	x22, [sp, #8]                   ; 8-byte Folded Reload
	blraaz	x8
Ltmp47:
	b	LBB13_58
LBB13_56:
	mov	x0, x26
	bl	_objc_release
	b	LBB13_50
LBB13_57:
Lloh351:
	adrp	x8, __logos_orig$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$@PAGE
Lloh352:
	ldr	x8, [x8, __logos_orig$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$@PAGEOFF]
Ltmp63:
	mov	x0, x21
	mov	x1, x20
	mov	w2, #1                          ; =0x1
	ldr	x22, [sp, #8]                   ; 8-byte Folded Reload
	blraaz	x8
Ltmp64:
LBB13_58:
Ltmp66:
	mov	x0, x25
	bl	_objc_release
Ltmp67:
; %bb.59:
Ltmp68:
	mov	x0, x24
	bl	_objc_release
Ltmp69:
; %bb.60:
Ltmp70:
	mov	x0, x23
	bl	_objc_release
Ltmp71:
; %bb.61:
Ltmp72:
	mov	x0, x22
	bl	_objc_release
Ltmp73:
	b	LBB13_53
LBB13_62:
	bl	___stack_chk_fail
LBB13_63:
Ltmp62:
	b	LBB13_73
LBB13_64:
Ltmp45:
	b	LBB13_73
LBB13_65:
Ltmp65:
	b	LBB13_70
LBB13_66:
Ltmp33:
	b	LBB13_70
LBB13_67:
Ltmp48:
	b	LBB13_70
LBB13_68:
Ltmp26:
	b	LBB13_70
LBB13_69:
Ltmp19:
LBB13_70:
	str	x22, [sp, #8]                   ; 8-byte Folded Spill
	b	LBB13_73
LBB13_71:
Ltmp59:
	b	LBB13_73
LBB13_72:
Ltmp42:
LBB13_73:
	cmp	w1, #1
	b.ne	LBB13_76
; %bb.74:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	ldr	x22, [sp, #8]                   ; 8-byte Folded Reload
	b	LBB13_51
LBB13_75:
Ltmp84:
LBB13_76:
	bl	__Unwind_Resume
	.loh AdrpLdrGotLdr	Lloh315, Lloh316, Lloh317
	.loh AdrpLdr	Lloh320, Lloh321
	.loh AdrpAdrp	Lloh318, Lloh320
	.loh AdrpLdr	Lloh318, Lloh319
	.loh AdrpLdr	Lloh322, Lloh323
	.loh AdrpLdr	Lloh324, Lloh325
	.loh AdrpLdr	Lloh326, Lloh327
	.loh AdrpLdr	Lloh328, Lloh329
	.loh AdrpLdr	Lloh330, Lloh331
	.loh AdrpLdr	Lloh332, Lloh333
	.loh AdrpLdr	Lloh334, Lloh335
	.loh AdrpLdr	Lloh336, Lloh337
	.loh AdrpLdr	Lloh338, Lloh339
	.loh AdrpLdr	Lloh340, Lloh341
	.loh AdrpLdr	Lloh342, Lloh343
	.loh AdrpLdr	Lloh344, Lloh345
	.loh AdrpLdrGotLdr	Lloh346, Lloh347, Lloh348
	.loh AdrpLdr	Lloh349, Lloh350
	.loh AdrpLdr	Lloh351, Lloh352
Lfunc_end1:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table13:
Lexception1:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase1-Lttbaseref1
Lttbaseref1:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end1-Lcst_begin1
Lcst_begin1:
	.uleb128 Ltmp9-Lfunc_begin1             ; >> Call Site 1 <<
	.uleb128 Ltmp12-Ltmp9                   ;   Call between Ltmp9 and Ltmp12
	.uleb128 Ltmp84-Lfunc_begin1            ;     jumps to Ltmp84
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp12-Lfunc_begin1            ; >> Call Site 2 <<
	.uleb128 Ltmp13-Ltmp12                  ;   Call between Ltmp12 and Ltmp13
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp13-Lfunc_begin1            ; >> Call Site 3 <<
	.uleb128 Ltmp14-Ltmp13                  ;   Call between Ltmp13 and Ltmp14
	.uleb128 Ltmp84-Lfunc_begin1            ;     jumps to Ltmp84
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp14-Lfunc_begin1            ; >> Call Site 4 <<
	.uleb128 Ltmp15-Ltmp14                  ;   Call between Ltmp14 and Ltmp15
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp15-Lfunc_begin1            ; >> Call Site 5 <<
	.uleb128 Ltmp18-Ltmp15                  ;   Call between Ltmp15 and Ltmp18
	.uleb128 Ltmp19-Lfunc_begin1            ;     jumps to Ltmp19
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp20-Lfunc_begin1            ; >> Call Site 6 <<
	.uleb128 Ltmp25-Ltmp20                  ;   Call between Ltmp20 and Ltmp25
	.uleb128 Ltmp26-Lfunc_begin1            ;     jumps to Ltmp26
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp27-Lfunc_begin1            ; >> Call Site 7 <<
	.uleb128 Ltmp32-Ltmp27                  ;   Call between Ltmp27 and Ltmp32
	.uleb128 Ltmp33-Lfunc_begin1            ;     jumps to Ltmp33
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp32-Lfunc_begin1            ; >> Call Site 8 <<
	.uleb128 Ltmp34-Ltmp32                  ;   Call between Ltmp32 and Ltmp34
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp34-Lfunc_begin1            ; >> Call Site 9 <<
	.uleb128 Ltmp37-Ltmp34                  ;   Call between Ltmp34 and Ltmp37
	.uleb128 Ltmp48-Lfunc_begin1            ;     jumps to Ltmp48
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp38-Lfunc_begin1            ; >> Call Site 10 <<
	.uleb128 Ltmp41-Ltmp38                  ;   Call between Ltmp38 and Ltmp41
	.uleb128 Ltmp42-Lfunc_begin1            ;     jumps to Ltmp42
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp43-Lfunc_begin1            ; >> Call Site 11 <<
	.uleb128 Ltmp44-Ltmp43                  ;   Call between Ltmp43 and Ltmp44
	.uleb128 Ltmp45-Lfunc_begin1            ;     jumps to Ltmp45
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp49-Lfunc_begin1            ; >> Call Site 12 <<
	.uleb128 Ltmp50-Ltmp49                  ;   Call between Ltmp49 and Ltmp50
	.uleb128 Ltmp84-Lfunc_begin1            ;     jumps to Ltmp84
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp51-Lfunc_begin1            ; >> Call Site 13 <<
	.uleb128 Ltmp54-Ltmp51                  ;   Call between Ltmp51 and Ltmp54
	.uleb128 Ltmp65-Lfunc_begin1            ;     jumps to Ltmp65
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp55-Lfunc_begin1            ; >> Call Site 14 <<
	.uleb128 Ltmp58-Ltmp55                  ;   Call between Ltmp55 and Ltmp58
	.uleb128 Ltmp59-Lfunc_begin1            ;     jumps to Ltmp59
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp60-Lfunc_begin1            ; >> Call Site 15 <<
	.uleb128 Ltmp61-Ltmp60                  ;   Call between Ltmp60 and Ltmp61
	.uleb128 Ltmp62-Lfunc_begin1            ;     jumps to Ltmp62
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp74-Lfunc_begin1            ; >> Call Site 16 <<
	.uleb128 Ltmp83-Ltmp74                  ;   Call between Ltmp74 and Ltmp83
	.uleb128 Ltmp84-Lfunc_begin1            ;     jumps to Ltmp84
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp46-Lfunc_begin1            ; >> Call Site 17 <<
	.uleb128 Ltmp47-Ltmp46                  ;   Call between Ltmp46 and Ltmp47
	.uleb128 Ltmp48-Lfunc_begin1            ;     jumps to Ltmp48
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp47-Lfunc_begin1            ; >> Call Site 18 <<
	.uleb128 Ltmp63-Ltmp47                  ;   Call between Ltmp47 and Ltmp63
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp63-Lfunc_begin1            ; >> Call Site 19 <<
	.uleb128 Ltmp64-Ltmp63                  ;   Call between Ltmp63 and Ltmp64
	.uleb128 Ltmp65-Lfunc_begin1            ;     jumps to Ltmp65
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp66-Lfunc_begin1            ; >> Call Site 20 <<
	.uleb128 Ltmp73-Ltmp66                  ;   Call between Ltmp66 and Ltmp73
	.uleb128 Ltmp84-Lfunc_begin1            ;     jumps to Ltmp84
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp73-Lfunc_begin1            ; >> Call Site 21 <<
	.uleb128 Lfunc_end1-Ltmp73              ;   Call between Ltmp73 and Lfunc_end1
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
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp451:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp451
Lttbase1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$FBSceneLayerManager$_setLayers$
__logos_method$_ungrouped$FBSceneLayerManager$_setLayers$: ; @"_logos_method$_ungrouped$FBSceneLayerManager$_setLayers$"
	.cfi_startproc
; %bb.0:
	pacibsp
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh353:
	adrp	x8, __logos_orig$_ungrouped$FBSceneLayerManager$_setLayers$@PAGE
Lloh354:
	ldr	x8, [x8, __logos_orig$_ungrouped$FBSceneLayerManager$_setLayers$@PAGEOFF]
	blraaz	x8
Lloh355:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGE
Lloh356:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGEOFF]
Lloh357:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.390@PAGE
Lloh358:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.390@PAGEOFF]
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp452
	brk	#0xc471
Ltmp452:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh357, Lloh358
	.loh AdrpAdrp	Lloh355, Lloh357
	.loh AdrpLdr	Lloh355, Lloh356
	.loh AdrpLdr	Lloh353, Lloh354
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBIconView$applicationShortcutItems
__logos_method$_ungrouped$SBIconView$applicationShortcutItems: ; @"_logos_method$_ungrouped$SBIconView$applicationShortcutItems"
	.cfi_startproc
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
Lloh359:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh360:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh361:
	ldr	x8, [x8]
	str	x8, [sp, #8]
Lloh362:
	adrp	x8, __logos_orig$_ungrouped$SBIconView$applicationShortcutItems@PAGE
Lloh363:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBIconView$applicationShortcutItems@PAGEOFF]
	blraaz	x8
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh364:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.392@PAGE
Lloh365:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.392@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	tbnz	w0, #0, LBB15_2
; %bb.1:
Lloh366:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.394@PAGE
Lloh367:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.394@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB15_6
LBB15_2:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB15_6
; %bb.3:
	mov	x20, x0
Lloh368:
	adrp	x0, l__unnamed_cfstring_.397@PAGE
Lloh369:
	add	x0, x0, l__unnamed_cfstring_.397@PAGEOFF
	bl	_rl_NSClassFromString
	cbz	x0, LBB15_7
; %bb.4:
	bl	_objc_alloc_init
	mov	x21, x0
Lloh370:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.402@PAGE
Lloh371:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.402@PAGEOFF]
Lloh372:
	adrp	x2, l__unnamed_cfstring_.400@PAGE
Lloh373:
	add	x2, x2, l__unnamed_cfstring_.400@PAGEOFF
	bl	_objc_msgSend
Lloh374:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.404@PAGE
Lloh375:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.404@PAGEOFF]
	mov	x0, x21
	mov	x2, x20
	bl	_objc_msgSend
Lloh376:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.406@PAGE
Lloh377:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.406@PAGEOFF]
Lloh378:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh379:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
	mov	x0, x21
	bl	_objc_msgSend
	cbz	x19, LBB15_8
; %bb.5:
Lloh380:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.408@PAGE
Lloh381:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.408@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	b	LBB15_9
LBB15_6:
	mov	x0, x19
	bl	_objc_retain
	mov	x22, x0
	b	LBB15_11
LBB15_7:
	mov	x0, x19
	bl	_objc_retain
	mov	x22, x0
	b	LBB15_10
LBB15_8:
	str	x21, [sp]
Lloh382:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.295@PAGE
Lloh383:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.295@PAGEOFF]
Lloh384:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.297@PAGE
Lloh385:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.297@PAGEOFF]
	mov	x2, sp
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
LBB15_9:
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
LBB15_10:
	mov	x0, x20
	bl	_objc_release
LBB15_11:
	mov	x0, x19
	bl	_objc_release
	ldr	x8, [sp, #8]
Lloh386:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh387:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh388:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB15_13
; %bb.12:
	mov	x0, x22
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp453
	brk	#0xc471
Ltmp453:
	b	_objc_autoreleaseReturnValue
LBB15_13:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh364, Lloh365
	.loh AdrpLdr	Lloh362, Lloh363
	.loh AdrpLdrGotLdr	Lloh359, Lloh360, Lloh361
	.loh AdrpLdr	Lloh366, Lloh367
	.loh AdrpAdd	Lloh368, Lloh369
	.loh AdrpAdd	Lloh378, Lloh379
	.loh AdrpLdr	Lloh376, Lloh377
	.loh AdrpLdr	Lloh374, Lloh375
	.loh AdrpAdd	Lloh372, Lloh373
	.loh AdrpLdr	Lloh370, Lloh371
	.loh AdrpLdr	Lloh380, Lloh381
	.loh AdrpLdr	Lloh384, Lloh385
	.loh AdrpAdrp	Lloh382, Lloh384
	.loh AdrpLdr	Lloh382, Lloh383
	.loh AdrpLdrGotLdr	Lloh386, Lloh387, Lloh388
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_meta_method$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$
__logos_meta_method$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$: ; @"_logos_meta_method$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$"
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
	mov	x20, x4
	mov	x23, x3
	mov	x21, x1
	mov	x22, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
Lloh389:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.410@PAGE
Lloh390:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.410@PAGEOFF]
	mov	x0, x23
	bl	_objc_retain
	mov	x23, x0
	mov	x0, x19
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
Lloh391:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.61@PAGE
Lloh392:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.61@PAGEOFF]
Lloh393:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh394:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
	bl	_objc_msgSend
	mov	x25, x0
	mov	x0, x24
	bl	_objc_release
	tbz	w25, #0, LBB16_2
; %bb.1:
	mov	x0, x23
	bl	_mw_openInWindow
	b	LBB16_3
LBB16_2:
Lloh395:
	adrp	x8, __logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$@PAGE
Lloh396:
	ldr	x8, [x8, __logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$@PAGEOFF]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	mov	x3, x23
	mov	x4, x20
	blraaz	x8
LBB16_3:
	mov	x0, x23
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
	tbz	x16, #62, Ltmp454
	brk	#0xc471
Ltmp454:
	b	_objc_release
	.loh AdrpAdd	Lloh393, Lloh394
	.loh AdrpLdr	Lloh391, Lloh392
	.loh AdrpLdr	Lloh389, Lloh390
	.loh AdrpLdr	Lloh395, Lloh396
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$
__logos_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$: ; @"_logos_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$"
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
	mov	x0, x19
	mov	x1, #0                          ; =0x0
	bl	_mw_handleShortcut
	tbz	w0, #0, LBB17_2
; %bb.1:
	mov	w21, #0                         ; =0x0
	b	LBB17_3
LBB17_2:
Lloh397:
	adrp	x8, __logos_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$@PAGE
Lloh398:
	ldr	x8, [x8, __logos_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$@PAGEOFF]
	mov	x0, x23
	mov	x1, x22
	mov	x2, x19
	mov	x3, x21
	mov	x4, x20
	blraaz	x8
	mov	x21, x0
LBB17_3:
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
	.loh AdrpLdr	Lloh397, Lloh398
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _logos_meta_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$
__logos_meta_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$: ; @"_logos_meta_method$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$"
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
	mov	x0, x19
	mov	x1, x20
	bl	_mw_handleShortcut
	tbnz	w0, #0, LBB18_2
; %bb.1:
Lloh399:
	adrp	x8, __logos_meta_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$@PAGE
Lloh400:
	ldr	x8, [x8, __logos_meta_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$@PAGEOFF]
	mov	x0, x22
	mov	x1, x21
	mov	x2, x19
	mov	x3, x20
	mov	x4, x23
	blraaz	x8
LBB18_2:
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
	tbz	x16, #62, Ltmp455
	brk	#0xc471
Ltmp455:
	b	_objc_release
	.loh AdrpLdr	Lloh399, Lloh400
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function ___logosLocalCtor_394e3af7_block_invoke
____logosLocalCtor_394e3af7_block_invoke: ; @___logosLocalCtor_394e3af7_block_invoke
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception2
; %bb.0:
	pacibsp
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	sub	sp, sp, #608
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
Lloh401:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh402:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh403:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
	adrp	x25, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGE
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGEOFF]
Lloh404:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh405:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp85:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp86:
; %bb.1:
	mov	x19, x0
	bl	_objc_release
	cbnz	x19, LBB19_24
; %bb.2:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGEOFF]
Ltmp87:
	bl	_objc_alloc_init
Ltmp88:
; %bb.3:
	mov	x19, x0
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGEOFF]
Lloh406:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh407:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
Ltmp89:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp90:
; %bb.4:
Lloh408:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.89@PAGE
Lloh409:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.89@PAGEOFF]
Ltmp91:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp92:
; %bb.5:
	adrp	x24, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGE
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Lloh410:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.92@PAGE
Lloh411:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.92@PAGEOFF]
Ltmp93:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp94:
; %bb.6:
	mov	x22, x0
Lloh412:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.94@PAGE
Lloh413:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.94@PAGEOFF]
Ltmp95:
	mov	x0, x19
	mov	x1, x20
	mov	x2, x22
	bl	_objc_msgSend
Ltmp96:
; %bb.7:
	mov	x0, x22
	bl	_objc_release
Lloh414:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.96@PAGE
Lloh415:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.96@PAGEOFF]
Ltmp97:
	mov	x0, x19
	mov	w2, #1                          ; =0x1
	bl	_objc_msgSend
Ltmp98:
; %bb.8:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGEOFF]
Lloh416:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.98@PAGE
Lloh417:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.98@PAGEOFF]
Ltmp99:
	bl	_objc_msgSend
Ltmp100:
; %bb.9:
	cbz	w0, LBB19_18
; %bb.10:
Lloh418:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.99@PAGE
Lloh419:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.99@PAGEOFF]
Ltmp101:
	bl	_objc_alloc_init
Ltmp102:
; %bb.11:
	mov	x22, x0
Lloh420:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.101@PAGE
Lloh421:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.101@PAGEOFF]
Ltmp103:
	mov	x0, x19
	mov	x2, x22
	bl	_objc_msgSend
Ltmp104:
; %bb.12:
Lloh422:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.102@PAGE
Lloh423:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.102@PAGEOFF]
Ltmp105:
	bl	_objc_alloc_init
Ltmp106:
; %bb.13:
	mov	x23, x0
Lloh424:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.104@PAGE
Lloh425:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.104@PAGEOFF]
Ltmp107:
	mov	x0, x22
	mov	x2, x23
	bl	_objc_msgSend
Ltmp108:
; %bb.14:
	ldr	x0, [x24, _OBJC_CLASSLIST_REFERENCES_$_.90@PAGEOFF]
Ltmp109:
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp110:
; %bb.15:
	mov	x21, x0
Lloh426:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.106@PAGE
Lloh427:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.106@PAGEOFF]
Ltmp111:
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp112:
; %bb.16:
Ltmp113:
	mov	x24, x0
	mov	x1, x20
	mov	x2, x21
	bl	_objc_msgSend
Ltmp114:
; %bb.17:
	mov	x0, x24
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
LBB19_18:
Lloh428:
	adrp	x8, _UIWindowLevelAlert@GOTPAGE
Lloh429:
	ldr	x8, [x8, _UIWindowLevelAlert@GOTPAGEOFF]
Lloh430:
	ldr	d0, [x8]
	fmov	d1, #-1.00000000
	fadd	d0, d0, d1
Lloh431:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.108@PAGE
Lloh432:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.108@PAGEOFF]
Ltmp115:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp116:
; %bb.19:
	ldr	x0, [x25, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGEOFF]
Lloh433:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.110@PAGE
Lloh434:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.110@PAGEOFF]
Ltmp117:
	mov	x2, x19
	bl	_objc_msgSend
Ltmp118:
; %bb.20:
Lloh435:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.112@PAGE
Lloh436:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.112@PAGEOFF]
Ltmp119:
	mov	x0, x19
	mov	w2, #0                          ; =0x0
	bl	_objc_msgSend
Ltmp120:
; %bb.21:
Ltmp121:
	bl	_mw_startFollowingDisplay
Ltmp122:
; %bb.22:
Ltmp123:
Lloh437:
	adrp	x0, l__unnamed_cfstring_.436@PAGE
Lloh438:
	add	x0, x0, l__unnamed_cfstring_.436@PAGEOFF
	bl	_rl_log
Ltmp124:
; %bb.23:
	mov	x0, x19
	bl	_objc_release
LBB19_24:
Lloh439:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.416@PAGE
Lloh440:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.416@PAGEOFF]
Lloh441:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.418@PAGE
Lloh442:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.418@PAGEOFF]
Ltmp125:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp]                        ; 8-byte Folded Spill
Ltmp126:
; %bb.25:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #144]
Lloh443:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.430@PAGE
Lloh444:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.430@PAGEOFF]
Ltmp127:
	ldr	x0, [sp]                        ; 8-byte Folded Reload
	str	x1, [sp, #8]                    ; 8-byte Folded Spill
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp128:
; %bb.26:
	mov	x22, x0
Lloh445:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.140@PAGE
Lloh446:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.140@PAGEOFF]
Ltmp129:
	add	x2, sp, #144
	sub	x3, x29, #224
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp130:
; %bb.27:
	mov	x23, x0
	cbz	x0, LBB19_36
; %bb.28:
	ldr	x8, [sp, #160]
	ldr	x24, [x8]
LBB19_29:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB19_30 Depth 2
	mov	x19, #0                         ; =0x0
LBB19_30:                               ;   Parent Loop BB19_29 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x24
	b.eq	LBB19_32
; %bb.31:                               ;   in Loop: Header=BB19_30 Depth=2
Ltmp131:
	mov	x0, x22
	bl	_objc_enumerationMutation
Ltmp132:
LBB19_32:                               ;   in Loop: Header=BB19_30 Depth=2
	ldr	x8, [sp, #152]
	ldr	x0, [x8, x19, lsl #3]
Ltmp133:
	bl	_mw_attachGestureToView
Ltmp134:
; %bb.33:                               ;   in Loop: Header=BB19_30 Depth=2
	add	x19, x19, #1
	subs	x23, x23, #1
	b.ne	LBB19_30
; %bb.34:                               ;   in Loop: Header=BB19_29 Depth=1
Ltmp136:
	add	x2, sp, #144
	sub	x3, x29, #224
	mov	x0, x22
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp137:
; %bb.35:                               ;   in Loop: Header=BB19_29 Depth=1
	mov	x23, x0
	cbnz	x0, LBB19_29
LBB19_36:
Ltmp139:
	mov	x0, x22
	bl	_objc_release
Ltmp140:
; %bb.37:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #112]
	stp	q0, q0, [sp, #80]
Lloh447:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.432@PAGE
Lloh448:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.432@PAGEOFF]
Ltmp141:
	ldr	x0, [sp]                        ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp142:
; %bb.38:
Ltmp143:
	mov	x22, x0
	add	x2, sp, #80
	add	x3, sp, #336
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp144:
; %bb.39:
	mov	x23, x0
	cbz	x0, LBB19_62
; %bb.40:
	ldr	x8, [sp, #96]
	ldr	x26, [x8]
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_.433@PAGE
LBB19_41:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB19_42 Depth 2
                                        ;       Child Loop BB19_51 Depth 3
                                        ;         Child Loop BB19_52 Depth 4
	mov	x28, #0                         ; =0x0
LBB19_42:                               ;   Parent Loop BB19_41 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB19_51 Depth 3
                                        ;         Child Loop BB19_52 Depth 4
	ldr	x8, [sp, #96]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	LBB19_44
; %bb.43:                               ;   in Loop: Header=BB19_42 Depth=2
Ltmp146:
	mov	x0, x22
	bl	_objc_enumerationMutation
Ltmp147:
LBB19_44:                               ;   in Loop: Header=BB19_42 Depth=2
	ldr	x8, [sp, #88]
	ldr	x24, [x8, x28, lsl #3]
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.433@PAGEOFF]
Ltmp148:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp149:
; %bb.45:                               ;   in Loop: Header=BB19_42 Depth=2
Ltmp150:
	mov	x0, x24
	bl	_objc_opt_isKindOfClass
Ltmp151:
; %bb.46:                               ;   in Loop: Header=BB19_42 Depth=2
	tbz	w0, #0, LBB19_59
; %bb.47:                               ;   in Loop: Header=BB19_42 Depth=2
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
Ltmp152:
	mov	x0, x24
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp153:
; %bb.48:                               ;   in Loop: Header=BB19_42 Depth=2
Ltmp154:
	mov	x24, x0
	add	x2, sp, #16
	add	x3, sp, #208
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp155:
; %bb.49:                               ;   in Loop: Header=BB19_42 Depth=2
	mov	x25, x0
	cbz	x0, LBB19_58
; %bb.50:                               ;   in Loop: Header=BB19_42 Depth=2
	ldr	x8, [sp, #32]
	ldr	x19, [x8]
LBB19_51:                               ;   Parent Loop BB19_41 Depth=1
                                        ;     Parent Loop BB19_42 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB19_52 Depth 4
	mov	x20, #0                         ; =0x0
LBB19_52:                               ;   Parent Loop BB19_41 Depth=1
                                        ;     Parent Loop BB19_42 Depth=2
                                        ;       Parent Loop BB19_51 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x19
	b.eq	LBB19_54
; %bb.53:                               ;   in Loop: Header=BB19_52 Depth=4
Ltmp157:
	mov	x0, x24
	bl	_objc_enumerationMutation
Ltmp158:
LBB19_54:                               ;   in Loop: Header=BB19_52 Depth=4
	ldr	x8, [sp, #24]
	ldr	x0, [x8, x20, lsl #3]
Ltmp159:
	bl	_mw_attachGestureToView
Ltmp160:
; %bb.55:                               ;   in Loop: Header=BB19_52 Depth=4
	add	x20, x20, #1
	subs	x25, x25, #1
	b.ne	LBB19_52
; %bb.56:                               ;   in Loop: Header=BB19_51 Depth=3
Ltmp162:
	add	x2, sp, #16
	add	x3, sp, #208
	mov	x0, x24
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp163:
; %bb.57:                               ;   in Loop: Header=BB19_51 Depth=3
	mov	x25, x0
	cbnz	x0, LBB19_51
LBB19_58:                               ;   in Loop: Header=BB19_42 Depth=2
Ltmp165:
	mov	x0, x24
	bl	_objc_release
Ltmp166:
LBB19_59:                               ;   in Loop: Header=BB19_42 Depth=2
	add	x28, x28, #1
	cmp	x28, x23
	b.ne	LBB19_42
; %bb.60:                               ;   in Loop: Header=BB19_41 Depth=1
Ltmp167:
	add	x2, sp, #80
	add	x3, sp, #336
	mov	x0, x22
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp168:
; %bb.61:                               ;   in Loop: Header=BB19_41 Depth=1
	mov	x23, x0
	cbnz	x0, LBB19_41
LBB19_62:
Ltmp170:
	mov	x0, x22
	bl	_objc_release
Ltmp171:
; %bb.63:
Ltmp172:
	ldr	x0, [sp]                        ; 8-byte Folded Reload
	bl	_objc_release
Ltmp173:
	b	LBB19_76
LBB19_64:
Ltmp145:
	cbz	w1, LBB19_68
	b	LBB19_74
LBB19_65:
Ltmp169:
	b	LBB19_73
LBB19_66:
Ltmp138:
	b	LBB19_73
LBB19_67:
Ltmp174:
LBB19_68:
	bl	__Unwind_Resume
LBB19_69:
Ltmp135:
	b	LBB19_73
LBB19_70:
Ltmp156:
	b	LBB19_73
LBB19_71:
Ltmp164:
	b	LBB19_73
LBB19_72:
Ltmp161:
LBB19_73:
	mov	x8, x1
	cbz	w8, LBB19_68
LBB19_74:
	cmp	w1, #1
	b.ne	LBB19_68
; %bb.75:
	bl	_objc_begin_catch
	bl	_objc_end_catch
LBB19_76:
	ldur	x8, [x29, #-96]
Lloh449:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh450:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh451:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB19_78
; %bb.77:
	add	sp, sp, #608
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	retab
LBB19_78:
	bl	___stack_chk_fail
	.loh AdrpLdr	Lloh404, Lloh405
	.loh AdrpLdrGotLdr	Lloh401, Lloh402, Lloh403
	.loh AdrpLdr	Lloh406, Lloh407
	.loh AdrpLdr	Lloh408, Lloh409
	.loh AdrpLdr	Lloh410, Lloh411
	.loh AdrpLdr	Lloh412, Lloh413
	.loh AdrpLdr	Lloh414, Lloh415
	.loh AdrpLdr	Lloh416, Lloh417
	.loh AdrpLdr	Lloh418, Lloh419
	.loh AdrpLdr	Lloh420, Lloh421
	.loh AdrpLdr	Lloh422, Lloh423
	.loh AdrpLdr	Lloh424, Lloh425
	.loh AdrpLdr	Lloh426, Lloh427
	.loh AdrpLdr	Lloh431, Lloh432
	.loh AdrpLdrGotLdr	Lloh428, Lloh429, Lloh430
	.loh AdrpLdr	Lloh433, Lloh434
	.loh AdrpLdr	Lloh435, Lloh436
	.loh AdrpAdd	Lloh437, Lloh438
	.loh AdrpLdr	Lloh441, Lloh442
	.loh AdrpAdrp	Lloh439, Lloh441
	.loh AdrpLdr	Lloh439, Lloh440
	.loh AdrpLdr	Lloh443, Lloh444
	.loh AdrpLdr	Lloh445, Lloh446
	.loh AdrpLdr	Lloh447, Lloh448
	.loh AdrpLdrGotLdr	Lloh449, Lloh450, Lloh451
Lfunc_end2:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table19:
Lexception2:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase2-Lttbaseref2
Lttbaseref2:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end2-Lcst_begin2
Lcst_begin2:
	.uleb128 Ltmp85-Lfunc_begin2            ; >> Call Site 1 <<
	.uleb128 Ltmp86-Ltmp85                  ;   Call between Ltmp85 and Ltmp86
	.uleb128 Ltmp145-Lfunc_begin2           ;     jumps to Ltmp145
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp86-Lfunc_begin2            ; >> Call Site 2 <<
	.uleb128 Ltmp87-Ltmp86                  ;   Call between Ltmp86 and Ltmp87
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp87-Lfunc_begin2            ; >> Call Site 3 <<
	.uleb128 Ltmp96-Ltmp87                  ;   Call between Ltmp87 and Ltmp96
	.uleb128 Ltmp145-Lfunc_begin2           ;     jumps to Ltmp145
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp96-Lfunc_begin2            ; >> Call Site 4 <<
	.uleb128 Ltmp97-Ltmp96                  ;   Call between Ltmp96 and Ltmp97
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp97-Lfunc_begin2            ; >> Call Site 5 <<
	.uleb128 Ltmp114-Ltmp97                 ;   Call between Ltmp97 and Ltmp114
	.uleb128 Ltmp145-Lfunc_begin2           ;     jumps to Ltmp145
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp114-Lfunc_begin2           ; >> Call Site 6 <<
	.uleb128 Ltmp115-Ltmp114                ;   Call between Ltmp114 and Ltmp115
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp115-Lfunc_begin2           ; >> Call Site 7 <<
	.uleb128 Ltmp124-Ltmp115                ;   Call between Ltmp115 and Ltmp124
	.uleb128 Ltmp145-Lfunc_begin2           ;     jumps to Ltmp145
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp124-Lfunc_begin2           ; >> Call Site 8 <<
	.uleb128 Ltmp125-Ltmp124                ;   Call between Ltmp124 and Ltmp125
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp125-Lfunc_begin2           ; >> Call Site 9 <<
	.uleb128 Ltmp130-Ltmp125                ;   Call between Ltmp125 and Ltmp130
	.uleb128 Ltmp145-Lfunc_begin2           ;     jumps to Ltmp145
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp131-Lfunc_begin2           ; >> Call Site 10 <<
	.uleb128 Ltmp134-Ltmp131                ;   Call between Ltmp131 and Ltmp134
	.uleb128 Ltmp135-Lfunc_begin2           ;     jumps to Ltmp135
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp136-Lfunc_begin2           ; >> Call Site 11 <<
	.uleb128 Ltmp137-Ltmp136                ;   Call between Ltmp136 and Ltmp137
	.uleb128 Ltmp138-Lfunc_begin2           ;     jumps to Ltmp138
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp139-Lfunc_begin2           ; >> Call Site 12 <<
	.uleb128 Ltmp140-Ltmp139                ;   Call between Ltmp139 and Ltmp140
	.uleb128 Ltmp174-Lfunc_begin2           ;     jumps to Ltmp174
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp141-Lfunc_begin2           ; >> Call Site 13 <<
	.uleb128 Ltmp144-Ltmp141                ;   Call between Ltmp141 and Ltmp144
	.uleb128 Ltmp145-Lfunc_begin2           ;     jumps to Ltmp145
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp146-Lfunc_begin2           ; >> Call Site 14 <<
	.uleb128 Ltmp155-Ltmp146                ;   Call between Ltmp146 and Ltmp155
	.uleb128 Ltmp156-Lfunc_begin2           ;     jumps to Ltmp156
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp157-Lfunc_begin2           ; >> Call Site 15 <<
	.uleb128 Ltmp160-Ltmp157                ;   Call between Ltmp157 and Ltmp160
	.uleb128 Ltmp161-Lfunc_begin2           ;     jumps to Ltmp161
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp162-Lfunc_begin2           ; >> Call Site 16 <<
	.uleb128 Ltmp163-Ltmp162                ;   Call between Ltmp162 and Ltmp163
	.uleb128 Ltmp164-Lfunc_begin2           ;     jumps to Ltmp164
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp165-Lfunc_begin2           ; >> Call Site 17 <<
	.uleb128 Ltmp166-Ltmp165                ;   Call between Ltmp165 and Ltmp166
	.uleb128 Ltmp174-Lfunc_begin2           ;     jumps to Ltmp174
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp167-Lfunc_begin2           ; >> Call Site 18 <<
	.uleb128 Ltmp168-Ltmp167                ;   Call between Ltmp167 and Ltmp168
	.uleb128 Ltmp169-Lfunc_begin2           ;     jumps to Ltmp169
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp170-Lfunc_begin2           ; >> Call Site 19 <<
	.uleb128 Ltmp173-Ltmp170                ;   Call between Ltmp170 and Ltmp173
	.uleb128 Ltmp174-Lfunc_begin2           ;     jumps to Ltmp174
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp173-Lfunc_begin2           ; >> Call Site 20 <<
	.uleb128 Lfunc_end2-Ltmp173             ;   Call between Ltmp173 and Lfunc_end2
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
Ltmp456:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp456
Lttbase2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function mw_startFollowingDisplay
_mw_startFollowingDisplay:              ; @mw_startFollowingDisplay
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
	adrp	x21, _mw_displayTimer@PAGE
	ldr	x8, [x21, _mw_displayTimer@PAGEOFF]
	cbnz	x8, LBB20_3
; %bb.1:
Lloh452:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGE
Lloh453:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGEOFF]
Lloh454:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.98@PAGE
Lloh455:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.98@PAGEOFF]
	bl	_objc_msgSend
	cbz	w0, LBB20_3
; %bb.2:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Lloh456:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh457:
	ldr	x0, [x0, __dispatch_source_type_timer@GOTPAGEOFF]
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, x19
	bl	_dispatch_source_create
	ldr	x8, [x21, _mw_displayTimer@PAGEOFF]
	str	x0, [x21, _mw_displayTimer@PAGEOFF]
	mov	x0, x8
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldr	x19, [x21, _mw_displayTimer@PAGEOFF]
	mov	x0, #0                          ; =0x0
	mov	w1, #51712                      ; =0xca00
	movk	w1, #15258, lsl #16
	bl	_dispatch_time
	mov	x1, x0
	mov	x0, x19
	mov	w2, #51712                      ; =0xca00
	movk	w2, #15258, lsl #16
	mov	w3, #49664                      ; =0xc200
	movk	w3, #3051, lsl #16
	bl	_dispatch_source_set_timer
	ldr	x19, [x21, _mw_displayTimer@PAGEOFF]
Lloh458:
	adrp	x0, ___block_literal_global.117@PAGE
Lloh459:
	add	x0, x0, ___block_literal_global.117@PAGEOFF
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	mov	x0, x19
	mov	x1, x20
	bl	_jinsb_timer_handler
	mov	x0, x20
	bl	_objc_release
	ldr	x0, [x21, _mw_displayTimer@PAGEOFF]
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp457
	brk	#0xc471
Ltmp457:
	b	_dispatch_resume
LBB20_3:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	retab
	.loh AdrpLdr	Lloh454, Lloh455
	.loh AdrpAdrp	Lloh452, Lloh454
	.loh AdrpLdr	Lloh452, Lloh453
	.loh AdrpAdd	Lloh458, Lloh459
	.loh AdrpLdrGot	Lloh456, Lloh457
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __mw_startFollowingDisplay_block_invoke
___mw_startFollowingDisplay_block_invoke: ; @__mw_startFollowingDisplay_block_invoke
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception3
; %bb.0:
	pacibsp
	sub	sp, sp, #320
	stp	x28, x27, [sp, #224]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #240]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #256]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #272]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #288]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #304]            ; 16-byte Folded Spill
	add	x29, sp, #304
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
Lloh460:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh461:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh462:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Ltmp175:
	bl	_mw_followActiveDisplay
Ltmp176:
; %bb.1:
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGEOFF]
Lloh463:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh464:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp177:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp178:
; %bb.2:
	mov	x19, x0
	cbz	x0, LBB21_22
; %bb.3:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGEOFF]
Lloh465:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.132@PAGE
Lloh466:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.132@PAGEOFF]
Ltmp179:
	bl	_objc_msgSend
Ltmp180:
; %bb.4:
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGEOFF]
Lloh467:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.134@PAGE
Lloh468:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.134@PAGEOFF]
Ltmp181:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp182:
; %bb.5:
	mov	x20, x0
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
Lloh469:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh470:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
Ltmp183:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp184:
; %bb.6:
	mov	x22, x0
Lloh471:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.138@PAGE
Lloh472:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.138@PAGEOFF]
Ltmp185:
	bl	_objc_msgSend
Ltmp186:
; %bb.7:
	mov	x21, x0
	mov	x0, x22
	bl	_objc_release
Lloh473:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.140@PAGE
Lloh474:
	ldr	x22, [x8, _OBJC_SELECTOR_REFERENCES_.140@PAGEOFF]
Ltmp187:
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp188:
; %bb.8:
	mov	x23, x0
	str	x20, [sp, #8]                   ; 8-byte Folded Spill
	cbz	x0, LBB21_20
; %bb.9:
	ldr	x8, [sp, #32]
	ldr	x26, [x8]
	adrp	x27, _OBJC_SELECTOR_REFERENCES_.143@PAGE
	adrp	x28, _OBJC_CLASSLIST_REFERENCES_$_.141@PAGE
LBB21_10:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB21_11 Depth 2
	mov	x20, #0                         ; =0x0
	ldr	x24, [x27, _OBJC_SELECTOR_REFERENCES_.143@PAGEOFF]
LBB21_11:                               ;   Parent Loop BB21_10 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x26
	b.eq	LBB21_13
; %bb.12:                               ;   in Loop: Header=BB21_11 Depth=2
Ltmp190:
	mov	x0, x21
	bl	_objc_enumerationMutation
Ltmp191:
LBB21_13:                               ;   in Loop: Header=BB21_11 Depth=2
	ldr	x8, [sp, #24]
	ldr	x25, [x8, x20, lsl #3]
	ldr	x0, [x28, _OBJC_CLASSLIST_REFERENCES_$_.141@PAGEOFF]
Ltmp192:
	bl	_objc_opt_class
	mov	x1, x0
Ltmp193:
; %bb.14:                               ;   in Loop: Header=BB21_11 Depth=2
Ltmp194:
	mov	x0, x25
	bl	_objc_opt_isKindOfClass
Ltmp195:
; %bb.15:                               ;   in Loop: Header=BB21_11 Depth=2
	tbz	w0, #0, LBB21_17
; %bb.16:                               ;   in Loop: Header=BB21_11 Depth=2
Ltmp196:
	mov	x0, x25
	mov	x1, x24
	bl	_objc_msgSend
Ltmp197:
LBB21_17:                               ;   in Loop: Header=BB21_11 Depth=2
	add	x20, x20, #1
	subs	x23, x23, #1
	b.ne	LBB21_11
; %bb.18:                               ;   in Loop: Header=BB21_10 Depth=1
Ltmp199:
	add	x2, sp, #16
	add	x3, sp, #80
	mov	x0, x21
	mov	x1, x22
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp200:
; %bb.19:                               ;   in Loop: Header=BB21_10 Depth=1
	mov	x23, x0
	cbnz	x0, LBB21_10
LBB21_20:
Ltmp202:
	mov	x0, x21
	bl	_objc_release
Ltmp203:
; %bb.21:
Ltmp204:
	ldr	x0, [sp, #8]                    ; 8-byte Folded Reload
	bl	_objc_release
Ltmp205:
LBB21_22:
Ltmp206:
	mov	x0, x19
	bl	_objc_release
Ltmp207:
LBB21_23:
	ldur	x8, [x29, #-96]
Lloh475:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh476:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh477:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB21_25
; %bb.24:
	ldp	x29, x30, [sp, #304]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #288]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #272]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #256]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #240]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #224]            ; 16-byte Folded Reload
	add	sp, sp, #320
	retab
LBB21_25:
	bl	___stack_chk_fail
LBB21_26:
Ltmp208:
LBB21_27:
	bl	__Unwind_Resume
LBB21_28:
Ltmp189:
	cbz	w1, LBB21_27
	b	LBB21_32
LBB21_29:
Ltmp201:
	b	LBB21_31
LBB21_30:
Ltmp198:
LBB21_31:
	mov	x8, x1
	cbz	w8, LBB21_27
LBB21_32:
	cmp	w1, #1
	b.ne	LBB21_27
; %bb.33:
	bl	_objc_begin_catch
	bl	_objc_end_catch
	b	LBB21_23
	.loh AdrpLdrGotLdr	Lloh460, Lloh461, Lloh462
	.loh AdrpLdr	Lloh463, Lloh464
	.loh AdrpLdr	Lloh465, Lloh466
	.loh AdrpLdr	Lloh467, Lloh468
	.loh AdrpLdr	Lloh469, Lloh470
	.loh AdrpLdr	Lloh471, Lloh472
	.loh AdrpLdr	Lloh473, Lloh474
	.loh AdrpLdrGotLdr	Lloh475, Lloh476, Lloh477
Lfunc_end3:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table21:
Lexception3:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase3-Lttbaseref3
Lttbaseref3:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end3-Lcst_begin3
Lcst_begin3:
	.uleb128 Ltmp175-Lfunc_begin3           ; >> Call Site 1 <<
	.uleb128 Ltmp186-Ltmp175                ;   Call between Ltmp175 and Ltmp186
	.uleb128 Ltmp189-Lfunc_begin3           ;     jumps to Ltmp189
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp186-Lfunc_begin3           ; >> Call Site 2 <<
	.uleb128 Ltmp187-Ltmp186                ;   Call between Ltmp186 and Ltmp187
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp187-Lfunc_begin3           ; >> Call Site 3 <<
	.uleb128 Ltmp188-Ltmp187                ;   Call between Ltmp187 and Ltmp188
	.uleb128 Ltmp189-Lfunc_begin3           ;     jumps to Ltmp189
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp190-Lfunc_begin3           ; >> Call Site 4 <<
	.uleb128 Ltmp197-Ltmp190                ;   Call between Ltmp190 and Ltmp197
	.uleb128 Ltmp198-Lfunc_begin3           ;     jumps to Ltmp198
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp199-Lfunc_begin3           ; >> Call Site 5 <<
	.uleb128 Ltmp200-Ltmp199                ;   Call between Ltmp199 and Ltmp200
	.uleb128 Ltmp201-Lfunc_begin3           ;     jumps to Ltmp201
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp202-Lfunc_begin3           ; >> Call Site 6 <<
	.uleb128 Ltmp207-Ltmp202                ;   Call between Ltmp202 and Ltmp207
	.uleb128 Ltmp208-Lfunc_begin3           ;     jumps to Ltmp208
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp207-Lfunc_begin3           ; >> Call Site 7 <<
	.uleb128 Lfunc_end3-Ltmp207             ;   Call between Ltmp207 and Lfunc_end3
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
Ltmp458:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp458
Lttbase3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function mw_followActiveDisplay
_mw_followActiveDisplay:                ; @mw_followActiveDisplay
	.cfi_startproc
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
	adrp	x20, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGE
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGEOFF]
Lloh478:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh479:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
	ldr	x0, [x20, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGEOFF]
Lloh480:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.119@PAGE
Lloh481:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.119@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cmp	x19, #0
	ccmp	x0, #0, #4, ne
	b.eq	LBB22_3
; %bb.1:
Lloh482:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.121@PAGE
Lloh483:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.121@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	bl	_objc_release
	cmp	x21, x20
	b.eq	LBB22_3
; %bb.2:
Lloh484:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.123@PAGE
Lloh485:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.123@PAGEOFF]
	mov	x0, x19
	mov	x2, x20
	bl	_objc_msgSend
Lloh486:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.125@PAGE
Lloh487:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.125@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh488:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.127@PAGE
Lloh489:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.127@PAGEOFF]
	bl	_objc_msgSend
Lloh490:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.89@PAGE
Lloh491:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.89@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x0, x21
	bl	_objc_release
	str	x20, [sp]
Lloh492:
	adrp	x0, l__unnamed_cfstring_.130@PAGE
Lloh493:
	add	x0, x0, l__unnamed_cfstring_.130@PAGEOFF
	bl	_rl_log
LBB22_3:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp459
	brk	#0xc471
Ltmp459:
	b	_objc_release
	.loh AdrpLdr	Lloh480, Lloh481
	.loh AdrpLdr	Lloh478, Lloh479
	.loh AdrpLdr	Lloh482, Lloh483
	.loh AdrpAdd	Lloh492, Lloh493
	.loh AdrpLdr	Lloh490, Lloh491
	.loh AdrpLdr	Lloh488, Lloh489
	.loh AdrpLdr	Lloh486, Lloh487
	.loh AdrpLdr	Lloh484, Lloh485
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function mw_bundleIDFromLayout
_mw_bundleIDFromLayout:                 ; @mw_bundleIDFromLayout
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #224]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #240]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #256]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #272]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #288]            ; 16-byte Folded Spill
	add	x29, sp, #288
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
Lloh494:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh495:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh496:
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	bl	_objc_retain
	mov	x19, x0
	cbz	x0, LBB23_27
; %bb.1:
Lloh497:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.145@PAGE
Lloh498:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.145@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB23_12
; %bb.2:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	bl	_objc_retain
	mov	x20, x0
Lloh499:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.140@PAGE
Lloh500:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.140@PAGEOFF]
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB23_11
; %bb.3:
	mov	x22, x0
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.56@PAGE
LBB23_4:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB23_5 Depth 2
	mov	x27, #0                         ; =0x0
	ldr	x24, [x26, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
LBB23_5:                                ;   Parent Loop BB23_4 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	LBB23_7
; %bb.6:                                ;   in Loop: Header=BB23_5 Depth=2
	mov	x0, x20
	bl	_objc_enumerationMutation
LBB23_7:                                ;   in Loop: Header=BB23_5 Depth=2
	ldr	x8, [sp, #8]
	ldr	x23, [x8, x27, lsl #3]
	mov	x0, x23
	mov	x1, x24
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB23_9
; %bb.8:                                ;   in Loop: Header=BB23_5 Depth=2
	mov	x0, x23
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbnz	x0, LBB23_15
LBB23_9:                                ;   in Loop: Header=BB23_5 Depth=2
	add	x27, x27, #1
	subs	x22, x22, #1
	b.ne	LBB23_5
; %bb.10:                               ;   in Loop: Header=BB23_4 Depth=1
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x22, x0
	cbnz	x0, LBB23_4
LBB23_11:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
LBB23_12:
Lloh501:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.147@PAGE
Lloh502:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.147@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB23_17
; %bb.13:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh503:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh504:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB23_16
; %bb.14:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	LBB23_31
LBB23_15:
	mov	x23, x0
	mov	x0, x20
	b	LBB23_30
LBB23_16:
	mov	x0, x20
	bl	_objc_release
LBB23_17:
Lloh505:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.25@PAGE
Lloh506:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.25@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB23_19
; %bb.18:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbnz	x0, LBB23_23
LBB23_19:
	mov	x0, x19
	bl	_objc_retain
	mov	x21, x0
	bl	_rl_object_getClass
Lloh507:
	adrp	x1, l_.str.148@PAGE
Lloh508:
	add	x1, x1, l_.str.148@PAGEOFF
	bl	_rl_class_getInstanceVariable
	cbz	x0, LBB23_21
; %bb.20:
	bl	_rl_ivar_getOffset
	ldr	x0, [x21, x0]
	bl	_objc_retain
	mov	x20, x0
	b	LBB23_22
LBB23_21:
	mov	x20, #0                         ; =0x0
LBB23_22:
	mov	x0, x21
	bl	_objc_release
	cbz	x20, LBB23_27
LBB23_23:
Lloh509:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.150@PAGE
Lloh510:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.150@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh511:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.152@PAGE
Lloh512:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.152@PAGEOFF]
	bl	_objc_msgSend
	cbz	x0, LBB23_28
; %bb.24:
Lloh513:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.154@PAGE
Lloh514:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.154@PAGEOFF]
	mov	x0, x21
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh515:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.56@PAGE
Lloh516:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.56@PAGEOFF]
	mov	x1, x24
	bl	_objc_opt_respondsToSelector
	mov	x23, #0                         ; =0x0
	tbz	w0, #0, LBB23_26
; %bb.25:
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
LBB23_26:
	mov	x0, x22
	bl	_objc_release
	b	LBB23_29
LBB23_27:
	mov	x23, #0                         ; =0x0
	b	LBB23_32
LBB23_28:
	mov	x23, #0                         ; =0x0
LBB23_29:
	mov	x0, x21
LBB23_30:
	bl	_objc_release
LBB23_31:
	mov	x0, x20
	bl	_objc_release
LBB23_32:
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-88]
Lloh517:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh518:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh519:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB23_34
; %bb.33:
	mov	x0, x23
	ldp	x29, x30, [sp, #288]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #272]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #256]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #240]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #224]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #208]            ; 16-byte Folded Reload
	add	sp, sp, #304
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp460
	brk	#0xc471
Ltmp460:
	b	_objc_autoreleaseReturnValue
LBB23_34:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh494, Lloh495, Lloh496
	.loh AdrpLdr	Lloh497, Lloh498
	.loh AdrpLdr	Lloh499, Lloh500
	.loh AdrpLdr	Lloh501, Lloh502
	.loh AdrpLdr	Lloh503, Lloh504
	.loh AdrpLdr	Lloh505, Lloh506
	.loh AdrpAdd	Lloh507, Lloh508
	.loh AdrpLdr	Lloh511, Lloh512
	.loh AdrpLdr	Lloh509, Lloh510
	.loh AdrpLdr	Lloh515, Lloh516
	.loh AdrpLdr	Lloh513, Lloh514
	.loh AdrpLdrGotLdr	Lloh517, Lloh518, Lloh519
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function mw_sceneIDFromLayout
_mw_sceneIDFromLayout:                  ; @mw_sceneIDFromLayout
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #304
	stp	x28, x27, [sp, #208]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #224]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #240]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #256]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #272]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #288]            ; 16-byte Folded Spill
	add	x29, sp, #288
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
Lloh520:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh521:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh522:
	ldr	x8, [x8]
	stur	x8, [x29, #-88]
	bl	_objc_retain
	mov	x19, x0
	cbz	x0, LBB24_27
; %bb.1:
Lloh523:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.145@PAGE
Lloh524:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.145@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB24_12
; %bb.2:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp]
	stp	q0, q0, [sp, #32]
	bl	_objc_retain
	mov	x20, x0
Lloh525:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.140@PAGE
Lloh526:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.140@PAGEOFF]
	mov	x2, sp
	add	x3, sp, #72
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB24_11
; %bb.3:
	mov	x22, x0
	ldr	x8, [sp, #16]
	ldr	x25, [x8]
	adrp	x26, _OBJC_SELECTOR_REFERENCES_.156@PAGE
LBB24_4:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB24_5 Depth 2
	mov	x27, #0                         ; =0x0
	ldr	x24, [x26, _OBJC_SELECTOR_REFERENCES_.156@PAGEOFF]
LBB24_5:                                ;   Parent Loop BB24_4 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #16]
	ldr	x8, [x8]
	cmp	x8, x25
	b.eq	LBB24_7
; %bb.6:                                ;   in Loop: Header=BB24_5 Depth=2
	mov	x0, x20
	bl	_objc_enumerationMutation
LBB24_7:                                ;   in Loop: Header=BB24_5 Depth=2
	ldr	x8, [sp, #8]
	ldr	x23, [x8, x27, lsl #3]
	mov	x0, x23
	mov	x1, x24
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB24_9
; %bb.8:                                ;   in Loop: Header=BB24_5 Depth=2
	mov	x0, x23
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbnz	x0, LBB24_15
LBB24_9:                                ;   in Loop: Header=BB24_5 Depth=2
	add	x27, x27, #1
	subs	x22, x22, #1
	b.ne	LBB24_5
; %bb.10:                               ;   in Loop: Header=BB24_4 Depth=1
	mov	x2, sp
	add	x3, sp, #72
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x22, x0
	cbnz	x0, LBB24_4
LBB24_11:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x20
	bl	_objc_release
LBB24_12:
Lloh527:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.147@PAGE
Lloh528:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.147@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB24_17
; %bb.13:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh529:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.156@PAGE
Lloh530:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.156@PAGEOFF]
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB24_16
; %bb.14:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	b	LBB24_31
LBB24_15:
	mov	x23, x0
	mov	x0, x20
	b	LBB24_30
LBB24_16:
	mov	x0, x20
	bl	_objc_release
LBB24_17:
Lloh531:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.25@PAGE
Lloh532:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.25@PAGEOFF]
	mov	x0, x19
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB24_19
; %bb.18:
	mov	x0, x19
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbnz	x0, LBB24_23
LBB24_19:
	mov	x0, x19
	bl	_objc_retain
	mov	x21, x0
	bl	_rl_object_getClass
Lloh533:
	adrp	x1, l_.str.148@PAGE
Lloh534:
	add	x1, x1, l_.str.148@PAGEOFF
	bl	_rl_class_getInstanceVariable
	cbz	x0, LBB24_21
; %bb.20:
	bl	_rl_ivar_getOffset
	ldr	x0, [x21, x0]
	bl	_objc_retain
	mov	x20, x0
	b	LBB24_22
LBB24_21:
	mov	x20, #0                         ; =0x0
LBB24_22:
	mov	x0, x21
	bl	_objc_release
	cbz	x20, LBB24_27
LBB24_23:
Lloh535:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.150@PAGE
Lloh536:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.150@PAGEOFF]
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh537:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.152@PAGE
Lloh538:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.152@PAGEOFF]
	bl	_objc_msgSend
	cbz	x0, LBB24_28
; %bb.24:
Lloh539:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.154@PAGE
Lloh540:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.154@PAGEOFF]
	mov	x0, x21
	mov	x2, #0                          ; =0x0
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh541:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.156@PAGE
Lloh542:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.156@PAGEOFF]
	mov	x1, x24
	bl	_objc_opt_respondsToSelector
	mov	x23, #0                         ; =0x0
	tbz	w0, #0, LBB24_26
; %bb.25:
	mov	x0, x22
	mov	x1, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
LBB24_26:
	mov	x0, x22
	bl	_objc_release
	b	LBB24_29
LBB24_27:
	mov	x23, #0                         ; =0x0
	b	LBB24_32
LBB24_28:
	mov	x23, #0                         ; =0x0
LBB24_29:
	mov	x0, x21
LBB24_30:
	bl	_objc_release
LBB24_31:
	mov	x0, x20
	bl	_objc_release
LBB24_32:
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-88]
Lloh543:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh544:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh545:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB24_34
; %bb.33:
	mov	x0, x23
	ldp	x29, x30, [sp, #288]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #272]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #256]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #240]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #224]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #208]            ; 16-byte Folded Reload
	add	sp, sp, #304
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp461
	brk	#0xc471
Ltmp461:
	b	_objc_autoreleaseReturnValue
LBB24_34:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh520, Lloh521, Lloh522
	.loh AdrpLdr	Lloh523, Lloh524
	.loh AdrpLdr	Lloh525, Lloh526
	.loh AdrpLdr	Lloh527, Lloh528
	.loh AdrpLdr	Lloh529, Lloh530
	.loh AdrpLdr	Lloh531, Lloh532
	.loh AdrpAdd	Lloh533, Lloh534
	.loh AdrpLdr	Lloh537, Lloh538
	.loh AdrpLdr	Lloh535, Lloh536
	.loh AdrpLdr	Lloh541, Lloh542
	.loh AdrpLdr	Lloh539, Lloh540
	.loh AdrpLdrGotLdr	Lloh543, Lloh544, Lloh545
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function mw_findAppLayout
_mw_findAppLayout:                      ; @mw_findAppLayout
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
	bl	_objc_retain
	bl	_objc_retain
	mov	x19, x0
	cbz	x0, LBB25_5
; %bb.1:
Lloh546:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.168@PAGE
Lloh547:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.168@PAGEOFF]
Lloh548:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.198@PAGE
Lloh549:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.198@PAGEOFF]
	mov	x22, x19
LBB25_2:                                ; =>This Inner Loop Header: Depth=1
	mov	x0, x22
	mov	x1, x20
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB25_4
; %bb.3:                                ;   in Loop: Header=BB25_2 Depth=1
	mov	x0, x22
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbnz	x0, LBB25_6
LBB25_4:                                ;   in Loop: Header=BB25_2 Depth=1
	mov	x0, x22
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
	mov	x22, x23
	cbnz	x23, LBB25_2
	b	LBB25_7
LBB25_5:
	mov	x23, #0                         ; =0x0
	b	LBB25_7
LBB25_6:
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
LBB25_7:
	mov	x0, x19
	bl	_objc_release
	mov	x0, x23
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp462
	brk	#0xc471
Ltmp462:
	b	_objc_autoreleaseReturnValue
	.loh AdrpLdr	Lloh548, Lloh549
	.loh AdrpAdrp	Lloh546, Lloh548
	.loh AdrpLdr	Lloh546, Lloh547
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function mw_createWindowForApp
lCPI26_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
	.globl	_mw_createWindowForApp
_mw_createWindowForApp:                 ; @mw_createWindowForApp
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #144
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
	mov	x20, x1
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
	cbz	x19, LBB26_5
; %bb.1:
	stp	x19, x20, [sp]
Lloh550:
	adrp	x0, l__unnamed_cfstring_.201@PAGE
Lloh551:
	add	x0, x0, l__unnamed_cfstring_.201@PAGEOFF
	bl	_rl_log
	adrp	x23, _OBJC_CLASSLIST_REFERENCES_$_.1@PAGE
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.1@PAGEOFF]
Lloh552:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh553:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	cmp	x20, #0
	csel	x2, x19, x20, eq
Lloh554:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.203@PAGE
Lloh555:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.203@PAGEOFF]
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [x23, _OBJC_CLASSLIST_REFERENCES_$_.1@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
Lloh556:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.74@PAGE
Lloh557:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.74@PAGEOFF]
	mov	x2, x19
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x22
	bl	_objc_release
Lloh558:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.204@PAGE
Lloh559:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.204@PAGEOFF]
Lloh560:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.206@PAGE
Lloh561:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.206@PAGEOFF]
	mov	x2, x19
	bl	_objc_msgSend
Lloh562:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGE
Lloh563:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGEOFF]
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
	cbz	x0, LBB26_3
; %bb.2:
	bl	_mw_followActiveDisplay
	mov	x0, #0                          ; =0x0
	mov	w1, #57600                      ; =0xe100
	movk	w1, #1525, lsl #16
	bl	_dispatch_time
	mov	x22, x0
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	add	x8, sp, #24
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #24]
Lloh564:
	adrp	x9, lCPI26_0@PAGE
Lloh565:
	ldr	d0, [x9, lCPI26_0@PAGEOFF]
	str	d0, [sp, #32]
	add	x8, x8, #16
	adrp	x16, ___mw_createWindowForApp_block_invoke@PAGE
	add	x16, x16, ___mw_createWindowForApp_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh566:
	adrp	x8, "___block_descriptor_56_e8_32s40s48s_e5_v8?0l"@PAGE
Lloh567:
	add	x8, x8, "___block_descriptor_56_e8_32s40s48s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #40]
	mov	x0, x19
	bl	_objc_retain
	str	x0, [sp, #56]
	mov	x0, x20
	bl	_objc_retain
	str	x0, [sp, #64]
	mov	x0, x21
	bl	_objc_retain
	str	x0, [sp, #72]
	add	x0, sp, #24
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x24, x0
	mov	x0, x22
	mov	x1, x23
	mov	x2, x24
	bl	_dispatch_after
	mov	x0, x24
	bl	_objc_release
	mov	x0, x23
	bl	_objc_release
	ldr	x0, [sp, #72]
	bl	_objc_release
	ldr	x0, [sp, #64]
	bl	_objc_release
	ldr	x0, [sp, #56]
	bl	_objc_release
	b	LBB26_4
LBB26_3:
Lloh568:
	adrp	x0, l__unnamed_cfstring_.209@PAGE
Lloh569:
	add	x0, x0, l__unnamed_cfstring_.209@PAGEOFF
	bl	_rl_log
LBB26_4:
	mov	x0, x21
	bl	_objc_release
LBB26_5:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	add	sp, sp, #144
	retab
	.loh AdrpLdr	Lloh562, Lloh563
	.loh AdrpLdr	Lloh560, Lloh561
	.loh AdrpAdrp	Lloh558, Lloh560
	.loh AdrpLdr	Lloh558, Lloh559
	.loh AdrpLdr	Lloh556, Lloh557
	.loh AdrpLdr	Lloh554, Lloh555
	.loh AdrpLdr	Lloh552, Lloh553
	.loh AdrpAdd	Lloh550, Lloh551
	.loh AdrpAdd	Lloh566, Lloh567
	.loh AdrpLdr	Lloh564, Lloh565
	.loh AdrpAdd	Lloh568, Lloh569
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function __mw_createWindowForApp_block_invoke
lCPI27_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
___mw_createWindowForApp_block_invoke:  ; @__mw_createWindowForApp_block_invoke
Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception4
; %bb.0:
	pacibsp
	sub	sp, sp, #464
	stp	x28, x27, [sp, #368]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #384]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #400]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #416]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #432]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #448]            ; 16-byte Folded Spill
	add	x29, sp, #448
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
	mov	x9, x0
Lloh570:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh571:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh572:
	ldr	x8, [x8]
	stur	x8, [x29, #-96]
Lloh573:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.204@PAGE
Lloh574:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.204@PAGEOFF]
	str	x9, [sp, #72]                   ; 8-byte Folded Spill
	ldr	x2, [x9, #32]
Lloh575:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.211@PAGE
Lloh576:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.211@PAGEOFF]
Ltmp209:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp210:
; %bb.1:
	mov	x19, x0
	str	x0, [sp]
Lloh577:
	adrp	x0, l__unnamed_cfstring_.214@PAGE
Lloh578:
	add	x0, x0, l__unnamed_cfstring_.214@PAGEOFF
	bl	_rl_log
	cbz	x19, LBB27_5
LBB27_2:
Lloh579:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.204@PAGE
Lloh580:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.204@PAGEOFF]
Lloh581:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.222@PAGE
Lloh582:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.222@PAGEOFF]
	mov	x2, x19
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x19
	bl	_objc_retain
	mov	x22, x0
Lloh583:
	adrp	x0, l__unnamed_cfstring_.336@PAGE
Lloh584:
	add	x0, x0, l__unnamed_cfstring_.336@PAGEOFF
	bl	_rl_NSClassFromString
	cbz	x0, LBB27_12
; %bb.3:
	mov	x19, x0
Lloh585:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.338@PAGE
Lloh586:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.338@PAGEOFF]
Lloh587:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.340@PAGE
Lloh588:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.340@PAGEOFF]
	mov	x1, x21
	mov	x2, x20
	bl	_objc_msgSend
	cbz	w0, LBB27_9
; %bb.4:
	mov	x0, x19
	bl	_objc_alloc
Lloh589:
	adrp	x3, l__unnamed_cfstring_.343@PAGE
Lloh590:
	add	x3, x3, l__unnamed_cfstring_.343@PAGEOFF
	mov	x1, x20
	mov	x2, x22
	bl	_objc_msgSend
	b	LBB27_11
LBB27_5:
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x2, [x8, #40]
	cbz	x2, LBB27_8
; %bb.6:
Lloh591:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.204@PAGE
Lloh592:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.204@PAGEOFF]
Ltmp211:
	mov	x1, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp212:
; %bb.7:
	mov	x19, x0
	str	x0, [sp]
Lloh593:
	adrp	x0, l__unnamed_cfstring_.217@PAGE
Lloh594:
	add	x0, x0, l__unnamed_cfstring_.217@PAGEOFF
	bl	_rl_log
	cbnz	x19, LBB27_2
LBB27_8:
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x8, [x8, #32]
	str	x8, [sp]
Lloh595:
	adrp	x0, l__unnamed_cfstring_.220@PAGE
Lloh596:
	add	x0, x0, l__unnamed_cfstring_.220@PAGEOFF
	bl	_rl_log
	b	LBB27_150
LBB27_9:
Lloh597:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.345@PAGE
Lloh598:
	ldr	x20, [x8, _OBJC_SELECTOR_REFERENCES_.345@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	mov	x2, x20
	bl	_objc_msgSend
	cbz	w0, LBB27_12
; %bb.10:
	mov	x0, x19
	bl	_objc_alloc
	mov	x1, x20
	mov	x2, x22
	bl	_objc_msgSend
LBB27_11:
	mov	x20, x0
	b	LBB27_13
LBB27_12:
	mov	x20, #0                         ; =0x0
LBB27_13:
	str	x22, [sp, #64]                  ; 8-byte Folded Spill
	mov	x0, x22
	bl	_objc_release
	str	x20, [sp]
Lloh599:
	adrp	x0, l__unnamed_cfstring_.225@PAGE
Lloh600:
	add	x0, x0, l__unnamed_cfstring_.225@PAGEOFF
	bl	_rl_log
	cbz	x20, LBB27_42
; %bb.14:
Lloh601:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.227@PAGE
Lloh602:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.227@PAGEOFF]
Ltmp213:
	mov	x0, x20
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
Ltmp214:
; %bb.15:
	ldr	x22, [sp, #56]                  ; 8-byte Folded Reload
	cbz	x22, LBB27_41
; %bb.16:
Lloh603:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.229@PAGE
Lloh604:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.229@PAGEOFF]
	mov	x0, x22
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB27_41
; %bb.17:
Ltmp215:
	mov	x0, x22
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #40]                   ; 8-byte Folded Spill
Ltmp216:
; %bb.18:
Lloh605:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.231@PAGE
Lloh606:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.231@PAGEOFF]
Ltmp217:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #32]                   ; 8-byte Folded Spill
Ltmp218:
; %bb.19:
Lloh607:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.152@PAGE
Lloh608:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.152@PAGEOFF]
	ldr	x21, [sp, #32]                  ; 8-byte Folded Reload
	mov	x0, x21
	mov	x1, x19
	bl	_objc_msgSend
	str	x0, [sp]
Lloh609:
	adrp	x0, l__unnamed_cfstring_.234@PAGE
Lloh610:
	add	x0, x0, l__unnamed_cfstring_.234@PAGEOFF
	bl	_rl_log
	mov	x0, x21
	mov	x1, x19
	bl	_objc_msgSend
	cbz	x0, LBB27_38
; %bb.20:
Lloh611:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.236@PAGE
Lloh612:
	ldr	x25, [x8, _OBJC_SELECTOR_REFERENCES_.236@PAGEOFF]
	mov	x0, x20
	mov	x1, x25
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB27_38
; %bb.21:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #176]
	stp	q0, q0, [sp, #144]
	mov	x0, x21
	bl	_objc_retain
	mov	x26, x0
Lloh613:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.140@PAGE
Lloh614:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.140@PAGEOFF]
Ltmp219:
	add	x2, sp, #144
	add	x3, sp, #224
	str	x1, [sp, #48]                   ; 8-byte Folded Spill
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp220:
; %bb.22:
	mov	x28, x0
	cbz	x0, LBB27_36
; %bb.23:
	ldr	x8, [sp, #160]
	ldr	x27, [x8]
LBB27_24:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB27_25 Depth 2
	mov	x23, #0                         ; =0x0
Lloh615:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.238@PAGE
Lloh616:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.238@PAGEOFF]
Lloh617:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.89@PAGE
Lloh618:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.89@PAGEOFF]
Lloh619:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.240@PAGE
Lloh620:
	ldr	x24, [x8, _OBJC_SELECTOR_REFERENCES_.240@PAGEOFF]
LBB27_25:                               ;   Parent Loop BB27_24 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #160]
	ldr	x8, [x8]
	cmp	x8, x27
	b.eq	LBB27_27
; %bb.26:                               ;   in Loop: Header=BB27_25 Depth=2
Ltmp221:
	mov	x0, x26
	bl	_objc_enumerationMutation
Ltmp222:
LBB27_27:                               ;   in Loop: Header=BB27_25 Depth=2
	ldr	x8, [sp, #152]
	ldr	x2, [x8, x23, lsl #3]
Ltmp223:
	mov	x0, x20
	mov	x1, x25
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp224:
; %bb.28:                               ;   in Loop: Header=BB27_25 Depth=2
	mov	x22, x0
	cbz	x0, LBB27_32
; %bb.29:                               ;   in Loop: Header=BB27_25 Depth=2
Ltmp225:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
Ltmp226:
; %bb.30:                               ;   in Loop: Header=BB27_25 Depth=2
Ltmp227:
	mov	x0, x22
	mov	x1, x19
	bl	_objc_msgSend
Ltmp228:
; %bb.31:                               ;   in Loop: Header=BB27_25 Depth=2
Ltmp229:
	mov	x0, x20
	mov	x1, x24
	mov	x2, x22
	bl	_objc_msgSend
Ltmp230:
LBB27_32:                               ;   in Loop: Header=BB27_25 Depth=2
Ltmp231:
	mov	x0, x22
	bl	_objc_release
Ltmp232:
; %bb.33:                               ;   in Loop: Header=BB27_25 Depth=2
	add	x23, x23, #1
	subs	x28, x28, #1
	b.ne	LBB27_25
; %bb.34:                               ;   in Loop: Header=BB27_24 Depth=1
Ltmp233:
	add	x2, sp, #144
	add	x3, sp, #224
	mov	x0, x26
	ldr	x1, [sp, #48]                   ; 8-byte Folded Reload
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
Ltmp234:
; %bb.35:                               ;   in Loop: Header=BB27_24 Depth=1
	mov	x28, x0
	cbnz	x0, LBB27_24
LBB27_36:
Ltmp235:
	mov	x0, x26
	bl	_objc_release
Ltmp236:
; %bb.37:
	ldr	x21, [sp, #32]                  ; 8-byte Folded Reload
LBB27_38:
Ltmp237:
	mov	x0, x21
	bl	_objc_release
Ltmp238:
; %bb.39:
Ltmp239:
	ldr	x0, [sp, #40]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp240:
; %bb.40:
	ldr	x22, [sp, #56]                  ; 8-byte Folded Reload
LBB27_41:
	mov	x0, x20
	bl	_objc_retain
	mov	x21, x0
Ltmp241:
	mov	x0, x22
	bl	_objc_release
Ltmp242:
	b	LBB27_44
LBB27_42:
Lloh621:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.204@PAGE
Lloh622:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.204@PAGEOFF]
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x2, [x8, #32]
Lloh623:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.242@PAGE
Lloh624:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.242@PAGEOFF]
Ltmp243:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp244:
; %bb.43:
	mov	x21, x0
	cbz	x0, LBB27_129
LBB27_44:
	adrp	x27, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGE
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGEOFF]
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x2, [x8, #48]
Lloh625:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.87@PAGE
Lloh626:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.87@PAGEOFF]
Ltmp245:
	bl	_objc_msgSend
Ltmp246:
; %bb.45:
Lloh627:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.89@PAGE
Lloh628:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.89@PAGEOFF]
Ltmp247:
	mov	x0, x21
	bl	_objc_msgSend
Ltmp248:
; %bb.46:
Lloh629:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.141@PAGE
Lloh630:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.141@PAGEOFF]
Ltmp249:
	bl	_objc_alloc
Ltmp250:
; %bb.47:
	ldp	x4, x22, [sp, #64]              ; 16-byte Folded Reload
	ldr	x3, [x22, #32]!
Lloh631:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.247@PAGE
Lloh632:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.247@PAGEOFF]
Ltmp251:
	mov	x2, x21
	bl	_objc_msgSend
Ltmp252:
; %bb.48:
Ltmp253:
	mov	x24, x0
Lloh633:
	adrp	x0, l__unnamed_cfstring_.177@PAGE
Lloh634:
	add	x0, x0, l__unnamed_cfstring_.177@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp254:
; %bb.49:
Lloh635:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh636:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
Ltmp255:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp256:
; %bb.50:
	mov	x19, x0
	ldr	x2, [x22]
Lloh637:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.179@PAGE
Lloh638:
	ldr	x26, [x8, _OBJC_SELECTOR_REFERENCES_.179@PAGEOFF]
Ltmp257:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
Ltmp258:
; %bb.51:
Ltmp259:
	mov	x0, x19
	bl	_objc_release
Ltmp260:
; %bb.52:
Lloh639:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.249@PAGE
Lloh640:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.249@PAGEOFF]
Ltmp261:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp262:
; %bb.53:
	mov	x19, x0
	mov	x22, x0
	cbnz	x0, LBB27_55
; %bb.54:
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x22, [x8, #32]
LBB27_55:
Lloh641:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.251@PAGE
Lloh642:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.251@PAGEOFF]
Ltmp263:
	mov	x0, x24
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp264:
; %bb.56:
	mov	x25, x0
Lloh643:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.253@PAGE
Lloh644:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.253@PAGEOFF]
Ltmp265:
	mov	x2, x22
	bl	_objc_msgSend
Ltmp266:
; %bb.57:
Ltmp267:
	mov	x0, x25
	bl	_objc_release
Ltmp268:
; %bb.58:
Ltmp269:
	mov	x0, x19
	bl	_objc_release
Ltmp270:
; %bb.59:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGEOFF]
Lloh645:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.134@PAGE
Lloh646:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.134@PAGEOFF]
Ltmp271:
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp272:
; %bb.60:
	mov	x19, x0
	cbnz	x0, LBB27_62
; %bb.61:
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x0, [x8, #48]
LBB27_62:
	bl	_objc_retain
	str	x0, [sp, #48]                   ; 8-byte Folded Spill
Ltmp273:
	mov	x0, x19
	bl	_objc_release
Ltmp274:
; %bb.63:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGEOFF]
Lloh647:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.132@PAGE
Lloh648:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.132@PAGEOFF]
Ltmp275:
	bl	_objc_msgSend
Ltmp276:
; %bb.64:
Lloh649:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.240@PAGE
Lloh650:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.240@PAGEOFF]
Ltmp277:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	mov	x2, x24
	bl	_objc_msgSend
Ltmp278:
; %bb.65:
	ldr	x0, [x27, _OBJC_CLASSLIST_REFERENCES_$_.75@PAGEOFF]
	ldr	x19, [sp, #72]                  ; 8-byte Folded Reload
	ldr	x2, [x19, #32]!
Lloh651:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.255@PAGE
Lloh652:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.255@PAGEOFF]
Ltmp279:
	bl	_objc_msgSend
Ltmp280:
; %bb.66:
Lloh653:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.204@PAGE
Lloh654:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.204@PAGEOFF]
	ldr	x2, [x19]
Lloh655:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.257@PAGE
Lloh656:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.257@PAGEOFF]
Ltmp281:
	bl	_objc_msgSend
Ltmp282:
; %bb.67:
	ldr	x8, [x19]
Ltmp283:
	str	x8, [sp]
Lloh657:
	adrp	x0, l__unnamed_cfstring_.260@PAGE
Lloh658:
	add	x0, x0, l__unnamed_cfstring_.260@PAGEOFF
	bl	_rl_log
Ltmp284:
; %bb.68:
Ltmp285:
Lloh659:
	adrp	x0, l__unnamed_cfstring_.177@PAGE
Lloh660:
	add	x0, x0, l__unnamed_cfstring_.177@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp286:
; %bb.69:
Ltmp288:
	mov	x1, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp289:
; %bb.70:
	mov	x19, x0
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x2, [x8, #32]
Ltmp290:
	mov	x1, x26
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp291:
; %bb.71:
Ltmp293:
	mov	x26, x0
	mov	x0, x19
	bl	_objc_release
Ltmp294:
; %bb.72:
	str	wzr, [sp, #140]
Lloh661:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.262@PAGE
Lloh662:
	ldr	x23, [x8, _OBJC_SELECTOR_REFERENCES_.262@PAGEOFF]
Ltmp295:
	mov	x0, x26
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
Ltmp296:
; %bb.73:
	tbz	w0, #0, LBB27_82
; %bb.74:
Lloh663:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.263@PAGE
Lloh664:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.263@PAGEOFF]
Lloh665:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.265@PAGE
Lloh666:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.265@PAGEOFF]
Ltmp297:
	mov	x0, x26
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp298:
; %bb.75:
	mov	x22, x0
Lloh667:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.267@PAGE
Lloh668:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.267@PAGEOFF]
Ltmp299:
	mov	x0, x19
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp300:
; %bb.76:
Ltmp301:
	mov	x19, x0
	mov	x0, x22
	bl	_objc_release
Ltmp302:
; %bb.77:
Lloh669:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.269@PAGE
Lloh670:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.269@PAGEOFF]
Ltmp303:
	mov	x0, x19
	mov	x2, x23
	bl	_objc_msgSend
Ltmp304:
; %bb.78:
Lloh671:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.271@PAGE
Lloh672:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.271@PAGEOFF]
Ltmp305:
	mov	x0, x19
	mov	x2, x26
	bl	_objc_msgSend
Ltmp306:
; %bb.79:
Lloh673:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.273@PAGE
Lloh674:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.273@PAGEOFF]
Ltmp307:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp308:
; %bb.80:
Lloh675:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.275@PAGE
Lloh676:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.275@PAGEOFF]
Ltmp309:
	add	x2, sp, #140
	mov	x0, x19
	bl	_objc_msgSend
Ltmp310:
; %bb.81:
Ltmp312:
	mov	x0, x19
	bl	_objc_release
Ltmp313:
LBB27_82:
	ldr	w8, [sp, #140]
	cmp	w8, #0
	b.gt	LBB27_98
; %bb.83:
Lloh677:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.181@PAGE
Lloh678:
	ldr	x19, [x8, _OBJC_SELECTOR_REFERENCES_.181@PAGEOFF]
Ltmp314:
	mov	x0, x26
	mov	x1, x19
	bl	_objc_opt_respondsToSelector
Ltmp315:
; %bb.84:
	tbz	w0, #0, LBB27_98
; %bb.85:
Ltmp316:
	mov	x0, x26
	mov	x1, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp317:
; %bb.86:
	mov	x25, x0
	cbz	x0, LBB27_97
; %bb.87:
Ltmp318:
	mov	x0, x25
	mov	x1, x23
	bl	_objc_opt_respondsToSelector
Ltmp319:
; %bb.88:
	tbz	w0, #0, LBB27_97
; %bb.89:
Lloh679:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.263@PAGE
Lloh680:
	ldr	x19, [x8, _OBJC_CLASSLIST_REFERENCES_$_.263@PAGEOFF]
Lloh681:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.265@PAGE
Lloh682:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.265@PAGEOFF]
Ltmp321:
	mov	x0, x25
	mov	x2, x23
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp322:
; %bb.90:
	mov	x22, x0
Lloh683:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.267@PAGE
Lloh684:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.267@PAGEOFF]
Ltmp323:
	mov	x0, x19
	mov	x2, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp324:
; %bb.91:
Ltmp325:
	mov	x19, x0
	mov	x0, x22
	bl	_objc_release
Ltmp326:
; %bb.92:
Lloh685:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.269@PAGE
Lloh686:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.269@PAGEOFF]
Ltmp327:
	mov	x0, x19
	mov	x2, x23
	bl	_objc_msgSend
Ltmp328:
; %bb.93:
Lloh687:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.271@PAGE
Lloh688:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.271@PAGEOFF]
Ltmp329:
	mov	x0, x19
	mov	x2, x25
	bl	_objc_msgSend
Ltmp330:
; %bb.94:
Lloh689:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.273@PAGE
Lloh690:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.273@PAGEOFF]
Ltmp331:
	mov	x0, x19
	bl	_objc_msgSend
Ltmp332:
; %bb.95:
Lloh691:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.275@PAGE
Lloh692:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.275@PAGEOFF]
Ltmp333:
	add	x2, sp, #140
	mov	x0, x19
	bl	_objc_msgSend
Ltmp334:
; %bb.96:
Ltmp336:
	mov	x0, x19
	bl	_objc_release
Ltmp337:
LBB27_97:
Ltmp338:
	mov	x0, x25
	bl	_objc_release
Ltmp339:
LBB27_98:
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x8, [x8, #32]
	ldr	w9, [sp, #140]
Ltmp340:
	stp	x8, x9, [sp]
Lloh693:
	adrp	x0, l__unnamed_cfstring_.278@PAGE
Lloh694:
	add	x0, x0, l__unnamed_cfstring_.278@PAGEOFF
	bl	_rl_log
Ltmp341:
; %bb.99:
	ldr	w8, [sp, #140]
	cmp	w8, #1
	b.lt	LBB27_127
; %bb.100:
Ltmp345:
Lloh695:
	adrp	x0, l__unnamed_cfstring_.281@PAGE
Lloh696:
	add	x0, x0, l__unnamed_cfstring_.281@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp346:
; %bb.101:
Ltmp348:
	mov	x22, x0
Lloh697:
	adrp	x0, l__unnamed_cfstring_.284@PAGE
Lloh698:
	add	x0, x0, l__unnamed_cfstring_.284@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp349:
; %bb.102:
Ltmp351:
	mov	x19, x0
Lloh699:
	adrp	x0, l__unnamed_cfstring_.287@PAGE
Lloh700:
	add	x0, x0, l__unnamed_cfstring_.287@PAGEOFF
	bl	_rl_NSClassFromString
Ltmp352:
; %bb.103:
	mov	x23, x0
	cbz	x22, LBB27_128
; %bb.104:
	cbz	x19, LBB27_128
; %bb.105:
	cbz	x23, LBB27_128
; %bb.106:
	ldr	w2, [sp, #140]
Lloh701:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.289@PAGE
Lloh702:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.289@PAGEOFF]
Ltmp356:
	mov	x0, x22
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp357:
; %bb.107:
	mov	x27, x0
Lloh703:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.291@PAGE
Lloh704:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.291@PAGEOFF]
Ltmp359:
	mov	x0, x19
	mov	w2, #7                          ; =0x7
	mov	w3, #43                         ; =0x2b
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp360:
; %bb.108:
Ltmp362:
	mov	x28, x0
	mov	x0, x23
	bl	_objc_alloc
Ltmp363:
; %bb.109:
	mov	x19, x0
	str	x28, [sp, #216]
Lloh705:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.295@PAGE
Lloh706:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.295@PAGEOFF]
Lloh707:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.297@PAGE
Lloh708:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.297@PAGEOFF]
Ltmp364:
	add	x2, sp, #216
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp365:
; %bb.110:
	mov	x22, x0
Lloh709:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.299@PAGE
Lloh710:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.299@PAGEOFF]
Ltmp366:
Lloh711:
	adrp	x2, l__unnamed_cfstring_.294@PAGE
Lloh712:
	add	x2, x2, l__unnamed_cfstring_.294@PAGEOFF
	mov	x0, x19
	mov	x3, x27
	mov	x4, x22
	bl	_objc_msgSend
Ltmp367:
; %bb.111:
Ltmp369:
	mov	x23, x0
	mov	x0, x22
	bl	_objc_release
Ltmp370:
; %bb.112:
	str	xzr, [sp, #128]
Lloh713:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.301@PAGE
Lloh714:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.301@PAGEOFF]
Ltmp371:
	add	x2, sp, #128
	mov	x0, x23
	bl	_objc_msgSend
Ltmp372:
; %bb.113:
	mov	x19, x0
	ldr	x0, [sp, #128]
	bl	_objc_retain
	mov	x25, x0
	cbz	w19, LBB27_130
; %bb.114:
Lloh715:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.303@PAGE
Lloh716:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.303@PAGEOFF]
Ltmp375:
	mov	x0, x24
	mov	x2, x23
	bl	_objc_msgSend
Ltmp376:
; %bb.115:
	adrp	x19, __activeAssertions@PAGE
	ldr	x0, [x19, __activeAssertions@PAGEOFF]
	cbnz	x0, LBB27_119
; %bb.116:
Lloh717:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGE
Lloh718:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_@PAGEOFF]
Ltmp377:
	bl	_objc_opt_new
Ltmp378:
; %bb.117:
	ldr	x8, [x19, __activeAssertions@PAGEOFF]
	str	x0, [x19, __activeAssertions@PAGEOFF]
Ltmp379:
	mov	x0, x8
	bl	_objc_release
Ltmp380:
; %bb.118:
	ldr	x0, [x19, __activeAssertions@PAGEOFF]
LBB27_119:
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x3, [x8, #32]
Lloh719:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.305@PAGE
Lloh720:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.305@PAGEOFF]
Ltmp381:
	mov	x2, x23
	bl	_objc_msgSend
Ltmp382:
; %bb.120:
	ldr	w8, [sp, #140]
Ltmp383:
	stp	x8, x23, [sp]
Lloh721:
	adrp	x0, l__unnamed_cfstring_.308@PAGE
Lloh722:
	add	x0, x0, l__unnamed_cfstring_.308@PAGEOFF
	bl	_rl_log
Ltmp384:
; %bb.121:
	str	wzr, [sp, #124]
Lloh723:
	adrp	x19, _mach_task_self_@GOTPAGE
Lloh724:
	ldr	x19, [x19, _mach_task_self_@GOTPAGEOFF]
	ldr	w0, [x19]
	ldr	w1, [sp, #140]
Ltmp386:
	add	x2, sp, #124
	bl	_task_for_pid
                                        ; kill: def $w0 killed $w0 def $x0
Ltmp387:
; %bb.122:
	cbnz	w0, LBB27_131
; %bb.123:
	ldr	w8, [sp, #124]
	cbz	w8, LBB27_131
; %bb.124:
Ltmp394:
	mov	x0, x8
	bl	_task_resume
                                        ; kill: def $w0 killed $w0 def $x0
Ltmp395:
; %bb.125:
	ldr	w8, [sp, #140]
Ltmp396:
	stp	x8, x0, [sp]
Lloh725:
	adrp	x0, l__unnamed_cfstring_.311@PAGE
Lloh726:
	add	x0, x0, l__unnamed_cfstring_.311@PAGEOFF
	bl	_rl_log
Ltmp397:
; %bb.126:
	ldr	w0, [x19]
	ldr	w1, [sp, #124]
Ltmp398:
	bl	_mach_port_deallocate
Ltmp399:
	b	LBB27_134
LBB27_127:
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x8, [x8, #32]
Ltmp342:
	str	x8, [sp]
Lloh727:
	adrp	x0, l__unnamed_cfstring_.326@PAGE
Lloh728:
	add	x0, x0, l__unnamed_cfstring_.326@PAGEOFF
	bl	_rl_log
Ltmp343:
	b	LBB27_138
LBB27_128:
	cmp	x23, #0
	cset	w8, ne
	cmp	x19, #0
	cset	w9, ne
	cmp	x22, #0
	cset	w10, ne
Ltmp353:
	stp	x9, x8, [sp, #8]
	str	x10, [sp]
Lloh729:
	adrp	x0, l__unnamed_cfstring_.323@PAGE
Lloh730:
	add	x0, x0, l__unnamed_cfstring_.323@PAGEOFF
	bl	_rl_log
Ltmp354:
	b	LBB27_138
LBB27_129:
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	ldr	x8, [x8, #32]
	str	x8, [sp]
Lloh731:
	adrp	x0, l__unnamed_cfstring_.245@PAGE
Lloh732:
	add	x0, x0, l__unnamed_cfstring_.245@PAGEOFF
	bl	_rl_log
	b	LBB27_147
LBB27_130:
	ldr	w8, [sp, #140]
Ltmp373:
	stp	x8, x25, [sp]
Lloh733:
	adrp	x0, l__unnamed_cfstring_.320@PAGE
Lloh734:
	add	x0, x0, l__unnamed_cfstring_.320@PAGEOFF
	bl	_rl_log
Ltmp374:
	b	LBB27_134
LBB27_131:
	ldr	w8, [sp, #140]
Ltmp388:
	stp	x8, x0, [sp]
Lloh735:
	adrp	x0, l__unnamed_cfstring_.314@PAGE
Lloh736:
	add	x0, x0, l__unnamed_cfstring_.314@PAGEOFF
	bl	_rl_log
Ltmp389:
; %bb.132:
	ldr	w0, [sp, #140]
Ltmp390:
	mov	w1, #19                         ; =0x13
	bl	_kill
Ltmp391:
; %bb.133:
	ldr	w8, [sp, #140]
Ltmp392:
	str	x8, [sp]
Lloh737:
	adrp	x0, l__unnamed_cfstring_.317@PAGE
Lloh738:
	add	x0, x0, l__unnamed_cfstring_.317@PAGEOFF
	bl	_rl_log
Ltmp393:
LBB27_134:
Ltmp408:
	mov	x0, x25
	bl	_objc_release
Ltmp409:
; %bb.135:
Ltmp410:
	mov	x0, x23
	bl	_objc_release
Ltmp411:
; %bb.136:
Ltmp412:
	mov	x0, x28
	bl	_objc_release
Ltmp413:
; %bb.137:
Ltmp414:
	mov	x0, x27
	bl	_objc_release
Ltmp415:
LBB27_138:
Ltmp416:
	mov	x0, x26
	bl	_objc_release
Ltmp417:
LBB27_139:
	mov	x0, #0                          ; =0x0
	mov	w1, #57600                      ; =0xe100
	movk	w1, #1525, lsl #16
	bl	_dispatch_time
	mov	x23, x0
Ltmp418:
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp419:
; %bb.140:
	mov	x19, x0
	add	x25, sp, #80
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x25
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #80]
Lloh739:
	adrp	x8, lCPI27_0@PAGE
Lloh740:
	ldr	d0, [x8, lCPI27_0@PAGEOFF]
	str	d0, [sp, #88]
	add	x8, x25, #16
	adrp	x16, ___mw_createWindowForApp_block_invoke_2@PAGE
	add	x16, x16, ___mw_createWindowForApp_block_invoke_2@PAGEOFF
	pacia	x16, x8
Lloh741:
	adrp	x8, "___block_descriptor_40_e8_32s_e5_v8?0l"@PAGE
Lloh742:
	add	x8, x8, "___block_descriptor_40_e8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #96]
	str	x24, [sp, #112]
	mov	x0, x24
	bl	_objc_retain
	mov	x22, x0
Ltmp420:
	add	x0, sp, #80
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp421:
; %bb.141:
	mov	x24, x0
	mov	x0, x23
	mov	x1, x19
	mov	x2, x24
	bl	_dispatch_after
Ltmp422:
	mov	x0, x24
	bl	_objc_release
Ltmp423:
; %bb.142:
Ltmp424:
	mov	x0, x19
	bl	_objc_release
Ltmp425:
; %bb.143:
	ldur	x0, [x25, #32]
Ltmp426:
	bl	_objc_release
Ltmp427:
; %bb.144:
Ltmp428:
	ldr	x0, [sp, #48]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp429:
; %bb.145:
Ltmp430:
	mov	x0, x22
	bl	_objc_release
Ltmp431:
; %bb.146:
Ltmp432:
	ldr	x0, [sp, #56]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp433:
LBB27_147:
Ltmp434:
	mov	x0, x20
	bl	_objc_release
Ltmp435:
; %bb.148:
Ltmp436:
	mov	x0, x21
	bl	_objc_release
Ltmp437:
; %bb.149:
Ltmp438:
	ldr	x0, [sp, #64]                   ; 8-byte Folded Reload
	bl	_objc_release
Ltmp439:
LBB27_150:
	ldur	x8, [x29, #-96]
Lloh743:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh744:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh745:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB27_152
; %bb.151:
	ldp	x29, x30, [sp, #448]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #432]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #416]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #400]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #384]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #368]            ; 16-byte Folded Reload
	add	sp, sp, #464
	retab
LBB27_152:
	bl	___stack_chk_fail
LBB27_153:
Ltmp320:
	b	LBB27_167
LBB27_154:
Ltmp361:
	b	LBB27_167
LBB27_155:
Ltmp358:
	b	LBB27_167
LBB27_156:
Ltmp335:
	b	LBB27_167
LBB27_157:
Ltmp400:
	b	LBB27_167
LBB27_158:
Ltmp350:
	b	LBB27_167
LBB27_159:
Ltmp347:
	b	LBB27_167
LBB27_160:
Ltmp368:
	b	LBB27_167
LBB27_161:
Ltmp355:
	b	LBB27_167
LBB27_162:
Ltmp385:
	b	LBB27_167
LBB27_163:
Ltmp287:
	b	LBB27_167
LBB27_164:
Ltmp292:
	b	LBB27_167
LBB27_165:
Ltmp344:
	b	LBB27_167
LBB27_166:
Ltmp311:
LBB27_167:
	mov	x22, x0
	cmp	w1, #1
	b.ne	LBB27_174
; %bb.168:
	mov	x0, x22
	bl	_objc_begin_catch
Ltmp401:
	; InlineAsm Start
	mov	x29, x29	; marker for objc_retainAutoreleaseReturnValue
	; InlineAsm End
Ltmp402:
; %bb.169:
	bl	_objc_retainAutoreleasedReturnValue
	mov	x19, x0
Ltmp403:
	str	x0, [sp]
Lloh746:
	adrp	x0, l__unnamed_cfstring_.329@PAGE
Lloh747:
	add	x0, x0, l__unnamed_cfstring_.329@PAGEOFF
	bl	_rl_log
Ltmp404:
; %bb.170:
Ltmp406:
	mov	x0, x19
	bl	_objc_release
Ltmp407:
; %bb.171:
	bl	_objc_end_catch
	b	LBB27_139
LBB27_172:
Ltmp405:
	mov	x22, x0
	bl	_objc_end_catch
	b	LBB27_174
LBB27_173:
Ltmp440:
	mov	x22, x0
LBB27_174:
	mov	x0, x22
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh575, Lloh576
	.loh AdrpAdrp	Lloh573, Lloh575
	.loh AdrpLdr	Lloh573, Lloh574
	.loh AdrpLdrGotLdr	Lloh570, Lloh571, Lloh572
	.loh AdrpAdd	Lloh577, Lloh578
	.loh AdrpAdd	Lloh583, Lloh584
	.loh AdrpLdr	Lloh581, Lloh582
	.loh AdrpAdrp	Lloh579, Lloh581
	.loh AdrpLdr	Lloh579, Lloh580
	.loh AdrpLdr	Lloh587, Lloh588
	.loh AdrpAdrp	Lloh585, Lloh587
	.loh AdrpLdr	Lloh585, Lloh586
	.loh AdrpAdd	Lloh589, Lloh590
	.loh AdrpLdr	Lloh591, Lloh592
	.loh AdrpAdd	Lloh593, Lloh594
	.loh AdrpAdd	Lloh595, Lloh596
	.loh AdrpLdr	Lloh597, Lloh598
	.loh AdrpAdd	Lloh599, Lloh600
	.loh AdrpLdr	Lloh601, Lloh602
	.loh AdrpLdr	Lloh603, Lloh604
	.loh AdrpLdr	Lloh605, Lloh606
	.loh AdrpAdd	Lloh609, Lloh610
	.loh AdrpLdr	Lloh607, Lloh608
	.loh AdrpLdr	Lloh611, Lloh612
	.loh AdrpLdr	Lloh613, Lloh614
	.loh AdrpLdr	Lloh619, Lloh620
	.loh AdrpAdrp	Lloh617, Lloh619
	.loh AdrpLdr	Lloh617, Lloh618
	.loh AdrpAdrp	Lloh615, Lloh617
	.loh AdrpLdr	Lloh615, Lloh616
	.loh AdrpLdr	Lloh623, Lloh624
	.loh AdrpLdr	Lloh621, Lloh622
	.loh AdrpLdr	Lloh625, Lloh626
	.loh AdrpLdr	Lloh627, Lloh628
	.loh AdrpLdr	Lloh629, Lloh630
	.loh AdrpLdr	Lloh631, Lloh632
	.loh AdrpAdd	Lloh633, Lloh634
	.loh AdrpLdr	Lloh635, Lloh636
	.loh AdrpLdr	Lloh637, Lloh638
	.loh AdrpLdr	Lloh639, Lloh640
	.loh AdrpLdr	Lloh641, Lloh642
	.loh AdrpLdr	Lloh643, Lloh644
	.loh AdrpLdr	Lloh645, Lloh646
	.loh AdrpLdr	Lloh647, Lloh648
	.loh AdrpLdr	Lloh649, Lloh650
	.loh AdrpLdr	Lloh651, Lloh652
	.loh AdrpLdr	Lloh655, Lloh656
	.loh AdrpAdrp	Lloh653, Lloh655
	.loh AdrpLdr	Lloh653, Lloh654
	.loh AdrpAdd	Lloh657, Lloh658
	.loh AdrpAdd	Lloh659, Lloh660
	.loh AdrpLdr	Lloh661, Lloh662
	.loh AdrpLdr	Lloh665, Lloh666
	.loh AdrpAdrp	Lloh663, Lloh665
	.loh AdrpLdr	Lloh663, Lloh664
	.loh AdrpLdr	Lloh667, Lloh668
	.loh AdrpLdr	Lloh669, Lloh670
	.loh AdrpLdr	Lloh671, Lloh672
	.loh AdrpLdr	Lloh673, Lloh674
	.loh AdrpLdr	Lloh675, Lloh676
	.loh AdrpLdr	Lloh677, Lloh678
	.loh AdrpLdr	Lloh681, Lloh682
	.loh AdrpAdrp	Lloh679, Lloh681
	.loh AdrpLdr	Lloh679, Lloh680
	.loh AdrpLdr	Lloh683, Lloh684
	.loh AdrpLdr	Lloh685, Lloh686
	.loh AdrpLdr	Lloh687, Lloh688
	.loh AdrpLdr	Lloh689, Lloh690
	.loh AdrpLdr	Lloh691, Lloh692
	.loh AdrpAdd	Lloh693, Lloh694
	.loh AdrpAdd	Lloh695, Lloh696
	.loh AdrpAdd	Lloh697, Lloh698
	.loh AdrpAdd	Lloh699, Lloh700
	.loh AdrpLdr	Lloh701, Lloh702
	.loh AdrpLdr	Lloh703, Lloh704
	.loh AdrpLdr	Lloh707, Lloh708
	.loh AdrpAdrp	Lloh705, Lloh707
	.loh AdrpLdr	Lloh705, Lloh706
	.loh AdrpAdd	Lloh711, Lloh712
	.loh AdrpLdr	Lloh709, Lloh710
	.loh AdrpLdr	Lloh713, Lloh714
	.loh AdrpLdr	Lloh715, Lloh716
	.loh AdrpLdr	Lloh717, Lloh718
	.loh AdrpLdr	Lloh719, Lloh720
	.loh AdrpAdd	Lloh721, Lloh722
	.loh AdrpLdrGot	Lloh723, Lloh724
	.loh AdrpAdd	Lloh725, Lloh726
	.loh AdrpAdd	Lloh727, Lloh728
	.loh AdrpAdd	Lloh729, Lloh730
	.loh AdrpAdd	Lloh731, Lloh732
	.loh AdrpAdd	Lloh733, Lloh734
	.loh AdrpAdd	Lloh735, Lloh736
	.loh AdrpAdd	Lloh737, Lloh738
	.loh AdrpAdd	Lloh741, Lloh742
	.loh AdrpLdr	Lloh739, Lloh740
	.loh AdrpLdrGotLdr	Lloh743, Lloh744, Lloh745
	.loh AdrpAdd	Lloh746, Lloh747
Lfunc_end4:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table27:
Lexception4:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase4-Lttbaseref4
Lttbaseref4:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end4-Lcst_begin4
Lcst_begin4:
	.uleb128 Ltmp209-Lfunc_begin4           ; >> Call Site 1 <<
	.uleb128 Ltmp210-Ltmp209                ;   Call between Ltmp209 and Ltmp210
	.uleb128 Ltmp440-Lfunc_begin4           ;     jumps to Ltmp440
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp210-Lfunc_begin4           ; >> Call Site 2 <<
	.uleb128 Ltmp211-Ltmp210                ;   Call between Ltmp210 and Ltmp211
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp211-Lfunc_begin4           ; >> Call Site 3 <<
	.uleb128 Ltmp212-Ltmp211                ;   Call between Ltmp211 and Ltmp212
	.uleb128 Ltmp440-Lfunc_begin4           ;     jumps to Ltmp440
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp212-Lfunc_begin4           ; >> Call Site 4 <<
	.uleb128 Ltmp213-Ltmp212                ;   Call between Ltmp212 and Ltmp213
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp213-Lfunc_begin4           ; >> Call Site 5 <<
	.uleb128 Ltmp214-Ltmp213                ;   Call between Ltmp213 and Ltmp214
	.uleb128 Ltmp440-Lfunc_begin4           ;     jumps to Ltmp440
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp214-Lfunc_begin4           ; >> Call Site 6 <<
	.uleb128 Ltmp215-Ltmp214                ;   Call between Ltmp214 and Ltmp215
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp215-Lfunc_begin4           ; >> Call Site 7 <<
	.uleb128 Ltmp218-Ltmp215                ;   Call between Ltmp215 and Ltmp218
	.uleb128 Ltmp440-Lfunc_begin4           ;     jumps to Ltmp440
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp218-Lfunc_begin4           ; >> Call Site 8 <<
	.uleb128 Ltmp219-Ltmp218                ;   Call between Ltmp218 and Ltmp219
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp219-Lfunc_begin4           ; >> Call Site 9 <<
	.uleb128 Ltmp240-Ltmp219                ;   Call between Ltmp219 and Ltmp240
	.uleb128 Ltmp440-Lfunc_begin4           ;     jumps to Ltmp440
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp240-Lfunc_begin4           ; >> Call Site 10 <<
	.uleb128 Ltmp241-Ltmp240                ;   Call between Ltmp240 and Ltmp241
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp241-Lfunc_begin4           ; >> Call Site 11 <<
	.uleb128 Ltmp272-Ltmp241                ;   Call between Ltmp241 and Ltmp272
	.uleb128 Ltmp440-Lfunc_begin4           ;     jumps to Ltmp440
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp272-Lfunc_begin4           ; >> Call Site 12 <<
	.uleb128 Ltmp273-Ltmp272                ;   Call between Ltmp272 and Ltmp273
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp273-Lfunc_begin4           ; >> Call Site 13 <<
	.uleb128 Ltmp284-Ltmp273                ;   Call between Ltmp273 and Ltmp284
	.uleb128 Ltmp440-Lfunc_begin4           ;     jumps to Ltmp440
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp285-Lfunc_begin4           ; >> Call Site 14 <<
	.uleb128 Ltmp286-Ltmp285                ;   Call between Ltmp285 and Ltmp286
	.uleb128 Ltmp287-Lfunc_begin4           ;     jumps to Ltmp287
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp288-Lfunc_begin4           ; >> Call Site 15 <<
	.uleb128 Ltmp291-Ltmp288                ;   Call between Ltmp288 and Ltmp291
	.uleb128 Ltmp292-Lfunc_begin4           ;     jumps to Ltmp292
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp293-Lfunc_begin4           ; >> Call Site 16 <<
	.uleb128 Ltmp294-Ltmp293                ;   Call between Ltmp293 and Ltmp294
	.uleb128 Ltmp440-Lfunc_begin4           ;     jumps to Ltmp440
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp295-Lfunc_begin4           ; >> Call Site 17 <<
	.uleb128 Ltmp296-Ltmp295                ;   Call between Ltmp295 and Ltmp296
	.uleb128 Ltmp344-Lfunc_begin4           ;     jumps to Ltmp344
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp297-Lfunc_begin4           ; >> Call Site 18 <<
	.uleb128 Ltmp300-Ltmp297                ;   Call between Ltmp297 and Ltmp300
	.uleb128 Ltmp311-Lfunc_begin4           ;     jumps to Ltmp311
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp301-Lfunc_begin4           ; >> Call Site 19 <<
	.uleb128 Ltmp302-Ltmp301                ;   Call between Ltmp301 and Ltmp302
	.uleb128 Ltmp440-Lfunc_begin4           ;     jumps to Ltmp440
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp303-Lfunc_begin4           ; >> Call Site 20 <<
	.uleb128 Ltmp310-Ltmp303                ;   Call between Ltmp303 and Ltmp310
	.uleb128 Ltmp311-Lfunc_begin4           ;     jumps to Ltmp311
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp312-Lfunc_begin4           ; >> Call Site 21 <<
	.uleb128 Ltmp313-Ltmp312                ;   Call between Ltmp312 and Ltmp313
	.uleb128 Ltmp440-Lfunc_begin4           ;     jumps to Ltmp440
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp314-Lfunc_begin4           ; >> Call Site 22 <<
	.uleb128 Ltmp315-Ltmp314                ;   Call between Ltmp314 and Ltmp315
	.uleb128 Ltmp344-Lfunc_begin4           ;     jumps to Ltmp344
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp316-Lfunc_begin4           ; >> Call Site 23 <<
	.uleb128 Ltmp319-Ltmp316                ;   Call between Ltmp316 and Ltmp319
	.uleb128 Ltmp320-Lfunc_begin4           ;     jumps to Ltmp320
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp321-Lfunc_begin4           ; >> Call Site 24 <<
	.uleb128 Ltmp324-Ltmp321                ;   Call between Ltmp321 and Ltmp324
	.uleb128 Ltmp335-Lfunc_begin4           ;     jumps to Ltmp335
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp325-Lfunc_begin4           ; >> Call Site 25 <<
	.uleb128 Ltmp326-Ltmp325                ;   Call between Ltmp325 and Ltmp326
	.uleb128 Ltmp440-Lfunc_begin4           ;     jumps to Ltmp440
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp327-Lfunc_begin4           ; >> Call Site 26 <<
	.uleb128 Ltmp334-Ltmp327                ;   Call between Ltmp327 and Ltmp334
	.uleb128 Ltmp335-Lfunc_begin4           ;     jumps to Ltmp335
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp336-Lfunc_begin4           ; >> Call Site 27 <<
	.uleb128 Ltmp339-Ltmp336                ;   Call between Ltmp336 and Ltmp339
	.uleb128 Ltmp440-Lfunc_begin4           ;     jumps to Ltmp440
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp340-Lfunc_begin4           ; >> Call Site 28 <<
	.uleb128 Ltmp341-Ltmp340                ;   Call between Ltmp340 and Ltmp341
	.uleb128 Ltmp344-Lfunc_begin4           ;     jumps to Ltmp344
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp345-Lfunc_begin4           ; >> Call Site 29 <<
	.uleb128 Ltmp346-Ltmp345                ;   Call between Ltmp345 and Ltmp346
	.uleb128 Ltmp347-Lfunc_begin4           ;     jumps to Ltmp347
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp348-Lfunc_begin4           ; >> Call Site 30 <<
	.uleb128 Ltmp349-Ltmp348                ;   Call between Ltmp348 and Ltmp349
	.uleb128 Ltmp350-Lfunc_begin4           ;     jumps to Ltmp350
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp351-Lfunc_begin4           ; >> Call Site 31 <<
	.uleb128 Ltmp352-Ltmp351                ;   Call between Ltmp351 and Ltmp352
	.uleb128 Ltmp355-Lfunc_begin4           ;     jumps to Ltmp355
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp356-Lfunc_begin4           ; >> Call Site 32 <<
	.uleb128 Ltmp357-Ltmp356                ;   Call between Ltmp356 and Ltmp357
	.uleb128 Ltmp358-Lfunc_begin4           ;     jumps to Ltmp358
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp359-Lfunc_begin4           ; >> Call Site 33 <<
	.uleb128 Ltmp360-Ltmp359                ;   Call between Ltmp359 and Ltmp360
	.uleb128 Ltmp361-Lfunc_begin4           ;     jumps to Ltmp361
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp362-Lfunc_begin4           ; >> Call Site 34 <<
	.uleb128 Ltmp367-Ltmp362                ;   Call between Ltmp362 and Ltmp367
	.uleb128 Ltmp368-Lfunc_begin4           ;     jumps to Ltmp368
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp369-Lfunc_begin4           ; >> Call Site 35 <<
	.uleb128 Ltmp370-Ltmp369                ;   Call between Ltmp369 and Ltmp370
	.uleb128 Ltmp440-Lfunc_begin4           ;     jumps to Ltmp440
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp371-Lfunc_begin4           ; >> Call Site 36 <<
	.uleb128 Ltmp372-Ltmp371                ;   Call between Ltmp371 and Ltmp372
	.uleb128 Ltmp385-Lfunc_begin4           ;     jumps to Ltmp385
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp372-Lfunc_begin4           ; >> Call Site 37 <<
	.uleb128 Ltmp375-Ltmp372                ;   Call between Ltmp372 and Ltmp375
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp375-Lfunc_begin4           ; >> Call Site 38 <<
	.uleb128 Ltmp378-Ltmp375                ;   Call between Ltmp375 and Ltmp378
	.uleb128 Ltmp385-Lfunc_begin4           ;     jumps to Ltmp385
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp379-Lfunc_begin4           ; >> Call Site 39 <<
	.uleb128 Ltmp380-Ltmp379                ;   Call between Ltmp379 and Ltmp380
	.uleb128 Ltmp440-Lfunc_begin4           ;     jumps to Ltmp440
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp381-Lfunc_begin4           ; >> Call Site 40 <<
	.uleb128 Ltmp384-Ltmp381                ;   Call between Ltmp381 and Ltmp384
	.uleb128 Ltmp385-Lfunc_begin4           ;     jumps to Ltmp385
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp386-Lfunc_begin4           ; >> Call Site 41 <<
	.uleb128 Ltmp399-Ltmp386                ;   Call between Ltmp386 and Ltmp399
	.uleb128 Ltmp400-Lfunc_begin4           ;     jumps to Ltmp400
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp342-Lfunc_begin4           ; >> Call Site 42 <<
	.uleb128 Ltmp343-Ltmp342                ;   Call between Ltmp342 and Ltmp343
	.uleb128 Ltmp344-Lfunc_begin4           ;     jumps to Ltmp344
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp353-Lfunc_begin4           ; >> Call Site 43 <<
	.uleb128 Ltmp354-Ltmp353                ;   Call between Ltmp353 and Ltmp354
	.uleb128 Ltmp355-Lfunc_begin4           ;     jumps to Ltmp355
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp354-Lfunc_begin4           ; >> Call Site 44 <<
	.uleb128 Ltmp373-Ltmp354                ;   Call between Ltmp354 and Ltmp373
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp373-Lfunc_begin4           ; >> Call Site 45 <<
	.uleb128 Ltmp374-Ltmp373                ;   Call between Ltmp373 and Ltmp374
	.uleb128 Ltmp385-Lfunc_begin4           ;     jumps to Ltmp385
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp388-Lfunc_begin4           ; >> Call Site 46 <<
	.uleb128 Ltmp393-Ltmp388                ;   Call between Ltmp388 and Ltmp393
	.uleb128 Ltmp400-Lfunc_begin4           ;     jumps to Ltmp400
	.byte	5                               ;   On action: 3
	.uleb128 Ltmp408-Lfunc_begin4           ; >> Call Site 47 <<
	.uleb128 Ltmp419-Ltmp408                ;   Call between Ltmp408 and Ltmp419
	.uleb128 Ltmp440-Lfunc_begin4           ;     jumps to Ltmp440
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp419-Lfunc_begin4           ; >> Call Site 48 <<
	.uleb128 Ltmp420-Ltmp419                ;   Call between Ltmp419 and Ltmp420
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp420-Lfunc_begin4           ; >> Call Site 49 <<
	.uleb128 Ltmp439-Ltmp420                ;   Call between Ltmp420 and Ltmp439
	.uleb128 Ltmp440-Lfunc_begin4           ;     jumps to Ltmp440
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp439-Lfunc_begin4           ; >> Call Site 50 <<
	.uleb128 Ltmp401-Ltmp439                ;   Call between Ltmp439 and Ltmp401
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp401-Lfunc_begin4           ; >> Call Site 51 <<
	.uleb128 Ltmp402-Ltmp401                ;   Call between Ltmp401 and Ltmp402
	.uleb128 Ltmp440-Lfunc_begin4           ;     jumps to Ltmp440
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp402-Lfunc_begin4           ; >> Call Site 52 <<
	.uleb128 Ltmp403-Ltmp402                ;   Call between Ltmp402 and Ltmp403
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp403-Lfunc_begin4           ; >> Call Site 53 <<
	.uleb128 Ltmp404-Ltmp403                ;   Call between Ltmp403 and Ltmp404
	.uleb128 Ltmp405-Lfunc_begin4           ;     jumps to Ltmp405
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp406-Lfunc_begin4           ; >> Call Site 54 <<
	.uleb128 Ltmp407-Ltmp406                ;   Call between Ltmp406 and Ltmp407
	.uleb128 Ltmp440-Lfunc_begin4           ;     jumps to Ltmp440
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp407-Lfunc_begin4           ; >> Call Site 55 <<
	.uleb128 Lfunc_end4-Ltmp407             ;   Call between Ltmp407 and Lfunc_end4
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
Ltmp463:                                ; TypeInfo 1
	.long	_OBJC_EHTYPE_$_NSException@GOT-Ltmp463
Lttbase4:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __mw_createWindowForApp_block_invoke_2
___mw_createWindowForApp_block_invoke_2: ; @__mw_createWindowForApp_block_invoke_2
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
Lloh748:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.331@PAGE
Lloh749:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.331@PAGEOFF]
	bl	_objc_msgSend
	ldr	x0, [x19, #32]
Lloh750:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.333@PAGE
Lloh751:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.333@PAGEOFF]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp464
	brk	#0xc471
Ltmp464:
	b	_objc_msgSend
	.loh AdrpLdr	Lloh750, Lloh751
	.loh AdrpLdr	Lloh748, Lloh749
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
	tbz	x16, #62, Ltmp465
	brk	#0xc471
Ltmp465:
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
	tbz	x16, #62, Ltmp466
	brk	#0xc471
Ltmp466:
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function mw_openInWindow
lCPI33_0:
	.long	838860800                       ; 0x32000000
	.long	48                              ; 0x30
lCPI33_1:
	.long	536870912                       ; 0x20000000
	.long	32                              ; 0x20
lCPI33_2:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_mw_openInWindow:                       ; @mw_openInWindow
Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, ___objc_personality_v0
	.cfi_lsda 16, Lexception5
; %bb.0:
	pacibsp
	sub	sp, sp, #192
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
	bl	_objc_retain
	mov	x19, x0
Lloh752:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.412@PAGE
Lloh753:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.412@PAGEOFF]
	bl	_objc_msgSend
	cbz	x0, LBB33_3
; %bb.1:
	str	x19, [sp]
Lloh754:
	adrp	x0, l__unnamed_cfstring_.415@PAGE
Lloh755:
	add	x0, x0, l__unnamed_cfstring_.415@PAGEOFF
	bl	_rl_log
Lloh756:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.416@PAGE
Lloh757:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.416@PAGEOFF]
Lloh758:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.418@PAGE
Lloh759:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.418@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh760:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.420@PAGE
Lloh761:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.420@PAGEOFF]
	mov	x2, x19
	mov	w3, #1                          ; =0x1
	bl	_objc_msgSend
	mov	x0, x20
	bl	_objc_release
	sub	x21, x29, #80
	stp	xzr, x21, [x29, #-80]
Lloh762:
	adrp	x8, lCPI33_0@PAGE
Lloh763:
	ldr	d0, [x8, lCPI33_0@PAGEOFF]
	stur	d0, [x29, #-64]
	add	x8, x21, #24
	adrp	x16, ___Block_byref_object_copy_@PAGE
	add	x16, x16, ___Block_byref_object_copy_@PAGEOFF
	pacia	x16, x8
	stur	x16, [x29, #-56]
	add	x8, x21, #32
	adrp	x16, ___Block_byref_object_dispose_@PAGE
	add	x16, x16, ___Block_byref_object_dispose_@PAGEOFF
	pacia	x16, x8
	stur	x16, [x29, #-48]
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh764:
	adrp	x0, __dispatch_source_type_timer@GOTPAGE
Lloh765:
	ldr	x0, [x0, __dispatch_source_type_timer@GOTPAGEOFF]
	mov	x1, #0                          ; =0x0
	mov	x2, #0                          ; =0x0
	mov	x3, x20
	bl	_dispatch_source_create
	stur	x0, [x29, #-40]
	mov	x0, x20
	bl	_objc_release
	ldur	x8, [x29, #-72]
	ldr	x20, [x8, #40]
	mov	x0, #0                          ; =0x0
	mov	x1, #0                          ; =0x0
	bl	_dispatch_walltime
	mov	x1, x0
	mov	x0, x20
	mov	w2, #41728                      ; =0xa300
	movk	w2, #4577, lsl #16
	mov	x3, #0                          ; =0x0
	bl	_dispatch_source_set_timer
	add	x8, sp, #64
	stp	xzr, x8, [sp, #64]
Lloh766:
	adrp	x9, lCPI33_1@PAGE
Lloh767:
	ldr	d0, [x9, lCPI33_1@PAGEOFF]
	str	d0, [sp, #80]
	str	wzr, [sp, #88]
	ldur	x9, [x29, #-72]
	ldr	x20, [x9, #40]
	add	x9, sp, #8
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x9
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #8]
Lloh768:
	adrp	x10, lCPI33_2@PAGE
Lloh769:
	ldr	d0, [x10, lCPI33_2@PAGEOFF]
	str	d0, [sp, #16]
	add	x9, x9, #16
	adrp	x16, ___mw_openInWindow_block_invoke@PAGE
	add	x16, x16, ___mw_openInWindow_block_invoke@PAGEOFF
	pacia	x16, x9
Lloh770:
	adrp	x9, "___block_descriptor_56_e8_32s40r48r_e5_v8?0l"@PAGE
Lloh771:
	add	x9, x9, "___block_descriptor_56_e8_32s40r48r_e5_v8?0l"@PAGEOFF
	stp	x16, x9, [sp, #24]
	str	x8, [sp, #48]
	mov	x0, x19
	bl	_objc_retain
	str	x0, [sp, #40]
	str	x21, [sp, #56]
Ltmp441:
	add	x0, sp, #8
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
Ltmp442:
; %bb.2:
	mov	x21, x0
	mov	x0, x20
	mov	x1, x21
	bl	_jinsb_timer_handler
	mov	x0, x21
	bl	_objc_release
	ldur	x8, [x29, #-72]
	ldr	x0, [x8, #40]
	bl	_dispatch_resume
	ldr	x0, [sp, #40]
	bl	_objc_release
	add	x0, sp, #64
	mov	w1, #8                          ; =0x8
	bl	__Block_object_dispose
	sub	x0, x29, #80
	mov	w1, #8                          ; =0x8
	bl	__Block_object_dispose
	ldur	x0, [x29, #-40]
	bl	_objc_release
LBB33_3:
	mov	x0, x19
	bl	_objc_release
	ldp	x29, x30, [sp, #176]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #160]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #144]            ; 16-byte Folded Reload
	add	sp, sp, #192
	retab
LBB33_4:
Ltmp443:
	mov	x19, x0
	add	x0, sp, #64
	mov	w1, #8                          ; =0x8
	bl	__Block_object_dispose
	sub	x0, x29, #80
	mov	w1, #8                          ; =0x8
	bl	__Block_object_dispose
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdr	Lloh752, Lloh753
	.loh AdrpAdd	Lloh770, Lloh771
	.loh AdrpLdr	Lloh768, Lloh769
	.loh AdrpLdr	Lloh766, Lloh767
	.loh AdrpLdrGot	Lloh764, Lloh765
	.loh AdrpLdr	Lloh762, Lloh763
	.loh AdrpLdr	Lloh760, Lloh761
	.loh AdrpLdr	Lloh758, Lloh759
	.loh AdrpAdrp	Lloh756, Lloh758
	.loh AdrpLdr	Lloh756, Lloh757
	.loh AdrpAdd	Lloh754, Lloh755
Lfunc_end5:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table33:
Lexception5:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end5-Lcst_begin5
Lcst_begin5:
	.uleb128 Lfunc_begin5-Lfunc_begin5      ; >> Call Site 1 <<
	.uleb128 Ltmp441-Lfunc_begin5           ;   Call between Lfunc_begin5 and Ltmp441
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp441-Lfunc_begin5           ; >> Call Site 2 <<
	.uleb128 Ltmp442-Ltmp441                ;   Call between Ltmp441 and Ltmp442
	.uleb128 Ltmp443-Lfunc_begin5           ;     jumps to Ltmp443
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp442-Lfunc_begin5           ; >> Call Site 3 <<
	.uleb128 Lfunc_end5-Ltmp442             ;   Call between Ltmp442 and Lfunc_end5
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end5:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function __Block_byref_object_copy_
___Block_byref_object_copy_:            ; @__Block_byref_object_copy_
	.cfi_startproc
; %bb.0:
	ldr	x8, [x1, #40]
	str	x8, [x0, #40]
	str	xzr, [x1, #40]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __Block_byref_object_dispose_
___Block_byref_object_dispose_:         ; @__Block_byref_object_dispose_
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #40]
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __mw_openInWindow_block_invoke
___mw_openInWindow_block_invoke:        ; @__mw_openInWindow_block_invoke
	.cfi_startproc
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
	mov	x19, x0
	ldr	x8, [x0, #40]
	ldr	x8, [x8, #8]
	ldr	w9, [x8, #24]
	add	w9, w9, #1
	str	w9, [x8, #24]
	ldr	x8, [x0, #40]
	ldr	x8, [x8, #8]
	ldr	w8, [x8, #24]
	cmp	w8, #21
	b.lt	LBB36_2
; %bb.1:
	ldr	x8, [x19, #32]
	str	x8, [sp]
Lloh772:
	adrp	x0, l__unnamed_cfstring_.423@PAGE
Lloh773:
	add	x0, x0, l__unnamed_cfstring_.423@PAGEOFF
	bl	_rl_log
	ldr	x8, [x19, #48]
	ldr	x8, [x8, #8]
	ldr	x0, [x8, #40]
	bl	_dispatch_source_cancel
	ldr	x8, [x19, #48]
	ldr	x8, [x8, #8]
	ldr	x20, [x8, #40]
	str	xzr, [x8, #40]
	b	LBB36_6
LBB36_2:
Lloh774:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.204@PAGE
Lloh775:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.204@PAGEOFF]
	ldr	x2, [x19, #32]
Lloh776:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.211@PAGE
Lloh777:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.211@PAGEOFF]
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
	cbz	x0, LBB36_6
; %bb.3:
Lloh778:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.368@PAGE
Lloh779:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.368@PAGEOFF]
	mov	x0, x20
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB36_6
; %bb.4:
	mov	x0, x20
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	cbz	x0, LBB36_6
; %bb.5:
	mov	x21, x0
	ldr	x8, [x19, #32]
	stp	x0, x8, [sp]
Lloh780:
	adrp	x0, l__unnamed_cfstring_.426@PAGE
Lloh781:
	add	x0, x0, l__unnamed_cfstring_.426@PAGEOFF
	bl	_rl_log
	ldr	x8, [x19, #48]
	ldr	x8, [x8, #8]
	ldr	x0, [x8, #40]
	bl	_dispatch_source_cancel
	ldr	x8, [x19, #48]
	ldr	x8, [x8, #8]
	ldr	x0, [x8, #40]
	str	xzr, [x8, #40]
	bl	_objc_release
	ldr	x0, [x19, #32]
	mov	x1, x21
	bl	_mw_createWindowForApp
	mov	x0, x21
	bl	_objc_release
LBB36_6:
	mov	x0, x20
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #64
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp467
	brk	#0xc471
Ltmp467:
	b	_objc_release
	.loh AdrpAdd	Lloh772, Lloh773
	.loh AdrpLdr	Lloh776, Lloh777
	.loh AdrpAdrp	Lloh774, Lloh776
	.loh AdrpLdr	Lloh774, Lloh775
	.loh AdrpLdr	Lloh778, Lloh779
	.loh AdrpAdd	Lloh780, Lloh781
	.cfi_endproc
                                        ; -- End function
	.private_extern	___copy_helper_block_e8_32s40r48r ; -- Begin function __copy_helper_block_e8_32s40r48r
	.globl	___copy_helper_block_e8_32s40r48r
	.weak_def_can_be_hidden	___copy_helper_block_e8_32s40r48r
	.p2align	2
___copy_helper_block_e8_32s40r48r:      ; @__copy_helper_block_e8_32s40r48r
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
	ldr	x0, [x1, #32]
	bl	_objc_retain
	ldr	x1, [x19, #40]
	add	x0, x20, #40
	mov	w2, #8                          ; =0x8
	bl	__Block_object_assign
	ldr	x1, [x19, #48]
	add	x0, x20, #48
	mov	w2, #8                          ; =0x8
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp468
	brk	#0xc471
Ltmp468:
	b	__Block_object_assign
	.cfi_endproc
                                        ; -- End function
	.private_extern	___destroy_helper_block_e8_32s40r48r ; -- Begin function __destroy_helper_block_e8_32s40r48r
	.globl	___destroy_helper_block_e8_32s40r48r
	.weak_def_can_be_hidden	___destroy_helper_block_e8_32s40r48r
	.p2align	2
___destroy_helper_block_e8_32s40r48r:   ; @__destroy_helper_block_e8_32s40r48r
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
	mov	w1, #8                          ; =0x8
	bl	__Block_object_dispose
	ldr	x0, [x19, #40]
	mov	w1, #8                          ; =0x8
	bl	__Block_object_dispose
	ldr	x0, [x19, #32]
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp469
	brk	#0xc471
Ltmp469:
	b	_objc_release
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0                          ; -- Begin function mw_handleShortcut
lCPI39_0:
	.long	3254779904                      ; 0xc2000000
	.long	0                               ; 0x0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2
_mw_handleShortcut:                     ; @mw_handleShortcut
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #112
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
	mov	x20, x1
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x20
	bl	_objc_retain
	mov	x20, x0
Lloh782:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.410@PAGE
Lloh783:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.410@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB39_4
; %bb.1:
	mov	x0, x19
	mov	x1, x21
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x21, x0
Lloh784:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.61@PAGE
Lloh785:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.61@PAGEOFF]
Lloh786:
	adrp	x2, l__unnamed_cfstring_@PAGE
Lloh787:
	add	x2, x2, l__unnamed_cfstring_@PAGEOFF
	bl	_objc_msgSend
	mov	x22, x0
	mov	x0, x21
	bl	_objc_release
	cbz	w22, LBB39_4
; %bb.2:
	cbz	x20, LBB39_5
; %bb.3:
	mov	x0, x20
	bl	_objc_retain
	b	LBB39_6
LBB39_4:
	mov	w21, #0                         ; =0x0
	b	LBB39_7
LBB39_5:
Lloh788:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.428@PAGE
Lloh789:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.428@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
LBB39_6:
	mov	x21, x0
	bl	_rl_tweak_queue
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	add	x8, sp, #8
	adrp	x16, __NSConcreteStackBlock@GOTPAGE
	ldr	x16, [x16, __NSConcreteStackBlock@GOTPAGEOFF]
	mov	x17, x8
	movk	x17, #27361, lsl #48
	pacda	x16, x17
	str	x16, [sp, #8]
Lloh790:
	adrp	x9, lCPI39_0@PAGE
Lloh791:
	ldr	d0, [x9, lCPI39_0@PAGEOFF]
	str	d0, [sp, #16]
	add	x8, x8, #16
	adrp	x16, ___mw_handleShortcut_block_invoke@PAGE
	add	x16, x16, ___mw_handleShortcut_block_invoke@PAGEOFF
	pacia	x16, x8
Lloh792:
	adrp	x8, "___block_descriptor_40_e8_32s_e5_v8?0l"@PAGE
Lloh793:
	add	x8, x8, "___block_descriptor_40_e8_32s_e5_v8?0l"@PAGEOFF
	stp	x16, x8, [sp, #24]
	str	x21, [sp, #40]
	mov	x0, x21
	bl	_objc_retain
	mov	x21, x0
	add	x0, sp, #8
	bl	_rl_guard
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x23, x0
	mov	x0, x22
	mov	x1, x23
	bl	_dispatch_async
	mov	x0, x23
	bl	_objc_release
	mov	x0, x22
	bl	_objc_release
	ldr	x0, [sp, #40]
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	w21, #1                         ; =0x1
LBB39_7:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x21
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #112
	retab
	.loh AdrpLdr	Lloh782, Lloh783
	.loh AdrpAdd	Lloh786, Lloh787
	.loh AdrpLdr	Lloh784, Lloh785
	.loh AdrpLdr	Lloh788, Lloh789
	.loh AdrpAdd	Lloh792, Lloh793
	.loh AdrpLdr	Lloh790, Lloh791
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function __mw_handleShortcut_block_invoke
___mw_handleShortcut_block_invoke:      ; @__mw_handleShortcut_block_invoke
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #32]
	b	_mw_openInWindow
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function mw_attachGestureToView
_mw_attachGestureToView:                ; @mw_attachGestureToView
	.cfi_startproc
; %bb.0:
	pacibsp
	sub	sp, sp, #304
	stp	x28, x27, [sp, #224]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #240]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #256]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #272]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #288]            ; 16-byte Folded Spill
	add	x29, sp, #288
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w27, -72
	.cfi_offset w28, -80
Lloh794:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh795:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh796:
	ldr	x8, [x8]
	stur	x8, [x29, #-72]
	bl	_objc_retain
	mov	x19, x0
	bl	_rl_object_getClassName
	cbz	x0, LBB41_6
; %bb.1:
	mov	x20, x0
Lloh797:
	adrp	x1, l_.str.26@PAGE
Lloh798:
	add	x1, x1, l_.str.26@PAGEOFF
	bl	_strstr
	cbnz	x0, LBB41_3
; %bb.2:
Lloh799:
	adrp	x1, l_.str.31@PAGE
Lloh800:
	add	x1, x1, l_.str.31@PAGEOFF
	mov	x0, x20
	bl	_strstr
	cbz	x0, LBB41_6
LBB41_3:
Lloh801:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.30@PAGE
Lloh802:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.30@PAGEOFF]
	mov	x0, x19
	mov	x1, x21
	bl	_objc_opt_respondsToSelector
	tbz	w0, #0, LBB41_6
; %bb.4:
Lloh803:
	adrp	x1, l_.str.437@PAGE
Lloh804:
	add	x1, x1, l_.str.437@PAGEOFF
	mov	x0, x19
	bl	_rl_objc_getAssociatedObject
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x22, x0
	bl	_objc_release
	cbnz	x22, LBB41_6
; %bb.5:
Lloh805:
	adrp	x8, _OBJC_CLASSLIST_REFERENCES_$_.157@PAGE
Lloh806:
	ldr	x0, [x8, _OBJC_CLASSLIST_REFERENCES_$_.157@PAGEOFF]
	bl	_objc_alloc
Lloh807:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.159@PAGE
Lloh808:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.159@PAGEOFF]
	mov	x2, x19
	mov	x3, x21
	bl	_objc_msgSend
	mov	x21, x0
Lloh809:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.161@PAGE
Lloh810:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.161@PAGEOFF]
	mov	x0, x19
	mov	x2, x21
	bl	_objc_msgSend
Lloh811:
	adrp	x1, l_.str.437@PAGE
Lloh812:
	add	x1, x1, l_.str.437@PAGEOFF
	mov	x0, x19
	mov	x2, x21
	mov	w3, #769                        ; =0x301
	bl	_rl_objc_setAssociatedObject
	str	x20, [sp]
Lloh813:
	adrp	x0, l__unnamed_cfstring_.440@PAGE
Lloh814:
	add	x0, x0, l__unnamed_cfstring_.440@PAGEOFF
	bl	_rl_log
	mov	x0, x21
	bl	_objc_release
LBB41_6:
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [sp, #48]
	stp	q0, q0, [sp, #16]
Lloh815:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.136@PAGE
Lloh816:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_.136@PAGEOFF]
	mov	x0, x19
	bl	_objc_msgSend
	mov	x29, x29
	bl	_objc_retainAutoreleasedReturnValue
	mov	x20, x0
Lloh817:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_.140@PAGE
Lloh818:
	ldr	x21, [x8, _OBJC_SELECTOR_REFERENCES_.140@PAGEOFF]
	add	x2, sp, #16
	add	x3, sp, #88
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	cbz	x0, LBB41_13
; %bb.7:
	mov	x22, x0
	ldr	x8, [sp, #32]
	ldr	x23, [x8]
LBB41_8:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB41_9 Depth 2
	mov	x24, #0                         ; =0x0
LBB41_9:                                ;   Parent Loop BB41_8 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #32]
	ldr	x8, [x8]
	cmp	x8, x23
	b.eq	LBB41_11
; %bb.10:                               ;   in Loop: Header=BB41_9 Depth=2
	mov	x0, x20
	bl	_objc_enumerationMutation
LBB41_11:                               ;   in Loop: Header=BB41_9 Depth=2
	ldr	x8, [sp, #24]
	ldr	x0, [x8, x24, lsl #3]
	bl	_mw_attachGestureToView
	add	x24, x24, #1
	subs	x22, x22, #1
	b.ne	LBB41_9
; %bb.12:                               ;   in Loop: Header=BB41_8 Depth=1
	add	x2, sp, #16
	add	x3, sp, #88
	mov	x0, x20
	mov	x1, x21
	mov	w4, #16                         ; =0x10
	bl	_objc_msgSend
	mov	x22, x0
	cbnz	x0, LBB41_8
LBB41_13:
	mov	x0, x20
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	ldur	x8, [x29, #-72]
Lloh819:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh820:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh821:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB41_15
; %bb.14:
	ldp	x29, x30, [sp, #288]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #272]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #256]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #240]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #224]            ; 16-byte Folded Reload
	add	sp, sp, #304
	retab
LBB41_15:
	bl	___stack_chk_fail
	.loh AdrpLdrGotLdr	Lloh794, Lloh795, Lloh796
	.loh AdrpAdd	Lloh797, Lloh798
	.loh AdrpAdd	Lloh799, Lloh800
	.loh AdrpLdr	Lloh801, Lloh802
	.loh AdrpAdd	Lloh803, Lloh804
	.loh AdrpAdd	Lloh813, Lloh814
	.loh AdrpAdd	Lloh811, Lloh812
	.loh AdrpLdr	Lloh809, Lloh810
	.loh AdrpLdr	Lloh807, Lloh808
	.loh AdrpLdr	Lloh805, Lloh806
	.loh AdrpLdr	Lloh817, Lloh818
	.loh AdrpLdr	Lloh815, Lloh816
	.loh AdrpLdrGotLdr	Lloh819, Lloh820, Lloh821
	.cfi_endproc
                                        ; -- End function
.zerofill __DATA,__bss,__activeAssertions,8,3 ; @_activeAssertions
.zerofill __DATA,__bss,_mw_displayTimer,8,3 ; @mw_displayTimer
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"com.milkyway.reborn.openwindow"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_
l__unnamed_cfstring_:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str
	.quad	30                              ; 0x1e

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_"
_OBJC_CLASSLIST_REFERENCES_$_:
	.quad	_OBJC_CLASS_$_NSMutableDictionary

	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.1"
_OBJC_CLASSLIST_REFERENCES_$_.1:
	.quad	_OBJC_CLASS_$_MWBackgrounderManager

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_:                  ; @OBJC_METH_VAR_NAME_
	.asciz	"sharedInstance"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__TEXT,__cstring,cstring_literals
l_.str.3:                               ; @.str.3
	.asciz	"[MilkyWayReborn] Loaded (iOS %@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.4
l__unnamed_cfstring_.4:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.3
	.quad	32                              ; 0x20

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.5"
_OBJC_CLASSLIST_REFERENCES_$_.5:
	.quad	_OBJC_CLASS_$_UIDevice

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.6:                ; @OBJC_METH_VAR_NAME_.6
	.asciz	"currentDevice"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.7
_OBJC_SELECTOR_REFERENCES_.7:
	.quad	l_OBJC_METH_VAR_NAME_.6

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.8:                ; @OBJC_METH_VAR_NAME_.8
	.asciz	"systemVersion"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.9
_OBJC_SELECTOR_REFERENCES_.9:
	.quad	l_OBJC_METH_VAR_NAME_.8

	.section	__TEXT,__cstring,cstring_literals
l_.str.10:                              ; @.str.10
	.asciz	"SBApplication"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.11:               ; @OBJC_METH_VAR_NAME_.11
	.asciz	"isMedusaCapable"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.12
_OBJC_SELECTOR_REFERENCES_.12:
	.quad	l_OBJC_METH_VAR_NAME_.11

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBApplication$isMedusaCapable,8,3 ; @"_logos_orig$_ungrouped$SBApplication$isMedusaCapable"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.13:               ; @OBJC_METH_VAR_NAME_.13
	.asciz	"_didExitWithContext:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.14
_OBJC_SELECTOR_REFERENCES_.14:
	.quad	l_OBJC_METH_VAR_NAME_.13

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBApplication$_didExitWithContext$,8,3 ; @"_logos_orig$_ungrouped$SBApplication$_didExitWithContext$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.15:                              ; @.str.15
	.asciz	"SpringBoard"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.16:               ; @OBJC_METH_VAR_NAME_.16
	.asciz	"applicationDidFinishLaunching:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.17
_OBJC_SELECTOR_REFERENCES_.17:
	.quad	l_OBJC_METH_VAR_NAME_.16

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SpringBoard$applicationDidFinishLaunching$,8,3 ; @"_logos_orig$_ungrouped$SpringBoard$applicationDidFinishLaunching$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.18:                              ; @.str.18
	.asciz	"SBAppLayout"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.20:               ; @OBJC_METH_VAR_NAME_.20
	.asciz	"mw_bundleIdentifier"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.21
_OBJC_SELECTOR_REFERENCES_.21:
	.quad	l_OBJC_METH_VAR_NAME_.20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.22:               ; @OBJC_METH_VAR_NAME_.22
	.asciz	"mw_sceneIdentifier"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.23
_OBJC_SELECTOR_REFERENCES_.23:
	.quad	l_OBJC_METH_VAR_NAME_.22

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.24:               ; @OBJC_METH_VAR_NAME_.24
	.asciz	"rolesToLayoutItemsMap"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.25
_OBJC_SELECTOR_REFERENCES_.25:
	.quad	l_OBJC_METH_VAR_NAME_.24

	.section	__TEXT,__cstring,cstring_literals
l_.str.26:                              ; @.str.26
	.asciz	"SBFluidSwitcherItemContainer"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.27:               ; @OBJC_METH_VAR_NAME_.27
	.asciz	"initWithFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.28
_OBJC_SELECTOR_REFERENCES_.28:
	.quad	l_OBJC_METH_VAR_NAME_.27

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$,8,3 ; @"_logos_orig$_ungrouped$SBFluidSwitcherItemContainer$initWithFrame$"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.29:               ; @OBJC_METH_VAR_NAME_.29
	.asciz	"mw_longPressAction:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.30
_OBJC_SELECTOR_REFERENCES_.30:
	.quad	l_OBJC_METH_VAR_NAME_.29

	.section	__TEXT,__cstring,cstring_literals
l_.str.31:                              ; @.str.31
	.asciz	"SBAppSwitcherPageView"

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBAppSwitcherPageView$initWithFrame$,8,3 ; @"_logos_orig$_ungrouped$SBAppSwitcherPageView$initWithFrame$"
l_.str.32:                              ; @.str.32
	.asciz	"FBScene"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.33:               ; @OBJC_METH_VAR_NAME_.33
	.asciz	"updateSettings:withTransitionContext:completion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.34
_OBJC_SELECTOR_REFERENCES_.34:
	.quad	l_OBJC_METH_VAR_NAME_.33

.zerofill __DATA,__bss,__logos_orig$_ungrouped$FBScene$updateSettings$withTransitionContext$completion$,8,3 ; @"_logos_orig$_ungrouped$FBScene$updateSettings$withTransitionContext$completion$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.35:                              ; @.str.35
	.asciz	"UIMutableApplicationSceneSettings"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.36:               ; @OBJC_METH_VAR_NAME_.36
	.asciz	"setDeactivationReasons:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.37
_OBJC_SELECTOR_REFERENCES_.37:
	.quad	l_OBJC_METH_VAR_NAME_.36

.zerofill __DATA,__bss,__logos_orig$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$,8,3 ; @"_logos_orig$_ungrouped$UIMutableApplicationSceneSettings$setDeactivationReasons$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.38:                              ; @.str.38
	.asciz	"_UISceneHostingActivationStateHostComponent"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.39:               ; @OBJC_METH_VAR_NAME_.39
	.asciz	"setForeground:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.40
_OBJC_SELECTOR_REFERENCES_.40:
	.quad	l_OBJC_METH_VAR_NAME_.39

.zerofill __DATA,__bss,__logos_orig$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$,8,3 ; @"_logos_orig$_ungrouped$_UISceneHostingActivationStateHostComponent$setForeground$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.41:                              ; @.str.41
	.asciz	"FBSceneLayerManager"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.42:               ; @OBJC_METH_VAR_NAME_.42
	.asciz	"_setLayers:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.43
_OBJC_SELECTOR_REFERENCES_.43:
	.quad	l_OBJC_METH_VAR_NAME_.42

.zerofill __DATA,__bss,__logos_orig$_ungrouped$FBSceneLayerManager$_setLayers$,8,3 ; @"_logos_orig$_ungrouped$FBSceneLayerManager$_setLayers$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.44:                              ; @.str.44
	.asciz	"SBIconView"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.45:               ; @OBJC_METH_VAR_NAME_.45
	.asciz	"applicationShortcutItems"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.46
_OBJC_SELECTOR_REFERENCES_.46:
	.quad	l_OBJC_METH_VAR_NAME_.45

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBIconView$applicationShortcutItems,8,3 ; @"_logos_orig$_ungrouped$SBIconView$applicationShortcutItems"
	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.47:               ; @OBJC_METH_VAR_NAME_.47
	.asciz	"activateShortcut:withBundleIdentifier:forIconView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.48
_OBJC_SELECTOR_REFERENCES_.48:
	.quad	l_OBJC_METH_VAR_NAME_.47

.zerofill __DATA,__bss,__logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$,8,3 ; @"_logos_meta_orig$_ungrouped$SBIconView$activateShortcut$withBundleIdentifier$forIconView$"
	.section	__TEXT,__cstring,cstring_literals
l_.str.49:                              ; @.str.49
	.asciz	"SBHIconViewApplicationShortcutsContextMenuProvider"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.50:               ; @OBJC_METH_VAR_NAME_.50
	.asciz	"shouldActivateApplicationShortcutItem:atIndex:forIconView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.51
_OBJC_SELECTOR_REFERENCES_.51:
	.quad	l_OBJC_METH_VAR_NAME_.50

.zerofill __DATA,__bss,__logos_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$,8,3 ; @"_logos_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$shouldActivateApplicationShortcutItem$atIndex$forIconView$"
.zerofill __DATA,__bss,__logos_meta_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$,8,3 ; @"_logos_meta_orig$_ungrouped$SBHIconViewApplicationShortcutsContextMenuProvider$activateShortcut$withBundleIdentifier$forIconView$"
	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.52"
_OBJC_CLASSLIST_REFERENCES_$_.52:
	.quad	_OBJC_CLASS_$_NSBundle

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.53:               ; @OBJC_METH_VAR_NAME_.53
	.asciz	"mainBundle"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.54
_OBJC_SELECTOR_REFERENCES_.54:
	.quad	l_OBJC_METH_VAR_NAME_.53

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.55:               ; @OBJC_METH_VAR_NAME_.55
	.asciz	"bundleIdentifier"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.56
_OBJC_SELECTOR_REFERENCES_.56:
	.quad	l_OBJC_METH_VAR_NAME_.55

	.section	__TEXT,__cstring,cstring_literals
l_.str.58:                              ; @.str.58
	.asciz	"com.apple.springboard"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.59
l__unnamed_cfstring_.59:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.58
	.quad	21                              ; 0x15

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.60:               ; @OBJC_METH_VAR_NAME_.60
	.asciz	"isEqualToString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.61
_OBJC_SELECTOR_REFERENCES_.61:
	.quad	l_OBJC_METH_VAR_NAME_.60

	.section	__TEXT,__cstring,cstring_literals
l_.str.62:                              ; @.str.62
	.asciz	"v8@?0"

	.private_extern	"___block_descriptor_32_e5_v8?0l" ; @"__block_descriptor_32_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_32_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_32_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_32_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	32                              ; 0x20
	.quad	l_.str.62
	.quad	0

	.p2align	3, 0x0                          ; @__block_literal_global
___block_literal_global:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	____logosLocalCtor_394e3af7_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.63"
_OBJC_CLASSLIST_REFERENCES_$_.63:
	.quad	_OBJC_CLASS_$_NSDictionary

	.section	__TEXT,__cstring,cstring_literals
l_.str.65:                              ; @.str.65
	.asciz	"/var/mobile/Library/Preferences/com.milkyway.reborn.scalemode.plist"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.66
l__unnamed_cfstring_.66:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.65
	.quad	67                              ; 0x43

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.67:               ; @OBJC_METH_VAR_NAME_.67
	.asciz	"dictionaryWithContentsOfFile:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.68
_OBJC_SELECTOR_REFERENCES_.68:
	.quad	l_OBJC_METH_VAR_NAME_.67

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.69:               ; @OBJC_METH_VAR_NAME_.69
	.asciz	"objectForKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.70
_OBJC_SELECTOR_REFERENCES_.70:
	.quad	l_OBJC_METH_VAR_NAME_.69

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.71:               ; @OBJC_METH_VAR_NAME_.71
	.asciz	"boolValue"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.72
_OBJC_SELECTOR_REFERENCES_.72:
	.quad	l_OBJC_METH_VAR_NAME_.71

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.73:               ; @OBJC_METH_VAR_NAME_.73
	.asciz	"setForeground:enabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.74
_OBJC_SELECTOR_REFERENCES_.74:
	.quad	l_OBJC_METH_VAR_NAME_.73

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.75"
_OBJC_CLASSLIST_REFERENCES_$_.75:
	.quad	_OBJC_CLASS_$_MWPassthroughWindow

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.76:               ; @OBJC_METH_VAR_NAME_.76
	.asciz	"removeWindowedId:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.77
_OBJC_SELECTOR_REFERENCES_.77:
	.quad	l_OBJC_METH_VAR_NAME_.76

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.78:               ; @OBJC_METH_VAR_NAME_.78
	.asciz	"invalidate"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.79
_OBJC_SELECTOR_REFERENCES_.79:
	.quad	l_OBJC_METH_VAR_NAME_.78

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.80:               ; @OBJC_METH_VAR_NAME_.80
	.asciz	"removeObjectForKey:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.81
_OBJC_SELECTOR_REFERENCES_.81:
	.quad	l_OBJC_METH_VAR_NAME_.80

	.section	__TEXT,__cstring,cstring_literals
l_.str.83:                              ; @.str.83
	.asciz	"[MilkyWayReborn] SpringBoard launched, setting up MilkyWay Reborn"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.84
l__unnamed_cfstring_.84:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.83
	.quad	65                              ; 0x41

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.85"
_OBJC_CLASSLIST_REFERENCES_$_.85:
	.quad	_OBJC_CLASS_$_MWThemeManager

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.86:               ; @OBJC_METH_VAR_NAME_.86
	.asciz	"screenBoundsForView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.87
_OBJC_SELECTOR_REFERENCES_.87:
	.quad	l_OBJC_METH_VAR_NAME_.86

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.88:               ; @OBJC_METH_VAR_NAME_.88
	.asciz	"setFrame:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.89
_OBJC_SELECTOR_REFERENCES_.89:
	.quad	l_OBJC_METH_VAR_NAME_.88

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.90"
_OBJC_CLASSLIST_REFERENCES_$_.90:
	.quad	_OBJC_CLASS_$_UIColor

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.91:               ; @OBJC_METH_VAR_NAME_.91
	.asciz	"clearColor"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.92
_OBJC_SELECTOR_REFERENCES_.92:
	.quad	l_OBJC_METH_VAR_NAME_.91

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.93:               ; @OBJC_METH_VAR_NAME_.93
	.asciz	"setBackgroundColor:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.94
_OBJC_SELECTOR_REFERENCES_.94:
	.quad	l_OBJC_METH_VAR_NAME_.93

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.95:               ; @OBJC_METH_VAR_NAME_.95
	.asciz	"setClipsToBounds:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.96
_OBJC_SELECTOR_REFERENCES_.96:
	.quad	l_OBJC_METH_VAR_NAME_.95

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.97:               ; @OBJC_METH_VAR_NAME_.97
	.asciz	"followsSceneRotation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.98
_OBJC_SELECTOR_REFERENCES_.98:
	.quad	l_OBJC_METH_VAR_NAME_.97

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.99"
_OBJC_CLASSLIST_REFERENCES_$_.99:
	.quad	_OBJC_CLASS_$_UIViewController

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.100:              ; @OBJC_METH_VAR_NAME_.100
	.asciz	"setRootViewController:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.101
_OBJC_SELECTOR_REFERENCES_.101:
	.quad	l_OBJC_METH_VAR_NAME_.100

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.102"
_OBJC_CLASSLIST_REFERENCES_$_.102:
	.quad	_OBJC_CLASS_$_MWPassthroughView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.103:              ; @OBJC_METH_VAR_NAME_.103
	.asciz	"setView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.104
_OBJC_SELECTOR_REFERENCES_.104:
	.quad	l_OBJC_METH_VAR_NAME_.103

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.105:              ; @OBJC_METH_VAR_NAME_.105
	.asciz	"view"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.106
_OBJC_SELECTOR_REFERENCES_.106:
	.quad	l_OBJC_METH_VAR_NAME_.105

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.107:              ; @OBJC_METH_VAR_NAME_.107
	.asciz	"setWindowLevel:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.108
_OBJC_SELECTOR_REFERENCES_.108:
	.quad	l_OBJC_METH_VAR_NAME_.107

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.109:              ; @OBJC_METH_VAR_NAME_.109
	.asciz	"setSharedInstance:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.110
_OBJC_SELECTOR_REFERENCES_.110:
	.quad	l_OBJC_METH_VAR_NAME_.109

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.111:              ; @OBJC_METH_VAR_NAME_.111
	.asciz	"setHidden:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.112
_OBJC_SELECTOR_REFERENCES_.112:
	.quad	l_OBJC_METH_VAR_NAME_.111

	.section	__TEXT,__cstring,cstring_literals
l_.str.114:                             ; @.str.114
	.asciz	"[MilkyWayReborn] Passthrough window created"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.115
l__unnamed_cfstring_.115:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.114
	.quad	43                              ; 0x2b

	.section	__DATA,__const
	.p2align	3, 0x0                          ; @__block_literal_global.117
___block_literal_global.117:
	.quad	__NSConcreteGlobalBlock@AUTH(da,27361,addr)
	.long	1342177280                      ; 0x50000000
	.long	0                               ; 0x0
	.quad	___mw_startFollowingDisplay_block_invoke@AUTH(ia,0,addr)
	.quad	"___block_descriptor_32_e5_v8?0l"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.118:              ; @OBJC_METH_VAR_NAME_.118
	.asciz	"activeWindowScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.119
_OBJC_SELECTOR_REFERENCES_.119:
	.quad	l_OBJC_METH_VAR_NAME_.118

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.120:              ; @OBJC_METH_VAR_NAME_.120
	.asciz	"windowScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.121
_OBJC_SELECTOR_REFERENCES_.121:
	.quad	l_OBJC_METH_VAR_NAME_.120

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.122:              ; @OBJC_METH_VAR_NAME_.122
	.asciz	"setWindowScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.123
_OBJC_SELECTOR_REFERENCES_.123:
	.quad	l_OBJC_METH_VAR_NAME_.122

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.124:              ; @OBJC_METH_VAR_NAME_.124
	.asciz	"screen"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.125
_OBJC_SELECTOR_REFERENCES_.125:
	.quad	l_OBJC_METH_VAR_NAME_.124

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.126:              ; @OBJC_METH_VAR_NAME_.126
	.asciz	"bounds"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.127
_OBJC_SELECTOR_REFERENCES_.127:
	.quad	l_OBJC_METH_VAR_NAME_.126

	.section	__TEXT,__cstring,cstring_literals
l_.str.129:                             ; @.str.129
	.asciz	"[MilkyWayReborn] Host window moved to the active display scene %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.130
l__unnamed_cfstring_.130:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.129
	.quad	65                              ; 0x41

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.131:              ; @OBJC_METH_VAR_NAME_.131
	.asciz	"layoutContentHolder"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.132
_OBJC_SELECTOR_REFERENCES_.132:
	.quad	l_OBJC_METH_VAR_NAME_.131

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.133:              ; @OBJC_METH_VAR_NAME_.133
	.asciz	"contentHolder"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.134
_OBJC_SELECTOR_REFERENCES_.134:
	.quad	l_OBJC_METH_VAR_NAME_.133

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.135:              ; @OBJC_METH_VAR_NAME_.135
	.asciz	"subviews"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.136
_OBJC_SELECTOR_REFERENCES_.136:
	.quad	l_OBJC_METH_VAR_NAME_.135

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.137:              ; @OBJC_METH_VAR_NAME_.137
	.asciz	"copy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.138
_OBJC_SELECTOR_REFERENCES_.138:
	.quad	l_OBJC_METH_VAR_NAME_.137

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.139:              ; @OBJC_METH_VAR_NAME_.139
	.asciz	"countByEnumeratingWithState:objects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.140
_OBJC_SELECTOR_REFERENCES_.140:
	.quad	l_OBJC_METH_VAR_NAME_.139

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.141"
_OBJC_CLASSLIST_REFERENCES_$_.141:
	.quad	_OBJC_CLASS_$_MWWindowView

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.142:              ; @OBJC_METH_VAR_NAME_.142
	.asciz	"followContentOrientation"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.143
_OBJC_SELECTOR_REFERENCES_.143:
	.quad	l_OBJC_METH_VAR_NAME_.142

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.144:              ; @OBJC_METH_VAR_NAME_.144
	.asciz	"allItems"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.145
_OBJC_SELECTOR_REFERENCES_.145:
	.quad	l_OBJC_METH_VAR_NAME_.144

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.146:              ; @OBJC_METH_VAR_NAME_.146
	.asciz	"centerItem"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.147
_OBJC_SELECTOR_REFERENCES_.147:
	.quad	l_OBJC_METH_VAR_NAME_.146

	.section	__TEXT,__cstring,cstring_literals
l_.str.148:                             ; @.str.148
	.asciz	"_rolesToLayoutItemsMap"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.149:              ; @OBJC_METH_VAR_NAME_.149
	.asciz	"allValues"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.150
_OBJC_SELECTOR_REFERENCES_.150:
	.quad	l_OBJC_METH_VAR_NAME_.149

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.151:              ; @OBJC_METH_VAR_NAME_.151
	.asciz	"count"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.152
_OBJC_SELECTOR_REFERENCES_.152:
	.quad	l_OBJC_METH_VAR_NAME_.151

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.153:              ; @OBJC_METH_VAR_NAME_.153
	.asciz	"objectAtIndexedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.154
_OBJC_SELECTOR_REFERENCES_.154:
	.quad	l_OBJC_METH_VAR_NAME_.153

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.155:              ; @OBJC_METH_VAR_NAME_.155
	.asciz	"uniqueIdentifier"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.156
_OBJC_SELECTOR_REFERENCES_.156:
	.quad	l_OBJC_METH_VAR_NAME_.155

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.157"
_OBJC_CLASSLIST_REFERENCES_$_.157:
	.quad	_OBJC_CLASS_$_UILongPressGestureRecognizer

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.158:              ; @OBJC_METH_VAR_NAME_.158
	.asciz	"initWithTarget:action:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.159
_OBJC_SELECTOR_REFERENCES_.159:
	.quad	l_OBJC_METH_VAR_NAME_.158

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.160:              ; @OBJC_METH_VAR_NAME_.160
	.asciz	"addGestureRecognizer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.161
_OBJC_SELECTOR_REFERENCES_.161:
	.quad	l_OBJC_METH_VAR_NAME_.160

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.162:              ; @OBJC_METH_VAR_NAME_.162
	.asciz	"state"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.163
_OBJC_SELECTOR_REFERENCES_.163:
	.quad	l_OBJC_METH_VAR_NAME_.162

	.section	__TEXT,__cstring,cstring_literals
l_.str.165:                             ; @.str.165
	.asciz	"[MilkyWayReborn] Long press detected on SBFluidSwitcherItemContainer"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.166
l__unnamed_cfstring_.166:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.165
	.quad	68                              ; 0x44

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.167:              ; @OBJC_METH_VAR_NAME_.167
	.asciz	"appLayout"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.168
_OBJC_SELECTOR_REFERENCES_.168:
	.quad	l_OBJC_METH_VAR_NAME_.167

	.section	__TEXT,__cstring,cstring_literals
l_.str.170:                             ; @.str.170
	.asciz	"[MilkyWayReborn] appLayout: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.171
l__unnamed_cfstring_.171:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.170
	.quad	30                              ; 0x1e

	.section	__TEXT,__cstring,cstring_literals
l_.str.173:                             ; @.str.173
	.asciz	"[MilkyWayReborn] bundleID: %@, sceneID: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.174
l__unnamed_cfstring_.174:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.173
	.quad	42                              ; 0x2a

	.section	__TEXT,__cstring,cstring_literals
l_.str.176:                             ; @.str.176
	.asciz	"SBApplicationController"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.177
l__unnamed_cfstring_.177:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.176
	.quad	23                              ; 0x17

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.178:              ; @OBJC_METH_VAR_NAME_.178
	.asciz	"applicationWithBundleIdentifier:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.179
_OBJC_SELECTOR_REFERENCES_.179:
	.quad	l_OBJC_METH_VAR_NAME_.178

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.180:              ; @OBJC_METH_VAR_NAME_.180
	.asciz	"processState"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.181
_OBJC_SELECTOR_REFERENCES_.181:
	.quad	l_OBJC_METH_VAR_NAME_.180

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.182:              ; @OBJC_METH_VAR_NAME_.182
	.asciz	"isRunning"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.183
_OBJC_SELECTOR_REFERENCES_.183:
	.quad	l_OBJC_METH_VAR_NAME_.182

	.section	__TEXT,__cstring,cstring_literals
l_.str.185:                             ; @.str.185
	.asciz	"[MilkyWayReborn] App not running: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.186
l__unnamed_cfstring_.186:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.185
	.quad	36                              ; 0x24

	.section	__TEXT,__cstring,cstring_literals
l_.str.188:                             ; @.str.188
	.asciz	"SBMainSwitcherViewController"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.189
l__unnamed_cfstring_.189:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.188
	.quad	28                              ; 0x1c

	.section	__TEXT,__cstring,cstring_literals
l_.str.191:                             ; @.str.191
	.asciz	"SBAppLayout"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.192
l__unnamed_cfstring_.192:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.191
	.quad	11                              ; 0xb

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.193:              ; @OBJC_METH_VAR_NAME_.193
	.asciz	"_dismissSwitcherNoninteractivelyToAppLayout:dismissFloatingSwitcher:animated:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.194
_OBJC_SELECTOR_REFERENCES_.194:
	.quad	l_OBJC_METH_VAR_NAME_.193

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.195:              ; @OBJC_METH_VAR_NAME_.195
	.asciz	"homeScreenAppLayout"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.196
_OBJC_SELECTOR_REFERENCES_.196:
	.quad	l_OBJC_METH_VAR_NAME_.195

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.197:              ; @OBJC_METH_VAR_NAME_.197
	.asciz	"superview"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.198
_OBJC_SELECTOR_REFERENCES_.198:
	.quad	l_OBJC_METH_VAR_NAME_.197

	.section	__TEXT,__cstring,cstring_literals
l_.str.200:                             ; @.str.200
	.asciz	"[MilkyWayReborn] Creating window for %@ (scene: %@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.201
l__unnamed_cfstring_.201:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.200
	.quad	51                              ; 0x33

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.202:              ; @OBJC_METH_VAR_NAME_.202
	.asciz	"setForegroundSceneID:enabled:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.203
_OBJC_SELECTOR_REFERENCES_.203:
	.quad	l_OBJC_METH_VAR_NAME_.202

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.204"
_OBJC_CLASSLIST_REFERENCES_$_.204:
	.quad	_OBJC_CLASS_$_MWSceneHelper

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.205:              ; @OBJC_METH_VAR_NAME_.205
	.asciz	"wakeUpScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.206
_OBJC_SELECTOR_REFERENCES_.206:
	.quad	l_OBJC_METH_VAR_NAME_.205

	.section	__TEXT,__cstring,cstring_literals
l_.str.208:                             ; @.str.208
	.asciz	"[MilkyWayReborn] ERROR: No host window"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.209
l__unnamed_cfstring_.209:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.208
	.quad	38                              ; 0x26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.210:              ; @OBJC_METH_VAR_NAME_.210
	.asciz	"getFBScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.211
_OBJC_SELECTOR_REFERENCES_.211:
	.quad	l_OBJC_METH_VAR_NAME_.210

	.section	__TEXT,__cstring,cstring_literals
l_.str.213:                             ; @.str.213
	.asciz	"[MilkyWayReborn] Scene lookup result: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.214
l__unnamed_cfstring_.214:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.213
	.quad	40                              ; 0x28

	.section	__TEXT,__cstring,cstring_literals
l_.str.216:                             ; @.str.216
	.asciz	"[MilkyWayReborn] Scene retry with sceneID: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.217
l__unnamed_cfstring_.217:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.216
	.quad	45                              ; 0x2d

	.section	__TEXT,__cstring,cstring_literals
l_.str.219:                             ; @.str.219
	.asciz	"[MilkyWayReborn] ERROR: Could not find FBScene for %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.220
l__unnamed_cfstring_.220:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.219
	.quad	53                              ; 0x35

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.221:              ; @OBJC_METH_VAR_NAME_.221
	.asciz	"setSceneForeground:foreground:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.222
_OBJC_SELECTOR_REFERENCES_.222:
	.quad	l_OBJC_METH_VAR_NAME_.221

	.section	__TEXT,__cstring,cstring_literals
l_.str.224:                             ; @.str.224
	.asciz	"[MilkyWayReborn] Container created: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.225
l__unnamed_cfstring_.225:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.224
	.quad	38                              ; 0x26

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.226:              ; @OBJC_METH_VAR_NAME_.226
	.asciz	"scene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.227
_OBJC_SELECTOR_REFERENCES_.227:
	.quad	l_OBJC_METH_VAR_NAME_.226

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.228:              ; @OBJC_METH_VAR_NAME_.228
	.asciz	"layerManager"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.229
_OBJC_SELECTOR_REFERENCES_.229:
	.quad	l_OBJC_METH_VAR_NAME_.228

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.230:              ; @OBJC_METH_VAR_NAME_.230
	.asciz	"layers"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.231
_OBJC_SELECTOR_REFERENCES_.231:
	.quad	l_OBJC_METH_VAR_NAME_.230

	.section	__TEXT,__cstring,cstring_literals
l_.str.233:                             ; @.str.233
	.asciz	"[MilkyWayReborn] Scene layers count: %lu"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.234
l__unnamed_cfstring_.234:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.233
	.quad	40                              ; 0x28

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.235:              ; @OBJC_METH_VAR_NAME_.235
	.asciz	"_createHostViewForLayer:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.236
_OBJC_SELECTOR_REFERENCES_.236:
	.quad	l_OBJC_METH_VAR_NAME_.235

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.237:              ; @OBJC_METH_VAR_NAME_.237
	.asciz	"frame"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.238
_OBJC_SELECTOR_REFERENCES_.238:
	.quad	l_OBJC_METH_VAR_NAME_.237

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.239:              ; @OBJC_METH_VAR_NAME_.239
	.asciz	"addSubview:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.240
_OBJC_SELECTOR_REFERENCES_.240:
	.quad	l_OBJC_METH_VAR_NAME_.239

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.241:              ; @OBJC_METH_VAR_NAME_.241
	.asciz	"createLayerHostView:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.242
_OBJC_SELECTOR_REFERENCES_.242:
	.quad	l_OBJC_METH_VAR_NAME_.241

	.section	__TEXT,__cstring,cstring_literals
l_.str.244:                             ; @.str.244
	.asciz	"[MilkyWayReborn] ERROR: Could not create content view for %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.245
l__unnamed_cfstring_.245:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.244
	.quad	60                              ; 0x3c

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.246:              ; @OBJC_METH_VAR_NAME_.246
	.asciz	"initWithContentView:identifier:scene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.247
_OBJC_SELECTOR_REFERENCES_.247:
	.quad	l_OBJC_METH_VAR_NAME_.246

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.248:              ; @OBJC_METH_VAR_NAME_.248
	.asciz	"displayName"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.249
_OBJC_SELECTOR_REFERENCES_.249:
	.quad	l_OBJC_METH_VAR_NAME_.248

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.250:              ; @OBJC_METH_VAR_NAME_.250
	.asciz	"titleLabel"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.251
_OBJC_SELECTOR_REFERENCES_.251:
	.quad	l_OBJC_METH_VAR_NAME_.250

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.252:              ; @OBJC_METH_VAR_NAME_.252
	.asciz	"setText:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.253
_OBJC_SELECTOR_REFERENCES_.253:
	.quad	l_OBJC_METH_VAR_NAME_.252

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.254:              ; @OBJC_METH_VAR_NAME_.254
	.asciz	"addWindowedId:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.255
_OBJC_SELECTOR_REFERENCES_.255:
	.quad	l_OBJC_METH_VAR_NAME_.254

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.256:              ; @OBJC_METH_VAR_NAME_.256
	.asciz	"startKeepAliveForBundleID:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.257
_OBJC_SELECTOR_REFERENCES_.257:
	.quad	l_OBJC_METH_VAR_NAME_.256

	.section	__TEXT,__cstring,cstring_literals
l_.str.259:                             ; @.str.259
	.asciz	"[MilkyWayReborn] Window created successfully for %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.260
l__unnamed_cfstring_.260:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.259
	.quad	51                              ; 0x33

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.261:              ; @OBJC_METH_VAR_NAME_.261
	.asciz	"pid"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.262
_OBJC_SELECTOR_REFERENCES_.262:
	.quad	l_OBJC_METH_VAR_NAME_.261

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.263"
_OBJC_CLASSLIST_REFERENCES_$_.263:
	.quad	_OBJC_CLASS_$_NSInvocation

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.264:              ; @OBJC_METH_VAR_NAME_.264
	.asciz	"methodSignatureForSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.265
_OBJC_SELECTOR_REFERENCES_.265:
	.quad	l_OBJC_METH_VAR_NAME_.264

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.266:              ; @OBJC_METH_VAR_NAME_.266
	.asciz	"invocationWithMethodSignature:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.267
_OBJC_SELECTOR_REFERENCES_.267:
	.quad	l_OBJC_METH_VAR_NAME_.266

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.268:              ; @OBJC_METH_VAR_NAME_.268
	.asciz	"setSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.269
_OBJC_SELECTOR_REFERENCES_.269:
	.quad	l_OBJC_METH_VAR_NAME_.268

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.270:              ; @OBJC_METH_VAR_NAME_.270
	.asciz	"setTarget:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.271
_OBJC_SELECTOR_REFERENCES_.271:
	.quad	l_OBJC_METH_VAR_NAME_.270

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.272:              ; @OBJC_METH_VAR_NAME_.272
	.asciz	"invoke"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.273
_OBJC_SELECTOR_REFERENCES_.273:
	.quad	l_OBJC_METH_VAR_NAME_.272

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.274:              ; @OBJC_METH_VAR_NAME_.274
	.asciz	"getReturnValue:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.275
_OBJC_SELECTOR_REFERENCES_.275:
	.quad	l_OBJC_METH_VAR_NAME_.274

	.section	__TEXT,__cstring,cstring_literals
l_.str.277:                             ; @.str.277
	.asciz	"[MilkyWayReborn] App %@ PID: %d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.278
l__unnamed_cfstring_.278:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.277
	.quad	31                              ; 0x1f

	.section	__TEXT,__cstring,cstring_literals
l_.str.280:                             ; @.str.280
	.asciz	"RBSTarget"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.281
l__unnamed_cfstring_.281:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.280
	.quad	9                               ; 0x9

	.section	__TEXT,__cstring,cstring_literals
l_.str.283:                             ; @.str.283
	.asciz	"RBSLegacyAttribute"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.284
l__unnamed_cfstring_.284:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.283
	.quad	18                              ; 0x12

	.section	__TEXT,__cstring,cstring_literals
l_.str.286:                             ; @.str.286
	.asciz	"RBSAssertion"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.287
l__unnamed_cfstring_.287:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.286
	.quad	12                              ; 0xc

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.288:              ; @OBJC_METH_VAR_NAME_.288
	.asciz	"targetWithPid:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.289
_OBJC_SELECTOR_REFERENCES_.289:
	.quad	l_OBJC_METH_VAR_NAME_.288

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.290:              ; @OBJC_METH_VAR_NAME_.290
	.asciz	"attributeWithReason:flags:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.291
_OBJC_SELECTOR_REFERENCES_.291:
	.quad	l_OBJC_METH_VAR_NAME_.290

	.section	__TEXT,__cstring,cstring_literals
l_.str.293:                             ; @.str.293
	.asciz	"MilkyWayReborn keeping app alive"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.294
l__unnamed_cfstring_.294:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.293
	.quad	32                              ; 0x20

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.295"
_OBJC_CLASSLIST_REFERENCES_$_.295:
	.quad	_OBJC_CLASS_$_NSArray

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.296:              ; @OBJC_METH_VAR_NAME_.296
	.asciz	"arrayWithObjects:count:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.297
_OBJC_SELECTOR_REFERENCES_.297:
	.quad	l_OBJC_METH_VAR_NAME_.296

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.298:              ; @OBJC_METH_VAR_NAME_.298
	.asciz	"initWithExplanation:target:attributes:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.299
_OBJC_SELECTOR_REFERENCES_.299:
	.quad	l_OBJC_METH_VAR_NAME_.298

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.300:              ; @OBJC_METH_VAR_NAME_.300
	.asciz	"acquireWithError:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.301
_OBJC_SELECTOR_REFERENCES_.301:
	.quad	l_OBJC_METH_VAR_NAME_.300

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.302:              ; @OBJC_METH_VAR_NAME_.302
	.asciz	"setProcessAssertion:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.303
_OBJC_SELECTOR_REFERENCES_.303:
	.quad	l_OBJC_METH_VAR_NAME_.302

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.304:              ; @OBJC_METH_VAR_NAME_.304
	.asciz	"setObject:forKeyedSubscript:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.305
_OBJC_SELECTOR_REFERENCES_.305:
	.quad	l_OBJC_METH_VAR_NAME_.304

	.section	__TEXT,__cstring,cstring_literals
l_.str.307:                             ; @.str.307
	.asciz	"[MilkyWayReborn] RBSAssertion acquired AND retained for PID %d: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.308
l__unnamed_cfstring_.308:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.307
	.quad	66                              ; 0x42

	.section	__TEXT,__cstring,cstring_literals
l_.str.310:                             ; @.str.310
	.asciz	"[MilkyWayReborn] task_resume(%d) = %d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.311
l__unnamed_cfstring_.311:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.310
	.quad	37                              ; 0x25

	.section	__TEXT,__cstring,cstring_literals
l_.str.313:                             ; @.str.313
	.asciz	"[MilkyWayReborn] task_for_pid(%d) failed: %d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.314
l__unnamed_cfstring_.314:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.313
	.quad	44                              ; 0x2c

	.section	__TEXT,__cstring,cstring_literals
l_.str.316:                             ; @.str.316
	.asciz	"[MilkyWayReborn] Sent SIGCONT to %d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.317
l__unnamed_cfstring_.317:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.316
	.quad	35                              ; 0x23

	.section	__TEXT,__cstring,cstring_literals
l_.str.319:                             ; @.str.319
	.asciz	"[MilkyWayReborn] RBSAssertion FAILED for PID %d: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.320
l__unnamed_cfstring_.320:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.319
	.quad	51                              ; 0x33

	.section	__TEXT,__cstring,cstring_literals
l_.str.322:                             ; @.str.322
	.asciz	"[MilkyWayReborn] RBS classes missing: target=%d attr=%d assertion=%d"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.323
l__unnamed_cfstring_.323:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.322
	.quad	68                              ; 0x44

	.section	__TEXT,__cstring,cstring_literals
l_.str.325:                             ; @.str.325
	.asciz	"[MilkyWayReborn] Could not get PID for %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.326
l__unnamed_cfstring_.326:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.325
	.quad	41                              ; 0x29

	.section	__TEXT,__cstring,cstring_literals
l_.str.328:                             ; @.str.328
	.asciz	"[MilkyWayReborn] RBSAssertion exception: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.329
l__unnamed_cfstring_.329:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.328
	.quad	43                              ; 0x2b

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.330:              ; @OBJC_METH_VAR_NAME_.330
	.asciz	"updateLayers"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.331
_OBJC_SELECTOR_REFERENCES_.331:
	.quad	l_OBJC_METH_VAR_NAME_.330

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.332:              ; @OBJC_METH_VAR_NAME_.332
	.asciz	"layoutSubviews"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.333
_OBJC_SELECTOR_REFERENCES_.333:
	.quad	l_OBJC_METH_VAR_NAME_.332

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
	.quad	l_.str.62
	.quad	256                             ; 0x100

	.private_extern	"___block_descriptor_56_e8_32s40s48s_e5_v8?0l" ; @"__block_descriptor_56_e8_32s40s48s_e5_v8\01?0l"
	.globl	"___block_descriptor_56_e8_32s40s48s_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_56_e8_32s40s48s_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_56_e8_32s40s48s_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	56                              ; 0x38
	.quad	___copy_helper_block_e8_32s40s48s@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s40s48s@AUTH(ia,0,addr)
	.quad	l_.str.62
	.quad	768                             ; 0x300

	.section	__TEXT,__cstring,cstring_literals
l_.str.335:                             ; @.str.335
	.asciz	"_UISceneLayerHostContainerView"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.336
l__unnamed_cfstring_.336:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.335
	.quad	30                              ; 0x1e

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.337:              ; @OBJC_METH_VAR_NAME_.337
	.asciz	"initWithScene:debugDescription:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.338
_OBJC_SELECTOR_REFERENCES_.338:
	.quad	l_OBJC_METH_VAR_NAME_.337

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.339:              ; @OBJC_METH_VAR_NAME_.339
	.asciz	"instancesRespondToSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.340
_OBJC_SELECTOR_REFERENCES_.340:
	.quad	l_OBJC_METH_VAR_NAME_.339

	.section	__TEXT,__cstring,cstring_literals
l_.str.342:                             ; @.str.342
	.asciz	"MilkyWayReborn"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.343
l__unnamed_cfstring_.343:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.342
	.quad	14                              ; 0xe

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.344:              ; @OBJC_METH_VAR_NAME_.344
	.asciz	"initWithScene:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.345
_OBJC_SELECTOR_REFERENCES_.345:
	.quad	l_OBJC_METH_VAR_NAME_.344

	.section	__TEXT,__cstring,cstring_literals
l_.str.347:                             ; @.str.347
	.asciz	"[MilkyWayReborn] Long press detected on SBAppSwitcherPageView"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.348
l__unnamed_cfstring_.348:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.347
	.quad	61                              ; 0x3d

	.section	__TEXT,__cstring,cstring_literals
l_.str.350:                             ; @.str.350
	.asciz	"[MilkyWayReborn] appLayout from superview walk: %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.351
l__unnamed_cfstring_.351:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.350
	.quad	50                              ; 0x32

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.352:              ; @OBJC_METH_VAR_NAME_.352
	.asciz	"shouldKeepForeground:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.353
_OBJC_SELECTOR_REFERENCES_.353:
	.quad	l_OBJC_METH_VAR_NAME_.352

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.354:              ; @OBJC_METH_VAR_NAME_.354
	.asciz	"mutableCopy"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.355
_OBJC_SELECTOR_REFERENCES_.355:
	.quad	l_OBJC_METH_VAR_NAME_.354

	.section	__TEXT,__cstring,cstring_literals
l_.str.357:                             ; @.str.357
	.asciz	"_identifier"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.358
l__unnamed_cfstring_.358:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.357
	.quad	11                              ; 0xb

	.section	__TEXT,__cstring,cstring_literals
l_.str.360:                             ; @.str.360
	.asciz	"_sceneIdentifier"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.361
l__unnamed_cfstring_.361:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.360
	.quad	16                              ; 0x10

	.section	__TEXT,__cstring,cstring_literals
l_.str.363:                             ; @.str.363
	.asciz	"_bundleIdentifier"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.364
l__unnamed_cfstring_.364:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.363
	.quad	17                              ; 0x11

	.section	__DATA,__objc_arraydata,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_array_storage
__unnamed_array_storage:
	.quad	l__unnamed_cfstring_.358
	.quad	l__unnamed_cfstring_.361
	.quad	l__unnamed_cfstring_.364

	.section	__DATA,__objc_arrayobj,regular,no_dead_strip
	.p2align	3, 0x0                          ; @_unnamed_nsarray_
l__unnamed_nsarray_:
	.quad	_OBJC_CLASS_$_NSConstantArray@AUTH(da,27361,addr)
	.quad	3                               ; 0x3
	.quad	__unnamed_array_storage

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.365:              ; @OBJC_METH_VAR_NAME_.365
	.asciz	"UTF8String"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.366
_OBJC_SELECTOR_REFERENCES_.366:
	.quad	l_OBJC_METH_VAR_NAME_.365

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.367:              ; @OBJC_METH_VAR_NAME_.367
	.asciz	"identifier"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.368
_OBJC_SELECTOR_REFERENCES_.368:
	.quad	l_OBJC_METH_VAR_NAME_.367

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.369:              ; @OBJC_METH_VAR_NAME_.369
	.asciz	"foregroundBundleIDs"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.370
_OBJC_SELECTOR_REFERENCES_.370:
	.quad	l_OBJC_METH_VAR_NAME_.369

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.371:              ; @OBJC_METH_VAR_NAME_.371
	.asciz	"containsString:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.372
_OBJC_SELECTOR_REFERENCES_.372:
	.quad	l_OBJC_METH_VAR_NAME_.371

	.section	__TEXT,__cstring,cstring_literals
l_.str.374:                             ; @.str.374
	.asciz	"[MilkyWayReborn]   BLOCKED deactivation (matched bundleID %@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.375
l__unnamed_cfstring_.375:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.374
	.quad	61                              ; 0x3d

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.376:              ; @OBJC_METH_VAR_NAME_.376
	.asciz	"foregroundSceneIDs"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.377
_OBJC_SELECTOR_REFERENCES_.377:
	.quad	l_OBJC_METH_VAR_NAME_.376

	.section	__TEXT,__cstring,cstring_literals
l_.str.379:                             ; @.str.379
	.asciz	"[MilkyWayReborn]   BLOCKED deactivation (matched sceneID %@)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.380
l__unnamed_cfstring_.380:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.379
	.quad	60                              ; 0x3c

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.381:              ; @OBJC_METH_VAR_NAME_.381
	.asciz	"hostScene"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.382
_OBJC_SELECTOR_REFERENCES_.382:
	.quad	l_OBJC_METH_VAR_NAME_.381

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.383:              ; @OBJC_METH_VAR_NAME_.383
	.asciz	"persistentIdentifier"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.384
_OBJC_SELECTOR_REFERENCES_.384:
	.quad	l_OBJC_METH_VAR_NAME_.383

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.385:              ; @OBJC_METH_VAR_NAME_.385
	.asciz	"performSelector:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.386
_OBJC_SELECTOR_REFERENCES_.386:
	.quad	l_OBJC_METH_VAR_NAME_.385

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.387:              ; @OBJC_METH_VAR_NAME_.387
	.asciz	"identityToken"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.388
_OBJC_SELECTOR_REFERENCES_.388:
	.quad	l_OBJC_METH_VAR_NAME_.387

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.389:              ; @OBJC_METH_VAR_NAME_.389
	.asciz	"notifyUpdateLayers"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.390
_OBJC_SELECTOR_REFERENCES_.390:
	.quad	l_OBJC_METH_VAR_NAME_.389

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.391:              ; @OBJC_METH_VAR_NAME_.391
	.asciz	"applicationBundleIdentifier"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.392
_OBJC_SELECTOR_REFERENCES_.392:
	.quad	l_OBJC_METH_VAR_NAME_.391

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.393:              ; @OBJC_METH_VAR_NAME_.393
	.asciz	"applicationBundleIdentifierForShortcuts"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.394
_OBJC_SELECTOR_REFERENCES_.394:
	.quad	l_OBJC_METH_VAR_NAME_.393

	.section	__TEXT,__cstring,cstring_literals
l_.str.396:                             ; @.str.396
	.asciz	"SBSApplicationShortcutItem"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.397
l__unnamed_cfstring_.397:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.396
	.quad	26                              ; 0x1a

	.section	__TEXT,__cstring,cstring_literals
l_.str.399:                             ; @.str.399
	.asciz	"Open in Window"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.400
l__unnamed_cfstring_.400:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.399
	.quad	14                              ; 0xe

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.401:              ; @OBJC_METH_VAR_NAME_.401
	.asciz	"setLocalizedTitle:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.402
_OBJC_SELECTOR_REFERENCES_.402:
	.quad	l_OBJC_METH_VAR_NAME_.401

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.403:              ; @OBJC_METH_VAR_NAME_.403
	.asciz	"setBundleIdentifierToLaunch:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.404
_OBJC_SELECTOR_REFERENCES_.404:
	.quad	l_OBJC_METH_VAR_NAME_.403

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.405:              ; @OBJC_METH_VAR_NAME_.405
	.asciz	"setType:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.406
_OBJC_SELECTOR_REFERENCES_.406:
	.quad	l_OBJC_METH_VAR_NAME_.405

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.407:              ; @OBJC_METH_VAR_NAME_.407
	.asciz	"arrayByAddingObject:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.408
_OBJC_SELECTOR_REFERENCES_.408:
	.quad	l_OBJC_METH_VAR_NAME_.407

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.409:              ; @OBJC_METH_VAR_NAME_.409
	.asciz	"type"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.410
_OBJC_SELECTOR_REFERENCES_.410:
	.quad	l_OBJC_METH_VAR_NAME_.409

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.411:              ; @OBJC_METH_VAR_NAME_.411
	.asciz	"length"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.412
_OBJC_SELECTOR_REFERENCES_.412:
	.quad	l_OBJC_METH_VAR_NAME_.411

	.section	__TEXT,__cstring,cstring_literals
l_.str.414:                             ; @.str.414
	.asciz	"[MilkyWayReborn] Open in Window shortcut for %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.415
l__unnamed_cfstring_.415:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.414
	.quad	47                              ; 0x2f

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.416"
_OBJC_CLASSLIST_REFERENCES_$_.416:
	.quad	_OBJC_CLASS_$_UIApplication

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.417:              ; @OBJC_METH_VAR_NAME_.417
	.asciz	"sharedApplication"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.418
_OBJC_SELECTOR_REFERENCES_.418:
	.quad	l_OBJC_METH_VAR_NAME_.417

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.419:              ; @OBJC_METH_VAR_NAME_.419
	.asciz	"launchApplicationWithIdentifier:suspended:"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.420
_OBJC_SELECTOR_REFERENCES_.420:
	.quad	l_OBJC_METH_VAR_NAME_.419

	.section	__TEXT,__cstring,cstring_literals
l_.str.422:                             ; @.str.422
	.asciz	"[MilkyWayReborn] Timed out waiting for scene for %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.423
l__unnamed_cfstring_.423:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.422
	.quad	51                              ; 0x33

	.section	__TEXT,__cstring,cstring_literals
l_.str.425:                             ; @.str.425
	.asciz	"[MilkyWayReborn] Scene found: %@ for %@"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.426
l__unnamed_cfstring_.426:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.425
	.quad	39                              ; 0x27

	.private_extern	"___block_descriptor_56_e8_32s40r48r_e5_v8?0l" ; @"__block_descriptor_56_e8_32s40r48r_e5_v8\01?0l"
	.section	__DATA,__const
	.globl	"___block_descriptor_56_e8_32s40r48r_e5_v8?0l"
	.weak_def_can_be_hidden	"___block_descriptor_56_e8_32s40r48r_e5_v8?0l"
	.p2align	3, 0x0
"___block_descriptor_56_e8_32s40r48r_e5_v8?0l":
	.quad	0                               ; 0x0
	.quad	56                              ; 0x38
	.quad	___copy_helper_block_e8_32s40r48r@AUTH(ia,0,addr)
	.quad	___destroy_helper_block_e8_32s40r48r@AUTH(ia,0,addr)
	.quad	l_.str.62
	.quad	288                             ; 0x120

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.427:              ; @OBJC_METH_VAR_NAME_.427
	.asciz	"bundleIdentifierToLaunch"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.428
_OBJC_SELECTOR_REFERENCES_.428:
	.quad	l_OBJC_METH_VAR_NAME_.427

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.429:              ; @OBJC_METH_VAR_NAME_.429
	.asciz	"windows"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.430
_OBJC_SELECTOR_REFERENCES_.430:
	.quad	l_OBJC_METH_VAR_NAME_.429

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.431:              ; @OBJC_METH_VAR_NAME_.431
	.asciz	"connectedScenes"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_.432
_OBJC_SELECTOR_REFERENCES_.432:
	.quad	l_OBJC_METH_VAR_NAME_.431

	.section	__DATA,__rl_clsrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_REFERENCES_$_.433"
_OBJC_CLASSLIST_REFERENCES_$_.433:
	.quad	_OBJC_CLASS_$_UIWindowScene

	.section	__TEXT,__cstring,cstring_literals
l_.str.435:                             ; @.str.435
	.asciz	"[MilkyWayReborn] Passthrough window created at RUNTIME (no respring)"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.436
l__unnamed_cfstring_.436:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.435
	.quad	68                              ; 0x44

	.section	__TEXT,__cstring,cstring_literals
l_.str.437:                             ; @.str.437
	.asciz	"mw_gr"

l_.str.439:                             ; @.str.439
	.asciz	"[MilkyWayReborn] Attached long-press to existing %s at runtime"

	.section	__DATA,__cfstring
	.p2align	3, 0x0                          ; @_unnamed_cfstring_.440
l__unnamed_cfstring_.440:
	.quad	___CFConstantStringClassReference@AUTH(da,27361,addr)
	.long	1992                            ; 0x7c8
	.space	4
	.quad	l_.str.439
	.quad	62                              ; 0x3e

	.section	__DATA,__rl_ctors,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_tweak_name
	.quad	__logosLocalCtor_394e3af7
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
	.asciz	"MilkyWay"
.subsections_via_symbols
