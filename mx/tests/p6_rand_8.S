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
    li a0, 0x3a096533
    li a1, 0x5ed34fe5
    li a2, 0xf658f7a7
    li a3, 0x6018366c
    li a4, 0x205738d1
    li a5, 0x317017a6
    li t0, 0xb46ee1da
    li t1, 0xb3510b0
    li t2, 0x15ceb3a1
    li t4, 0x230824d2
    sw t4, 0(a6)
    li t4, 0x3f584ad4
    sw t4, 4(a6)
    li t4, 0xcfaf0010
    sw t4, 8(a6)
    li t4, 0xffc6e35c
    sw t4, 12(a6)
    lw a0, 12(a6)
    lw x0, 4(a6)
    bne x0, x0, L1
    .insn r 0x0b, 2, 0x36, t2, t2, x0
L1:
    jal t0, L2
L2:
    auipc t4, 0
    sub t4, t4, t0
    li t6, 0x0
    beq t4, t6, L3
    li a0, 0x1
    ret
L3:
    li t0, 0xa9b7e3ea
    .insn r 0x0b, 6, 0x6, x0, a1, x0
    xor a1, a5, a3
    sw t2, 4(a6)
    add a2, t2, a0
    add x0, t1, x0
    beq x0, x0, L4
    add a3, t2, a5
    .insn r 0x0b, 2, 0x33, t0, t2, x0
L4:
    .insn r 0x0b, 0, 0x3f, t1, a1, t2
    addi a0, a4, -13
    add t2, t0, a4
    bne x0, x0, L5
    add a0, a3, a2
L5:
    add a3, a5, a2
    .insn r 0x0b, 1, 0x1b, a4, t0, x0
    .insn r 0x0b, 0, 0x3d, a0, a1, a0
    .insn r 0x0b, 0, 0x3e, a2, a2, t2
    .insn r 0x0b, 0, 0x36, t0, a0, a2
    add a0, a5, a5
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x62e02f4c
    beq a0, t6, L6
    li a0, 0x2
    ret
L6:
    beq a3, a0, L7
    add a1, t0, t1
    add t0, x0, a3
    sw t1, 4(a6)
L7:
    add a5, a2, t1
    add t0, x0, t0
    beq t1, a3, L8
    add a3, a1, a3
L8:
    .insn r 0x0b, 2, 0x3e, a0, a5, x0
    .insn r 0x0b, 4, 0x7, x0, x0, x0
    bne x0, a3, L9
    .insn r 0x0b, 0, 0x3e, t1, a3, a0
    addi a2, a5, 3
L9:
    addi t2, t0, 90
    .insn r 0x0b, 4, 0x7, x0, a5, x0
    .insn r 0x0b, 3, 0, a2, a4, a1
    xor x0, a4, a3
    .insn r 0x0b, 0, 0x37, t1, a5, x0
    add t1, t2, a1
    add t2, t0, a1
    .insn r 0x0b, 3, 0, a0, a4, t2
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 4, 0x7, x0, t2, x0
    addi t1, a3, -6
    add a3, t0, a1
    .insn r 0x0b, 5, 0x5, a4, x0, x0
    add t0, a4, a1
    lw a0, 0(a6)
    xor a2, a5, a0
    beq x0, x0, L10
    .insn r 0x0b, 3, 0, a1, x0, a5
L10:
    .insn r 0x0b, 2, 0x39, a1, a1, x0
    lw a5, 8(a6)
    beq a2, t0, L11
    .insn r 0x0b, 0, 0x3e, a2, a4, a2
L11:
    .insn r 0x0b, 4, 0x7, x0, a0, x0
    add a5, t2, a5
    addi t1, t1, -72
    .insn r 0x0b, 1, 0x19, a4, a2, a3
    add a5, a0, t1
    .insn r 0x0b, 0, 0x3f, a4, t0, x0
    jal x0, L12
L12:
    addi x28, x28, 1
    addi x28, x28, 1
    beq x0, x0, L13
    .insn r 0x0b, 0, 0x3e, t0, a2, a4
    .insn r 0x0b, 6, 0x7, x0, t2, x0
L13:
    addi t1, t0, 96
    sw t1, 0(a6)
    add a2, t2, a4
    .insn r 0x0b, 0, 0x35, a4, a0, a1
    add a4, x0, x0
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq a1, t6, L14
    li a0, 0x3
    ret
L14:
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 6, 0x5, x0, a5, x0
    jal a1, L15
L15:
    auipc t4, 0
    sub t4, t4, a1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L16
    li a0, 0x4
    ret
L16:
    li a1, 0x2b74517b
    sw x0, 8(a6)
    jal t0, L17
L17:
    auipc t4, 0
    sub t4, t4, t0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L18
    li a0, 0x5
    ret
L18:
    li t0, 0xa0f18994
    .insn r 0x0b, 2, 0x28, a1, a0, x0
    sw t1, 4(a6)
    .insn r 0x0b, 0, 0x3f, a0, t1, a4
    .insn r 0x0b, 3, 0, a0, t0, t1
    .insn r 0x0b, 0, 0x3d, t0, t1, a5
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x43000000
    beq a1, t6, L19
    li a0, 0x6
    ret
L19:
    .insn r 0x0b, 0, 0x2e, a2, t1, x0
    .insn r 0x0b, 2, 0x28, a5, a2, x0
    .insn r 0x0b, 0, 0x37, a0, a3, a2
    .insn r 0x0b, 1, 0x17, t0, a1, a0
    addi a1, a0, -99
    .insn r 0x0b, 2, 0x2c, x0, a4, x0
    addi a1, a1, 6
    .insn r 0x0b, 3, 0, a3, t2, t2
    .insn r 0x0b, 1, 0x1d, a4, a1, t0
    .insn r 0x0b, 0, 0x2f, a2, x0, t0
    .insn r 0x0b, 0, 0x35, t0, a0, a4
    add a1, t0, a4
    .insn r 0x0b, 0, 0x3f, a0, t0, a3
    addi a3, t1, -61
    lui a2, 0x6f544
    sw t2, 12(a6)
    jal x0, L20
L20:
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x6f544000
    beq a2, t6, L21
    li a0, 0x7
    ret
L21:
    add t1, a5, x0
    jal t2, L22
L22:
    auipc t4, 0
    sub t4, t4, t2
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L23
    li a0, 0x8
    ret
L23:
    li t2, 0x388a1aef
    .insn r 0x0b, 0, 0x37, t0, a5, a2
    lui x0, 0x2417a
    .insn r 0x0b, 2, 0x35, a3, a0, x0
    lui a3, 0x62db3
    .insn r 0x0b, 1, 0x17, a5, t0, x0
    .insn r 0x0b, 2, 0x38, t0, a0, x0
    sw a5, 12(a6)
    bne a1, x0, L24
    add a5, a4, a1
L24:
    add a2, a0, a5
    .insn r 0x0b, 2, 0x32, t0, x0, x0
    addi a1, t1, 19
    addi t2, a0, 31
    .insn r 0x0b, 0, 0x2f, a5, t2, t1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    jal t2, L25
L25:
    auipc t4, 0
    sub t4, t4, t2
    li t6, 0x0
    beq t4, t6, L26
    li a0, 0x9
    ret
L26:
    li t2, 0x2bd6eab5
    jal a4, L27
L27:
    auipc t4, 0
    sub t4, t4, a4
    li t6, 0x0
    beq t4, t6, L28
    li a0, 0xa
    ret
L28:
    li a4, 0xf3bbb1dd
    add t2, a2, a4
    .insn r 0x0b, 5, 0x6, a2, x0, x0
    .insn r 0x0b, 0, 0x3f, t2, a1, a3
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x43800000
    beq t1, t6, L29
    li a0, 0xb
    ret
L29:
    .insn r 0x0b, 4, 0x7, x0, t1, x0
    add a0, a1, a2
    .insn r 0x0b, 0, 0x3e, a5, a2, t1
    add t1, t0, a0
    lui t1, 0x8436e
    add a3, t1, a5
    .insn r 0x0b, 1, 0x1b, a3, a3, t1
    .insn r 0x0b, 3, 0, a0, a5, a2
    .insn r 0x0b, 1, 0x17, t1, t0, x0
    .insn r 0x0b, 0, 0x2f, a4, a2, a1
    addi t2, a2, -46
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xf8
    beq a0, t6, L30
    li a0, 0xc
    ret
L30:
    bne a5, a1, L31
    lui a4, 0xf10d0
    .insn r 0x0b, 2, 0x2e, a4, a3, x0
    .insn r 0x0b, 0, 0x3d, a4, a3, a1
L31:
    addi t2, t0, -78
    addi a2, t0, 13
    jal t0, L32
L32:
    auipc t4, 0
    sub t4, t4, t0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L33
    li a0, 0xd
    ret
L33:
    li t0, 0xbb125243
    .insn r 0x0b, 1, 0x16, a1, x0, a1
    lw t2, 8(a6)
    .insn r 0x0b, 0, 0x3d, a2, t2, t1
    .insn r 0x0b, 2, 0x2a, a3, a5, x0
    beq x0, x0, L34
    addi t0, t2, -39
L34:
    .insn r 0x0b, 0, 0x2d, a4, a0, a3
    lui t1, 0x449aa
    add a1, a5, t2
    .insn r 0x0b, 0, 0x3d, a1, a4, a2
    .insn r 0x0b, 3, 0, t1, a0, x0
    .insn r 0x0b, 6, 0x5, x0, t2, x0
    .insn r 0x0b, 0, 0x2f, t0, a0, a2
    .insn r 0x0b, 5, 0x6, a4, x0, x0
    .insn r 0x0b, 2, 0x3c, t2, a5, x0
    bne x0, x0, L35
    .insn r 0x0b, 6, 0x7, x0, a3, x0
    .insn r 0x0b, 1, 0x1e, t2, a5, a1
L35:
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xf8
    beq a0, t6, L36
    li a0, 0xe
    ret
L36:
    .insn r 0x0b, 1, 0x17, a3, a4, a0
    .insn r 0x0b, 6, 0x7, x0, x0, x0
    add a0, a2, t2
    lui a1, 0x8f14f
    jal a3, L37
L37:
    auipc t4, 0
    sub t4, t4, a3
    li t6, 0x0
    beq t4, t6, L38
    li a0, 0xf
    ret
L38:
    li a3, 0x8e397140
    addi a5, a4, 3
    .insn r 0x0b, 5, 0x6, x0, x0, x0
    .insn r 0x0b, 2, 0x35, a3, t0, x0
    bne x0, x0, L39
    .insn r 0x0b, 0, 0x2f, t2, a3, a3
    lw a1, 4(a6)
    addi a1, t2, -98
L39:
    bne x0, x0, L40
    addi t0, a5, -85
    sw a3, 4(a6)
    xor a5, a2, a3
L40:
    add a3, x0, t2
    .insn r 0x0b, 1, 0x18, a3, a2, a4
    sw a5, 0(a6)
    sw a4, 0(a6)
    .insn r 0x0b, 0, 0x36, a4, a0, a1
    addi x0, a0, 64
    add a3, a0, a0
    bne x0, x0, L41
    .insn r 0x0b, 0, 0x36, a2, x0, t1
L41:
    jal t0, L42
L42:
    auipc t4, 0
    sub t4, t4, t0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L43
    li a0, 0x10
    ret
L43:
    li t0, 0xf65b6485
    add a1, a3, t2
    lw t1, 8(a6)
    beq a4, t0, L44
    add a1, a3, a3
L44:
    .insn r 0x0b, 5, 0x6, a2, x0, x0
    .insn r 0x0b, 0, 0x3f, a5, t1, t1
    add t2, a4, a0
    xor t2, a5, t2
    bne t1, t2, L45
    add t1, t1, a4
L45:
    add t2, a4, t0
    .insn r 0x0b, 0, 0x3f, a4, a5, t0
    bne x0, x0, L46
    sw a1, 12(a6)
    xor a1, t0, a4
    addi a5, a0, 89
L46:
    addi t2, x0, -88
    add a0, a1, x0
    jal t2, L47
L47:
    auipc t4, 0
    sub t4, t4, t2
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
    li t2, 0x4b4672c6
    addi a1, a4, 24
    .insn r 0x0b, 0, 0x35, a2, a4, a4
    add a3, a0, a3
    .insn r 0x0b, 0, 0x2f, x0, a2, a2
    addi a5, a2, 49
    lw a4, 12(a6)
    add a0, t1, a1
    beq a5, t1, L49
    addi a1, a1, -28
    .insn r 0x0b, 0, 0x35, a5, t0, a5
L49:
    sw x0, 4(a6)
    bne a2, t1, L50
    sw t0, 8(a6)
    lui a1, 0x943a2
L50:
    add a5, t0, a4
    lui a1, 0x2a1c6
    .insn r 0x0b, 0, 0x2f, a5, t0, a2
    beq x0, x0, L51
    .insn r 0x0b, 2, 0x3e, t1, a3, x0
L51:
    .insn r 0x0b, 3, 0, a5, a1, x0
    .insn r 0x0b, 6, 0x5, x0, a0, x0
    .insn r 0x0b, 0, 0x35, t0, a0, t0
    .insn r 0x0b, 4, 0x7, x0, a5, x0
    addi a3, t0, 7
    lui a4, 0x3aca0
    jal a5, L52
L52:
    auipc t4, 0
    sub t4, t4, a5
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L53
    li a0, 0x12
    ret
L53:
    li a5, 0x142ddc26
    .insn r 0x0b, 1, 0x1d, a1, x0, t1
    lui a4, 0x21c6f
    addi a5, a1, -96
    .insn r 0x0b, 5, 0x7, a2, x0, x0
    beq a0, a5, L54
    sw a2, 12(a6)
L54:
    .insn r 0x0b, 3, 0, t2, a5, a2
    add t2, a5, a1
    sw a5, 4(a6)
    add a3, t1, a3
    .insn r 0x0b, 0, 0x37, a3, a0, x0
    jal a5, L55
L55:
    auipc t4, 0
    sub t4, t4, a5
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L56
    li a0, 0x13
    ret
L56:
    li a5, 0xa4ca00b7
    .insn r 0x0b, 1, 0x14, a3, t0, a1
    add a5, a4, a1
    .insn r 0x0b, 6, 0x5, x0, t2, x0
    .insn r 0x0b, 1, 0x1c, a0, x0, a0
    add a4, a4, a4
    lw a1, 8(a6)
    .insn r 0x0b, 0, 0x36, t0, a2, a5
    add a2, t1, t0
    lw a1, 4(a6)
    add t2, a1, a4
    xor t1, a2, t2
    xor t2, a3, a3
    beq x0, x0, L57
    addi a5, t0, -84
    xor t1, a5, a1
L57:
    addi a4, a1, -44
    beq x0, x0, L58
    .insn r 0x0b, 2, 0x29, a3, t0, x0
    .insn r 0x0b, 0, 0x3e, t2, t2, t0
    .insn r 0x0b, 0, 0x37, t1, a2, t2
L58:
    .insn r 0x0b, 1, 0x1b, t2, a0, x0
    .insn r 0x0b, 2, 0x3a, t2, t1, x0
    lw a0, 8(a6)
    add a0, a1, a1
    add a0, t1, t2
    addi x28, x28, 1
    li t6, 0xf65b6485
    beq t0, t6, L59
    li a0, 0x14
    ret
L59:
    lui t1, 0xb766b
    xor t0, x0, a0
    beq x0, x0, L60
    addi a4, x0, 75
    addi a0, t2, 89
    add t0, a2, a4
L60:
    .insn r 0x0b, 0, 0x3d, x0, a4, a1
    sw a0, 4(a6)
    .insn r 0x0b, 3, 0, x0, a3, a1
    lw a4, 12(a6)
    add t2, a0, a5
    .insn r 0x0b, 1, 0x1e, a1, t1, a4
    li t6, 0xf65b6485
    beq a2, t6, L61
    li a0, 0x15
    ret
L61:
    addi a0, a3, -18
    .insn r 0x0b, 1, 0x1e, a2, a3, x0
    add a0, t2, x0
    .insn r 0x0b, 0, 0x35, a5, a3, a3
    beq a5, a1, L62
    .insn r 0x0b, 0, 0x35, a2, x0, t0
    .insn r 0x0b, 0, 0x37, a4, a0, x0
L62:
    .insn r 0x0b, 4, 0x6, x0, a4, x0
    addi t2, a1, -73
    addi x0, a2, 98
    add t1, t0, t0
    add t1, a2, t2
    addi a0, x0, 38
    .insn r 0x0b, 1, 0x1a, a0, t2, a3
    .insn r 0x0b, 0, 0x2f, a3, a5, a4
    addi x28, x28, 1
    bne a1, a2, L63
    sw t2, 0(a6)
L63:
    add t1, a3, a2
    lw t1, 8(a6)
    add a0, t2, a1
    beq t2, t0, L64
    addi a4, a2, 30
    xor a0, t1, a0
L64:
    addi t1, t2, -1
    .insn r 0x0b, 1, 0x14, a3, a3, t1
    .insn r 0x0b, 3, 0, a5, a1, t2
    .insn r 0x0b, 3, 0, t1, x0, a0
    add a1, t2, a3
    jal a3, L65
L65:
    auipc t4, 0
    sub t4, t4, a3
    li t6, 0x0
    beq t4, t6, L66
    li a0, 0x16
    ret
L66:
    li a3, 0xd5109175
    .insn r 0x0b, 2, 0x35, a0, a2, x0
    addi x28, x28, 1
    addi x28, x28, 1
    add a4, a2, a4
    addi a4, a0, -76
    add a0, a5, x0
    add a5, a4, a2
    bne a2, a0, L67
    lui a4, 0x8b547
    .insn r 0x0b, 1, 0x14, a4, t2, a4
L67:
    addi a4, a0, -9
    xor a0, a1, a0
    lw a4, 0(a6)
    bne t1, a5, L68
    .insn r 0x0b, 0, 0x2f, a0, t1, a5
L68:
    add a3, t2, t2
    add a3, t2, a5
    add t1, a1, a5
    .insn r 0x0b, 0, 0x37, x0, t1, t1
    .insn r 0x0b, 0, 0x3e, a1, a5, a4
    .insn r 0x0b, 3, 0, t2, x0, t0
    sw a4, 12(a6)
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xf60f6485
    beq a2, t6, L69
    li a0, 0x17
    ret
L69:
    xor t2, t2, a4
    .insn r 0x0b, 1, 0x17, a4, a3, a3
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xa
    beq t2, t6, L70
    li a0, 0x18
    ret
L70:
    jal t2, L71
L71:
    auipc t4, 0
    sub t4, t4, t2
    li t6, 0x0
    beq t4, t6, L72
    li a0, 0x19
    ret
L72:
    li t2, 0x32a86640
    addi t1, t2, -52
    addi a5, a3, -59
    sw t2, 0(a6)
    add a0, a5, a3
    .insn r 0x0b, 0, 0x3e, x0, a3, a4
    bne a1, a4, L73
    add t0, t1, x0
L73:
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x32a86640
    beq t2, t6, L74
    li a0, 0x1a
    ret
L74:
    lw x0, 0(a6)
    .insn r 0x0b, 5, 0x7, t1, x0, x0
    lw t2, 8(a6)
    add a3, a5, t1
    .insn r 0x0b, 4, 0x6, x0, a0, x0
    .insn r 0x0b, 0, 0x2f, a5, a2, x0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    lui t0, 0x445cb
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x2018640c
    beq a3, t6, L75
    li a0, 0x1b
    ret
L75:
    add x0, a5, t1
    sw a0, 4(a6)
    .insn r 0x0b, 0, 0x3f, a2, a3, a2
    addi a2, a2, 80
    .insn r 0x0b, 6, 0x7, x0, a3, x0
    .insn r 0x0b, 1, 0x1f, a4, a0, a5
    add x0, a5, a4
    sw a4, 8(a6)
    .insn r 0x0b, 0, 0x3d, a4, a0, a0
    lui a0, 0xf04d6
    .insn r 0x0b, 0, 0x3d, x0, x0, t1
    .insn r 0x0b, 5, 0x7, a3, x0, x0
    jal a1, L76
L76:
    auipc t4, 0
    sub t4, t4, a1
    li t6, 0x0
    beq t4, t6, L77
    li a0, 0x1c
    ret
L77:
    li a1, 0xb8b75dc4
    sw a1, 0(a6)
    lui a4, 0xc4f82
    lw a2, 12(a6)
    add t1, a4, t2
    lw a0, 0(a6)
    add a5, a5, a4
    .insn r 0x0b, 2, 0x31, t2, x0, x0
    .insn r 0x0b, 0, 0x36, a4, a4, a4
    .insn r 0x0b, 2, 0x2c, a4, a2, x0
    add a5, a0, a5
    .insn r 0x0b, 2, 0x29, a3, a0, x0
    .insn r 0x0b, 0, 0x36, a5, a4, t0
    beq x0, a0, L78
    add a0, a4, a0
    addi t0, t1, 22
L78:
    add a2, x0, t1
    .insn r 0x0b, 3, 0, a5, a1, t2
    .insn r 0x0b, 0, 0x37, t0, x0, a0
    .insn r 0x0b, 3, 0, a2, t2, a1
    .insn r 0x0b, 5, 0x7, t0, x0, x0
    beq x0, x0, L79
    lui t0, 0xca4f3
    .insn r 0x0b, 0, 0x3f, a0, a2, a4
    .insn r 0x0b, 1, 0x1f, t1, a4, a4
L79:
    add a1, a4, a1
    .insn r 0x0b, 1, 0x17, a3, t0, a4
    .insn r 0x0b, 0, 0x36, x0, a2, t0
    addi a3, a4, 100
    .insn r 0x0b, 4, 0x6, x0, a5, x0
    add a3, a3, a5
    add a2, a4, a2
    beq a5, t1, L80
    addi a0, a3, 2
    .insn r 0x0b, 1, 0x15, t1, a2, a4
L80:
    .insn r 0x0b, 0, 0x2f, a4, t1, t1
    .insn r 0x0b, 1, 0x1c, a5, a1, t1
    lw a4, 4(a6)
    .insn r 0x0b, 1, 0x1d, a2, a0, a5
    jal x0, L81
L81:
    lw a0, 0(a6)
    lw a4, 12(a6)
    sw a1, 0(a6)
    addi t2, t2, 82
    lw a5, 12(a6)
    addi a1, a5, -6
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xe5
    beq a5, t6, L82
    li a0, 0x1d
    ret
L82:
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x71
    beq a2, t6, L83
    li a0, 0x1e
    ret
L83:
    .insn r 0x0b, 1, 0x1a, a1, a0, t1
    sw t0, 8(a6)
    add t0, a1, t1
    .insn r 0x0b, 4, 0x7, x0, x0, x0
    xor a3, a3, a5
    .insn r 0x0b, 0, 0x2f, a3, a1, a5
    .insn r 0x0b, 0, 0x3d, a1, a0, t1
    .insn r 0x0b, 0, 0x36, t1, t0, a3
    .insn r 0x0b, 5, 0x6, t2, x0, x0
    .insn r 0x0b, 3, 0, a4, a5, t2
    beq a5, a4, L84
    .insn r 0x0b, 0, 0x36, a2, t2, a5
    add a4, t1, t1
    .insn r 0x0b, 2, 0x32, t2, a2, x0
L84:
    add a0, a4, t2
    .insn r 0x0b, 2, 0x37, a1, a1, x0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    lw a5, 4(a6)
    .insn r 0x0b, 0, 0x2d, a3, a5, t1
    .insn r 0x0b, 6, 0x7, x0, a1, x0
    add a5, x0, a5
    bne x0, x0, L85
    .insn r 0x0b, 5, 0x7, a4, x0, x0
L85:
    bne x0, x0, L86
    .insn r 0x0b, 2, 0x3d, t1, a5, x0
    .insn r 0x0b, 0, 0x3d, a5, a5, a1
    xor a0, t1, t2
L86:
    sw t0, 0(a6)
    addi x28, x28, 1
    addi x28, x28, 1
    addi a5, a4, -87
    add a2, x0, t0
    addi a0, t2, -85
    jal a5, L87
L87:
    auipc t4, 0
    sub t4, t4, a5
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L88
    li a0, 0x1f
    ret
L88:
    li a5, 0x3d200d67
    lw t0, 0(a6)
    .insn r 0x0b, 3, 0, a3, a3, a2
    .insn r 0x0b, 0, 0x35, a0, a2, t2
    sw a4, 0(a6)
    .insn r 0x0b, 0, 0x3f, a5, a4, a0
    lui t2, 0xb99d6
    lw t0, 12(a6)
    add a4, a5, a5
    .insn r 0x0b, 0, 0x36, a4, a1, t0
    bne a0, a3, L89
    .insn r 0x0b, 2, 0x32, a3, a5, x0
    add a0, t0, a4
L89:
    sw a2, 0(a6)
    .insn r 0x0b, 0, 0x2e, t0, t2, a5
    addi x28, x28, 1
    addi a1, a2, -46
    addi a1, x0, 11
    jal t2, L90
L90:
    auipc t4, 0
    sub t4, t4, t2
    li t6, 0x0
    beq t4, t6, L91
    li a0, 0x20
    ret
L91:
    li t2, 0xa135d559
    lw a5, 4(a6)
    jal t2, L92
L92:
    auipc t4, 0
    sub t4, t4, t2
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L93
    li a0, 0x21
    ret
L93:
    li t2, 0xe9fd6752
    lw x0, 8(a6)
    add a1, a4, a5
    lui a3, 0xdbdfa
    xor t1, t2, a5
    beq x0, x0, L94
    lui a0, 0xba54e
L94:
    add t1, t1, t2
    beq x0, x0, L95
    sw t0, 8(a6)
    .insn r 0x0b, 3, 0, t1, a5, a1
    .insn r 0x0b, 4, 0x6, x0, a3, x0
L95:
    addi x0, x0, 46
    xor x0, a1, a0
    addi a4, a0, 70
    lui a3, 0x20003
    .insn r 0x0b, 4, 0x7, x0, t0, x0
    beq x0, x0, L96
    xor a4, x0, a3
L96:
    add t1, a2, a3
    .insn r 0x0b, 0, 0x35, x0, a0, a3
    add a3, t2, x0
    addi a4, a3, 59
    .insn r 0x0b, 3, 0, t2, a1, a4
    addi a2, a3, -80
    beq x0, x0, L97
    sw a2, 8(a6)
    add t0, a3, a2
    addi a3, t2, -94
L97:
    addi x28, x28, 1
    li t6, 0x4030c6e5
    beq a5, t6, L98
    li a0, 0x22
    ret
L98:
    .insn r 0x0b, 3, 0, t1, a0, a5
    sw t0, 4(a6)
    .insn r 0x0b, 6, 0x5, x0, x0, x0
    sw a5, 8(a6)
    addi t2, t2, -27
    lui t0, 0x2f4bf
    sw t2, 8(a6)
    beq x0, x0, L99
    .insn r 0x0b, 5, 0x6, a5, x0, x0
    .insn r 0x0b, 1, 0x17, a2, a1, a5
L99:
    .insn r 0x0b, 3, 0, a0, a0, t2
    jal t0, L100
L100:
    auipc t4, 0
    sub t4, t4, t0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L101
    li a0, 0x23
    ret
L101:
    li t0, 0xd971fe8d
    .insn r 0x0b, 2, 0x32, t0, a5, x0
    addi a3, t2, 36
    addi a4, t0, 40
    add a5, a2, t0
    bne a3, a3, L102
    add a0, a4, t0
    sw a1, 0(a6)
L102:
    .insn r 0x0b, 6, 0x7, x0, a3, x0
    addi a1, t1, 52
    beq x0, x0, L103
    .insn r 0x0b, 5, 0x7, t2, x0, x0
    addi a1, a5, 100
    addi a0, a4, -11
L103:
    add t0, t0, a2
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xdf
    beq t1, t6, L104
    li a0, 0x24
    ret
L104:
    .insn r 0x0b, 2, 0x29, t2, a3, x0
    bne x0, x0, L105
    lui a3, 0x316f7
    add a0, a1, t1
L105:
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xe9fd6702
    beq a2, t6, L106
    li a0, 0x25
    ret
L106:
    lui t1, 0xb34bc
    .insn r 0x0b, 6, 0x7, x0, a0, x0
    sw x0, 12(a6)
    .insn r 0x0b, 1, 0x1f, t2, a5, x0
    .insn r 0x0b, 2, 0x3e, a5, t0, x0
    .insn r 0x0b, 5, 0x6, a2, x0, x0
    add a3, x0, t0
    .insn r 0x0b, 0, 0x36, a0, a3, x0
    .insn r 0x0b, 0, 0x3d, a0, t1, a5
    .insn r 0x0b, 1, 0x19, t0, a4, t0
    sw t0, 12(a6)
    add a1, t0, t0
    add a5, a0, a3
    .insn r 0x0b, 0, 0x2e, x0, t1, a1
    .insn r 0x0b, 5, 0x6, a5, x0, x0
    addi a5, a4, -53
    .insn r 0x0b, 1, 0x17, t1, a1, a0
    beq x0, x0, L107
    addi t0, x0, -99
    add a0, t1, a0
    lw x0, 8(a6)
L107:
    add a1, t0, a4
    .insn r 0x0b, 3, 0, a0, t0, a2
    add t1, t2, a4
    beq t0, a4, L108
    addi a2, a5, -55
    add a3, a4, a3
    .insn r 0x0b, 2, 0x2f, t0, a1, x0
L108:
    jal x0, L109
L109:
    add t1, a4, a5
    lui a5, 0x93261
    lui a1, 0x700c1
    .insn r 0x0b, 2, 0x3f, x0, a4, x0
    bne x0, x0, L110
    .insn r 0x0b, 0, 0x2f, x0, a2, a0
L110:
    jal a4, L111
L111:
    auipc t4, 0
    sub t4, t4, a4
    li t6, 0x0
    beq t4, t6, L112
    li a0, 0x26
    ret
L112:
    li a4, 0x93488e2
    .insn r 0x0b, 6, 0x7, x0, a3, x0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x5afd672a
    beq a3, t6, L113
    li a0, 0x27
    ret
L113:
    addi a3, x0, -75
    .insn r 0x0b, 4, 0x5, x0, t2, x0
    xor t1, a3, t0
    .insn r 0x0b, 3, 0, t2, t1, t0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x44
    beq a0, t6, L114
    li a0, 0x28
    ret
L114:
    li t6, 0x700c1000
    beq a1, t6, L115
    li a0, 0x29
    ret
L115:
    li t6, 0x387fffbc
    beq a2, t6, L116
    li a0, 0x2a
    ret
L116:
    li t6, 0xffffffb5
    beq a3, t6, L117
    li a0, 0x2b
    ret
L117:
    li t6, 0x93488e2
    beq a4, t6, L118
    li a0, 0x2c
    ret
L118:
    li t6, 0x93261000
    beq a5, t6, L119
    li a0, 0x2d
    ret
L119:
    li t6, 0xc00000
    beq t0, t6, L120
    li a0, 0x2e
    ret
L120:
    li t6, 0xff3fffb5
    beq t1, t6, L121
    li a0, 0x2f
    ret
L121:
    li t6, 0xfe
    beq t2, t6, L122
    li a0, 0x30
    ret
L122:
    lw t4, 0(a6)
    li t6, 0xba70e1b3
    beq t4, t6, L123
    li a0, 0x31
    ret
L123:
    lw t4, 4(a6)
    li t6, 0xc8200000
    beq t4, t6, L124
    li a0, 0x32
    ret
L124:
    lw t4, 8(a6)
    li t6, 0xb8
    beq t4, t6, L125
    li a0, 0x33
    ret
L125:
    lw t4, 12(a6)
    li t6, 0x227d0602
    beq t4, t6, L126
    li a0, 0x34
    ret
L126:
    .insn r 0x0b, 5, 0x5, t4, x0, x0
    li t6, 0x0
    beq t4, t6, L127
    li a0, 0x35
    ret
L127:
    .insn r 0x0b, 5, 0x6, t4, x0, x0
    li t6, 0x6f
    beq t4, t6, L128
    li a0, 0x36
    ret
L128:
    .insn r 0x0b, 5, 0x7, t4, x0, x0
    li t6, 0x2a
    beq t4, t6, L129
    li a0, 0x37
    ret
L129:
    li a0, 0x0
    addi sp, sp, 128
    ret
