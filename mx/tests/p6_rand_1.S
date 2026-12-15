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
    li a0, 0x2265b1f5
    li a1, 0x91b7584a
    li a2, 0xd8f16adf
    li a3, 0xcd613e30
    li a4, 0xc386bbc4
    li a5, 0x1027c4d1
    li t0, 0x414c343c
    li t1, 0x1e2feb89
    li t2, 0x7ed4d57b
    li t4, 0xc2ce6f44
    sw t4, 0(a6)
    li t4, 0x7311d8a3
    sw t4, 4(a6)
    li t4, 0x78e51061
    sw t4, 8(a6)
    li t4, 0xa6cecc1b
    sw t4, 12(a6)
    addi t0, a0, -1
    .insn r 0x0b, 5, 0x7, a0, x0, x0
    .insn r 0x0b, 2, 0x31, t1, x0, x0
    add t2, a0, t0
    .insn r 0x0b, 4, 0x7, x0, a0, x0
    lw t0, 4(a6)
    .insn r 0x0b, 0, 0x3e, a5, a4, a0
    jal a1, L1
L1:
    auipc t4, 0
    sub t4, t4, a1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L2
    li a0, 0x1
    ret
L2:
    li a1, 0xfe175330
    addi a1, t2, 8
    .insn r 0x0b, 1, 0x1f, t0, a4, a4
    beq t2, t0, L3
    addi a3, t0, 70
    add t2, a5, a1
L3:
    sw a2, 12(a6)
    .insn r 0x0b, 2, 0x3c, t0, a0, x0
    bne x0, x0, L4
    add t1, a3, a0
    .insn r 0x0b, 5, 0x7, t2, x0, x0
    addi t1, a5, 47
L4:
    .insn r 0x0b, 1, 0x19, t2, x0, a0
    .insn r 0x0b, 0, 0x3e, a4, a0, t1
    .insn r 0x0b, 4, 0x6, x0, t0, x0
    beq t0, a5, L5
    .insn r 0x0b, 0, 0x2d, a1, t1, x0
    .insn r 0x0b, 0, 0x3d, t2, x0, a2
    .insn r 0x0b, 5, 0x5, t2, x0, x0
L5:
    beq a1, a1, L6
    add t2, a3, a4
    add a5, a5, a4
L6:
    add t1, a2, a4
    addi a1, t1, 21
    lui a1, 0x6bc15
    addi t2, t2, -47
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t0, t6, L7
    li a0, 0x2
    ret
L7:
    li t6, 0xff11d8e9
    beq a3, t6, L8
    li a0, 0x3
    ret
L8:
    add a5, t1, t2
    .insn r 0x0b, 0, 0x3d, t1, t2, t1
    lw x0, 8(a6)
    lw a0, 4(a6)
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x7311d8a3
    beq a0, t6, L9
    li a0, 0x4
    ret
L9:
    add a0, a2, t0
    add t2, a0, x0
    bne x0, t1, L10
    .insn r 0x0b, 0, 0x2e, a1, t0, a3
    addi a4, x0, -51
    sw t0, 8(a6)
L10:
    add a3, a4, a0
    .insn r 0x0b, 3, 0, x0, a2, a5
    addi a3, t0, 40
    .insn r 0x0b, 1, 0x14, t2, t1, t2
    add a5, a2, t2
    .insn r 0x0b, 2, 0x35, t1, a4, x0
    addi t0, a2, 48
    add a1, t0, a1
    .insn r 0x0b, 6, 0x5, x0, a2, x0
    .insn r 0x0b, 0, 0x2f, a3, a1, x0
    .insn r 0x0b, 4, 0x6, x0, a5, x0
    .insn r 0x0b, 1, 0x16, a5, a4, a1
    .insn r 0x0b, 0, 0x2d, a2, t0, a1
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    add t1, a2, a1
    .insn r 0x0b, 4, 0x6, x0, t2, x0
    .insn r 0x0b, 2, 0x3b, a1, a1, x0
    add a0, x0, a5
    lui a2, 0x106ee
    jal x0, L11
L11:
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xbec00000
    beq a1, t6, L12
    li a0, 0x5
    ret
L12:
    .insn r 0x0b, 0, 0x2e, t2, t1, a5
    lui t1, 0x5c475
    addi a5, a1, 66
    lui t1, 0x63f66
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xb108d5d9
    beq a0, t6, L13
    li a0, 0x6
    ret
L13:
    .insn r 0x0b, 5, 0x6, x0, x0, x0
    add x0, x0, a1
    add t1, t0, a1
    .insn r 0x0b, 3, 0, a2, a0, a0
    .insn r 0x0b, 5, 0x6, t0, x0, x0
    beq x0, x0, L14
    sw a2, 4(a6)
L14:
    .insn r 0x0b, 6, 0x6, x0, a5, x0
    sw x0, 8(a6)
    addi t2, a0, 99
    .insn r 0x0b, 1, 0x1b, t2, a3, a2
    add t1, a4, a1
    lw a4, 8(a6)
    .insn r 0x0b, 3, 0, a5, a0, t0
    bne x0, x0, L15
    .insn r 0x0b, 5, 0x7, a4, x0, x0
L15:
    .insn r 0x0b, 0, 0x2d, x0, a2, x0
    .insn r 0x0b, 3, 0, a3, x0, t0
    add t0, a0, a2
    sw t1, 4(a6)
    sw t1, 4(a6)
    lui t2, 0xf8ec2
    add a2, t2, a5
    .insn r 0x0b, 5, 0x6, t0, x0, x0
    addi t2, a5, -58
    .insn r 0x0b, 2, 0x2e, a2, a1, x0
    lw x0, 0(a6)
    lw a2, 12(a6)
    add a1, t2, a1
    beq a1, a4, L16
    .insn r 0x0b, 4, 0x7, x0, x0, x0
L16:
    add t1, t0, t0
    .insn r 0x0b, 1, 0x19, a5, a2, x0
    .insn r 0x0b, 0, 0x2e, a4, a1, a4
    .insn r 0x0b, 0, 0x2f, t0, t2, t1
    .insn r 0x0b, 6, 0x6, x0, a3, x0
    addi t2, a3, -31
    .insn r 0x0b, 2, 0x35, a5, a2, x0
    add t0, x0, t0
    .insn r 0x0b, 3, 0, a0, a1, x0
    .insn r 0x0b, 0, 0x3e, a4, a1, t2
    beq x0, x0, L17
    lui a3, 0x713b8
    .insn r 0x0b, 2, 0x36, a2, a4, x0
    .insn r 0x0b, 5, 0x6, x0, x0, x0
L17:
    .insn r 0x0b, 1, 0x16, a3, a3, t2
    .insn r 0x0b, 2, 0x3f, t1, a3, x0
    bne t0, a4, L18
    .insn r 0x0b, 0, 0x2f, t1, a3, a5
    .insn r 0x0b, 0, 0x3e, x0, t0, t0
L18:
    .insn r 0x0b, 2, 0x3b, a2, t1, x0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x7d
    beq a4, t6, L19
    li a0, 0x7
    ret
L19:
    .insn r 0x0b, 2, 0x2c, a4, t0, x0
    .insn r 0x0b, 3, 0, a0, a5, a4
    lw t2, 8(a6)
    .insn r 0x0b, 3, 0, t0, a2, t1
    addi a3, x0, 8
    add a5, a0, a2
    .insn r 0x0b, 4, 0x6, x0, a1, x0
    addi a0, a3, 35
    .insn r 0x0b, 1, 0x1e, t2, a1, a1
    .insn r 0x0b, 0, 0x3f, a1, a2, a4
    .insn r 0x0b, 3, 0, t2, a5, x0
    lw a3, 4(a6)
    addi a1, a3, -34
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x82417bc4
    beq a3, t6, L20
    li a0, 0x8
    ret
L20:
    .insn r 0x0b, 3, 0, a3, a5, t0
    jal a3, L21
L21:
    auipc t4, 0
    sub t4, t4, a3
    li t6, 0x0
    beq t4, t6, L22
    li a0, 0x9
    ret
L22:
    li a3, 0x309d57ed
    .insn r 0x0b, 2, 0x3a, x0, t1, x0
    jal t1, L23
L23:
    auipc t4, 0
    sub t4, t4, t1
    li t6, 0x0
    beq t4, t6, L24
    li a0, 0xa
    ret
L24:
    li t1, 0x237c9540
    .insn r 0x0b, 1, 0x19, a5, a5, a4
    addi a0, a1, -73
    lui a3, 0xf48fe
    add a0, a3, a0
    .insn r 0x0b, 0, 0x3d, a5, a5, a4
    add a3, a3, t1
    .insn r 0x0b, 2, 0x34, t1, a3, x0
    lw a5, 8(a6)
    .insn r 0x0b, 0, 0x2d, t0, a1, a0
    beq x0, x0, L25
    lw a4, 0(a6)
L25:
    add t2, a0, x0
    add a5, a4, a0
    add a4, a0, a4
    lw t0, 0(a6)
    add t2, a3, t1
    .insn r 0x0b, 0, 0x3d, t2, a3, a3
    jal x0, L26
L26:
    lw t2, 0(a6)
    jal t2, L27
L27:
    auipc t4, 0
    sub t4, t4, t2
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L28
    li a0, 0xb
    ret
L28:
    li t2, 0x3309cdb1
    .insn r 0x0b, 0, 0x2f, a2, a4, x0
    .insn r 0x0b, 6, 0x5, x0, a2, x0
    jal t0, L29
L29:
    auipc t4, 0
    sub t4, t4, t0
    li t6, 0x0
    beq t4, t6, L30
    li a0, 0xc
    ret
L30:
    li t0, 0xd8509db
    .insn r 0x0b, 1, 0x18, t1, t1, t2
    addi x28, x28, 1
    add a4, t0, t1
    .insn r 0x0b, 0, 0x35, a2, a4, a5
    lw t2, 8(a6)
    addi a3, a1, 73
    lw t1, 4(a6)
    lui a3, 0xf4cfd
    bne t1, a1, L31
    .insn r 0x0b, 3, 0, t1, t2, x0
    .insn r 0x0b, 2, 0x3c, t2, a0, x0
    add a2, t0, t2
L31:
    lw a4, 0(a6)
    .insn r 0x0b, 3, 0, t2, a5, t0
    xor a1, t2, t2
    add a1, a5, a5
    lw t2, 12(a6)
    xor a3, a1, x0
    bne x0, x0, L32
    .insn r 0x0b, 3, 0, t2, a3, x0
    .insn r 0x0b, 2, 0x36, a2, a5, x0
    sw a5, 4(a6)
L32:
    addi t1, x0, -66
    jal a2, L33
L33:
    auipc t4, 0
    sub t4, t4, a2
    li t6, 0x0
    beq t4, t6, L34
    li a0, 0xd
    ret
L34:
    li a2, 0xf06f217a
    add a3, t2, a4
    addi a2, x0, 34
    .insn r 0x0b, 3, 0, t0, a2, t2
    beq x0, x0, L35
    .insn r 0x0b, 2, 0x3b, a0, a3, x0
    sw a3, 12(a6)
L35:
    xor t0, t1, a1
    bne a4, t0, L36
    .insn r 0x0b, 2, 0x2f, a3, t2, x0
L36:
    .insn r 0x0b, 1, 0x16, x0, x0, t0
    bne t1, a0, L37
    .insn r 0x0b, 0, 0x3e, a0, t2, a1
    .insn r 0x0b, 1, 0x1e, a1, t2, x0
L37:
    .insn r 0x0b, 0, 0x3f, t1, t0, x0
    lui t1, 0x71b5f
    .insn r 0x0b, 0, 0x3e, a5, a4, a0
    add a4, t0, a4
    jal a0, L38
L38:
    auipc t4, 0
    sub t4, t4, a0
    li t6, 0x0
    beq t4, t6, L39
    li a0, 0xe
    ret
L39:
    li a0, 0xecd78663
    add t2, t1, a4
    xor t0, a5, t0
    add a2, a2, t0
    .insn r 0x0b, 6, 0x6, x0, a4, x0
    bne x0, x0, L40
    .insn r 0x0b, 1, 0x1a, a0, t0, a4
    .insn r 0x0b, 5, 0x5, t0, x0, x0
L40:
    sw t0, 12(a6)
    add a4, a3, a0
    add a3, t0, a2
    beq a1, t0, L41
    addi a4, a5, -88
    .insn r 0x0b, 4, 0x7, x0, a1, x0
    .insn r 0x0b, 0, 0x37, a4, a1, a4
L41:
    .insn r 0x0b, 5, 0x5, a1, x0, x0
    add a3, a1, t1
    sw t0, 0(a6)
    sw a2, 12(a6)
    .insn r 0x0b, 2, 0x34, a5, t2, x0
    .insn r 0x0b, 1, 0x1d, t2, a4, t1
    .insn r 0x0b, 0, 0x3f, t0, a1, a0
    .insn r 0x0b, 1, 0x1f, t2, a0, t2
    .insn r 0x0b, 1, 0x1a, a3, a3, t2
    lw a4, 8(a6)
    .insn r 0x0b, 0, 0x2f, a1, t2, x0
    jal a4, L42
L42:
    auipc t4, 0
    sub t4, t4, a4
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L43
    li a0, 0xf
    ret
L43:
    li a4, 0xb2073b39
    sw t1, 8(a6)
    addi a5, x0, 94
    .insn r 0x0b, 1, 0x16, a5, t2, a2
    add t0, a5, x0
    lui a4, 0xe3231
    addi a2, t2, 79
    add a3, a3, x0
    .insn r 0x0b, 0, 0x2d, a0, t0, a5
    beq x0, a3, L44
    addi a1, a4, 53
    .insn r 0x0b, 2, 0x31, a3, a0, x0
    xor a3, a4, a2
L44:
    add a2, a1, a1
    addi t1, a0, -8
    add a3, a5, a3
    lui a0, 0x83e6a
    bne a1, a5, L45
    .insn r 0x0b, 1, 0x1f, t2, t0, a1
    .insn r 0x0b, 0, 0x3d, t2, t0, a4
    lui a4, 0xdcef
L45:
    add t1, a3, t0
    add t2, a4, t2
    add a3, a5, a1
    .insn r 0x0b, 0, 0x3f, t2, t2, t2
    lui a4, 0x27e0b
    .insn r 0x0b, 0, 0x36, t0, t1, a5
    .insn r 0x0b, 3, 0, a3, t1, t0
    .insn r 0x0b, 0, 0x3d, t2, a4, x0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xc646206a
    beq a2, t6, L46
    li a0, 0x10
    ret
L46:
    .insn r 0x0b, 4, 0x6, x0, a1, x0
    lw a4, 8(a6)
    jal t0, L47
L47:
    auipc t4, 0
    sub t4, t4, t0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L48
    li a0, 0x11
    ret
L48:
    li t0, 0x7644d38c
    sw a0, 0(a6)
    bne a1, x0, L49
    sw a5, 8(a6)
    .insn r 0x0b, 5, 0x7, x0, x0, x0
    xor t0, a3, x0
L49:
    .insn r 0x0b, 0, 0x3d, a2, a2, a1
    .insn r 0x0b, 1, 0x1f, a2, a4, a0
    xor a1, t1, a3
    sw a0, 8(a6)
    .insn r 0x0b, 1, 0x18, a5, t2, t1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x83e6a000
    beq a0, t6, L50
    li a0, 0x12
    ret
L50:
    bne x0, x0, L51
    addi t1, a5, -16
    .insn r 0x0b, 0, 0x3e, a5, t1, a5
    .insn r 0x0b, 5, 0x6, t0, x0, x0
L51:
    .insn r 0x0b, 0, 0x2d, x0, t1, a4
    lw a0, 0(a6)
    jal t1, L52
L52:
    auipc t4, 0
    sub t4, t4, t1
    li t6, 0x0
    beq t4, t6, L53
    li a0, 0x13
    ret
L53:
    li t1, 0xaacf05f8
    .insn r 0x0b, 3, 0, a4, a2, t2
    bne x0, x0, L54
    .insn r 0x0b, 3, 0, t1, t2, t0
    .insn r 0x0b, 6, 0x5, x0, t2, x0
L54:
    addi x28, x28, 1
    xor t1, a1, t2
    jal a2, L55
L55:
    auipc t4, 0
    sub t4, t4, a2
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L56
    li a0, 0x14
    ret
L56:
    li a2, 0x95d9ad91
    addi t1, a0, 32
    .insn r 0x0b, 2, 0x33, t2, a1, x0
    add a1, t0, a1
    .insn r 0x0b, 0, 0x2d, t0, a0, t2
    .insn r 0x0b, 3, 0, a5, a4, t0
    add t2, a5, t2
    .insn r 0x0b, 6, 0x7, x0, t0, x0
    lw a3, 4(a6)
    addi a4, a4, 45
    add a2, a5, a5
    jal a4, L57
L57:
    auipc t4, 0
    sub t4, t4, a4
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L58
    li a0, 0x15
    ret
L58:
    li a4, 0x596f3d85
    .insn r 0x0b, 0, 0x2e, a0, a2, a2
    .insn r 0x0b, 5, 0x7, t2, x0, x0
    lw t1, 4(a6)
    lw t0, 0(a6)
    add a1, a0, t0
    .insn r 0x0b, 0, 0x3f, x0, x0, a2
    .insn r 0x0b, 1, 0x17, a3, a2, a4
    .insn r 0x0b, 3, 0, t1, a4, a2
    .insn r 0x0b, 0, 0x3d, a2, t2, a4
    addi x0, a1, 57
    lw a1, 0(a6)
    bne a5, a2, L59
    .insn r 0x0b, 3, 0, a3, t0, x0
    addi t0, t2, 29
    lw t0, 12(a6)
L59:
    sw x0, 8(a6)
    .insn r 0x0b, 2, 0x3e, t0, x0, x0
    .insn r 0x0b, 0, 0x3f, t2, a0, a2
    jal t2, L60
L60:
    auipc t4, 0
    sub t4, t4, t2
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L61
    li a0, 0x16
    ret
L61:
    li t2, 0x6912cc4a
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t0, t6, L62
    li a0, 0x17
    ret
L62:
    add a4, a2, t2
    .insn r 0x0b, 2, 0x3e, t0, a3, x0
    .insn r 0x0b, 1, 0x1c, t1, a1, a1
    bne t1, a3, L63
    sw t2, 12(a6)
    .insn r 0x0b, 0, 0x3f, t0, a3, a5
    .insn r 0x0b, 6, 0x6, x0, a1, x0
L63:
    jal t1, L64
L64:
    auipc t4, 0
    sub t4, t4, t1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L65
    li a0, 0x18
    ret
L65:
    li t1, 0x9c50e95f
    add a0, t1, a0
    add x0, t0, a1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    beq x0, x0, L66
    sw a0, 12(a6)
    add a0, x0, a5
L66:
    .insn r 0x0b, 0, 0x37, t2, a4, a1
    .insn r 0x0b, 6, 0x7, x0, a0, x0
    add t1, a0, a1
    jal a5, L67
L67:
    auipc t4, 0
    sub t4, t4, a5
    li t6, 0x0
    beq t4, t6, L68
    li a0, 0x19
    ret
L68:
    li a5, 0xc012c0ac
    .insn r 0x0b, 0, 0x2f, x0, a1, t1
    beq t1, a5, L69
    .insn r 0x0b, 1, 0x1d, a2, a3, a2
L69:
    lw t1, 12(a6)
    beq x0, x0, L70
    .insn r 0x0b, 2, 0x3e, t1, a4, x0
L70:
    .insn r 0x0b, 5, 0x5, a2, x0, x0
    .insn r 0x0b, 1, 0x16, t2, t0, a1
    .insn r 0x0b, 0, 0x3e, t1, a3, a1
    .insn r 0x0b, 2, 0x39, a0, a3, x0
    .insn r 0x0b, 1, 0x1a, t1, a2, a0
    add a1, t0, a2
    bne x0, x0, L71
    .insn r 0x0b, 6, 0x5, x0, a3, x0
L71:
    add x0, t2, a1
    lw a1, 8(a6)
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xc012c0ac
    beq a5, t6, L72
    li a0, 0x1a
    ret
L72:
    addi a0, a0, 25
    addi t2, a0, -98
    .insn r 0x0b, 1, 0x1d, t1, a2, a0
    addi t0, t2, -5
    .insn r 0x0b, 4, 0x5, x0, a1, x0
    add a0, x0, t0
    xor t0, a0, a1
    .insn r 0x0b, 0, 0x2e, a4, x0, a5
    add t1, t1, x0
    .insn r 0x0b, 0, 0x3f, t1, t1, x0
    .insn r 0x0b, 3, 0, a5, x0, t1
    addi t1, a4, 44
    lw t2, 8(a6)
    add a1, t1, t1
    bne x0, x0, L73
    .insn r 0x0b, 0, 0x2e, a1, a2, t0
L73:
    xor a0, a4, t2
    lui a0, 0x5310f
    .insn r 0x0b, 0, 0x2e, a1, a3, a1
    .insn r 0x0b, 3, 0, a2, a2, a4
    addi x28, x28, 1
    li t6, 0xc8
    beq a5, t6, L74
    li a0, 0x1b
    ret
L74:
    .insn r 0x0b, 0, 0x37, a5, t2, x0
    xor t1, t1, a1
    jal t0, L75
L75:
    auipc t4, 0
    sub t4, t4, t0
    li t6, 0x0
    beq t4, t6, L76
    li a0, 0x1c
    ret
L76:
    li t0, 0x9b9c963f
    addi t1, a3, 82
    addi a4, a4, 90
    xor a0, t1, t1
    add a2, t0, t2
    .insn r 0x0b, 5, 0x6, t0, x0, x0
    jal a1, L77
L77:
    auipc t4, 0
    sub t4, t4, a1
    li t6, 0x0
    beq t4, t6, L78
    li a0, 0x1d
    ret
L78:
    li a1, 0x4ad36fb5
    beq a4, t0, L79
    .insn r 0x0b, 2, 0x3b, t0, a1, x0
    .insn r 0x0b, 2, 0x2d, t2, t0, x0
L79:
    .insn r 0x0b, 0, 0x35, t1, t2, a2
    jal a1, L80
L80:
    auipc t4, 0
    sub t4, t4, a1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L81
    li a0, 0x1e
    ret
L81:
    li a1, 0xac24ccc7
    .insn r 0x0b, 2, 0x28, a0, a1, x0
    lui a0, 0x9c8c7
    addi t0, a4, -25
    .insn r 0x0b, 0, 0x2e, t1, a2, a3
    .insn r 0x0b, 0, 0x36, a5, a0, a5
    .insn r 0x0b, 0, 0x2d, t1, a1, a2
    .insn r 0x0b, 1, 0x1d, a3, a0, a5
    lw t1, 0(a6)
    .insn r 0x0b, 4, 0x7, x0, a0, x0
    addi t1, a2, -70
    add a3, a1, a3
    jal a4, L82
L82:
    auipc t4, 0
    sub t4, t4, a4
    li t6, 0x0
    beq t4, t6, L83
    li a0, 0x1f
    ret
L83:
    li a4, 0xdf03202a
    add t2, a3, a5
    lw a3, 12(a6)
    .insn r 0x0b, 1, 0x1c, t0, a5, a2
    .insn r 0x0b, 5, 0x6, a4, x0, x0
    .insn r 0x0b, 1, 0x1a, a1, a5, t0
    lw t0, 0(a6)
    lui a0, 0x911ac
    .insn r 0x0b, 0, 0x3f, a4, a2, t1
    add t2, a3, a5
    add t0, a4, a1
    .insn r 0x0b, 0, 0x37, a5, a1, a2
    add t2, a0, a0
    add a2, a5, t2
    jal a5, L84
L84:
    auipc t4, 0
    sub t4, t4, a5
    li t6, 0x0
    beq t4, t6, L85
    li a0, 0x20
    ret
L85:
    li a5, 0xc821d433
    .insn r 0x0b, 3, 0, a2, a5, a1
    xor t2, x0, a3
    .insn r 0x0b, 3, 0, a0, a5, x0
    xor a1, a3, a4
    add a3, a2, a3
    .insn r 0x0b, 1, 0x16, a4, a2, a3
    sw t2, 12(a6)
    bne x0, x0, L86
    sw a5, 4(a6)
L86:
    add t0, a3, a2
    addi a5, t1, -8
    .insn r 0x0b, 5, 0x7, a2, x0, x0
    .insn r 0x0b, 0, 0x3f, t0, a1, t1
    xor x0, a0, a3
    sw a0, 0(a6)
    beq x0, x0, L87
    sw t2, 8(a6)
L87:
    .insn r 0x0b, 1, 0x1c, a0, x0, a5
    lw a2, 8(a6)
    .insn r 0x0b, 0, 0x2e, a1, a0, a2
    .insn r 0x0b, 3, 0, t2, a4, t1
    add a5, a4, a0
    lw t0, 8(a6)
    .insn r 0x0b, 0, 0x3e, x0, t1, x0
    add a4, a5, a1
    .insn r 0x0b, 0, 0x2e, x0, a3, t0
    bne a3, a0, L88
    .insn r 0x0b, 2, 0x3f, a1, t2, x0
L88:
    lui t1, 0xcb8b5
    .insn r 0x0b, 2, 0x3e, a3, a0, x0
    .insn r 0x0b, 3, 0, a5, a2, x0
    add a2, a5, t1
    .insn r 0x0b, 0, 0x36, t2, a4, a1
    add a1, a5, x0
    .insn r 0x0b, 5, 0x6, x0, x0, x0
    .insn r 0x0b, 0, 0x2f, a1, t1, a2
    addi x28, x28, 1
    addi x28, x28, 1
    addi a5, a5, -67
    .insn r 0x0b, 1, 0x1f, t1, a4, a3
    sw a4, 4(a6)
    sw a4, 4(a6)
    add a0, a5, a1
    .insn r 0x0b, 2, 0x37, t1, a2, x0
    bne t1, a5, L89
    add a3, a1, t2
L89:
    lw a5, 12(a6)
    .insn r 0x0b, 3, 0, a1, x0, a3
    jal x0, L90
L90:
    lw a2, 4(a6)
    beq a4, a2, L91
    add a2, t2, a3
    lw a1, 12(a6)
    lui a3, 0x63695
L91:
    sw t0, 12(a6)
    add a3, t2, t0
    bne x0, t1, L92
    add a4, x0, a3
    addi t0, t1, 66
L92:
    bne x0, x0, L93
    lw a2, 8(a6)
L93:
    jal t0, L94
L94:
    auipc t4, 0
    sub t4, t4, t0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L95
    li a0, 0x21
    ret
L95:
    li t0, 0x7cb3c3fe
    lui a0, 0xa4c05
    lui a0, 0x2c94c
    add a4, t1, a1
    .insn r 0x0b, 0, 0x37, a1, t1, t2
    lui x0, 0xcc8f8
    sw t0, 4(a6)
    .insn r 0x0b, 0, 0x2f, t1, a0, a5
    .insn r 0x0b, 4, 0x6, x0, a5, x0
    .insn r 0x0b, 0, 0x35, a4, a3, a4
    .insn r 0x0b, 0, 0x37, a5, a0, t0
    .insn r 0x0b, 5, 0x5, t1, x0, x0
    .insn r 0x0b, 0, 0x35, a3, a3, a4
    xor a4, a2, a1
    .insn r 0x0b, 2, 0x32, a5, a5, x0
    .insn r 0x0b, 0, 0x2d, t1, a4, a3
    .insn r 0x0b, 0, 0x3f, a4, a1, t1
    add a1, x0, a5
    add a5, a3, a3
    .insn r 0x0b, 0, 0x37, a1, a1, a2
    add a2, a2, a4
    bne x0, x0, L96
    add a5, a3, a3
    addi a0, a4, -90
L96:
    sw a1, 0(a6)
    beq x0, x0, L97
    lw x0, 12(a6)
L97:
    add a2, a5, t0
    xor t2, a3, a3
    addi a0, a3, 71
    .insn r 0x0b, 5, 0x7, a5, x0, x0
    add t1, a0, a0
    .insn r 0x0b, 5, 0x5, a4, x0, x0
    beq x0, x0, L98
    .insn r 0x0b, 2, 0x3a, t1, t1, x0
    .insn r 0x0b, 1, 0x18, a2, x0, a0
    .insn r 0x0b, 3, 0, t1, a1, t0
L98:
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x18c4
    beq a0, t6, L99
    li a0, 0x22
    ret
L99:
    addi t0, a0, 23
    .insn r 0x0b, 5, 0x6, x0, x0, x0
    .insn r 0x0b, 0, 0x3f, t1, a1, a2
    lw t2, 12(a6)
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    beq a5, t1, L100
    addi a2, a1, -76
L100:
    .insn r 0x0b, 1, 0x14, t0, a1, x0
    .insn r 0x0b, 1, 0x18, t1, a1, a4
    .insn r 0x0b, 0, 0x35, a3, a0, x0
    jal t1, L101
L101:
    auipc t4, 0
    sub t4, t4, t1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L102
    li a0, 0x23
    ret
L102:
    li t1, 0x44c4281d
    jal a5, L103
L103:
    auipc t4, 0
    sub t4, t4, a5
    li t6, 0x0
    beq t4, t6, L104
    li a0, 0x24
    ret
L104:
    li a5, 0xf2fd01ad
    .insn r 0x0b, 0, 0x3f, t2, t2, a2
    addi x0, a2, -18
    .insn r 0x0b, 0, 0x36, a4, t2, x0
    addi a0, a1, -63
    .insn r 0x0b, 3, 0, a3, a5, a4
    beq x0, x0, L105
    add a4, t1, a0
L105:
    .insn r 0x0b, 2, 0x2d, a1, t2, x0
    add t0, a4, x0
    beq t1, a4, L106
    addi t1, a0, 44
    lw a3, 8(a6)
    .insn r 0x0b, 0, 0x37, x0, t1, a1
L106:
    .insn r 0x0b, 0, 0x3d, a1, a3, a2
    add t2, t2, a4
    addi t2, a2, -42
    beq x0, x0, L107
    .insn r 0x0b, 3, 0, a4, a4, x0
    add x0, a3, a1
    .insn r 0x0b, 3, 0, t2, a0, a0
L107:
    .insn r 0x0b, 4, 0x6, x0, t1, x0
    .insn r 0x0b, 5, 0x5, a5, x0, x0
    add a4, t0, a5
    jal t2, L108
L108:
    auipc t4, 0
    sub t4, t4, t2
    li t6, 0x0
    beq t4, t6, L109
    li a0, 0x25
    ret
L109:
    li t2, 0xfd8aafc6
    addi a1, a5, -83
    bne a5, a3, L110
    add t1, t0, a1
    sw x0, 0(a6)
L110:
    addi a0, a3, -67
    lw a1, 12(a6)
    .insn r 0x0b, 3, 0, a4, a3, t1
    .insn r 0x0b, 1, 0x18, a4, a3, t2
    sw a1, 4(a6)
    .insn r 0x0b, 2, 0x2e, a4, t0, x0
    .insn r 0x0b, 4, 0x6, x0, a2, x0
    addi a4, a1, -49
    sw t0, 8(a6)
    .insn r 0x0b, 5, 0x5, a1, x0, x0
    .insn r 0x0b, 0, 0x3f, t2, a0, t2
    jal a5, L111
L111:
    auipc t4, 0
    sub t4, t4, a5
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L112
    li a0, 0x26
    ret
L112:
    li a5, 0xc011ec72
    add a2, t0, t0
    .insn r 0x0b, 0, 0x2e, a4, t2, t0
    xor a1, t0, x0
    .insn r 0x0b, 0, 0x2f, a5, a1, a4
    add a2, a0, x0
    lui t2, 0x7878a
    .insn r 0x0b, 3, 0, a5, a5, t2
    .insn r 0x0b, 0, 0x3e, t1, a3, a4
    lui a0, 0xa81bd
    .insn r 0x0b, 1, 0x14, t1, a2, a3
    addi a5, t2, 59
    lw t0, 4(a6)
    addi a3, a4, 97
    .insn r 0x0b, 0, 0x2d, t1, t1, a5
    addi t1, t1, 82
    bne t1, a0, L113
    lw a3, 4(a6)
    add a0, a3, t2
L113:
    .insn r 0x0b, 1, 0x18, t2, a5, a4
    add a5, a0, a3
    lw a0, 0(a6)
    .insn r 0x0b, 3, 0, t0, a0, a3
    add a0, t1, a0
    .insn r 0x0b, 3, 0, a5, t2, a0
    add a4, a5, x0
    .insn r 0x0b, 0, 0x37, t0, t0, a0
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    .insn r 0x0b, 0, 0x3e, t2, a1, a2
    .insn r 0x0b, 1, 0x1c, t0, t2, a0
    beq x0, x0, L114
    add a4, x0, t1
    .insn r 0x0b, 3, 0, a2, a0, a2
L114:
    .insn r 0x0b, 0, 0x2d, t2, a4, x0
    .insn r 0x0b, 2, 0x38, a0, t2, x0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x1400000
    beq a0, t6, L115
    li a0, 0x27
    ret
L115:
    li t6, 0x0
    beq a1, t6, L116
    li a0, 0x28
    ret
L116:
    li t6, 0xffffffbd
    beq a2, t6, L117
    li a0, 0x29
    ret
L117:
    li t6, 0x7fc00061
    beq a3, t6, L118
    li a0, 0x2a
    ret
L118:
    li t6, 0xff
    beq a4, t6, L119
    li a0, 0x2b
    ret
L119:
    li t6, 0xff
    beq a5, t6, L120
    li a0, 0x2c
    ret
L120:
    li t6, 0x9bc00007
    beq t0, t6, L121
    li a0, 0x2d
    ret
L121:
    li t6, 0x7fc00052
    beq t1, t6, L122
    li a0, 0x2e
    ret
L122:
    li t6, 0x7878a007
    beq t2, t6, L123
    li a0, 0x2f
    ret
L123:
    lw t4, 0(a6)
    li t6, 0x0
    beq t4, t6, L124
    li a0, 0x30
    ret
L124:
    lw t4, 4(a6)
    li t6, 0x0
    beq t4, t6, L125
    li a0, 0x31
    ret
L125:
    lw t4, 8(a6)
    li t6, 0x0
    beq t4, t6, L126
    li a0, 0x32
    ret
L126:
    lw t4, 12(a6)
    li t6, 0x0
    beq t4, t6, L127
    li a0, 0x33
    ret
L127:
    .insn r 0x0b, 5, 0x5, t4, x0, x0
    li t6, 0x0
    beq t4, t6, L128
    li a0, 0x34
    ret
L128:
    .insn r 0x0b, 5, 0x6, t4, x0, x0
    li t6, 0x0
    beq t4, t6, L129
    li a0, 0x35
    ret
L129:
    .insn r 0x0b, 5, 0x7, t4, x0, x0
    li t6, 0x0
    beq t4, t6, L130
    li a0, 0x36
    ret
L130:
    li a0, 0x0
    addi sp, sp, 128
    ret
