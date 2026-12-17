	.file	"merhaba.c"
	.text
	.globl	topla                           // -- Begin function topla
	.p2align	2
	.type	topla,@function
topla:                                  // @topla
// %bb.0:
	add	w0, w1, w0
	ret
.Lfunc_end0:
	.size	topla, .Lfunc_end0-topla
                                        // -- End function
	.globl	main                            // -- Begin function main
	.p2align	2
	.type	main,@function
main:                                   // @main
// %bb.0:
	mov	w0, #30                         // =0x1e
	ret
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
                                        // -- End function
	.ident	"clang version 23.1.5"
	.section	".note.GNU-stack","",@progbits
