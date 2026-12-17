	.file	"merhaba.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.globl	"topla"
	.type	"topla", @function
"topla":
.LFB11:
	.cfi_startproc
	lea	eax, [rdi+rsi]
	ret
	.cfi_endproc
.LFE11:
	.size	"topla", .-"topla"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	"main"
	.type	"main", @function
"main":
.LFB12:
	.cfi_startproc
	mov	eax, 30
	ret
	.cfi_endproc
.LFE12:
	.size	"main", .-"main"
	.ident	"GCC: (GNU) 16.2.1 20261122"
	.section	.note.GNU-stack,"",@progbits
