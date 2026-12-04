# SysV ABI. All standard caller-saved registers may be clobbered.
.ifndef BYTEORDER_API_INC
.equ BYTEORDER_API_INC, 1

.extern byteorder_read_be16       # in: rdi | clobber: rax | ret: rax
.extern byteorder_read_be32       # in: rdi | clobber: rax | ret: rax
.extern byteorder_read_be64       # in: rdi | clobber: rax | ret: rax
.extern byteorder_read_le16       # in: rdi | clobber: rax | ret: rax
.extern byteorder_read_le32       # in: rdi | clobber: rax | ret: rax
.extern byteorder_read_le64       # in: rdi | clobber: rax | ret: rax
.extern byteorder_write_be16      # in: rdi, rsi | clobber: rsi | ret: void
.extern byteorder_write_be32      # in: rdi, rsi | clobber: rsi | ret: void
.extern byteorder_write_be64      # in: rdi, rsi | clobber: rsi | ret: void
.extern byteorder_write_le16      # in: rdi, rsi | clobber: none | ret: void
.extern byteorder_write_le32      # in: rdi, rsi | clobber: none | ret: void
.extern byteorder_write_le64      # in: rdi, rsi | clobber: none | ret: void

.endif
