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
    li t4, 0x5a5a1234
    sw t4, 8(a6)
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    addi a0, x0, 7
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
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
    li t6, 0x7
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
    addi a0, x0, 7
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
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
    li t6, 0x7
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
    addi a0, x0, 7
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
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
    li t6, 0x7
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
    addi a0, x0, 7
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
    li t6, 0x7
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
    addi a0, x0, 7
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
    li t6, 0x7
    beq a0, t6, L10
    li a0, 0xa
    ret
L10:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    lui a0, 0x12345
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L11
    li a0, 0xb
    ret
L11:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x12345000
    beq a0, t6, L12
    li a0, 0xc
    ret
L12:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    addi x0, x0, 0
    lui a0, 0x12345
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L13
    li a0, 0xd
    ret
L13:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x12345000
    beq a0, t6, L14
    li a0, 0xe
    ret
L14:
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
    lui a0, 0x12345
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L15
    li a0, 0xf
    ret
L15:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x12345000
    beq a0, t6, L16
    li a0, 0x10
    ret
L16:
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
    lui a0, 0x12345
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L17
    li a0, 0x11
    ret
L17:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x12345000
    beq a0, t6, L18
    li a0, 0x12
    ret
L18:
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
    lui a0, 0x12345
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x7
    beq s4, t6, L19
    li a0, 0x13
    ret
L19:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x12345000
    beq a0, t6, L20
    li a0, 0x14
    ret
L20:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    lw a0, 8(a6)
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L21
    li a0, 0x15
    ret
L21:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x5a5a1234
    beq a0, t6, L22
    li a0, 0x16
    ret
L22:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    addi x0, x0, 0
    lw a0, 8(a6)
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L23
    li a0, 0x17
    ret
L23:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x5a5a1234
    beq a0, t6, L24
    li a0, 0x18
    ret
L24:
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
    lw a0, 8(a6)
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L25
    li a0, 0x19
    ret
L25:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x5a5a1234
    beq a0, t6, L26
    li a0, 0x1a
    ret
L26:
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
    lw a0, 8(a6)
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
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
    li t6, 0x5a5a1234
    beq a0, t6, L28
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
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    lw a0, 8(a6)
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x7
    beq s4, t6, L29
    li a0, 0x1d
    ret
L29:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x5a5a1234
    beq a0, t6, L30
    li a0, 0x1e
    ret
L30:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    add a0, a1, a2
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L31
    li a0, 0x1f
    ret
L31:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x369d257b
    beq a0, t6, L32
    li a0, 0x20
    ret
L32:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    addi x0, x0, 0
    add a0, a1, a2
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L33
    li a0, 0x21
    ret
L33:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x369d257b
    beq a0, t6, L34
    li a0, 0x22
    ret
L34:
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
    add a0, a1, a2
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L35
    li a0, 0x23
    ret
L35:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x369d257b
    beq a0, t6, L36
    li a0, 0x24
    ret
L36:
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
    add a0, a1, a2
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L37
    li a0, 0x25
    ret
L37:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x369d257b
    beq a0, t6, L38
    li a0, 0x26
    ret
L38:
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
    add a0, a1, a2
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x7
    beq s4, t6, L39
    li a0, 0x27
    ret
L39:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x369d257b
    beq a0, t6, L40
    li a0, 0x28
    ret
L40:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    jal a0, L41
L41:
    auipc t4, 0
    sub t4, t4, a0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x0
    beq t4, t6, L42
    li a0, 0x29
    ret
L42:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    addi x0, x0, 0
    jal a0, L43
L43:
    auipc t4, 0
    sub t4, t4, a0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x0
    beq t4, t6, L44
    li a0, 0x2a
    ret
L44:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    addi x0, x0, 0
    addi x0, x0, 0
    jal a0, L45
L45:
    auipc t4, 0
    sub t4, t4, a0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x0
    beq t4, t6, L46
    li a0, 0x2b
    ret
L46:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    jal a0, L47
L47:
    auipc t4, 0
    sub t4, t4, a0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x0
    beq t4, t6, L48
    li a0, 0x2c
    ret
L48:
    li a0, 0x0
    addi sp, sp, 128
    ret
