    .text
    .globl main
main:
    addi sp, sp, -128
    mv a6, sp
    mv s5, sp
    mv s6, ra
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
    sw x0, 64(a6)
    sw x0, 68(a6)
    sw x0, 72(a6)
    sw x0, 76(a6)
    sw x0, 80(a6)
    sw x0, 84(a6)
    sw x0, 88(a6)
    sw x0, 92(a6)
    sw x0, 96(a6)
    sw x0, 100(a6)
    sw x0, 104(a6)
    sw x0, 108(a6)
    sw x0, 112(a6)
    sw x0, 116(a6)
    sw x0, 120(a6)
    sw x0, 124(a6)
    li t0, 0x21
    .insn r 0x0b, 6, 0x0, x0, t0, x0
    li t0, 0x21
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    li t0, 0x21
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    li t0, 0x21
    .insn r 0x0b, 6, 0x3, x0, t0, x0
    li t0, 0x21
    .insn r 0x0b, 6, 0x4, x0, t0, x0
    li t0, 0x21
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    li t0, 0x21
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    li t0, 0x21
    .insn r 0x0b, 6, 0x7, x0, t0, x0
    li t4, 0x44332211
    sw t4, 0(a6)
    li t4, 0x88776655
    sw t4, 4(a6)
    .insn i 0x2b, 4, x1, a6, 0
    .insn r 0x0b, 5, 0x1, a0, x0, x0
    li t6, 0x11
    beq a0, t6, L1
    li a0, 0x1
    ret
L1:
    .insn i 0x2b, 4, x4, a6, 1
    .insn r 0x0b, 5, 0x4, a0, x0, x0
    li t6, 0x22
    beq a0, t6, L2
    li a0, 0x2
    ret
L2:
    .insn i 0x2b, 4, x7, a6, 2
    .insn r 0x0b, 5, 0x7, a0, x0, x0
    li t6, 0x33
    beq a0, t6, L3
    li a0, 0x3
    ret
L3:
    .insn i 0x2b, 4, x2, a6, 3
    .insn r 0x0b, 5, 0x2, a0, x0, x0
    li t6, 0x44
    beq a0, t6, L4
    li a0, 0x4
    ret
L4:
    .insn i 0x2b, 4, x5, a6, 4
    .insn r 0x0b, 5, 0x5, a0, x0, x0
    li t6, 0x55
    beq a0, t6, L5
    li a0, 0x5
    ret
L5:
    .insn i 0x2b, 4, x0, a6, 5
    .insn r 0x0b, 5, 0x0, a0, x0, x0
    li t6, 0x66
    beq a0, t6, L6
    li a0, 0x6
    ret
L6:
    .insn i 0x2b, 4, x3, a6, 6
    .insn r 0x0b, 5, 0x3, a0, x0, x0
    li t6, 0x77
    beq a0, t6, L7
    li a0, 0x7
    ret
L7:
    .insn i 0x2b, 4, x6, a6, 7
    .insn r 0x0b, 5, 0x6, a0, x0, x0
    li t6, 0x88
    beq a0, t6, L8
    li a0, 0x8
    ret
L8:
    addi a7, a6, 8
    .insn i 0x2b, 4, x4, a7, -5
    .insn r 0x0b, 5, 0x4, a0, x0, x0
    li t6, 0x44
    beq a0, t6, L9
    li a0, 0x9
    ret
L9:
    li t4, 0x80
    sb t4, 8(a6)
    .insn i 0x2b, 4, x1, a6, 8
    .insn r 0x0b, 5, 0x1, a0, x0, x0
    li t6, 0x80
    beq a0, t6, L10
    li a0, 0xa
    ret
L10:
    li t4, 0xff
    sb t4, 9(a6)
    .insn i 0x2b, 4, x2, a6, 9
    .insn r 0x0b, 5, 0x2, a0, x0, x0
    li t6, 0xff
    beq a0, t6, L11
    li a0, 0xb
    ret
L11:
    li t4, 0x0
    sb t4, 10(a6)
    .insn i 0x2b, 4, x3, a6, 10
    .insn r 0x0b, 5, 0x3, a0, x0, x0
    li t6, 0x0
    beq a0, t6, L12
    li a0, 0xc
    ret
L12:
    li t4, 0x7f
    sb t4, 11(a6)
    .insn i 0x2b, 4, x4, a6, 11
    .insn r 0x0b, 5, 0x4, a0, x0, x0
    li t6, 0x7f
    beq a0, t6, L13
    li a0, 0xd
    ret
L13:
    li t4, 0xffffffff
    sw t4, 16(a6)
    li t0, 0xa7
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn s 0x2b, 0, x5, 16(a6)
    lw a3, 16(a6)
    li t6, 0xffffffa7
    beq a3, t6, L14
    li a0, 0xe
    ret
L14:
    li t4, 0xffffffff
    sw t4, 16(a6)
    li t0, 0x1
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn s 0x2b, 0, x5, 17(a6)
    lw a3, 16(a6)
    li t6, 0xffff01ff
    beq a3, t6, L15
    li a0, 0xf
    ret
L15:
    li t4, 0xffffffff
    sw t4, 16(a6)
    li t0, 0x80
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn s 0x2b, 0, x5, 18(a6)
    lw a3, 16(a6)
    li t6, 0xff80ffff
    beq a3, t6, L16
    li a0, 0x10
    ret
L16:
    li t4, 0xffffffff
    sw t4, 16(a6)
    li t0, 0xff
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn s 0x2b, 0, x5, 19(a6)
    lw a3, 16(a6)
    li t6, 0xffffffff
    beq a3, t6, L17
    li a0, 0x11
    ret
L17:
    li t0, 0x12
    .insn r 0x0b, 6, 0x0, x0, t0, x0
    li t0, 0x34
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    li t0, 0x56
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    li t0, 0x9a
    .insn r 0x0b, 6, 0x3, x0, t0, x0
    .insn s 0x2b, 0, x0, 60(a6)
    .insn s 0x2b, 0, x1, 61(a6)
    .insn s 0x2b, 0, x2, 62(a6)
    .insn s 0x2b, 0, x3, 63(a6)
    lw a3, 60(a6)
    li t6, 0x9a563412
    beq a3, t6, L18
    li a0, 0x12
    ret
L18:
    li t0, 0x21
    .insn r 0x0b, 6, 0x0, x0, t0, x0
    li t0, 0x21
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    li t0, 0x21
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    li t0, 0x21
    .insn r 0x0b, 6, 0x3, x0, t0, x0
    li t0, 0x21
    .insn r 0x0b, 6, 0x4, x0, t0, x0
    li t0, 0x21
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    li t0, 0x21
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    li t0, 0x21
    .insn r 0x0b, 6, 0x7, x0, t0, x0
    li t4, 0x7c
    sb t4, 40(a6)
    li t4, 0x82
    sb t4, 41(a6)
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x3f800000
    .insn i 0x2b, 4, x1, a6, 40
    .insn i 0x2b, 4, x2, a6, 41
    .insn r 0x0b, 0, 0x11, a0, a1, a2
    li t6, 0x40500000
    beq a0, t6, L19
    li a0, 0x13
    ret
L19:
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x3f800000
    .insn i 0x2b, 4, x1, a6, 41
    .insn r 0x0b, 2, 0xb, a0, a1, x0
    li t6, 0x42000000
    beq a0, t6, L20
    li a0, 0x14
    ret
L20:
    sub t6, sp, s5
    li t6, 0x0
    beq t6, t6, L21
    li a0, 0x15
    ret
L21:
    sub t6, ra, s6
    li t6, 0x0
    beq t6, t6, L22
    li a0, 0x16
    ret
L22:
    li t4, 0x64
    sb t4, 32(a6)
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn i 0x2b, 4, x5, a6, 32
    .insn r 0x0b, 0, 0x35, a0, a1, a2
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L23
    li a0, 0x17
    ret
L23:
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn i 0x2b, 4, x5, a6, 32
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x35, a0, a1, a2
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L24
    li a0, 0x18
    ret
L24:
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn i 0x2b, 4, x5, a6, 32
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x35, a0, a1, a2
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L25
    li a0, 0x19
    ret
L25:
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn i 0x2b, 4, x5, a6, 32
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x35, a0, a1, a2
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L26
    li a0, 0x1a
    ret
L26:
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn i 0x2b, 4, x5, a6, 32
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x3
    beq s4, t6, L27
    li a0, 0x1b
    ret
L27:
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn i 0x2b, 4, x5, a6, 32
    .insn s 0x2b, 0, x5, 24(a6)
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L28
    li a0, 0x1c
    ret
L28:
    lbu a0, 24(a6)
    li t6, 0x64
    beq a0, t6, L29
    li a0, 0x1d
    ret
L29:
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn i 0x2b, 4, x5, a6, 32
    .insn s 0x2b, 0, x6, 25(a6)
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x3
    beq s4, t6, L30
    li a0, 0x1e
    ret
L30:
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn s 0x2b, 0, x5, 26(a6)
    .insn s 0x2b, 0, x5, 27(a6)
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x3
    beq s4, t6, L31
    li a0, 0x1f
    ret
L31:
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn i 0x2b, 4, x5, a6, 32
    .insn i 0x2b, 4, x5, a6, 32
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x3
    beq s4, t6, L32
    li a0, 0x20
    ret
L32:
    li t0, 0x3d
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn i 0x2b, 4, x5, a6, 32
    .insn s 0x2b, 0, x5, 28(a6)
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L33
    li a0, 0x21
    ret
L33:
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn i 0x2b, 4, x5, a6, 32
    add a3, t0, t0
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x3
    beq s4, t6, L34
    li a0, 0x22
    ret
L34:
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn i 0x2b, 4, x6, a6, 32
    add a3, t1, t1
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x3
    beq s4, t6, L35
    li a0, 0x23
    ret
L35:
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn i 0x2b, 4, x7, a6, 32
    add a3, t2, t2
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x3
    beq s4, t6, L36
    li a0, 0x24
    ret
L36:
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn i 0x2b, 4, x3, a6, 32
    add a3, gp, gp
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x3
    beq s4, t6, L37
    li a0, 0x25
    ret
L37:
    li t0, 0x5a
    .insn r 0x0b, 4, 0x4, x0, t0, x0
    .insn s 0x2b, 0, x4, 29(a6)
    lbu a0, 29(a6)
    li t6, 0x58
    beq a0, t6, L38
    li a0, 0x26
    ret
L38:
    li t0, 0x4d
    .insn r 0x0b, 6, 0x3, x0, t0, x0
    .insn s 0x2b, 0, x3, 30(a6)
    lbu a0, 30(a6)
    li t6, 0x4d
    beq a0, t6, L39
    li a0, 0x27
    ret
L39:
    li t0, 0xc9
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn s 0x2b, 0, x1, 64(a6)
    lbu a0, 64(a6)
    li t6, 0xc9
    beq a0, t6, L40
    li a0, 0x28
    ret
L40:
    .insn s 0x2b, 0, x1, 68(a6)
    lw a0, 68(a6)
    li t6, 0xc9
    beq a0, t6, L41
    li a0, 0x29
    ret
L41:
    li t4, 0x5a
    sb t4, 4(a6)
    li t4, 0x6b
    sb t4, 5(a6)
    addi a7, a6, 4
    .insn i 0x2b, 4, x2, a7, 1
    .insn r 0x0b, 5, 0x2, a0, x0, x0
    li t6, 0x6b
    beq a0, t6, L42
    li a0, 0x2a
    ret
L42:
    li t0, 0x8d
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    addi a7, a6, 72
    .insn s 0x2b, 0, x6, 1(a7)
    lbu a0, 73(a6)
    li t6, 0x8d
    beq a0, t6, L43
    li a0, 0x2b
    ret
L43:
    addi a7, a6, 4
    addi x28, x28, 1
    .insn i 0x2b, 4, x2, a7, 1
    .insn r 0x0b, 5, 0x2, a0, x0, x0
    li t6, 0x6b
    beq a0, t6, L44
    li a0, 0x2c
    ret
L44:
    li t0, 0x8e
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    addi a7, a6, 72
    addi x28, x28, 1
    .insn s 0x2b, 0, x6, 2(a7)
    lbu a0, 74(a6)
    li t6, 0x8e
    beq a0, t6, L45
    li a0, 0x2d
    ret
L45:
    addi a7, a6, 4
    addi x28, x28, 1
    addi x28, x28, 1
    .insn i 0x2b, 4, x2, a7, 1
    .insn r 0x0b, 5, 0x2, a0, x0, x0
    li t6, 0x6b
    beq a0, t6, L46
    li a0, 0x2e
    ret
L46:
    li t0, 0x8f
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    addi a7, a6, 72
    addi x28, x28, 1
    addi x28, x28, 1
    .insn s 0x2b, 0, x6, 3(a7)
    lbu a0, 75(a6)
    li t6, 0x8f
    beq a0, t6, L47
    li a0, 0x2f
    ret
L47:
    sw a6, 56(a6)
    lw a7, 56(a6)
    .insn i 0x2b, 4, x3, a7, 4
    .insn r 0x0b, 5, 0x3, a0, x0, x0
    li t6, 0x5a
    beq a0, t6, L48
    li a0, 0x30
    ret
L48:
    li t0, 0x96
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    lw a7, 56(a6)
    .insn s 0x2b, 0, x6, 76(a7)
    lbu a0, 76(a6)
    li t6, 0x96
    beq a0, t6, L49
    li a0, 0x31
    ret
L49:
    li t0, 0x42
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    addi t0, x0, 0x55
    .insn s 0x2b, 0, x5, 80(a6)
    lbu a0, 80(a6)
    li t6, 0x42
    beq a0, t6, L50
    li a0, 0x32
    ret
L50:
    sw t0, 84(a6)
    lw t0, 84(a6)
    .insn s 0x2b, 0, x5, 81(a6)
    lbu a0, 81(a6)
    li t6, 0x42
    beq a0, t6, L51
    li a0, 0x33
    ret
L51:
    .insn r 0x0b, 5, 0x5, a0, x0, x0
    li t6, 0x42
    beq a0, t6, L52
    li a0, 0x34
    ret
L52:
    li t4, 0x42
    sb t4, 48(a6)
    li t0, 0x4d
    .insn r 0x0b, 6, 0x3, x0, t0, x0
    beq x0, x0, L53
    .insn i 0x2b, 4, x3, a6, 48
    .insn s 0x2b, 0, x3, 49(a6)
L53:
    .insn r 0x0b, 5, 0x3, a4, x0, x0
    li t6, 0x4d
    beq a4, t6, L54
    li a0, 0x35
    ret
L54:
    lbu a0, 49(a6)
    li t6, 0x0
    beq a0, t6, L55
    li a0, 0x36
    ret
L55:
    li t4, 0x21
    sb t4, 52(a6)
    li a3, 0x2222
    li a0, 0x1111
    li a1, 0x23456789
    li a2, 0x1357bdf2
    .insn i 0x2b, 4, x5, a6, 52
    beq x0, x0, L56
    .insn r 0x0b, 0, 0x2d, a0, a1, a2
    li a3, 0x3e7
L56:
    .insn r 0x0b, 5, 0x5, a4, x0, x0
    li t6, 0x21
    beq a4, t6, L57
    li a0, 0x37
    ret
L57:
    li t6, 0x1111
    beq a0, t6, L58
    li a0, 0x38
    ret
L58:
    li t6, 0x2222
    beq a3, t6, L59
    li a0, 0x39
    ret
L59:
    li t0, 0x9
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn i 0x2b, 4, x5, a6, 52
    addi x28, x28, 1
    beq x0, x0, L60
    .insn r 0x0b, 0, 0x2d, a0, a1, a2
    li a3, 0x3e7
L60:
    .insn r 0x0b, 5, 0x5, a4, x0, x0
    li t6, 0x21
    beq a4, t6, L61
    li a0, 0x3a
    ret
L61:
    li t6, 0x1111
    beq a0, t6, L62
    li a0, 0x3b
    ret
L62:
    li t6, 0x2222
    beq a3, t6, L63
    li a0, 0x3c
    ret
L63:
    li t0, 0x9
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    beq x0, x0, L64
    .word 0x0000F02B
    .word 0x0000F02B
L64:
    li t4, 0x37
    sb t4, 33(a6)
    li t0, 0xc8
    .insn i 0x2b, 4, x6, a6, 33
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    .insn r 0x0b, 5, 0x6, a0, x0, x0
    li t6, 0xc8
    beq a0, t6, L65
    li a0, 0x3d
    ret
L65:
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    .insn i 0x2b, 4, x6, a6, 33
    .insn r 0x0b, 5, 0x6, a0, x0, x0
    li t6, 0x37
    beq a0, t6, L66
    li a0, 0x3e
    ret
L66:
    .insn i 0x2b, 4, x7, a6, 4
    lw a3, 8(a6)
    li t6, 0x7f00ff80
    beq a3, t6, L67
    li a0, 0x3f
    ret
L67:
    li a0, 0x0
    addi sp, sp, 128
    ret
