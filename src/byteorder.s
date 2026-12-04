# Generated from reference/ with tools/export.sh.
# The reference toolchain and upstream commits are recorded in README.md and Cargo.lock.
# SPDX-FileCopyrightText: 2026 LIghtJUNction (assembly adaptation)
# Start an independently linkable, aligned ELF function section.
.macro bo_function name
    .section .text.\name,"ax",@progbits
    .p2align 4
    .type \name,@function
.endm

# Close the leaf function and its unwind record.
.macro bo_return name, end
    retq
\end:
    .size \name, \end-\name
    .cfi_endproc
.endm

    .globl byteorder_read_be16, byteorder_read_be32, byteorder_read_be64
    .globl byteorder_read_le16, byteorder_read_le32, byteorder_read_le64
    .globl byteorder_write_be16, byteorder_write_be32, byteorder_write_be64
    .globl byteorder_write_le16, byteorder_write_le32, byteorder_write_le64

    .att_syntax
    .file	"byteorder_reference.8e294e5c0074b24f-cgu.0"
    bo_function byteorder_read_be16
byteorder_read_be16: # asmr-api: in: rdi | clobber: rax | ret: rax
    .cfi_startproc
    movzwl	(%rdi), %eax
    rolw	$8, %ax
    bo_return byteorder_read_be16, .Lfunc_end0

    bo_function byteorder_read_be32
byteorder_read_be32: # asmr-api: in: rdi | clobber: rax | ret: rax
    .cfi_startproc
    movl	(%rdi), %eax
    bswapl	%eax
    bo_return byteorder_read_be32, .Lfunc_end1

    bo_function byteorder_read_be64
byteorder_read_be64: # asmr-api: in: rdi | clobber: rax | ret: rax
    .cfi_startproc
    movq	(%rdi), %rax
    bswapq	%rax
    bo_return byteorder_read_be64, .Lfunc_end2

    bo_function byteorder_read_le16
byteorder_read_le16: # asmr-api: in: rdi | clobber: rax | ret: rax
    .cfi_startproc
    movzwl	(%rdi), %eax
    bo_return byteorder_read_le16, .Lfunc_end3

    bo_function byteorder_read_le32
byteorder_read_le32: # asmr-api: in: rdi | clobber: rax | ret: rax
    .cfi_startproc
    movl	(%rdi), %eax
    bo_return byteorder_read_le32, .Lfunc_end4

    bo_function byteorder_read_le64
byteorder_read_le64: # asmr-api: in: rdi | clobber: rax | ret: rax
    .cfi_startproc
    movq	(%rdi), %rax
    bo_return byteorder_read_le64, .Lfunc_end5

    bo_function byteorder_write_be16
byteorder_write_be16: # asmr-api: in: rdi, rsi | clobber: rsi | ret: void
    .cfi_startproc
    rolw	$8, %si
    movw	%si, (%rdi)
    bo_return byteorder_write_be16, .Lfunc_end6

    bo_function byteorder_write_be32
byteorder_write_be32: # asmr-api: in: rdi, rsi | clobber: rsi | ret: void
    .cfi_startproc
    bswapl	%esi
    movl	%esi, (%rdi)
    bo_return byteorder_write_be32, .Lfunc_end7

    bo_function byteorder_write_be64
byteorder_write_be64: # asmr-api: in: rdi, rsi | clobber: rsi | ret: void
    .cfi_startproc
    bswapq	%rsi
    movq	%rsi, (%rdi)
    bo_return byteorder_write_be64, .Lfunc_end8

    bo_function byteorder_write_le16
byteorder_write_le16: # asmr-api: in: rdi, rsi | clobber: none | ret: void
    .cfi_startproc
    movw	%si, (%rdi)
    bo_return byteorder_write_le16, .Lfunc_end9

    bo_function byteorder_write_le32
byteorder_write_le32: # asmr-api: in: rdi, rsi | clobber: none | ret: void
    .cfi_startproc
    movl	%esi, (%rdi)
    bo_return byteorder_write_le32, .Lfunc_end10

    bo_function byteorder_write_le64
byteorder_write_le64: # asmr-api: in: rdi, rsi | clobber: none | ret: void
    .cfi_startproc
    movq	%rsi, (%rdi)
    bo_return byteorder_write_le64, .Lfunc_end11

    .ident	"rustc version 1.100.0 (0ef1bc386 2026-11-09)"
    .section	".note.GNU-stack","",@progbits
