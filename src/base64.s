# Generated from reference/ with tools/export.sh.
# The reference toolchain and upstream commits are recorded in README.md and Cargo.lock.
# SPDX-FileCopyrightText: 2026 LIghtJUNction (assembly adaptation)
    .att_syntax
    .file	"base64_reference.c0d12b35266c3a10-cgu.0"
    .section	.text.base64_decode,"ax",@progbits
    .globl	base64_decode
    .p2align	4
    .type	base64_decode,@function
base64_decode:
.Lfunc_begin0:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    pushq	%r15
    .cfi_def_cfa_offset 24
    pushq	%r14
    .cfi_def_cfa_offset 32
    pushq	%r13
    .cfi_def_cfa_offset 40
    pushq	%r12
    .cfi_def_cfa_offset 48
    pushq	%rbx
    .cfi_def_cfa_offset 56
    subq	$56, %rsp
    .cfi_def_cfa_offset 112
    .cfi_offset %rbx, -56
    .cfi_offset %r12, -48
    .cfi_offset %r13, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movq	%rdx, (%rsp)
    movl	%esi, %eax
    andl	$3, %eax
    cmpq	$1, %rax
    jne	.LBB0_3
    movzbl	-1(%rsi,%rdi), %r8d
    cmpq	$61, %r8
    je	.LBB0_3
    leaq	.Lanon.a8a8874279fb80266e3c531b7a8b0447.3(%rip), %rdx
    cmpb	$-1, 67(%r8,%rdx)
    je	.LBB0_65
.LBB0_3:
    xorl	%r8d, %r8d
    movq	%rsi, %rdx
    subq	%rax, %rdx
    cmovaeq	%rdx, %r8
    testq	%rax, %rax
    jne	.LBB0_5
    xorl	%eax, %eax
    subq	$4, %r8
    cmovbq	%rax, %r8
.LBB0_5:
    movq	%r8, %r14
    shrq	$2, %r14
    leaq	(%r14,%r14,2), %rax
    cmpq	%rax, %rcx
    jae	.LBB0_8
.LBB0_6:
    movq	$-1, %rax
.LBB0_7:
    addq	$56, %rsp
    .cfi_def_cfa_offset 56
    popq	%rbx
    .cfi_def_cfa_offset 48
    popq	%r12
    .cfi_def_cfa_offset 40
    popq	%r13
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
.LBB0_8:
    .cfi_def_cfa_offset 112
    movabsq	$9223372036854775776, %r9
    andq	%r8, %r9
    cmpq	%rsi, %r9
    ja	.LBB0_88
    testq	%r9, %r9
    movq	%rax, 16(%rsp)
    movq	%rcx, 24(%rsp)
    je	.LBB0_45
    movabsq	$-6148914691236517205, %rdx
    movq	%rcx, %rax
    mulq	%rdx
    shrq	$4, %rdx
    movq	%rdx, 32(%rsp)
    leaq	1(%rdx), %r15
    movq	$0, 8(%rsp)
    leaq	.Lanon.a8a8874279fb80266e3c531b7a8b0447.3(%rip), %r12
    xorl	%r13d, %r13d
    movq	%rsi, 40(%rsp)
.LBB0_11:
    decq	%r15
    je	.LBB0_85
    movzbl	(%rdi,%r13), %eax
    movzbl	67(%rax,%r12), %r10d
    movq	$-2, %rax
    cmpq	$255, %r10
    je	.LBB0_7
    movzbl	1(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %ebx
    cmpq	$255, %rbx
    je	.LBB0_7
    movzbl	2(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %r11d
    cmpq	$255, %r11
    je	.LBB0_7
    movzbl	3(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %ebp
    cmpq	$255, %rbp
    je	.LBB0_7
    movzbl	4(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %edx
    cmpq	$255, %rdx
    je	.LBB0_7
    movq	%r15, 48(%rsp)
    movzbl	5(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %r15d
    cmpq	$255, %r15
    je	.LBB0_7
    movzbl	6(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %esi
    cmpq	$255, %rsi
    je	.LBB0_7
    movzbl	7(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %ecx
    cmpq	$255, %rcx
    je	.LBB0_7
    shlq	$58, %r10
    shlq	$52, %rbx
    orq	%r10, %rbx
    shlq	$46, %r11
    shlq	$40, %rbp
    orq	%r11, %rbp
    orq	%rbx, %rbp
    shlq	$34, %rdx
    shlq	$28, %r15
    orq	%rdx, %r15
    shll	$22, %esi
    orq	%r15, %rsi
    orq	%rbp, %rsi
    shll	$16, %ecx
    orq	%rsi, %rcx
    bswapq	%rcx
    movq	(%rsp), %rdx
    movq	8(%rsp), %rsi
    movl	%ecx, (%rdx,%rsi)
    shrq	$32, %rcx
    movw	%cx, 4(%rdx,%rsi)
    movzbl	8(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %ebp
    cmpq	$255, %rbp
    je	.LBB0_7
    movzbl	9(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %r10d
    cmpq	$255, %r10
    je	.LBB0_7
    movzbl	10(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %r11d
    cmpq	$255, %r11
    je	.LBB0_7
    movzbl	11(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %ebx
    cmpq	$255, %rbx
    je	.LBB0_7
    movzbl	12(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %edx
    cmpq	$255, %rdx
    je	.LBB0_7
    movzbl	13(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %r15d
    cmpq	$255, %r15
    je	.LBB0_7
    movzbl	14(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %esi
    cmpq	$255, %rsi
    je	.LBB0_7
    movzbl	15(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %ecx
    cmpq	$255, %rcx
    je	.LBB0_7
    shlq	$58, %rbp
    shlq	$52, %r10
    orq	%rbp, %r10
    shlq	$46, %r11
    shlq	$40, %rbx
    orq	%r11, %rbx
    orq	%r10, %rbx
    shlq	$34, %rdx
    shlq	$28, %r15
    orq	%rdx, %r15
    shll	$22, %esi
    orq	%r15, %rsi
    orq	%rbx, %rsi
    shll	$16, %ecx
    orq	%rsi, %rcx
    bswapq	%rcx
    movq	(%rsp), %rdx
    movq	8(%rsp), %rsi
    movl	%ecx, 6(%rdx,%rsi)
    shrq	$32, %rcx
    movw	%cx, 10(%rdx,%rsi)
    movzbl	16(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %ebp
    cmpq	$255, %rbp
    je	.LBB0_7
    movzbl	17(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %r10d
    cmpq	$255, %r10
    je	.LBB0_7
    movzbl	18(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %r11d
    cmpq	$255, %r11
    je	.LBB0_7
    movzbl	19(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %ebx
    cmpq	$255, %rbx
    je	.LBB0_7
    movzbl	20(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %edx
    cmpq	$255, %rdx
    je	.LBB0_7
    movzbl	21(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %r15d
    cmpq	$255, %r15
    je	.LBB0_7
    movzbl	22(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %esi
    cmpq	$255, %rsi
    je	.LBB0_7
    movzbl	23(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %ecx
    cmpq	$255, %rcx
    je	.LBB0_7
    shlq	$58, %rbp
    shlq	$52, %r10
    orq	%rbp, %r10
    shlq	$46, %r11
    shlq	$40, %rbx
    orq	%r11, %rbx
    orq	%r10, %rbx
    shlq	$34, %rdx
    shlq	$28, %r15
    orq	%rdx, %r15
    shll	$22, %esi
    orq	%r15, %rsi
    orq	%rbx, %rsi
    shll	$16, %ecx
    orq	%rsi, %rcx
    bswapq	%rcx
    movq	(%rsp), %rdx
    movq	8(%rsp), %rsi
    movl	%ecx, 12(%rdx,%rsi)
    shrq	$32, %rcx
    movw	%cx, 16(%rdx,%rsi)
    movzbl	24(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %r10d
    cmpq	$255, %r10
    je	.LBB0_7
    movzbl	25(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %ebp
    cmpq	$255, %rbp
    je	.LBB0_7
    movzbl	26(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %r11d
    cmpq	$255, %r11
    je	.LBB0_7
    movzbl	27(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %ebx
    cmpq	$255, %rbx
    je	.LBB0_7
    movzbl	28(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %edx
    cmpq	$255, %rdx
    je	.LBB0_7
    movzbl	29(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %r15d
    cmpq	$255, %r15
    je	.LBB0_7
    movzbl	30(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %esi
    cmpq	$255, %rsi
    je	.LBB0_7
    movzbl	31(%rdi,%r13), %ecx
    movzbl	67(%rcx,%r12), %ecx
    cmpq	$255, %rcx
    je	.LBB0_7
    addq	$32, %r13
    shlq	$58, %r10
    shlq	$52, %rbp
    orq	%r10, %rbp
    shlq	$46, %r11
    shlq	$40, %rbx
    orq	%r11, %rbx
    orq	%rbp, %rbx
    shlq	$34, %rdx
    shlq	$28, %r15
    orq	%rdx, %r15
    shll	$22, %esi
    orq	%r15, %rsi
    orq	%rbx, %rsi
    shll	$16, %ecx
    orq	%rsi, %rcx
    bswapq	%rcx
    movq	(%rsp), %rax
    movq	8(%rsp), %rdx
    movl	%ecx, 18(%rax,%rdx)
    shrq	$32, %rcx
    movw	%cx, 22(%rax,%rdx)
    leaq	24(%rdx), %rax
    movq	%rax, 8(%rsp)
    cmpq	%r13, %r9
    movq	24(%rsp), %rcx
    movq	40(%rsp), %rsi
    movq	48(%rsp), %r15
    jne	.LBB0_11
.LBB0_45:
    cmpq	%r8, %rsi
    jb	.LBB0_99
    movq	%rsi, %r13
    movq	%r8, %r15
    andq	$28, %r15
    je	.LBB0_54
    addq	%rdi, %r9
    movabsq	$2305843009213693944, %rax
    andq	%rax, %r14
    leaq	(%r14,%r14,2), %r10
    xorl	%r14d, %r14d
    leaq	.Lanon.a8a8874279fb80266e3c531b7a8b0447.3(%rip), %r12
    .p2align	4
.LBB0_48:
    leaq	3(%r10), %r11
    cmpq	%rcx, %r11
    ja	.LBB0_81
    movzbl	(%r9,%r14), %eax
    movzbl	67(%rax,%r12), %ecx
    movq	$-2, %rax
    cmpl	$255, %ecx
    je	.LBB0_7
    movzbl	1(%r9,%r14), %edx
    movzbl	67(%rdx,%r12), %edx
    cmpl	$255, %edx
    je	.LBB0_7
    movzbl	2(%r9,%r14), %esi
    movzbl	67(%rsi,%r12), %ebx
    cmpl	$255, %ebx
    je	.LBB0_7
    movzbl	3(%r9,%r14), %esi
    movzbl	67(%rsi,%r12), %esi
    cmpl	$255, %esi
    je	.LBB0_7
    shll	$26, %ecx
    shll	$20, %edx
    orl	%ecx, %edx
    shll	$14, %ebx
    shll	$8, %esi
    orl	%ebx, %esi
    orl	%edx, %esi
    bswapl	%esi
    movq	(%rsp), %rax
    movw	%si, (%rax,%r10)
    shrl	$16, %esi
    movb	%sil, 2(%rax,%r10)
    addq	$4, %r14
    movq	%r11, %r10
    cmpq	%r14, %r15
    movq	24(%rsp), %rcx
    jne	.LBB0_48
.LBB0_54:
    movq	%r13, %rdx
    movq	%r13, %r14
    subq	%r8, %r14
    jne	.LBB0_66
    movq	$-2, %rax
    testq	%rdx, %rdx
    jne	.LBB0_7
    xorl	%edi, %edi
    xorl	%r11d, %r11d
    xorl	%r9d, %r9d
    xorl	%r10d, %r10d
.LBB0_57:
    xorl	%ebp, %ebp
.LBB0_58:
    xorl	%r12d, %r12d
.LBB0_59:
    addl	%r11d, %edi
    movq	$-2, %rax
    testb	$3, %dil
    jne	.LBB0_7
    addl	%r11d, %r11d
    leaq	(%r11,%r11,2), %rdi
    movzbl	%r9b, %ecx
    shll	$26, %ecx
    movzbl	%r10b, %edx
    shll	$20, %edx
    orl	%ecx, %edx
    movzbl	%bpl, %ecx
    shll	$14, %ecx
    movzbl	%r12b, %r9d
    shll	$8, %r9d
    orl	%ecx, %r9d
    movl	%r9d, %r8d
    orl	%edx, %r8d
    movl	%edi, %esi
    andb	$24, %sil
    movl	%r8d, %ebx
    movl	%esi, %ecx
    shll	%cl, %ebx
    movq	24(%rsp), %rsi
    testl	%ebx, %ebx
    jne	.LBB0_7
    shrl	$3, %edi
    testq	%rdi, %rdi
    je	.LBB0_79
    xorl	%ecx, %ecx
    movq	16(%rsp), %rax
    subq	%rax, %rsi
    cmovaeq	%rsi, %rcx
    jbe	.LBB0_6
    shrl	$24, %edx
    movq	(%rsp), %rsi
    movb	%dl, (%rsi,%rax)
    cmpl	$1, %edi
    jne	.LBB0_86
    incq	%rax
    jmp	.LBB0_7
.LBB0_65:
    movq	$-2, %rax
    jmp	.LBB0_7
.LBB0_66:
    movzbl	(%rdi,%r8), %ecx
    movq	$-2, %rax
    cmpq	$61, %rcx
    je	.LBB0_7
    leaq	.Lanon.a8a8874279fb80266e3c531b7a8b0447.3(%rip), %rbx
    movzbl	67(%rcx,%rbx), %r9d
    cmpb	$-1, %r9b
    je	.LBB0_7
    leaq	1(%r8), %rcx
    cmpq	%rdx, %rcx
    je	.LBB0_7
    leaq	(%rdi,%r8), %r15
    movzbl	1(%r15), %ecx
    cmpq	$61, %rcx
    je	.LBB0_7
    movzbl	67(%rcx,%rbx), %r10d
    cmpb	$-1, %r10b
    je	.LBB0_7
    leaq	2(%r8), %rcx
    movl	$2, %r11d
    cmpq	%r13, %rcx
    jne	.LBB0_73
    xorl	%edi, %edi
    jmp	.LBB0_57
.LBB0_73:
    movq	%r13, %rdx
    addq	%r13, %rdi
    movzbl	2(%r15), %ecx
    cmpq	$61, %rcx
    jne	.LBB0_82
    leaq	2(%r15), %rcx
    subq	%rcx, %rdi
    addq	$3, %r8
    cmpq	%rdx, %r8
    je	.LBB0_57
    movl	$3, %ecx
.LBB0_76:
    cmpb	$61, (%r15,%rcx)
    jne	.LBB0_7
    testq	%rcx, %rcx
    je	.LBB0_7
    incq	%rcx
    xorl	%ebp, %ebp
    cmpq	%rcx, %r14
    jne	.LBB0_76
    jmp	.LBB0_58
.LBB0_79:
    movq	16(%rsp), %rax
    jmp	.LBB0_7
.LBB0_81:
    movq	%r10, %rdi
    movq	%r11, %rsi
    movq	%rcx, %rdx
    callq	_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail
.LBB0_82:
    movzbl	67(%rcx,%rbx), %ebp
    cmpb	$-1, %bpl
    je	.LBB0_7
    leaq	3(%r8), %rcx
    movl	$3, %r11d
    cmpq	%r13, %rcx
    jne	.LBB0_91
    xorl	%edi, %edi
    jmp	.LBB0_58
.LBB0_85:
    movq	32(%rsp), %rax
    leaq	(%rax,%rax,2), %rax
    leaq	24(,%rax,8), %rsi
    movq	8(%rsp), %rdi
    movq	%rcx, %rdx
    callq	_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail
.LBB0_86:
    cmpq	$1, %rcx
    je	.LBB0_6
    shrl	$16, %r8d
    movq	(%rsp), %rdx
    movb	%r8b, 1(%rdx,%rax)
    cmpl	$2, %edi
    jne	.LBB0_97
    addq	$2, %rax
    jmp	.LBB0_7
.LBB0_88:
    xorl	%edi, %edi
    movq	%rsi, %rdx
    movq	%r9, %rsi
    callq	_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail
.LBB0_91:
    movzbl	3(%r15), %esi
    cmpq	$61, %rsi
    jne	.LBB0_100
    leaq	3(%r15), %rcx
    subq	%rcx, %rdi
    addq	$4, %r8
    cmpq	%r13, %r8
    je	.LBB0_58
    movl	$4, %esi
.LBB0_94:
    cmpb	$61, (%r15,%rsi)
    jne	.LBB0_7
    testq	%rsi, %rsi
    je	.LBB0_7
    incq	%rsi
    xorl	%r12d, %r12d
    cmpq	%rsi, %r14
    jne	.LBB0_94
    jmp	.LBB0_59
.LBB0_97:
    movq	$-1, %rax
    cmpq	$2, %rcx
    je	.LBB0_7
    movl	%r9d, %edx
    movq	16(%rsp), %rax
    movq	(%rsp), %rcx
    movb	%dh, 2(%rcx,%rax)
    addq	$3, %rax
    jmp	.LBB0_7
.LBB0_99:
    movq	%r9, %rdi
    movq	%rsi, %rdx
    movq	%r8, %rsi
    callq	_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail
.LBB0_100:
    movzbl	67(%rsi,%rbx), %r12d
    cmpb	$-1, %r12b
    je	.LBB0_7
    leaq	4(%r8), %rdx
    movl	$4, %r11d
    cmpq	%r13, %rdx
    jne	.LBB0_103
    xorl	%edi, %edi
    jmp	.LBB0_59
.LBB0_103:
    movq	%r13, %rsi
    leaq	4(%r15), %rcx
    movzbl	(%rcx), %r13d
    cmpq	$61, %r13
    jne	.LBB0_109
    subq	%rcx, %rdi
    addq	$5, %r8
    cmpq	%rsi, %r8
    je	.LBB0_59
    movl	$5, %esi
.LBB0_106:
    cmpb	$61, (%r15,%rsi)
    jne	.LBB0_7
    testq	%rsi, %rsi
    je	.LBB0_7
    incq	%rsi
    cmpq	%rsi, %r14
    jne	.LBB0_106
    jmp	.LBB0_59
.LBB0_109:
    cmpb	$-1, 67(%r13,%rbx)
    je	.LBB0_7
    movl	$4, %edi
    movl	$4, %esi
    callq	_RNvNtCs8uuN1nrGffB_4core9panicking18panic_bounds_check
.Lfunc_end0:
    .size	base64_decode, .Lfunc_end0-base64_decode
    .cfi_endproc

    .section	.text.base64_encode,"ax",@progbits
    .globl	base64_encode
    .p2align	4
    .type	base64_encode,@function
base64_encode:
.Lfunc_begin1:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    pushq	%r15
    .cfi_def_cfa_offset 24
    pushq	%r14
    .cfi_def_cfa_offset 32
    pushq	%r12
    .cfi_def_cfa_offset 40
    pushq	%rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r14, -32
    .cfi_offset %r15, -24
    .cfi_offset %rbp, -16
    movabsq	$-4611686018427387907, %r9
    leaq	2(%r9), %rax
    movq	$-1, %r8
    cmpq	%rax, %rsi
    ja	.LBB1_32
    movq	%rdx, %r11
    movabsq	$-6148914691236517205, %rdx
    movq	%rsi, %rax
    mulq	%rdx
    shrq	%rdx
    leaq	(,%rdx,4), %r10
    leaq	(%rdx,%rdx,2), %r14
    cmpq	%r9, %rsi
    setb	%al
    movq	%rsi, %rbx
    subq	%r14, %rbx
    sete	%r9b
    leaq	4(,%rdx,4), %rdx
    cmoveq	%r10, %rdx
    cmpq	%rdx, %rcx
    jb	.LBB1_32
    orb	%al, %r9b
    je	.LBB1_32
    testq	%rdx, %rdx
    js	.LBB1_32
    xorl	%eax, %eax
    movq	%rsi, %rcx
    xorl	%r8d, %r8d
    subq	$26, %rcx
    cmovbq	%rax, %rcx
    jbe	.LBB1_9
    xorl	%r9d, %r9d
    leaq	.Lanon.a8a8874279fb80266e3c531b7a8b0447.3(%rip), %r10
    xorl	%r8d, %r8d
    .p2align	4
.LBB1_6:
    leaq	26(%r8), %rax
    cmpq	%rsi, %rax
    ja	.LBB1_33
    leaq	32(%r9), %rax
    cmpq	%rdx, %rax
    ja	.LBB1_34
    movq	(%rdi,%r8), %r14
    bswapq	%r14
    movq	%r14, %r15
    shrq	$58, %r15
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, (%r11,%r9)
    movq	%r14, %r15
    shrq	$52, %r15
    andl	$63, %r15d
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, 1(%r11,%r9)
    movq	%r14, %r15
    shrq	$46, %r15
    andl	$63, %r15d
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, 2(%r11,%r9)
    movq	%r14, %r15
    shrq	$40, %r15
    andl	$63, %r15d
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, 3(%r11,%r9)
    movq	%r14, %r15
    shrq	$34, %r15
    andl	$63, %r15d
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, 4(%r11,%r9)
    movq	%r14, %r15
    shrq	$28, %r15
    andl	$63, %r15d
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, 5(%r11,%r9)
    movl	%r14d, %r15d
    shrl	$22, %r15d
    andl	$63, %r15d
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, 6(%r11,%r9)
    shrl	$16, %r14d
    andl	$63, %r14d
    movzbl	3(%r14,%r10), %ebp
    movb	%bpl, 7(%r11,%r9)
    movq	6(%rdi,%r8), %r14
    bswapq	%r14
    movq	%r14, %r15
    shrq	$58, %r15
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, 8(%r11,%r9)
    movq	%r14, %r15
    shrq	$52, %r15
    andl	$63, %r15d
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, 9(%r11,%r9)
    movq	%r14, %r15
    shrq	$46, %r15
    andl	$63, %r15d
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, 10(%r11,%r9)
    movq	%r14, %r15
    shrq	$40, %r15
    andl	$63, %r15d
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, 11(%r11,%r9)
    movq	%r14, %r15
    shrq	$34, %r15
    andl	$63, %r15d
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, 12(%r11,%r9)
    movq	%r14, %r15
    shrq	$28, %r15
    andl	$63, %r15d
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, 13(%r11,%r9)
    movl	%r14d, %r15d
    shrl	$22, %r15d
    andl	$63, %r15d
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, 14(%r11,%r9)
    shrl	$16, %r14d
    andl	$63, %r14d
    movzbl	3(%r14,%r10), %ebp
    movb	%bpl, 15(%r11,%r9)
    movq	12(%rdi,%r8), %r14
    bswapq	%r14
    movq	%r14, %r15
    shrq	$58, %r15
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, 16(%r11,%r9)
    movq	%r14, %r15
    shrq	$52, %r15
    andl	$63, %r15d
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, 17(%r11,%r9)
    movq	%r14, %r15
    shrq	$46, %r15
    andl	$63, %r15d
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, 18(%r11,%r9)
    movq	%r14, %r15
    shrq	$40, %r15
    andl	$63, %r15d
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, 19(%r11,%r9)
    movq	%r14, %r15
    shrq	$34, %r15
    andl	$63, %r15d
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, 20(%r11,%r9)
    movq	%r14, %r15
    shrq	$28, %r15
    andl	$63, %r15d
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, 21(%r11,%r9)
    movl	%r14d, %r15d
    shrl	$22, %r15d
    andl	$63, %r15d
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, 22(%r11,%r9)
    shrl	$16, %r14d
    andl	$63, %r14d
    movzbl	3(%r14,%r10), %ebp
    movb	%bpl, 23(%r11,%r9)
    movq	18(%rdi,%r8), %r14
    bswapq	%r14
    movq	%r14, %r15
    shrq	$58, %r15
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, 24(%r11,%r9)
    movq	%r14, %r15
    shrq	$52, %r15
    andl	$63, %r15d
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, 25(%r11,%r9)
    movq	%r14, %r15
    shrq	$46, %r15
    andl	$63, %r15d
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, 26(%r11,%r9)
    movq	%r14, %r15
    shrq	$40, %r15
    andl	$63, %r15d
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, 27(%r11,%r9)
    movq	%r14, %r15
    shrq	$34, %r15
    andl	$63, %r15d
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, 28(%r11,%r9)
    movq	%r14, %r15
    shrq	$28, %r15
    andl	$63, %r15d
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, 29(%r11,%r9)
    movl	%r14d, %r15d
    shrl	$22, %r15d
    andl	$63, %r15d
    movzbl	3(%r15,%r10), %ebp
    movb	%bpl, 30(%r11,%r9)
    shrl	$16, %r14d
    andl	$63, %r14d
    movzbl	3(%r14,%r10), %ebp
    movb	%bpl, 31(%r11,%r9)
    addq	$24, %r8
    movq	%rax, %r9
    cmpq	%rcx, %r8
    jbe	.LBB1_6
.LBB1_9:
    movq	%rsi, %rcx
    subq	%rbx, %rcx
    cmpq	%rcx, %r8
    jae	.LBB1_20
    leaq	.Lanon.a8a8874279fb80266e3c531b7a8b0447.3(%rip), %r14
    .p2align	4
.LBB1_11:
    leaq	3(%r8), %r10
    cmpq	%rsi, %r10
    ja	.LBB1_35
    leaq	4(%rax), %r9
    cmpq	%rdx, %r9
    ja	.LBB1_36
    movzbl	(%rdi,%r8), %ebp
    movl	%ebp, %r15d
    shrl	$2, %r15d
    movzbl	3(%r15,%r14), %r15d
    movb	%r15b, (%r11,%rax)
    movzbl	1(%rdi,%r8), %r15d
    shlb	$4, %bpl
    movl	%r15d, %r12d
    shrb	$4, %r12b
    orb	%bpl, %r12b
    movzbl	%r12b, %r12d
    andl	$63, %r12d
    movzbl	3(%r12,%r14), %ebp
    movb	%bpl, 1(%r11,%rax)
    movzbl	2(%rdi,%r8), %r8d
    shlb	$2, %r15b
    movl	%r8d, %ebp
    shrb	$6, %bpl
    orb	%r15b, %bpl
    movzbl	%bpl, %r15d
    andl	$63, %r15d
    movzbl	3(%r15,%r14), %ebp
    movb	%bpl, 2(%r11,%rax)
    andl	$63, %r8d
    movzbl	3(%r8,%r14), %r8d
    movb	%r8b, 3(%r11,%rax)
    movq	%r10, %r8
    movq	%r9, %rax
    cmpq	%rcx, %r10
    jb	.LBB1_11
    cmpq	$1, %rbx
    je	.LBB1_21
.LBB1_15:
    cmpq	$2, %rbx
    jne	.LBB1_25
    cmpq	%rdx, %r9
    jae	.LBB1_38
    movzbl	(%rdi,%rcx), %esi
    movl	%esi, %eax
    shrl	$2, %eax
    leaq	.Lanon.a8a8874279fb80266e3c531b7a8b0447.3(%rip), %r8
    movzbl	3(%rax,%r8), %eax
    movb	%al, (%r11,%r9)
    leaq	1(%r9), %rax
    cmpq	%rdx, %rax
    jae	.LBB1_41
    movzbl	1(%rdi,%rcx), %eax
    movl	%eax, %ecx
    shrb	$4, %cl
    shlb	$4, %sil
    orb	%cl, %sil
    movzbl	%sil, %ecx
    andl	$63, %ecx
    movzbl	3(%rcx,%r8), %ecx
    movb	%cl, 1(%r11,%r9)
    leaq	2(%r9), %rdi
    cmpq	%rdx, %rdi
    jae	.LBB1_39
    shlb	$2, %al
    andb	$60, %al
    movl	$3, %ecx
    jmp	.LBB1_24
.LBB1_20:
    movq	%rax, %r9
    cmpq	$1, %rbx
    jne	.LBB1_15
.LBB1_21:
    cmpq	%rdx, %r9
    jae	.LBB1_38
    movzbl	(%rdi,%rcx), %eax
    movl	%eax, %ecx
    shrl	$2, %ecx
    leaq	.Lanon.a8a8874279fb80266e3c531b7a8b0447.3(%rip), %rsi
    movzbl	3(%rcx,%rsi), %ecx
    movb	%cl, (%r11,%r9)
    leaq	1(%r9), %rdi
    cmpq	%rdx, %rdi
    jae	.LBB1_39
    shlb	$4, %al
    andb	$48, %al
    movl	$2, %ecx
.LBB1_24:
    movzbl	%al, %eax
    leaq	.Lanon.a8a8874279fb80266e3c531b7a8b0447.3(%rip), %rsi
    movzbl	3(%rax,%rsi), %eax
    movb	%al, (%r11,%rdi)
    addq	%rcx, %r9
.LBB1_25:
    movq	%rdx, %rdi
    subq	%r9, %rdi
    jb	.LBB1_37
    movl	%r9d, %eax
    negl	%eax
    andl	$3, %eax
    je	.LBB1_31
    leaq	-1(%rax), %rcx
    cmpq	%rcx, %rdi
    jbe	.LBB1_40
    movb	$61, (%r11,%r9)
    cmpl	$1, %eax
    je	.LBB1_31
    movb	$61, 1(%r11,%r9)
    cmpl	$2, %eax
    je	.LBB1_31
    movb	$61, 2(%r11,%r9)
.LBB1_31:
    movq	%rdx, %r8
.LBB1_32:
    movq	%r8, %rax
    popq	%rbx
    .cfi_def_cfa_offset 40
    popq	%r12
    .cfi_def_cfa_offset 32
    popq	%r14
    .cfi_def_cfa_offset 24
    popq	%r15
    .cfi_def_cfa_offset 16
    popq	%rbp
    .cfi_def_cfa_offset 8
    retq
.LBB1_33:
    .cfi_def_cfa_offset 48
    movq	%r8, %rdi
    movq	%rsi, %rdx
    movq	%rax, %rsi
    callq	_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail
.LBB1_34:
    movq	%r9, %rdi
    movq	%rax, %rsi
    callq	_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail
.LBB1_35:
    movq	%r8, %rdi
    movq	%rsi, %rdx
    movq	%r10, %rsi
    callq	_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail
.LBB1_36:
    movq	%rax, %rdi
    movq	%r9, %rsi
    callq	_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail
.LBB1_37:
    movq	%r9, %rdi
    movq	%rdx, %rsi
    callq	_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail
.LBB1_38:
    movq	%r9, %rdi
.LBB1_39:
    movq	%rdx, %rsi
    callq	_RNvNtCs8uuN1nrGffB_4core9panicking18panic_bounds_check
.LBB1_40:
    movq	%rdi, %rsi
    callq	_RNvNtCs8uuN1nrGffB_4core9panicking18panic_bounds_check
.LBB1_41:
    movq	%rax, %rdi
    movq	%rdx, %rsi
    callq	_RNvNtCs8uuN1nrGffB_4core9panicking18panic_bounds_check
.Lfunc_end1:
    .size	base64_encode, .Lfunc_end1-base64_encode
    .cfi_endproc

    .section	.text.unlikely._RNvNtCs8uuN1nrGffB_4core9panicking9panic_fmt,"ax",@progbits
    .p2align	4
    .type	_RNvNtCs8uuN1nrGffB_4core9panicking9panic_fmt,@function
_RNvNtCs8uuN1nrGffB_4core9panicking9panic_fmt:
.Lfunc_begin2:
    .cfi_startproc
    #APP

    ud2

    #NO_APP
    ud2
.Ltmp0:
.Lfunc_end2:
    .size	_RNvNtCs8uuN1nrGffB_4core9panicking9panic_fmt, .Lfunc_end2-_RNvNtCs8uuN1nrGffB_4core9panicking9panic_fmt
    .cfi_endproc

    .section	.text.unlikely._RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail,"ax",@progbits
    .p2align	4
    .type	_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail,@function
_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail:
.Lfunc_begin3:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    .cfi_offset %rbp, -16
    movq	%rsp, %rbp
    .cfi_def_cfa_register %rbp
.Ltmp1:
    callq	_RNvNtCs8uuN1nrGffB_4core9panicking9panic_fmt
.Ltmp2:
.Lfunc_end3:
    .size	_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail, .Lfunc_end3-_RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail
    .cfi_endproc

    .section	.text.unlikely._RNvNtCs8uuN1nrGffB_4core9panicking18panic_bounds_check,"ax",@progbits
    .type	_RNvNtCs8uuN1nrGffB_4core9panicking18panic_bounds_check,@function
_RNvNtCs8uuN1nrGffB_4core9panicking18panic_bounds_check:
.Lfunc_begin4:
    .cfi_startproc
    pushq	%rbp
    .cfi_def_cfa_offset 16
    .cfi_offset %rbp, -16
    movq	%rsp, %rbp
    .cfi_def_cfa_register %rbp
.Ltmp3:
    callq	_RNvNtCs8uuN1nrGffB_4core9panicking9panic_fmt
.Ltmp4:
.Lfunc_end4:
    .size	_RNvNtCs8uuN1nrGffB_4core9panicking18panic_bounds_check, .Lfunc_end4-_RNvNtCs8uuN1nrGffB_4core9panicking18panic_bounds_check
    .cfi_endproc

    .type	.Lanon.a8a8874279fb80266e3c531b7a8b0447.3,@object
    .section	.rodata..Lanon.a8a8874279fb80266e3c531b7a8b0447.3,"a",@progbits
.Lanon.a8a8874279fb80266e3c531b7a8b0447.3:
    .ascii	"\001\000\001ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377>\377\377\377?456789:;<=\377\377\377\377\377\377\377\000\001\002\003\004\005\006\007\b\t\n\013\f\r\016\017\020\021\022\023\024\025\026\027\030\031\377\377\377\377\377\377\032\033\034\035\036\037 !\"#$%&'()*+,-./0123\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377\377="
    .size	.Lanon.a8a8874279fb80266e3c531b7a8b0447.3, 324

    .section	.text.unlikely._RNvNtCs8uuN1nrGffB_4core9panicking9panic_fmt,"ax",@progbits
.Lsec_end0:
    .section	.text.unlikely._RNvNtNtCs8uuN1nrGffB_4core5slice5index16slice_index_fail,"ax",@progbits
.Lsec_end1:
    .section	.text.unlikely._RNvNtCs8uuN1nrGffB_4core9panicking18panic_bounds_check,"ax",@progbits
.Lsec_end2:
    .ident	"rustc version 1.100.0 (0ef1bc386 2026-11-09)"
    .section	".note.GNU-stack","",@progbits
