	.build_version ios, 15, 0	sdk_version 27, 3
	.ptrauth_abi_version 0
	.ptrauth_abi_version 0
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function -[ARIOption initWithKey:translation:defaultValue:range:]
"-[ARIOption initWithKey:translation:defaultValue:range:]": ; @"\01-[ARIOption initWithKey:translation:defaultValue:range:]"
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
	mov	x20, x5
	mov	x22, x4
	mov	x23, x3
	mov	x26, x2
	mov	x25, x0
	mov	x0, x2
	bl	_objc_retain
	mov	x19, x0
	mov	x0, x23
	bl	_objc_retain
	mov	x21, x0
	mov	x0, x22
	bl	_objc_retain
	mov	x24, x0
Lloh0:
	adrp	x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGE
Lloh1:
	ldr	x8, [x8, l_OBJC_CLASSLIST_SUP_REFS_$_@PAGEOFF]
	stp	x25, x8, [sp]
Lloh2:
	adrp	x8, _OBJC_SELECTOR_REFERENCES_@PAGE
Lloh3:
	ldr	x1, [x8, _OBJC_SELECTOR_REFERENCES_@PAGEOFF]
	mov	x0, sp
	bl	_objc_msgSendSuper2
	mov	x25, x0
	cbz	x0, LBB0_2
; %bb.1:
	add	x0, x25, #8
	mov	x1, x26
	bl	_objc_storeStrong
	add	x0, x25, #16
	mov	x1, x23
	bl	_objc_storeStrong
	add	x0, x25, #24
	mov	x1, x22
	bl	_objc_storeStrong
	ldr	s0, [x20]
	str	s0, [x25, #32]
	ldr	s0, [x20, #4]
	str	s0, [x25, #36]
	ldr	x8, [x25, #16]
	cmp	x8, #0
	cset	w8, ne
	strb	w8, [x25, #40]
LBB0_2:
	mov	x0, x24
	bl	_objc_release
	mov	x0, x21
	bl	_objc_release
	mov	x0, x19
	bl	_objc_release
	mov	x0, x25
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #96
	retab
	.loh AdrpLdr	Lloh2, Lloh3
	.loh AdrpLdr	Lloh0, Lloh1
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIOption settingKey]
"-[ARIOption settingKey]":              ; @"\01-[ARIOption settingKey]"
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #8]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIOption translation]
"-[ARIOption translation]":             ; @"\01-[ARIOption translation]"
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #16]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIOption defaultValue]
"-[ARIOption defaultValue]":            ; @"\01-[ARIOption defaultValue]"
	.cfi_startproc
; %bb.0:
	ldr	x0, [x0, #24]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIOption lowerLimit]
"-[ARIOption lowerLimit]":              ; @"\01-[ARIOption lowerLimit]"
	.cfi_startproc
; %bb.0:
	ldr	s0, [x0, #32]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIOption upperLimit]
"-[ARIOption upperLimit]":              ; @"\01-[ARIOption upperLimit]"
	.cfi_startproc
; %bb.0:
	ldr	s0, [x0, #36]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIOption accessibleWithEditor]
"-[ARIOption accessibleWithEditor]":    ; @"\01-[ARIOption accessibleWithEditor]"
	.cfi_startproc
; %bb.0:
	ldrb	w0, [x0, #40]
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function -[ARIOption .cxx_destruct]
"-[ARIOption .cxx_destruct]":           ; @"\01-[ARIOption .cxx_destruct]"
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
	add	x0, x0, #24
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
	add	x0, x19, #16
	mov	x1, #0                          ; =0x0
	bl	_objc_storeStrong
	add	x0, x19, #8
	mov	x1, #0                          ; =0x0
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	autibsp
	eor	x16, x30, x30, lsl #1
	tbz	x16, #62, Ltmp0
	brk	#0xc471
Ltmp0:
	b	_objc_storeStrong
	.cfi_endproc
                                        ; -- End function
	.section	__DATA,__objc_data
	.globl	_OBJC_CLASS_$_ARIOption         ; @"OBJC_CLASS_$_ARIOption"
	.p2align	3, 0x0
_OBJC_CLASS_$_ARIOption:
	.quad	_OBJC_METACLASS_$_ARIOption@AUTH(da,27361,addr)
	.quad	_OBJC_CLASS_$_NSObject@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_CLASS_RO_$_ARIOption@AUTH(da,25080,addr)

	.section	__DATA,__objc_superrefs,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_CLASSLIST_SUP_REFS_$_"
l_OBJC_CLASSLIST_SUP_REFS_$_:
	.quad	_OBJC_CLASS_$_ARIOption

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_:                  ; @OBJC_METH_VAR_NAME_
	.asciz	"init"

	.section	__DATA,__objc_selrefs,literal_pointers,no_dead_strip
	.p2align	3, 0x0                          ; @OBJC_SELECTOR_REFERENCES_
_OBJC_SELECTOR_REFERENCES_:
	.quad	l_OBJC_METH_VAR_NAME_

	.section	__TEXT,__objc_classname,cstring_literals
l_OBJC_CLASS_NAME_:                     ; @OBJC_CLASS_NAME_
	.asciz	"ARIOption"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_METACLASS_RO_$_ARIOption"
__OBJC_METACLASS_RO_$_ARIOption:
	.long	389                             ; 0x185
	.long	40                              ; 0x28
	.long	40                              ; 0x28
	.space	4
	.quad	0
	.quad	l_OBJC_CLASS_NAME_
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0

	.section	__DATA,__objc_data
	.globl	_OBJC_METACLASS_$_ARIOption     ; @"OBJC_METACLASS_$_ARIOption"
	.p2align	3, 0x0
_OBJC_METACLASS_$_ARIOption:
	.quad	_OBJC_METACLASS_$_NSObject@AUTH(da,27361,addr)
	.quad	_OBJC_METACLASS_$_NSObject@AUTH(da,46507,addr)
	.quad	__objc_empty_cache
	.quad	0
	.quad	__OBJC_METACLASS_RO_$_ARIOption@AUTH(da,25080,addr)

	.section	__TEXT,__cstring,cstring_literals
l_OBJC_LAYOUT_BITMAP_:                  ; @OBJC_LAYOUT_BITMAP_
	.asciz	"\003"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.2:                ; @OBJC_METH_VAR_NAME_.2
	.asciz	"initWithKey:translation:defaultValue:range:"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_:                  ; @OBJC_METH_VAR_TYPE_
	.asciz	"@48@0:8@16@24@32^f40"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.3:                ; @OBJC_METH_VAR_NAME_.3
	.asciz	"settingKey"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.4:                ; @OBJC_METH_VAR_TYPE_.4
	.asciz	"@16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.5:                ; @OBJC_METH_VAR_NAME_.5
	.asciz	"translation"

l_OBJC_METH_VAR_NAME_.6:                ; @OBJC_METH_VAR_NAME_.6
	.asciz	"defaultValue"

l_OBJC_METH_VAR_NAME_.7:                ; @OBJC_METH_VAR_NAME_.7
	.asciz	"lowerLimit"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.8:                ; @OBJC_METH_VAR_TYPE_.8
	.asciz	"f16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.9:                ; @OBJC_METH_VAR_NAME_.9
	.asciz	"upperLimit"

l_OBJC_METH_VAR_NAME_.10:               ; @OBJC_METH_VAR_NAME_.10
	.asciz	"accessibleWithEditor"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.11:               ; @OBJC_METH_VAR_TYPE_.11
	.asciz	"B16@0:8"

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.12:               ; @OBJC_METH_VAR_NAME_.12
	.asciz	".cxx_destruct"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.13:               ; @OBJC_METH_VAR_TYPE_.13
	.asciz	"v16@0:8"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_METHODS_ARIOption"
__OBJC_$_INSTANCE_METHODS_ARIOption:
	.long	24                              ; 0x18
	.long	8                               ; 0x8
	.quad	l_OBJC_METH_VAR_NAME_.2
	.quad	l_OBJC_METH_VAR_TYPE_
	.quad	"-[ARIOption initWithKey:translation:defaultValue:range:]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.3
	.quad	l_OBJC_METH_VAR_TYPE_.4
	.quad	"-[ARIOption settingKey]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.5
	.quad	l_OBJC_METH_VAR_TYPE_.4
	.quad	"-[ARIOption translation]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.6
	.quad	l_OBJC_METH_VAR_TYPE_.4
	.quad	"-[ARIOption defaultValue]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.7
	.quad	l_OBJC_METH_VAR_TYPE_.8
	.quad	"-[ARIOption lowerLimit]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.9
	.quad	l_OBJC_METH_VAR_TYPE_.8
	.quad	"-[ARIOption upperLimit]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.10
	.quad	l_OBJC_METH_VAR_TYPE_.11
	.quad	"-[ARIOption accessibleWithEditor]"@AUTH(ia,0,addr)
	.quad	l_OBJC_METH_VAR_NAME_.12
	.quad	l_OBJC_METH_VAR_TYPE_.13
	.quad	"-[ARIOption .cxx_destruct]"@AUTH(ia,0,addr)

	.private_extern	_OBJC_IVAR_$_ARIOption._settingKey ; @"OBJC_IVAR_$_ARIOption._settingKey"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIOption._settingKey
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIOption._settingKey:
	.long	8                               ; 0x8

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.14:               ; @OBJC_METH_VAR_NAME_.14
	.asciz	"_settingKey"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.15:               ; @OBJC_METH_VAR_TYPE_.15
	.asciz	"@\"NSString\""

	.private_extern	_OBJC_IVAR_$_ARIOption._translation ; @"OBJC_IVAR_$_ARIOption._translation"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIOption._translation
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIOption._translation:
	.long	16                              ; 0x10

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.16:               ; @OBJC_METH_VAR_NAME_.16
	.asciz	"_translation"

	.private_extern	_OBJC_IVAR_$_ARIOption._defaultValue ; @"OBJC_IVAR_$_ARIOption._defaultValue"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIOption._defaultValue
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIOption._defaultValue:
	.long	24                              ; 0x18

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.17:               ; @OBJC_METH_VAR_NAME_.17
	.asciz	"_defaultValue"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.18:               ; @OBJC_METH_VAR_TYPE_.18
	.asciz	"@"

	.private_extern	_OBJC_IVAR_$_ARIOption._lowerLimit ; @"OBJC_IVAR_$_ARIOption._lowerLimit"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIOption._lowerLimit
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIOption._lowerLimit:
	.long	32                              ; 0x20

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.19:               ; @OBJC_METH_VAR_NAME_.19
	.asciz	"_lowerLimit"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.20:               ; @OBJC_METH_VAR_TYPE_.20
	.asciz	"f"

	.private_extern	_OBJC_IVAR_$_ARIOption._upperLimit ; @"OBJC_IVAR_$_ARIOption._upperLimit"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIOption._upperLimit
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIOption._upperLimit:
	.long	36                              ; 0x24

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.21:               ; @OBJC_METH_VAR_NAME_.21
	.asciz	"_upperLimit"

	.private_extern	_OBJC_IVAR_$_ARIOption._accessibleWithEditor ; @"OBJC_IVAR_$_ARIOption._accessibleWithEditor"
	.section	__DATA,__objc_ivar
	.globl	_OBJC_IVAR_$_ARIOption._accessibleWithEditor
	.p2align	2, 0x0
_OBJC_IVAR_$_ARIOption._accessibleWithEditor:
	.long	40                              ; 0x28

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_METH_VAR_NAME_.22:               ; @OBJC_METH_VAR_NAME_.22
	.asciz	"_accessibleWithEditor"

	.section	__TEXT,__objc_methtype,cstring_literals
l_OBJC_METH_VAR_TYPE_.23:               ; @OBJC_METH_VAR_TYPE_.23
	.asciz	"B"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_INSTANCE_VARIABLES_ARIOption"
__OBJC_$_INSTANCE_VARIABLES_ARIOption:
	.long	32                              ; 0x20
	.long	6                               ; 0x6
	.quad	_OBJC_IVAR_$_ARIOption._settingKey
	.quad	l_OBJC_METH_VAR_NAME_.14
	.quad	l_OBJC_METH_VAR_TYPE_.15
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIOption._translation
	.quad	l_OBJC_METH_VAR_NAME_.16
	.quad	l_OBJC_METH_VAR_TYPE_.15
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIOption._defaultValue
	.quad	l_OBJC_METH_VAR_NAME_.17
	.quad	l_OBJC_METH_VAR_TYPE_.18
	.long	3                               ; 0x3
	.long	8                               ; 0x8
	.quad	_OBJC_IVAR_$_ARIOption._lowerLimit
	.quad	l_OBJC_METH_VAR_NAME_.19
	.quad	l_OBJC_METH_VAR_TYPE_.20
	.long	2                               ; 0x2
	.long	4                               ; 0x4
	.quad	_OBJC_IVAR_$_ARIOption._upperLimit
	.quad	l_OBJC_METH_VAR_NAME_.21
	.quad	l_OBJC_METH_VAR_TYPE_.20
	.long	2                               ; 0x2
	.long	4                               ; 0x4
	.quad	_OBJC_IVAR_$_ARIOption._accessibleWithEditor
	.quad	l_OBJC_METH_VAR_NAME_.22
	.quad	l_OBJC_METH_VAR_TYPE_.23
	.long	0                               ; 0x0
	.long	1                               ; 0x1

	.section	__TEXT,__objc_methname,cstring_literals
l_OBJC_PROP_NAME_ATTR_:                 ; @OBJC_PROP_NAME_ATTR_
	.asciz	"settingKey"

l_OBJC_PROP_NAME_ATTR_.24:              ; @OBJC_PROP_NAME_ATTR_.24
	.asciz	"T@\"NSString\",R,N,V_settingKey"

l_OBJC_PROP_NAME_ATTR_.25:              ; @OBJC_PROP_NAME_ATTR_.25
	.asciz	"translation"

l_OBJC_PROP_NAME_ATTR_.26:              ; @OBJC_PROP_NAME_ATTR_.26
	.asciz	"T@\"NSString\",R,N,V_translation"

l_OBJC_PROP_NAME_ATTR_.27:              ; @OBJC_PROP_NAME_ATTR_.27
	.asciz	"defaultValue"

l_OBJC_PROP_NAME_ATTR_.28:              ; @OBJC_PROP_NAME_ATTR_.28
	.asciz	"T@,R,N,V_defaultValue"

l_OBJC_PROP_NAME_ATTR_.29:              ; @OBJC_PROP_NAME_ATTR_.29
	.asciz	"lowerLimit"

l_OBJC_PROP_NAME_ATTR_.30:              ; @OBJC_PROP_NAME_ATTR_.30
	.asciz	"Tf,R,N,V_lowerLimit"

l_OBJC_PROP_NAME_ATTR_.31:              ; @OBJC_PROP_NAME_ATTR_.31
	.asciz	"upperLimit"

l_OBJC_PROP_NAME_ATTR_.32:              ; @OBJC_PROP_NAME_ATTR_.32
	.asciz	"Tf,R,N,V_upperLimit"

l_OBJC_PROP_NAME_ATTR_.33:              ; @OBJC_PROP_NAME_ATTR_.33
	.asciz	"accessibleWithEditor"

l_OBJC_PROP_NAME_ATTR_.34:              ; @OBJC_PROP_NAME_ATTR_.34
	.asciz	"TB,R,N,V_accessibleWithEditor"

	.section	__DATA,__objc_const
	.p2align	3, 0x0                          ; @"_OBJC_$_PROP_LIST_ARIOption"
__OBJC_$_PROP_LIST_ARIOption:
	.long	16                              ; 0x10
	.long	6                               ; 0x6
	.quad	l_OBJC_PROP_NAME_ATTR_
	.quad	l_OBJC_PROP_NAME_ATTR_.24
	.quad	l_OBJC_PROP_NAME_ATTR_.25
	.quad	l_OBJC_PROP_NAME_ATTR_.26
	.quad	l_OBJC_PROP_NAME_ATTR_.27
	.quad	l_OBJC_PROP_NAME_ATTR_.28
	.quad	l_OBJC_PROP_NAME_ATTR_.29
	.quad	l_OBJC_PROP_NAME_ATTR_.30
	.quad	l_OBJC_PROP_NAME_ATTR_.31
	.quad	l_OBJC_PROP_NAME_ATTR_.32
	.quad	l_OBJC_PROP_NAME_ATTR_.33
	.quad	l_OBJC_PROP_NAME_ATTR_.34

	.p2align	3, 0x0                          ; @"_OBJC_CLASS_RO_$_ARIOption"
__OBJC_CLASS_RO_$_ARIOption:
	.long	388                             ; 0x184
	.long	8                               ; 0x8
	.long	41                              ; 0x29
	.space	4
	.quad	l_OBJC_LAYOUT_BITMAP_
	.quad	l_OBJC_CLASS_NAME_
	.quad	__OBJC_$_INSTANCE_METHODS_ARIOption@AUTH(da,49936,addr)
	.quad	0
	.quad	__OBJC_$_INSTANCE_VARIABLES_ARIOption
	.quad	0
	.quad	__OBJC_$_PROP_LIST_ARIOption

	.section	__DATA,__objc_classlist,regular,no_dead_strip
	.p2align	3, 0x0                          ; @"OBJC_LABEL_CLASS_$"
l_OBJC_LABEL_CLASS_$:
	.quad	_OBJC_CLASS_$_ARIOption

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
	.asciz	"ARIOption"
l_rl_sn_0:
	.asciz	"NSObject"
	.section	__DATA,__rl_classes,regular,no_dead_strip
	.p2align	3, 0x0
	.quad	l_rl_cn_0
	.quad	l_rl_sn_0
	.quad	_OBJC_CLASS_$_ARIOption
.subsections_via_symbols
