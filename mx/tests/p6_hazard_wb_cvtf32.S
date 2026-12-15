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
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi t0, x0, 9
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
    li t6, 0x40c00000
    beq a0, t6, L2
    li a0, 0x2
    ret
L2:
    li t6, 0x9
    beq t0, t6, L3
    li a0, 0x3
    ret
L3:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    addi t0, x0, 9
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x5
    beq s4, t6, L4
    li a0, 0x4
    ret
L4:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40c00000
    beq a0, t6, L5
    li a0, 0x5
    ret
L5:
    li t6, 0x9
    beq t0, t6, L6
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
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    addi x0, x0, 0
    addi t0, x0, 9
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
    li t6, 0x40c00000
    beq a0, t6, L8
    li a0, 0x8
    ret
L8:
    li t6, 0x9
    beq t0, t6, L9
    li a0, 0x9
    ret
L9:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi t0, x0, 9
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L10
    li a0, 0xa
    ret
L10:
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
    li a0, 0xb
    ret
L11:
    li t6, 0x9
    beq t0, t6, L12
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
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi t0, x0, 9
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x7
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
    li t6, 0x40c00000
    beq a0, t6, L14
    li a0, 0xe
    ret
L14:
    li t6, 0x9
    beq t0, t6, L15
    li a0, 0xf
    ret
L15:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    lui t0, 0x7
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x3
    beq s4, t6, L16
    li a0, 0x10
    ret
L16:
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
    li a0, 0x11
    ret
L17:
    li t6, 0x7000
    beq t0, t6, L18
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
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    lui t0, 0x7
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x5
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
    li t6, 0x40c00000
    beq a0, t6, L20
    li a0, 0x14
    ret
L20:
    li t6, 0x7000
    beq t0, t6, L21
    li a0, 0x15
    ret
L21:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    addi x0, x0, 0
    lui t0, 0x7
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L22
    li a0, 0x16
    ret
L22:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40c00000
    beq a0, t6, L23
    li a0, 0x17
    ret
L23:
    li t6, 0x7000
    beq t0, t6, L24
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
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    lui t0, 0x7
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
    li t6, 0x40c00000
    beq a0, t6, L26
    li a0, 0x1a
    ret
L26:
    li t6, 0x7000
    beq t0, t6, L27
    li a0, 0x1b
    ret
L27:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    lui t0, 0x7
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x7
    beq s4, t6, L28
    li a0, 0x1c
    ret
L28:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40c00000
    beq a0, t6, L29
    li a0, 0x1d
    ret
L29:
    li t6, 0x7000
    beq t0, t6, L30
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
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    lw t0, 8(a6)
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x3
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
    li t6, 0x40c00000
    beq a0, t6, L32
    li a0, 0x20
    ret
L32:
    li t6, 0x5a5a1234
    beq t0, t6, L33
    li a0, 0x21
    ret
L33:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    lw t0, 8(a6)
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x5
    beq s4, t6, L34
    li a0, 0x22
    ret
L34:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40c00000
    beq a0, t6, L35
    li a0, 0x23
    ret
L35:
    li t6, 0x5a5a1234
    beq t0, t6, L36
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
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    addi x0, x0, 0
    lw t0, 8(a6)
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
    li t6, 0x40c00000
    beq a0, t6, L38
    li a0, 0x26
    ret
L38:
    li t6, 0x5a5a1234
    beq t0, t6, L39
    li a0, 0x27
    ret
L39:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    lw t0, 8(a6)
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L40
    li a0, 0x28
    ret
L40:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40c00000
    beq a0, t6, L41
    li a0, 0x29
    ret
L41:
    li t6, 0x5a5a1234
    beq t0, t6, L42
    li a0, 0x2a
    ret
L42:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    lw t0, 8(a6)
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x7
    beq s4, t6, L43
    li a0, 0x2b
    ret
L43:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40c00000
    beq a0, t6, L44
    li a0, 0x2c
    ret
L44:
    li t6, 0x5a5a1234
    beq t0, t6, L45
    li a0, 0x2d
    ret
L45:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    add t0, a1, a2
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x3
    beq s4, t6, L46
    li a0, 0x2e
    ret
L46:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40c00000
    beq a0, t6, L47
    li a0, 0x2f
    ret
L47:
    li t6, 0x369d257b
    beq t0, t6, L48
    li a0, 0x30
    ret
L48:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    add t0, a1, a2
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x5
    beq s4, t6, L49
    li a0, 0x31
    ret
L49:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40c00000
    beq a0, t6, L50
    li a0, 0x32
    ret
L50:
    li t6, 0x369d257b
    beq t0, t6, L51
    li a0, 0x33
    ret
L51:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    addi x0, x0, 0
    add t0, a1, a2
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L52
    li a0, 0x34
    ret
L52:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40c00000
    beq a0, t6, L53
    li a0, 0x35
    ret
L53:
    li t6, 0x369d257b
    beq t0, t6, L54
    li a0, 0x36
    ret
L54:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    add t0, a1, a2
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L55
    li a0, 0x37
    ret
L55:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40c00000
    beq a0, t6, L56
    li a0, 0x38
    ret
L56:
    li t6, 0x369d257b
    beq t0, t6, L57
    li a0, 0x39
    ret
L57:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    add t0, a1, a2
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x7
    beq s4, t6, L58
    li a0, 0x3a
    ret
L58:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40c00000
    beq a0, t6, L59
    li a0, 0x3b
    ret
L59:
    li t6, 0x369d257b
    beq t0, t6, L60
    li a0, 0x3c
    ret
L60:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    .insn r 0x0b, 5, 0x6, t0, x0, x0
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x3
    beq s4, t6, L61
    li a0, 0x3d
    ret
L61:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40c00000
    beq a0, t6, L62
    li a0, 0x3e
    ret
L62:
    li t6, 0x7f
    beq t0, t6, L63
    li a0, 0x3f
    ret
L63:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    .insn r 0x0b, 5, 0x6, t0, x0, x0
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x5
    beq s4, t6, L64
    li a0, 0x40
    ret
L64:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40c00000
    beq a0, t6, L65
    li a0, 0x41
    ret
L65:
    li t6, 0x7f
    beq t0, t6, L66
    li a0, 0x42
    ret
L66:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 5, 0x6, t0, x0, x0
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x5
    beq s4, t6, L67
    li a0, 0x43
    ret
L67:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40c00000
    beq a0, t6, L68
    li a0, 0x44
    ret
L68:
    li t6, 0x7f
    beq t0, t6, L69
    li a0, 0x45
    ret
L69:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 5, 0x6, t0, x0, x0
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L70
    li a0, 0x46
    ret
L70:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40c00000
    beq a0, t6, L71
    li a0, 0x47
    ret
L71:
    li t6, 0x7f
    beq t0, t6, L72
    li a0, 0x48
    ret
L72:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 5, 0x6, t0, x0, x0
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x7
    beq s4, t6, L73
    li a0, 0x49
    ret
L73:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40c00000
    beq a0, t6, L74
    li a0, 0x4a
    ret
L74:
    li t6, 0x7f
    beq t0, t6, L75
    li a0, 0x4b
    ret
L75:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li t0, 0x0
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    jal t0, L76
L76:
    auipc t4, 0
    sub t4, t4, t0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x0
    beq t4, t6, L77
    li a0, 0x4c
    ret
L77:
    li t6, 0x40c00000
    beq a0, t6, L78
    li a0, 0x4d
    ret
L78:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li t0, 0x0
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    jal t0, L79
L79:
    auipc t4, 0
    sub t4, t4, t0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x0
    beq t4, t6, L80
    li a0, 0x4e
    ret
L80:
    li t6, 0x40c00000
    beq a0, t6, L81
    li a0, 0x4f
    ret
L81:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li t0, 0x0
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    addi x0, x0, 0
    jal t0, L82
L82:
    auipc t4, 0
    sub t4, t4, t0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x0
    beq t4, t6, L83
    li a0, 0x50
    ret
L83:
    li t6, 0x40c00000
    beq a0, t6, L84
    li a0, 0x51
    ret
L84:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li t0, 0x0
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    jal t0, L85
L85:
    auipc t4, 0
    sub t4, t4, t0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x0
    beq t4, t6, L86
    li a0, 0x52
    ret
L86:
    li t6, 0x40c00000
    beq a0, t6, L87
    li a0, 0x53
    ret
L87:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    addi x0, x0, 0
    sw a1, 12(a6)
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x5
    beq s4, t6, L88
    li a0, 0x54
    ret
L88:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40c00000
    beq a0, t6, L89
    li a0, 0x55
    ret
L89:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    addi x0, x0, 0
    beq a1, a2, 1f
1:
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x5
    beq s4, t6, L90
    li a0, 0x56
    ret
L90:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40c00000
    beq a0, t6, L91
    li a0, 0x57
    ret
L91:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, a1, 5
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x5
    beq s4, t6, L92
    li a0, 0x58
    ret
L92:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40c00000
    beq a0, t6, L93
    li a0, 0x59
    ret
L93:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    addi x0, x0, 0
    addi x0, x0, 0
    .insn r 0x0b, 6, 0x3, x0, a1, x0
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x5
    beq s4, t6, L94
    li a0, 0x5a
    ret
L94:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40c00000
    beq a0, t6, L95
    li a0, 0x5b
    ret
L95:
    li t0, 0x7f
    .insn r 0x0b, 6, 0x3, x0, t0, x0
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    .insn r 0x0b, 2, 0x32, t0, a1, x0
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x3
    beq s4, t6, L96
    li a0, 0x5c
    ret
L96:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40500000
    beq a0, t6, L97
    li a0, 0x5d
    ret
L97:
    li t6, 0x40c00000
    beq t0, t6, L98
    li a0, 0x5e
    ret
L98:
    li a0, 0x3f800000
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x3f800000
    li t0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    addi x0, x0, 0
    .insn r 0x0b, 2, 0x32, t0, a1, x0
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x5
    beq s4, t6, L99
    li a0, 0x5f
    ret
L99:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40500000
    beq a0, t6, L100
    li a0, 0x60
    ret
L100:
    li t6, 0x40c00000
    beq t0, t6, L101
    li a0, 0x61
    ret
L101:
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
    .insn r 0x0b, 2, 0x32, t0, a1, x0
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x5
    beq s4, t6, L102
    li a0, 0x62
    ret
L102:
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    addi x0, x0, 0
    li t6, 0x40500000
    beq a0, t6, L103
    li a0, 0x63
    ret
L103:
    li t6, 0x40c00000
    beq t0, t6, L104
    li a0, 0x64
    ret
L104:
    li a0, 0x0
    addi sp, sp, 128
    ret
