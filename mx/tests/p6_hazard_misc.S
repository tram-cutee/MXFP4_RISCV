    .text
    .globl main
main:
    addi sp, sp, -128
    mv a6, sp
    sw x0, 0(a6)
    sw x0, 4(a6)
    sw x0, 8(a6)
    sw x0, 12(a6)
    sw x0, 16(a6)
    sw x0, 20(a6)
    sw x0, 24(a6)
    sw x0, 28(a6)
    sw x0, 32(a6)
    sw x0, 36(a6)
    sw x0, 40(a6)
    sw x0, 44(a6)
    sw x0, 48(a6)
    sw x0, 52(a6)
    sw x0, 56(a6)
    sw x0, 60(a6)
    li t4, 0x5a5a1234
    sw t4, 8(a6)
    li t0, 0x7f
    .insn r 0x0b, 6, 0x0, x0, t0, x0
    li t0, 0x7f
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    li t0, 0x7f
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    li t0, 0x7f
    .insn r 0x0b, 6, 0x3, x0, t0, x0
    li t0, 0x7f
    .insn r 0x0b, 6, 0x4, x0, t0, x0
    li t0, 0x7f
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    li t0, 0x7f
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    li t0, 0x7f
    .insn r 0x0b, 6, 0x7, x0, t0, x0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    .insn r 0x0b, 5, 0x6, a0, x0, x0
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x3
    beq s4, t6, L1
    li a0, 0x1
    ret
L1:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x7f
    beq a0, t6, L2
    li a0, 0x2
    ret
L2:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    addi x0, x0, 0
    .insn r 0x0b, 5, 0x6, a0, x0, x0
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x5
    beq s4, t6, L3
    li a0, 0x3
    ret
L3:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x7f
    beq a0, t6, L4
    li a0, 0x4
    ret
L4:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 5, 0x6, a0, x0, x0
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x5
    beq s4, t6, L5
    li a0, 0x5
    ret
L5:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x7f
    beq a0, t6, L6
    li a0, 0x6
    ret
L6:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 5, 0x6, a0, x0, x0
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L7
    li a0, 0x7
    ret
L7:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x7f
    beq a0, t6, L8
    li a0, 0x8
    ret
L8:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 5, 0x6, a0, x0, x0
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x7
    beq s4, t6, L9
    li a0, 0x9
    ret
L9:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x7f
    beq a0, t6, L10
    li a0, 0xa
    ret
L10:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x6543210f
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    .insn r 0x0b, 0, 0x3e, a0, a3, a2
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    .insn r 0x0b, 0, 0x3e, a0, a3, a2
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    .insn r 0x0b, 0, 0x3e, a0, a3, a2
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    .insn r 0x0b, 0, 0x3e, a0, a3, a2
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x42700000
    beq a0, t6, L11
    li a0, 0xb
    ret
L11:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x6543210f
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    addi x0, x0, 0
    .insn r 0x0b, 0, 0x3e, a0, a3, a2
    addi x0, x0, 0
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    addi x0, x0, 0
    .insn r 0x0b, 0, 0x3e, a0, a3, a2
    addi x0, x0, 0
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    addi x0, x0, 0
    .insn r 0x0b, 0, 0x3e, a0, a3, a2
    addi x0, x0, 0
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    addi x0, x0, 0
    .insn r 0x0b, 0, 0x3e, a0, a3, a2
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x42700000
    beq a0, t6, L12
    li a0, 0xc
    ret
L12:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x6543210f
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 0, 0x3e, a0, a3, a2
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 0, 0x3e, a0, a3, a2
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 0, 0x3e, a0, a3, a2
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 0, 0x3e, a0, a3, a2
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x42700000
    beq a0, t6, L13
    li a0, 0xd
    ret
L13:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x6543210f
    .insn r 0x0b, 1, 0x18, a0, a1, a3
    .insn r 0x0b, 1, 0x19, a0, a1, a3
    .insn r 0x0b, 1, 0x1a, a0, a1, a3
    .insn r 0x0b, 1, 0x1b, a0, a1, a3
    .insn r 0x0b, 1, 0x18, a0, a1, a3
    .insn r 0x0b, 1, 0x19, a0, a1, a3
    .insn r 0x0b, 1, 0x1a, a0, a1, a3
    .insn r 0x0b, 1, 0x1b, a0, a1, a3
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x70707070
    beq a0, t6, L14
    li a0, 0xe
    ret
L14:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x6543210f
    .insn r 0x0b, 1, 0x18, a0, a1, a3
    addi x0, x0, 0
    .insn r 0x0b, 1, 0x19, a0, a1, a3
    addi x0, x0, 0
    .insn r 0x0b, 1, 0x1a, a0, a1, a3
    addi x0, x0, 0
    .insn r 0x0b, 1, 0x1b, a0, a1, a3
    addi x0, x0, 0
    .insn r 0x0b, 1, 0x18, a0, a1, a3
    addi x0, x0, 0
    .insn r 0x0b, 1, 0x19, a0, a1, a3
    addi x0, x0, 0
    .insn r 0x0b, 1, 0x1a, a0, a1, a3
    addi x0, x0, 0
    .insn r 0x0b, 1, 0x1b, a0, a1, a3
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x70707070
    beq a0, t6, L15
    li a0, 0xf
    ret
L15:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x6543210f
    .insn r 0x0b, 1, 0x18, a0, a1, a3
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 1, 0x19, a0, a1, a3
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 1, 0x1a, a0, a1, a3
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 1, 0x1b, a0, a1, a3
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 1, 0x18, a0, a1, a3
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 1, 0x19, a0, a1, a3
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 1, 0x1a, a0, a1, a3
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 1, 0x1b, a0, a1, a3
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x70707070
    beq a0, t6, L16
    li a0, 0x10
    ret
L16:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x6543210f
    .insn r 0x0b, 3, 0, a0, a1, a3
    .insn r 0x0b, 3, 0, a0, a1, a3
    .insn r 0x0b, 3, 0, a0, a1, a3
    .insn r 0x0b, 3, 0, a0, a1, a3
    .insn r 0x0b, 3, 0, a0, a1, a3
    .insn r 0x0b, 3, 0, a0, a1, a3
    .insn r 0x0b, 3, 0, a0, a1, a3
    .insn r 0x0b, 3, 0, a0, a1, a3
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0xca
    beq a0, t6, L17
    li a0, 0x11
    ret
L17:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x6543210f
    .insn r 0x0b, 3, 0, a0, a1, a3
    addi x0, x0, 0
    .insn r 0x0b, 3, 0, a0, a1, a3
    addi x0, x0, 0
    .insn r 0x0b, 3, 0, a0, a1, a3
    addi x0, x0, 0
    .insn r 0x0b, 3, 0, a0, a1, a3
    addi x0, x0, 0
    .insn r 0x0b, 3, 0, a0, a1, a3
    addi x0, x0, 0
    .insn r 0x0b, 3, 0, a0, a1, a3
    addi x0, x0, 0
    .insn r 0x0b, 3, 0, a0, a1, a3
    addi x0, x0, 0
    .insn r 0x0b, 3, 0, a0, a1, a3
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0xca
    beq a0, t6, L18
    li a0, 0x12
    ret
L18:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x6543210f
    .insn r 0x0b, 3, 0, a0, a1, a3
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 3, 0, a0, a1, a3
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 3, 0, a0, a1, a3
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 3, 0, a0, a1, a3
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 3, 0, a0, a1, a3
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 3, 0, a0, a1, a3
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 3, 0, a0, a1, a3
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 3, 0, a0, a1, a3
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0xca
    beq a0, t6, L19
    li a0, 0x13
    ret
L19:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li t0, 0x37
    .insn r 0x0b, 0, 0x3e, x0, a1, a2
    addi t0, x0, 3
    add t1, x0, x0
    .insn r 0x0b, 5, 0x6, x0, x0, x0
    .insn r 0x0b, 2, 0x31, x0, a1, x0
    .insn r 0x0b, 3, 0, x0, a1, a2
    .insn r 0x0b, 1, 0x18, x0, a1, a2
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x3
    beq t0, t6, L20
    li a0, 0x14
    ret
L20:
    li t6, 0x0
    beq t1, t6, L21
    li a0, 0x15
    ret
L21:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li t0, 0x37
    .insn r 0x0b, 0, 0x3e, x0, a1, a2
    addi x0, x0, 0
    addi t0, x0, 3
    add t1, x0, x0
    .insn r 0x0b, 5, 0x6, x0, x0, x0
    .insn r 0x0b, 2, 0x31, x0, a1, x0
    .insn r 0x0b, 3, 0, x0, a1, a2
    .insn r 0x0b, 1, 0x18, x0, a1, a2
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x3
    beq t0, t6, L22
    li a0, 0x16
    ret
L22:
    li t6, 0x0
    beq t1, t6, L23
    li a0, 0x17
    ret
L23:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li t0, 0x37
    .insn r 0x0b, 0, 0x3e, x0, a1, a2
    addi x0, x0, 0
    addi x0, x0, 0
    addi t0, x0, 3
    add t1, x0, x0
    .insn r 0x0b, 5, 0x6, x0, x0, x0
    .insn r 0x0b, 2, 0x31, x0, a1, x0
    .insn r 0x0b, 3, 0, x0, a1, a2
    .insn r 0x0b, 1, 0x18, x0, a1, a2
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x3
    beq t0, t6, L24
    li a0, 0x18
    ret
L24:
    li t6, 0x0
    beq t1, t6, L25
    li a0, 0x19
    ret
L25:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 0, 0x3e, x0, a1, a2
    addi t0, x0, 3
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x3
    beq s4, t6, L26
    li a0, 0x1a
    ret
L26:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 0, 0x3e, x0, a1, a2
    addi x0, x0, 0
    addi x0, x0, 0
    addi t0, x0, 3
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x5
    beq s4, t6, L27
    li a0, 0x1b
    ret
L27:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    .insn r 0x0b, 4, 0x4, x0, a1, x0
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x3
    beq s4, t6, L28
    li a0, 0x1c
    ret
L28:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    addi x0, x0, 0
    .insn r 0x0b, 4, 0x4, x0, a1, x0
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x5
    beq s4, t6, L29
    li a0, 0x1d
    ret
L29:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 4, 0x4, x0, a1, x0
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x5
    beq s4, t6, L30
    li a0, 0x1e
    ret
L30:
    li a0, 0x0
    addi sp, sp, 128
    ret
