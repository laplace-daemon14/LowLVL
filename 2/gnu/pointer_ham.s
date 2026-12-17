	.file	"pointer.c"
	.intel_syntax noprefix
	.text
	.section	.rodata
.LC0:
	.string	"1.Baslang\304\261c degeri: %d\n"
	.align 8
.LC1:
	.string	"2. 'hedef' degs\304\261ken\304\261n ram adresi: %p\n"
	.align 8
.LC2:
	.string	"3. 'ptr' icinde tutulan adres: %p\n"
	.align 8
.LC3:
	.string	"4.pointer ile deg\304\261st\304\261rkten sonra deger: %d\n"
	.text
	.globl	"main"
	.type	"main", @function
"main":
	push	rbp
	mov	rbp, rsp
	sub	rsp, 32
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -8[rbp], rax
	xor	eax, eax
	mov	DWORD PTR -20[rbp], 100
	lea	rax, -20[rbp]
	mov	QWORD PTR -16[rbp], rax
	mov	eax, DWORD PTR -20[rbp]
	lea	rdx, .LC0[rip]
	mov	esi, eax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	lea	rax, -20[rbp]
	lea	rdx, .LC1[rip]
	mov	rsi, rax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR -16[rbp]
	lea	rdx, .LC2[rip]
	mov	rsi, rax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	mov	rax, QWORD PTR -16[rbp]
	mov	DWORD PTR [rax], 999
	mov	eax, DWORD PTR -20[rbp]
	lea	rdx, .LC3[rip]
	mov	esi, eax
	mov	rdi, rdx
	mov	eax, 0
	call	"printf"@PLT
	mov	eax, 0
	mov	rdx, QWORD PTR -8[rbp]
	sub	rdx, QWORD PTR fs:40
	je	.L3
	call	"__stack_chk_fail"@PLT
.L3:
	leave
	ret
	.size	"main", .-"main"
	.ident	"GCC: (GNU) 16.2.1 20261122"
	.section	.note.GNU-stack,"",@progbits
