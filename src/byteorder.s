# Generated from reference/ with tools/export.sh.
# The reference toolchain and upstream commits are recorded in README.md and Cargo.lock.
# SPDX-FileCopyrightText: 2026 LIghtJUNction (assembly adaptation)
    .att_syntax
    .file	"byteorder_reference.8e294e5c0074b24f-cgu.0"
    .section	.text.byteorder_read_be16,"ax",@progbits
    .globl	byteorder_read_be16
    .p2align	4
    .type	byteorder_read_be16,@function
byteorder_read_be16: # asmr-api: in: rdi | clobber: rax | ret: rax
    .cfi_startproc
    movzwl	(%rdi), %eax
    rolw	$8, %ax
    retq
.Lfunc_end0:
    .size	byteorder_read_be16, .Lfunc_end0-byteorder_read_be16
    .cfi_endproc

    .section	.text.byteorder_read_be32,"ax",@progbits
    .globl	byteorder_read_be32
    .p2align	4
    .type	byteorder_read_be32,@function
byteorder_read_be32: # asmr-api: in: rdi | clobber: rax | ret: rax
    .cfi_startproc
    movl	(%rdi), %eax
    bswapl	%eax
    retq
.Lfunc_end1:
    .size	byteorder_read_be32, .Lfunc_end1-byteorder_read_be32
    .cfi_endproc

    .section	.text.byteorder_read_be64,"ax",@progbits
    .globl	byteorder_read_be64
    .p2align	4
    .type	byteorder_read_be64,@function
byteorder_read_be64: # asmr-api: in: rdi | clobber: rax | ret: rax
    .cfi_startproc
    movq	(%rdi), %rax
    bswapq	%rax
    retq
.Lfunc_end2:
    .size	byteorder_read_be64, .Lfunc_end2-byteorder_read_be64
    .cfi_endproc

    .section	.text.byteorder_read_le16,"ax",@progbits
    .globl	byteorder_read_le16
    .p2align	4
    .type	byteorder_read_le16,@function
byteorder_read_le16: # asmr-api: in: rdi | clobber: rax | ret: rax
    .cfi_startproc
    movzwl	(%rdi), %eax
    retq
.Lfunc_end3:
    .size	byteorder_read_le16, .Lfunc_end3-byteorder_read_le16
    .cfi_endproc

    .section	.text.byteorder_read_le32,"ax",@progbits
    .globl	byteorder_read_le32
    .p2align	4
    .type	byteorder_read_le32,@function
byteorder_read_le32: # asmr-api: in: rdi | clobber: rax | ret: rax
    .cfi_startproc
    movl	(%rdi), %eax
    retq
.Lfunc_end4:
    .size	byteorder_read_le32, .Lfunc_end4-byteorder_read_le32
    .cfi_endproc

    .section	.text.byteorder_read_le64,"ax",@progbits
    .globl	byteorder_read_le64
    .p2align	4
    .type	byteorder_read_le64,@function
byteorder_read_le64: # asmr-api: in: rdi | clobber: rax | ret: rax
    .cfi_startproc
    movq	(%rdi), %rax
    retq
.Lfunc_end5:
    .size	byteorder_read_le64, .Lfunc_end5-byteorder_read_le64
    .cfi_endproc

    .section	.text.byteorder_write_be16,"ax",@progbits
    .globl	byteorder_write_be16
    .p2align	4
    .type	byteorder_write_be16,@function
byteorder_write_be16: # asmr-api: in: rdi, rsi | clobber: rsi | ret: void
    .cfi_startproc
    rolw	$8, %si
    movw	%si, (%rdi)
    retq
.Lfunc_end6:
    .size	byteorder_write_be16, .Lfunc_end6-byteorder_write_be16
    .cfi_endproc

    .section	.text.byteorder_write_be32,"ax",@progbits
    .globl	byteorder_write_be32
    .p2align	4
    .type	byteorder_write_be32,@function
byteorder_write_be32: # asmr-api: in: rdi, rsi | clobber: rsi | ret: void
    .cfi_startproc
    bswapl	%esi
    movl	%esi, (%rdi)
    retq
.Lfunc_end7:
    .size	byteorder_write_be32, .Lfunc_end7-byteorder_write_be32
    .cfi_endproc

    .section	.text.byteorder_write_be64,"ax",@progbits
    .globl	byteorder_write_be64
    .p2align	4
    .type	byteorder_write_be64,@function
byteorder_write_be64: # asmr-api: in: rdi, rsi | clobber: rsi | ret: void
    .cfi_startproc
    bswapq	%rsi
    movq	%rsi, (%rdi)
    retq
.Lfunc_end8:
    .size	byteorder_write_be64, .Lfunc_end8-byteorder_write_be64
    .cfi_endproc

    .section	.text.byteorder_write_le16,"ax",@progbits
    .globl	byteorder_write_le16
    .p2align	4
    .type	byteorder_write_le16,@function
byteorder_write_le16: # asmr-api: in: rdi, rsi | clobber: none | ret: void
    .cfi_startproc
    movw	%si, (%rdi)
    retq
.Lfunc_end9:
    .size	byteorder_write_le16, .Lfunc_end9-byteorder_write_le16
    .cfi_endproc

    .section	.text.byteorder_write_le32,"ax",@progbits
    .globl	byteorder_write_le32
    .p2align	4
    .type	byteorder_write_le32,@function
byteorder_write_le32: # asmr-api: in: rdi, rsi | clobber: none | ret: void
    .cfi_startproc
    movl	%esi, (%rdi)
    retq
.Lfunc_end10:
    .size	byteorder_write_le32, .Lfunc_end10-byteorder_write_le32
    .cfi_endproc

    .section	.text.byteorder_write_le64,"ax",@progbits
    .globl	byteorder_write_le64
    .p2align	4
    .type	byteorder_write_le64,@function
byteorder_write_le64: # asmr-api: in: rdi, rsi | clobber: none | ret: void
    .cfi_startproc
    movq	%rsi, (%rdi)
    retq
.Lfunc_end11:
    .size	byteorder_write_le64, .Lfunc_end11-byteorder_write_le64
    .cfi_endproc

    .ident	"rustc version 1.100.0 (0ef1bc386 2026-11-09)"
    .section	".note.GNU-stack","",@progbits
