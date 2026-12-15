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
    li a0, 0xf4bea973
    li a1, 0xdcf4bb99
    li a2, 0xf2a4d27b
    li a3, 0xd95bafc8
    li a4, 0xe7a269f
    li a5, 0x177219d3
    li t0, 0x15ba2bdd
    li t1, 0x5c6e4337
    li t2, 0xd5e34124
    li t4, 0x2b491044
    sw t4, 0(a6)
    li t4, 0xbc688778
    sw t4, 4(a6)
    li t4, 0xcf1822ff
    sw t4, 8(a6)
    li t4, 0xab73738f
    sw t4, 12(a6)
    bne a4, x0, L1
    add a5, t0, t0
    .insn r 0x0b, 5, 0x6, t1, x0, x0
    .insn r 0x0b, 0, 0x2d, a5, t2, a4
L1:
    .insn r 0x0b, 1, 0x15, a3, t0, t2
    add a1, a2, a2
    xor t1, t2, a2
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 2, 0x35, a2, x0, x0
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 2, 0x33, a5, t2, x0
    sw t2, 8(a6)
    lw a5, 8(a6)
    .insn r 0x0b, 1, 0x19, a5, t1, a3
    bne x0, x0, L2
    lui t1, 0x8feb9
    sw x0, 12(a6)
L2:
    addi t1, a5, 75
    add a1, a0, a3
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x2f, t2, x0, a3
    add t2, a3, a3
    jal a0, L3
L3:
    auipc t4, 0
    sub t4, t4, a0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L4
    li a0, 0x1
    ret
L4:
    li a0, 0xb78ac332
    add a2, a2, a3
    add a2, a0, a0
    add t2, a2, a2
    .insn r 0x0b, 0, 0x2d, a0, t0, x0
    add a2, x0, a1
    sw a4, 12(a6)
    .insn r 0x0b, 0, 0x3f, a1, a4, t0
    .insn r 0x0b, 4, 0x7, x0, a1, x0
    .insn r 0x0b, 3, 0, a0, t1, a2
    .insn r 0x0b, 5, 0x7, t0, x0, x0
    .insn r 0x0b, 1, 0x1f, a1, a4, a4
    .insn r 0x0b, 0, 0x2d, a4, a0, a4
    add t1, t2, a0
    addi x28, x28, 1
    add a2, x0, a3
    .insn r 0x0b, 5, 0x6, a2, x0, x0
    addi a0, a2, -91
    add t1, a1, a3
    add t1, a1, a3
    .insn r 0x0b, 0, 0x37, a5, a4, t2
    .insn r 0x0b, 1, 0x1c, t0, t0, t0
    add a4, t2, x0
    add t0, a5, a0
    .insn r 0x0b, 1, 0x18, a2, a4, a5
    beq t0, a1, L5
    add a0, t1, a0
    lw t0, 12(a6)
L5:
    .insn r 0x0b, 0, 0x35, a2, a0, a4
    .insn r 0x0b, 2, 0x2b, t1, t1, x0
    lw a5, 4(a6)
    lw a3, 8(a6)
    add a1, t0, a3
    add t0, a0, t1
    .insn r 0x0b, 4, 0x6, x0, a2, x0
    .insn r 0x0b, 0, 0x37, t0, t0, t1
    add t2, t2, t0
    .insn r 0x0b, 0, 0x2d, a2, x0, x0
    .insn r 0x0b, 6, 0x6, x0, a2, x0
    bne a1, a0, L6
    lw a1, 12(a6)
    add a0, a1, a2
L6:
    .insn r 0x0b, 4, 0x5, x0, t0, x0
    addi t1, a4, -57
    bne x0, x0, L7
    .insn r 0x0b, 5, 0x7, x0, x0, x0
    add a5, a0, x0
L7:
    .insn r 0x0b, 2, 0x30, a3, t2, x0
    addi a4, t1, -8
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xd9768b27
    beq a5, t6, L8
    li a0, 0x2
    ret
L8:
    .insn r 0x0b, 0, 0x35, t1, t2, x0
    beq x0, x0, L9
    .insn r 0x0b, 0, 0x35, a5, a2, a1
    .insn r 0x0b, 4, 0x7, x0, x0, x0
L9:
    addi a3, t0, 42
    add x0, x0, a3
    .insn r 0x0b, 0, 0x36, a0, x0, t0
    add t0, a1, a5
    sw a1, 12(a6)
    jal a5, L10
L10:
    auipc t4, 0
    sub t4, t4, a5
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L11
    li a0, 0x3
    ret
L11:
    li a5, 0xe0a54652
    add a2, x0, a5
    .insn r 0x0b, 2, 0x2a, a3, a4, x0
    lw a5, 8(a6)
    addi a5, a0, -7
    .insn r 0x0b, 3, 0, x0, t1, a3
    bne a4, t1, L12
    .insn r 0x0b, 0, 0x36, a0, a1, a4
    lui a0, 0xa745d
L12:
    sw a1, 4(a6)
    .insn r 0x0b, 0, 0x2e, a4, t2, a1
    lw t1, 8(a6)
    add a3, a5, a3
    add a5, a5, a2
    .insn r 0x0b, 3, 0, a5, a2, t1
    addi x28, x28, 1
    jal a5, L13
L13:
    auipc t4, 0
    sub t4, t4, a5
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L14
    li a0, 0x4
    ret
L14:
    li a5, 0xe3417131
    add a2, a2, a5
    add t2, t2, t0
    .insn r 0x0b, 3, 0, a1, a4, x0
    .insn r 0x0b, 0, 0x3f, a1, t0, a4
    add a0, t0, t1
    .insn r 0x0b, 4, 0x6, x0, a5, x0
    .insn r 0x0b, 1, 0x14, a5, a5, t0
    add a2, t0, a0
    addi a3, t2, -28
    .insn r 0x0b, 1, 0x18, a2, a5, a3
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xf5758abd
    beq a3, t6, L15
    li a0, 0x5
    ret
L15:
    lw t2, 0(a6)
    addi t1, x0, -89
    xor a1, a2, a2
    beq x0, x0, L16
    lui x0, 0xd86a6
L16:
    .insn r 0x0b, 0, 0x36, a3, a3, a0
    .insn r 0x0b, 1, 0x17, t2, x0, x0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    lw t1, 12(a6)
    add x0, a2, a1
    jal t2, L17
L17:
    auipc t4, 0
    sub t4, t4, t2
    li t6, 0x0
    beq t4, t6, L18
    li a0, 0x6
    ret
L18:
    li t2, 0x13cc5332
    lw a0, 8(a6)
    xor a5, a0, a2
    .insn r 0x0b, 6, 0x7, x0, a5, x0
    .insn r 0x0b, 3, 0, t0, a3, a1
    .insn r 0x0b, 0, 0x2d, a4, t2, t2
    .insn r 0x0b, 1, 0x15, t1, a5, t2
    add t2, a1, a3
    addi a1, x0, -45
    lui a3, 0xe778a
    jal t2, L19
L19:
    auipc t4, 0
    sub t4, t4, t2
    li t6, 0x0
    beq t4, t6, L20
    li a0, 0x7
    ret
L20:
    li t2, 0xeabfaf0b
    sw a2, 4(a6)
    addi a1, t0, -64
    lw a0, 0(a6)
    sw a4, 12(a6)
    addi x28, x28, 1
    add t2, a1, a0
    .insn r 0x0b, 2, 0x3e, t0, a3, x0
    add a0, a4, t1
    .insn r 0x0b, 2, 0x2d, t1, a2, x0
    .insn r 0x0b, 6, 0x7, x0, a2, x0
    .insn r 0x0b, 1, 0x15, a2, t1, a4
    beq a4, t2, L21
    .insn r 0x0b, 1, 0x1c, a1, t1, a4
    .insn r 0x0b, 0, 0x36, t2, a0, a3
L21:
    .insn r 0x0b, 2, 0x33, x0, t2, x0
    .insn r 0x0b, 0, 0x36, a5, t1, a5
    .insn r 0x0b, 0, 0x35, x0, t1, t1
    beq a5, a4, L22
    xor t0, a3, x0
L22:
    .insn r 0x0b, 0, 0x37, a4, a4, a3
    .insn r 0x0b, 5, 0x5, a0, x0, x0
    addi x28, x28, 1
    addi a1, t1, -82
    .insn r 0x0b, 3, 0, a0, a4, x0
    addi a5, x0, 97
    add x0, t1, a4
    sw a3, 4(a6)
    .insn r 0x0b, 3, 0, t1, a3, x0
    .insn r 0x0b, 1, 0x1f, x0, x0, t0
    addi a1, a4, 70
    .insn r 0x0b, 4, 0x6, x0, t0, x0
    lw a3, 12(a6)
    addi x28, x28, 1
    li t6, 0x7fc00000
    beq a4, t6, L23
    li a0, 0x8
    ret
L23:
    add t1, a1, x0
    jal a0, L24
L24:
    auipc t4, 0
    sub t4, t4, a0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L25
    li a0, 0x9
    ret
L25:
    li a0, 0xb5019071
    addi t2, a1, -7
    sw t1, 0(a6)
    .insn r 0x0b, 2, 0x28, t1, a4, x0
    add a4, a3, a5
    add a4, a4, a1
    .insn r 0x0b, 0, 0x35, a4, t0, a2
    addi a1, t2, -10
    .insn r 0x0b, 0, 0x3d, a3, x0, a5
    xor t2, t1, a4
    .insn r 0x0b, 4, 0x5, x0, a0, x0
    .insn r 0x0b, 3, 0, a0, a5, t2
    .insn r 0x0b, 3, 0, a2, t2, t2
    lw a4, 4(a6)
    add a1, a0, x0
    .insn r 0x0b, 2, 0x2c, a2, a2, x0
    jal a0, L26
L26:
    auipc t4, 0
    sub t4, t4, a0
    li t6, 0x0
    beq t4, t6, L27
    li a0, 0xa
    ret
L27:
    li a0, 0x90e03610
    .insn r 0x0b, 1, 0x14, a3, a1, a5
    .insn r 0x0b, 0, 0x3d, a3, a0, t0
    beq x0, a3, L28
    sw t2, 12(a6)
    lw a4, 4(a6)
    lw a5, 8(a6)
L28:
    .insn r 0x0b, 4, 0x7, x0, a2, x0
    bne x0, x0, L29
    sw a2, 8(a6)
L29:
    addi a5, a2, 63
    .insn r 0x0b, 0, 0x35, a5, t1, t1
    .insn r 0x0b, 5, 0x7, a2, x0, x0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xe778a000
    beq t0, t6, L30
    li a0, 0xb
    ret
L30:
    beq t0, a4, L31
    sw a4, 8(a6)
    addi a5, a5, 33
    .insn r 0x0b, 3, 0, a5, a3, t2
L31:
    beq x0, x0, L32
    lw t1, 4(a6)
    .insn r 0x0b, 2, 0x3e, a3, a1, x0
L32:
    .insn r 0x0b, 0, 0x3f, a2, t0, t1
    xor t2, a5, a2
    .insn r 0x0b, 0, 0x3e, a5, t0, t1
    addi x28, x28, 1
    .insn r 0x0b, 1, 0x1e, x0, t0, a4
    .insn r 0x0b, 0, 0x35, a3, x0, a0
    add a2, a5, x0
    lw a1, 0(a6)
    sw x0, 4(a6)
    add a0, a5, a0
    add a1, a0, a5
    .insn r 0x0b, 0, 0x2d, a0, t1, x0
    lui a1, 0x4d9e7
    lw t0, 12(a6)
    add t0, x0, a5
    .insn r 0x0b, 3, 0, a5, a3, t2
    bne x0, a3, L33
    sw t0, 8(a6)
    .insn r 0x0b, 0, 0x36, t1, a2, a0
    .insn r 0x0b, 2, 0x32, a5, a3, x0
L33:
    .insn r 0x0b, 5, 0x5, a4, x0, x0
    addi x28, x28, 1
    add t0, a2, a4
    .insn r 0x0b, 3, 0, a0, a5, a1
    .insn r 0x0b, 0, 0x35, t0, t0, a1
    .insn r 0x0b, 5, 0x7, a5, x0, x0
    add t0, t2, a1
    jal t2, L34
L34:
    auipc t4, 0
    sub t4, t4, t2
    li t6, 0x0
    beq t4, t6, L35
    li a0, 0xc
    ret
L35:
    li t2, 0x4ad7ce3b
    add t2, a3, a1
    add x0, a4, t1
    jal a0, L36
L36:
    auipc t4, 0
    sub t4, t4, a0
    li t6, 0x0
    beq t4, t6, L37
    li a0, 0xd
    ret
L37:
    li a0, 0x7592a6af
    add t1, x0, a5
    .insn r 0x0b, 5, 0x5, a3, x0, x0
    .insn r 0x0b, 1, 0x18, a0, a5, a1
    add a4, a5, a2
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x6f
    beq a3, t6, L38
    li a0, 0xe
    ret
L38:
    add a0, a5, a2
    .insn r 0x0b, 3, 0, a1, a2, t1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x2f, a0, a1, a2
    add a4, a5, a2
    jal x0, L39
L39:
    .insn r 0x0b, 1, 0x1d, a4, a1, a3
    bne x0, x0, L40
    lw a1, 8(a6)
L40:
    sw t2, 8(a6)
    jal t2, L41
L41:
    auipc t4, 0
    sub t4, t4, t2
    li t6, 0x0
    beq t4, t6, L42
    li a0, 0xf
    ret
L42:
    li t2, 0xa82270f6
    bne a2, t0, L43
    .insn r 0x0b, 5, 0x7, t1, x0, x0
    addi t2, a1, -78
L43:
    .insn r 0x0b, 0, 0x3f, a5, a3, x0
    .insn r 0x0b, 4, 0x7, x0, a2, x0
    .insn r 0x0b, 0, 0x2e, a3, t1, a1
    add a0, x0, a1
    addi t2, a3, -14
    add a5, a2, a2
    .insn r 0x0b, 6, 0x6, x0, a4, x0
    add a0, a1, a0
    add a3, a5, a2
    .insn r 0x0b, 3, 0, t2, x0, a3
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x3f
    beq a4, t6, L44
    li a0, 0x10
    ret
L44:
    sw t0, 8(a6)
    addi x28, x28, 1
    lw x0, 12(a6)
    .insn r 0x0b, 0, 0x2f, a1, t2, a1
    lw x0, 12(a6)
    .insn r 0x0b, 1, 0x1e, t1, t2, t1
    addi a3, a3, -46
    .insn r 0x0b, 6, 0x7, x0, a3, x0
    .insn r 0x0b, 3, 0, a2, a4, t1
    sw a5, 4(a6)
    .insn r 0x0b, 5, 0x6, a1, x0, x0
    .insn r 0x0b, 1, 0x17, t2, a4, a3
    .insn r 0x0b, 1, 0x1e, t0, x0, a3
    .insn r 0x0b, 0, 0x3e, a5, a0, x0
    jal a0, L45
L45:
    auipc t4, 0
    sub t4, t4, a0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L46
    li a0, 0x11
    ret
L46:
    li a0, 0x7d98608b
    lui a0, 0xbb875
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xbb875000
    beq a0, t6, L47
    li a0, 0x12
    ret
L47:
    lw t0, 8(a6)
    .insn r 0x0b, 2, 0x2c, t2, t2, x0
    add t1, a2, t0
    sw t0, 8(a6)
    .insn r 0x0b, 6, 0x6, x0, a0, x0
    bne a1, t2, L48
    add t0, x0, t2
L48:
    .insn r 0x0b, 4, 0x7, x0, x0, x0
    add a0, a1, a3
    .insn r 0x0b, 0, 0x35, t1, a0, a2
    add x0, a0, a5
    bne a1, t0, L49
    add t0, a2, x0
    .insn r 0x0b, 2, 0x2c, t2, a0, x0
L49:
    addi t0, a3, 74
    bne x0, a0, L50
    .insn r 0x0b, 0, 0x2f, t1, a4, a5
L50:
    bne a3, a2, L51
    xor a5, a3, a3
L51:
    add t1, x0, a4
    addi a0, a0, 95
    add t0, t2, a2
    xor a4, x0, t0
    bne a1, t2, L52
    .insn r 0x0b, 0, 0x3d, a4, a1, t1
    add a0, a2, t0
    add a2, t2, a2
L52:
    addi a1, a5, -22
    addi t2, t1, -17
    jal a0, L53
L53:
    auipc t4, 0
    sub t4, t4, a0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L54
    li a0, 0x13
    ret
L54:
    li a0, 0x35000895
    .insn r 0x0b, 5, 0x5, t1, x0, x0
    .insn r 0x0b, 3, 0, a1, a0, a1
    lw x0, 12(a6)
    .insn r 0x0b, 4, 0x5, x0, a0, x0
    .insn r 0x0b, 1, 0x1e, t0, a3, a1
    .insn r 0x0b, 0, 0x37, t2, a1, a2
    .insn r 0x0b, 0, 0x2f, a5, a0, a0
    jal t1, L55
L55:
    auipc t4, 0
    sub t4, t4, t1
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
    li t1, 0xa4f8cbd8
    beq x0, x0, L57
    add t2, a1, a2
    .insn r 0x0b, 4, 0x6, x0, a1, x0
    .insn r 0x0b, 6, 0x6, x0, a4, x0
L57:
    addi x28, x28, 1
    addi x28, x28, 1
    add a1, t0, a3
    addi t0, t1, -72
    .insn r 0x0b, 0, 0x35, a1, a0, t1
    .insn r 0x0b, 4, 0x7, x0, a3, x0
    .insn r 0x0b, 0, 0x2e, a1, t2, t0
    lui a4, 0xfc944
    .insn r 0x0b, 0, 0x35, a5, a3, a1
    add a4, x0, a0
    add a1, a0, a3
    .insn r 0x0b, 1, 0x17, t2, t2, a2
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    lw t2, 4(a6)
    addi a0, a3, 97
    .insn r 0x0b, 3, 0, t0, t1, t2
    lw a0, 0(a6)
    .insn r 0x0b, 3, 0, t1, a3, t0
    sw a2, 4(a6)
    .insn r 0x0b, 4, 0x5, x0, t2, x0
    add a1, x0, x0
    .insn r 0x0b, 5, 0x7, a1, x0, x0
    .insn r 0x0b, 0, 0x3d, a2, x0, a3
    jal a5, L58
L58:
    auipc t4, 0
    sub t4, t4, a5
    li t6, 0x0
    beq t4, t6, L59
    li a0, 0x15
    ret
L59:
    li a5, 0xde89f2a
    beq a3, x0, L60
    xor a0, t1, t0
L60:
    .insn r 0x0b, 2, 0x2d, a4, a1, x0
    addi t2, a4, -13
    .insn r 0x0b, 1, 0x18, t2, t1, a3
    add x0, a1, t0
    jal t0, L61
L61:
    auipc t4, 0
    sub t4, t4, t0
    li t6, 0x0
    beq t4, t6, L62
    li a0, 0x16
    ret
L62:
    li t0, 0xdf47828e
    lw a0, 8(a6)
    .insn r 0x0b, 6, 0x7, x0, x0, x0
    addi a2, t2, -10
    .insn r 0x0b, 1, 0x1e, a1, a1, a5
    .insn r 0x0b, 0, 0x3e, a4, a4, a4
    .insn r 0x0b, 5, 0x6, t2, x0, x0
    sw x0, 12(a6)
    lw a3, 0(a6)
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    lui t0, 0xc419b
    bne x0, x0, L63
    lw t2, 12(a6)
    add t0, t2, a5
L63:
    .insn r 0x0b, 1, 0x15, t0, x0, a1
    beq x0, x0, L64
    .insn r 0x0b, 0, 0x37, a0, t0, a3
L64:
    bne x0, x0, L65
    addi t2, a2, -27
    add a0, a3, a2
L65:
    addi t0, a5, -1
    add a3, a3, t0
    xor a4, a4, a3
    addi x28, x28, 1
    lw a4, 8(a6)
    lw a4, 12(a6)
    .insn r 0x0b, 2, 0x2f, t1, t0, x0
    .insn r 0x0b, 3, 0, t2, a3, t1
    beq x0, x0, L66
    addi a0, a5, -45
    .insn r 0x0b, 0, 0x2d, a4, a0, a1
    .insn r 0x0b, 1, 0x1d, a5, a5, a4
L66:
    .insn r 0x0b, 5, 0x5, a2, x0, x0
    .insn r 0x0b, 0, 0x2d, a1, t2, a2
    .insn r 0x0b, 0, 0x36, t0, t1, t2
    jal t1, L67
L67:
    auipc t4, 0
    sub t4, t4, t1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L68
    li a0, 0x17
    ret
L68:
    li t1, 0xe2090f65
    .insn r 0x0b, 0, 0x3e, a5, a3, x0
    lw t2, 8(a6)
    .insn r 0x0b, 0, 0x3f, a1, a2, a5
    bne x0, x0, L69
    .insn r 0x0b, 0, 0x3f, t2, a2, a4
    .insn r 0x0b, 6, 0x5, x0, x0, x0
L69:
    .insn r 0x0b, 0, 0x2d, t0, a0, t2
    .insn r 0x0b, 0, 0x3f, a5, t0, a2
    .insn r 0x0b, 3, 0, a1, a2, x0
    jal a0, L70
L70:
    auipc t4, 0
    sub t4, t4, a0
    li t6, 0x0
    beq t4, t6, L71
    li a0, 0x18
    ret
L71:
    li a0, 0x957e6d8e
    .insn r 0x0b, 1, 0x15, a0, t0, a2
    lw a1, 4(a6)
    add t2, t0, a1
    addi x28, x28, 1
    li t6, 0x3f
    beq a1, t6, L72
    li a0, 0x19
    ret
L72:
    add x0, a3, t1
    addi a4, t2, -80
    .insn r 0x0b, 2, 0x37, t0, a5, x0
    beq x0, x0, L73
    .insn r 0x0b, 0, 0x2f, a2, a0, t2
    lui t1, 0x3c346
    .insn r 0x0b, 3, 0, t1, t0, t0
L73:
    .insn r 0x0b, 0, 0x3f, a0, t0, t2
    add a0, a5, t2
    addi x28, x28, 1
    li t6, 0x3f
    beq a1, t6, L74
    li a0, 0x1a
    ret
L74:
    jal t0, L75
L75:
    auipc t4, 0
    sub t4, t4, t0
    li t6, 0x0
    beq t4, t6, L76
    li a0, 0x1b
    ret
L76:
    li t0, 0x94d32de
    .insn r 0x0b, 6, 0x7, x0, t0, x0
    sw t1, 0(a6)
    .insn r 0x0b, 0, 0x3e, t1, a5, t0
    .insn r 0x0b, 0, 0x37, x0, t2, t1
    .insn r 0x0b, 2, 0x2a, t1, x0, x0
    jal a3, L77
L77:
    auipc t4, 0
    sub t4, t4, a3
    li t6, 0x0
    beq t4, t6, L78
    li a0, 0x1c
    ret
L78:
    li a3, 0x1aa207ee
    lw a3, 12(a6)
    xor a0, a0, t0
    add t2, a4, a2
    add t0, a3, a1
    .insn r 0x0b, 5, 0x5, a1, x0, x0
    .insn r 0x0b, 1, 0x16, t2, a2, a5
    .insn r 0x0b, 0, 0x3f, t1, t1, a0
    .insn r 0x0b, 2, 0x3a, t1, a0, x0
    xor t0, x0, a0
    add a3, a5, x0
    add a5, a1, x0
    .insn r 0x0b, 0, 0x36, a4, a0, t1
    sw a4, 4(a6)
    addi t0, a4, -83
    .insn r 0x0b, 3, 0, a4, a1, a5
    .insn r 0x0b, 5, 0x7, t0, x0, x0
    jal a5, L79
L79:
    auipc t4, 0
    sub t4, t4, a5
    li t6, 0x0
    beq t4, t6, L80
    li a0, 0x1d
    ret
L80:
    li a5, 0xd7c9ad34
    .insn r 0x0b, 0, 0x2f, a4, a1, a4
    bne a2, x0, L81
    .insn r 0x0b, 1, 0x1c, a0, x0, a2
L81:
    .insn r 0x0b, 3, 0, a0, t1, t1
    .insn r 0x0b, 2, 0x33, x0, a0, x0
    .insn r 0x0b, 0, 0x37, a1, a2, x0
    addi a0, a3, -82
    sw t2, 0(a6)
    .insn r 0x0b, 0, 0x2f, a2, a4, t1
    .insn r 0x0b, 0, 0x35, a2, t2, x0
    addi a0, t0, -68
    .insn r 0x0b, 1, 0x1a, a3, t2, a5
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x18
    beq a4, t6, L82
    li a0, 0x1e
    ret
L82:
    lui a0, 0x11819
    .insn r 0x0b, 5, 0x5, t0, x0, x0
    .insn r 0x0b, 0, 0x37, a4, t2, a4
    bne t1, a0, L83
    add a5, t1, a0
L83:
    .insn r 0x0b, 2, 0x39, t1, t2, x0
    .insn r 0x0b, 5, 0x5, a4, x0, x0
    .insn r 0x0b, 1, 0x1c, t0, a4, t1
    add t2, a4, x0
    add a1, t2, a4
    sw a0, 8(a6)
    .insn r 0x0b, 4, 0x6, x0, a3, x0
    xor a0, x0, t2
    add a5, a0, t2
    bne t1, a5, L84
    lui a0, 0xb1d7f
    .insn r 0x0b, 5, 0x6, a1, x0, x0
L84:
    .insn r 0x0b, 0, 0x35, t2, t0, a4
    lui t2, 0x6b7db
    beq a4, a2, L85
    add x0, t0, a5
    .insn r 0x0b, 0, 0x37, a2, x0, a4
    addi t2, x0, 98
L85:
    .insn r 0x0b, 1, 0x1c, t2, a4, a1
    jal x0, L86
L86:
    .insn r 0x0b, 6, 0x5, x0, a0, x0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x90
    beq t0, t6, L87
    li a0, 0x1f
    ret
L87:
    addi a5, t2, -27
    sw a5, 12(a6)
    .insn r 0x0b, 0, 0x2f, t0, a3, t1
    .insn r 0x0b, 0, 0x2f, t0, a1, t0
    xor x0, t0, a5
    lw a0, 0(a6)
    addi t2, a4, -97
    .insn r 0x0b, 1, 0x1f, a0, a5, a4
    .insn r 0x0b, 5, 0x5, t1, x0, x0
    .insn r 0x0b, 0, 0x2e, t1, t1, x0
    .insn r 0x0b, 3, 0, t2, t2, a0
    jal a1, L88
L88:
    auipc t4, 0
    sub t4, t4, a1
    li t6, 0x0
    beq t4, t6, L89
    li a0, 0x20
    ret
L89:
    li a1, 0x6f1cc816
    lui t2, 0x31acb
    .insn r 0x0b, 2, 0x2b, a2, a1, x0
    lw a4, 4(a6)
    .insn r 0x0b, 0, 0x37, a2, a5, t0
    lw a0, 4(a6)
    beq t1, t2, L90
    .insn r 0x0b, 0, 0x2e, a3, t1, t0
L90:
    addi a0, t0, 5
    .insn r 0x0b, 3, 0, t0, t0, t2
    .insn r 0x0b, 3, 0, t0, t2, t2
    .insn r 0x0b, 2, 0x28, a2, a5, x0
    .insn r 0x0b, 0, 0x2d, a5, a4, t1
    lui t0, 0x915e6
    addi t0, a3, -25
    jal a2, L91
L91:
    auipc t4, 0
    sub t4, t4, a2
    li t6, 0x0
    beq t4, t6, L92
    li a0, 0x21
    ret
L92:
    li a2, 0x30654f77
    .insn r 0x0b, 2, 0x30, t2, t2, x0
    lui a0, 0xfc6fa
    sw a5, 8(a6)
    .insn r 0x0b, 0, 0x3e, a3, a2, a4
    .insn r 0x0b, 3, 0, a5, t0, a2
    .insn r 0x0b, 2, 0x28, t2, t1, x0
    beq a4, x0, L93
    add a2, x0, a2
    add a0, a3, a2
    sw a0, 8(a6)
L93:
    add t0, a3, t0
    jal a4, L94
L94:
    auipc t4, 0
    sub t4, t4, a4
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L95
    li a0, 0x22
    ret
L95:
    li a4, 0x698fc869
    .insn r 0x0b, 2, 0x36, t1, a4, x0
    addi x28, x28, 1
    .insn r 0x0b, 5, 0x6, a3, x0, x0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x30654f77
    beq a2, t6, L96
    li a0, 0x23
    ret
L96:
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 5, 0x7, a3, x0, x0
    add a1, a1, a3
    .insn r 0x0b, 0, 0x2e, a4, a5, a0
    addi t1, a3, -27
    bne x0, x0, L97
    .insn r 0x0b, 0, 0x37, x0, t1, a2
    .insn r 0x0b, 2, 0x33, a2, a0, x0
    lw a2, 8(a6)
L97:
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x6f1cc8f4
    beq a1, t6, L98
    li a0, 0x24
    ret
L98:
    lw t2, 4(a6)
    add t2, t0, a2
    jal a5, L99
L99:
    auipc t4, 0
    sub t4, t4, a5
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L100
    li a0, 0x25
    ret
L100:
    li a5, 0x55443e03
    add a5, a1, a4
    .insn r 0x0b, 0, 0x2d, t1, t0, a4
    addi x28, x28, 1
    addi x28, x28, 1
    sw a5, 0(a6)
    sw a4, 0(a6)
    addi t2, a0, 71
    bne x0, x0, L101
    .insn r 0x0b, 1, 0x1f, a3, a3, a1
L101:
    beq x0, x0, L102
    .insn r 0x0b, 1, 0x14, a1, a4, a3
    .insn r 0x0b, 0, 0x2d, t2, a1, t0
    .insn r 0x0b, 5, 0x6, a4, x0, x0
L102:
    jal x0, L103
L103:
    .insn r 0x0b, 0, 0x2f, a4, a5, a1
    .insn r 0x0b, 3, 0, t1, t2, a5
    jal t2, L104
L104:
    auipc t4, 0
    sub t4, t4, t2
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L105
    li a0, 0x26
    ret
L105:
    li t2, 0xcb53a402
    addi a2, t1, 93
    .insn r 0x0b, 4, 0x6, x0, a0, x0
    addi a1, x0, -24
    xor a5, a4, a1
    .insn r 0x0b, 0, 0x2f, a5, a2, a1
    jal a3, L106
L106:
    auipc t4, 0
    sub t4, t4, a3
    li t6, 0x0
    beq t4, t6, L107
    li a0, 0x27
    ret
L107:
    li a3, 0x9742510f
    lui t2, 0xbcead
    bne t2, a5, L108
    .insn r 0x0b, 3, 0, a5, a5, t2
    xor a4, a5, x0
    sw x0, 4(a6)
L108:
    lw a2, 4(a6)
    .insn r 0x0b, 0, 0x37, t0, t2, t1
    .insn r 0x0b, 2, 0x34, a1, x0, x0
    .insn r 0x0b, 3, 0, a2, a0, t1
    lw a0, 8(a6)
    lw a0, 4(a6)
    .insn r 0x0b, 5, 0x6, a5, x0, x0
    .insn r 0x0b, 1, 0x15, t0, t2, a0
    .insn r 0x0b, 1, 0x1d, t0, a2, a3
    .insn r 0x0b, 2, 0x28, t2, a2, x0
    beq a0, t1, L109
    .insn r 0x0b, 0, 0x2f, a2, a5, x0
    .insn r 0x0b, 4, 0x7, x0, a4, x0
    addi x0, t2, 23
L109:
    bne x0, x0, L110
    .insn r 0x0b, 5, 0x7, a4, x0, x0
    add a0, a3, t1
    .insn r 0x0b, 5, 0x5, t2, x0, x0
L110:
    addi a2, a1, -69
    xor a3, t0, t1
    add a4, t1, t0
    .insn r 0x0b, 3, 0, a5, a4, a3
    add a2, t2, a3
    addi a5, x0, -6
    lw a5, 0(a6)
    addi x28, x28, 1
    lw t0, 12(a6)
    .insn r 0x0b, 5, 0x6, t0, x0, x0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x974251fb
    beq a0, t6, L111
    li a0, 0x28
    ret
L111:
    li t6, 0x0
    beq a1, t6, L112
    li a0, 0x29
    ret
L112:
    li t6, 0x53a780fd
    beq a2, t6, L113
    li a0, 0x2a
    ret
L113:
    li t6, 0x53a780fd
    beq a3, t6, L114
    li a0, 0x2b
    ret
L114:
    li t6, 0x53a780fd
    beq a4, t6, L115
    li a0, 0x2c
    ret
L115:
    li t6, 0x698fc869
    beq a5, t6, L116
    li a0, 0x2d
    ret
L116:
    li t6, 0x75
    beq t0, t6, L117
    li a0, 0x2e
    ret
L117:
    li t6, 0xec
    beq t1, t6, L118
    li a0, 0x2f
    ret
L118:
    li t6, 0x0
    beq t2, t6, L119
    li a0, 0x30
    ret
L119:
    lw t4, 0(a6)
    li t6, 0x698fc869
    beq t4, t6, L120
    li a0, 0x31
    ret
L120:
    lw t4, 4(a6)
    li t6, 0xde89f18
    beq t4, t6, L121
    li a0, 0x32
    ret
L121:
    lw t4, 8(a6)
    li t6, 0x76154f77
    beq t4, t6, L122
    li a0, 0x33
    ret
L122:
    lw t4, 12(a6)
    li t6, 0xffffffe5
    beq t4, t6, L123
    li a0, 0x34
    ret
L123:
    .insn r 0x0b, 5, 0x5, t4, x0, x0
    li t6, 0x0
    beq t4, t6, L124
    li a0, 0x35
    ret
L124:
    .insn r 0x0b, 5, 0x6, t4, x0, x0
    li t6, 0x75
    beq t4, t6, L125
    li a0, 0x36
    ret
L125:
    .insn r 0x0b, 5, 0x7, t4, x0, x0
    li t6, 0x67
    beq t4, t6, L126
    li a0, 0x37
    ret
L126:
    li a0, 0x0
    addi sp, sp, 128
    ret
