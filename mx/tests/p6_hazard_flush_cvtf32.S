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
    li t0, 0x4d2
    beq x0, x0, L1
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi t0, t0, 1
L1:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x3f800000
    beq a0, t6, L2
    li a0, 0x1
    ret
L2:
    li t6, 0x4d2
    beq t0, t6, L3
    li a0, 0x2
    ret
L3:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li t0, 0x4d2
    beq x0, x0, L4
    addi t0, t0, 1
    .insn r 0x0b, 2, 0x32, a0, a1, x0
L4:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x3f800000
    beq a0, t6, L5
    li a0, 0x3
    ret
L5:
    li t6, 0x4d2
    beq t0, t6, L6
    li a0, 0x4
    ret
L6:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li t1, 0x0
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    beq x0, x0, L7
    addi t1, t1, 100
    addi t1, t1, 100
L7:
    addi t1, t1, 1
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40c00000
    beq a0, t6, L8
    li a0, 0x5
    ret
L8:
    li t6, 0x1
    beq t1, t6, L9
    li a0, 0x6
    ret
L9:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li t1, 0x0
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    beq x0, x0, L10
    addi t1, t1, 100
    addi t1, t1, 100
L10:
    addi t1, t1, 1
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40c00000
    beq a0, t6, L11
    li a0, 0x7
    ret
L11:
    li t6, 0x1
    beq t1, t6, L12
    li a0, 0x8
    ret
L12:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li t1, 0x0
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    addi x0, x0, 0
    beq x0, x0, L13
    addi t1, t1, 100
    addi t1, t1, 100
L13:
    addi t1, t1, 1
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40c00000
    beq a0, t6, L14
    li a0, 0x9
    ret
L14:
    li t6, 0x1
    beq t1, t6, L15
    li a0, 0xa
    ret
L15:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li t1, 0x0
    li t0, 0x4d
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    beq x0, x0, L16
    addi t0, a0, 1
    addi t1, t1, 100
L16:
    addi t1, t1, 1
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40c00000
    beq a0, t6, L17
    li a0, 0xb
    ret
L17:
    li t6, 0x4d
    beq t0, t6, L18
    li a0, 0xc
    ret
L18:
    li t6, 0x1
    beq t1, t6, L19
    li a0, 0xd
    ret
L19:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li t1, 0x0
    li t0, 0x4d
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    beq x0, x0, L20
    addi t0, a0, 1
    addi t1, t1, 100
L20:
    addi t1, t1, 1
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40c00000
    beq a0, t6, L21
    li a0, 0xe
    ret
L21:
    li t6, 0x4d
    beq t0, t6, L22
    li a0, 0xf
    ret
L22:
    li t6, 0x1
    beq t1, t6, L23
    li a0, 0x10
    ret
L23:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li t1, 0x0
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    bne a0, a0, L24
    addi t1, t1, 5
L24:
    addi t1, t1, 1
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x6
    beq t1, t6, L25
    li a0, 0x11
    ret
L25:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li t1, 0x0
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    beq a0, a0, L26
    addi t1, t1, 5
L26:
    addi t1, t1, 1
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x1
    beq t1, t6, L27
    li a0, 0x12
    ret
L27:
    li t4, 0x1357bdf2
    sw t4, 16(a6)
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    lw t2, 16(a6)
    add t0, t2, x0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40c00000
    beq a0, t6, L28
    li a0, 0x13
    ret
L28:
    li t6, 0x1357bdf2
    beq t0, t6, L29
    li a0, 0x14
    ret
L29:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    lw a2, 16(a6)
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40c00000
    beq a0, t6, L30
    li a0, 0x15
    ret
L30:
    li a0, 0x0
    addi sp, sp, 128
    ret
