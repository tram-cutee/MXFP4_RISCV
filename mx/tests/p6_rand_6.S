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
    li a0, 0xcb1855fe
    li a1, 0x92e5dfe8
    li a2, 0xd26b9496
    li a3, 0x14a03569
    li a4, 0x7c2b3abe
    li a5, 0xc320a473
    li t0, 0x42f9a039
    li t1, 0x96d3737
    li t2, 0x1d9a88
    li t4, 0x254499c7
    sw t4, 0(a6)
    li t4, 0xa9ae7a34
    sw t4, 4(a6)
    li t4, 0x9623d7cf
    sw t4, 8(a6)
    li t4, 0x78629522
    sw t4, 12(a6)
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xc320a473
    beq a5, t6, L1
    li a0, 0x1
    ret
L1:
    addi t0, t0, 37
    add x0, t2, a4
    .insn r 0x0b, 0, 0x35, a2, t0, a5
    beq a4, t1, L2
    .insn r 0x0b, 2, 0x38, a0, a1, x0
L2:
    jal a5, L3
L3:
    auipc t4, 0
    sub t4, t4, a5
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L4
    li a0, 0x2
    ret
L4:
    li a5, 0xd52d5759
    jal t2, L5
L5:
    auipc t4, 0
    sub t4, t4, t2
    li t6, 0x0
    beq t4, t6, L6
    li a0, 0x3
    ret
L6:
    li t2, 0xf8540d95
    .insn r 0x0b, 5, 0x7, a0, x0, x0
    .insn r 0x0b, 0, 0x2d, a0, a5, x0
    .insn r 0x0b, 0, 0x37, t0, a1, x0
    add t0, a3, a2
    .insn r 0x0b, 3, 0, t1, a0, a3
    add a1, t2, x0
    xor t1, t0, a4
    .insn r 0x0b, 6, 0x5, x0, a0, x0
    .insn r 0x0b, 2, 0x2f, a3, a1, x0
    bne x0, x0, L7
    .insn r 0x0b, 5, 0x5, a3, x0, x0
    sw t1, 8(a6)
L7:
    lw a2, 4(a6)
    addi t0, a2, -96
    add x0, a5, a3
    lw t1, 8(a6)
    addi x28, x28, 1
    addi x28, x28, 1
    addi t0, t1, 25
    xor a0, t1, a5
    add a3, x0, a4
    lw t0, 4(a6)
    jal a4, L8
L8:
    auipc t4, 0
    sub t4, t4, a4
    li t6, 0x0
    beq t4, t6, L9
    li a0, 0x4
    ret
L9:
    li a4, 0x9fb04eb0
    add a0, x0, x0
    .insn r 0x0b, 2, 0x28, a2, t1, x0
    addi a0, t0, 100
    beq t2, t1, L10
    addi a2, a5, -63
    .insn r 0x0b, 0, 0x2d, t1, x0, a5
L10:
    add a3, a0, t1
    .insn r 0x0b, 1, 0x1c, a0, t2, a2
    .insn r 0x0b, 0, 0x2f, t2, t1, t1
    add t0, t1, t1
    lw t2, 12(a6)
    add a0, a5, a4
    add t1, a4, a4
    sw t1, 8(a6)
    add t1, t2, a0
    lui a1, 0xd543
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x44cf6dd9
    beq a3, t6, L11
    li a0, 0x5
    ret
L11:
    .insn r 0x0b, 1, 0x1d, a5, a1, t0
    sw a1, 4(a6)
    .insn r 0x0b, 0, 0x2f, a0, a2, t2
    .insn r 0x0b, 2, 0x2e, t1, x0, x0
    jal x0, L12
L12:
    add a5, a5, a3
    add x0, t0, a3
    .insn r 0x0b, 3, 0, t1, t1, a0
    .insn r 0x0b, 6, 0x7, x0, t2, x0
    addi t2, a5, -31
    .insn r 0x0b, 6, 0x7, x0, a2, x0
    lw a1, 0(a6)
    .insn r 0x0b, 2, 0x39, a3, t2, x0
    add t2, a3, t0
    .insn r 0x0b, 0, 0x3d, a0, a1, t1
    add a5, a1, a1
    add a0, t0, a4
    addi t2, a3, -29
    addi a1, t2, -77
    .insn r 0x0b, 0, 0x2d, a2, a5, a1
    .insn r 0x0b, 0, 0x2e, a1, t0, a0
    lui t0, 0xa91
    addi x0, x0, -31
    add t2, a2, a3
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xa91000
    beq t0, t6, L13
    li a0, 0x6
    ret
L13:
    sw t1, 8(a6)
    addi a1, a3, 94
    .insn r 0x0b, 5, 0x5, x0, x0, x0
    jal a0, L14
L14:
    auipc t4, 0
    sub t4, t4, a0
    li t6, 0x0
    beq t4, t6, L15
    li a0, 0x7
    ret
L15:
    li a0, 0x1eb28a28
    lw t0, 12(a6)
    .insn r 0x0b, 0, 0x35, a3, a2, t1
    lui a0, 0x5ef91
    .insn r 0x0b, 0, 0x2d, t1, a0, a4
    .insn r 0x0b, 0, 0x36, t1, a1, a3
    .insn r 0x0b, 1, 0x1f, a4, t2, a0
    jal a5, L16
L16:
    auipc t4, 0
    sub t4, t4, a5
    li t6, 0x0
    beq t4, t6, L17
    li a0, 0x8
    ret
L17:
    li a5, 0x97787305
    addi a2, a4, -67
    .insn r 0x0b, 0, 0x3d, a4, t2, t2
    .insn r 0x0b, 4, 0x7, x0, a1, x0
    addi a1, a2, 86
    bne a3, a2, L18
    .insn r 0x0b, 0, 0x3d, t0, t1, x0
L18:
    lw t0, 8(a6)
    .insn r 0x0b, 6, 0x5, x0, a4, x0
    add a0, t1, t1
    add a3, t0, x0
    .insn r 0x0b, 2, 0x32, a2, a2, x0
    sw t0, 0(a6)
    jal a2, L19
L19:
    auipc t4, 0
    sub t4, t4, a2
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L20
    li a0, 0x9
    ret
L20:
    li a2, 0x721da0d9
    .insn r 0x0b, 1, 0x18, a4, t2, t1
    lw t0, 4(a6)
    addi t2, a5, -25
    .insn r 0x0b, 1, 0x1d, a5, t2, a0
    .insn r 0x0b, 0, 0x3f, a0, t2, t1
    .insn r 0x0b, 3, 0, a1, a0, a3
    add t2, a0, a4
    .insn r 0x0b, 2, 0x3a, a2, a3, x0
    .insn r 0x0b, 3, 0, a2, x0, a2
    sw a3, 12(a6)
    .insn r 0x0b, 0, 0x2e, a2, a1, a1
    .insn r 0x0b, 0, 0x2f, a5, a4, a3
    .insn r 0x0b, 0, 0x3e, t1, a4, t2
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x7fc0007f
    beq a4, t6, L21
    li a0, 0xa
    ret
L21:
    xor t2, t0, a2
    jal a0, L22
L22:
    auipc t4, 0
    sub t4, t4, a0
    li t6, 0x0
    beq t4, t6, L23
    li a0, 0xb
    ret
L23:
    li a0, 0x5179b50d
    beq t2, a0, L24
    add a5, t0, t2
    add t2, a5, a0
    add a0, a5, t0
L24:
    .insn r 0x0b, 2, 0x34, a2, a1, x0
    addi a0, a3, 96
    add t1, t2, t0
    .insn r 0x0b, 5, 0x5, a0, x0, x0
    .insn r 0x0b, 4, 0x5, x0, t2, x0
    addi t0, a1, 86
    add a4, a2, a1
    beq x0, x0, L25
    .insn r 0x0b, 1, 0x1b, t0, x0, x0
    lui a5, 0x31613
L25:
    bne t2, a1, L26
    .insn r 0x0b, 3, 0, a3, a3, x0
    xor x0, a4, x0
    .insn r 0x0b, 3, 0, t0, x0, a3
L26:
    lw a3, 0(a6)
    jal a0, L27
L27:
    auipc t4, 0
    sub t4, t4, a0
    li t6, 0x0
    beq t4, t6, L28
    li a0, 0xc
    ret
L28:
    li a0, 0x5d2ba1ec
    bne x0, x0, L29
    xor x0, a5, x0
    .insn r 0x0b, 1, 0x1a, a4, x0, a2
L29:
    sw a1, 12(a6)
    bne x0, x0, L30
    .insn r 0x0b, 4, 0x5, x0, a5, x0
    lw t0, 0(a6)
    .insn r 0x0b, 3, 0, a3, x0, a1
L30:
    .insn r 0x0b, 0, 0x36, a0, t2, t2
    add t2, a1, t0
    add a2, a3, x0
    addi t1, a4, 100
    .insn r 0x0b, 2, 0x35, a0, x0, x0
    sw a5, 0(a6)
    .insn r 0x0b, 5, 0x5, a0, x0, x0
    bne x0, x0, L31
    lui t0, 0x33cca
    addi a4, a1, -46
L31:
    addi t2, t0, -44
    xor a2, a4, a3
    .insn r 0x0b, 1, 0x17, a1, t2, a3
    li t6, 0x33cc9fd4
    beq t2, t6, L32
    li a0, 0xd
    ret
L32:
    .insn r 0x0b, 0, 0x3d, a0, a1, a1
    .insn r 0x0b, 5, 0x5, t1, x0, x0
    .insn r 0x0b, 0, 0x2d, a1, a2, t1
    addi x0, a4, -62
    add a3, t0, t2
    bne x0, x0, L33
    lw t2, 4(a6)
L33:
    jal x0, L34
L34:
    .insn r 0x0b, 2, 0x3c, a0, t0, x0
    add a5, a3, a3
    .insn r 0x0b, 2, 0x35, a2, a0, x0
    lw a2, 12(a6)
    beq x0, x0, L35
    add a5, t2, a2
    .insn r 0x0b, 0, 0x3d, a0, a2, a1
    addi a0, a3, 39
L35:
    .insn r 0x0b, 4, 0x5, x0, t2, x0
    add a1, a2, a4
    add x0, a4, a2
    lui t1, 0x991fb
    add a0, a3, a4
    addi a2, t0, -94
    .insn r 0x0b, 5, 0x7, t0, x0, x0
    lw x0, 0(a6)
    .insn r 0x0b, 0, 0x2e, t1, t2, a3
    .insn r 0x0b, 0, 0x2d, a2, a4, x0
    .insn r 0x0b, 0, 0x2d, t2, t1, a0
    beq x0, x0, L36
    lw t1, 4(a6)
    lw x0, 12(a6)
L36:
    .insn r 0x0b, 0, 0x2f, a3, t2, t2
    .insn r 0x0b, 2, 0x2e, a4, t2, x0
    lw x0, 4(a6)
    add t0, a3, t1
    .insn r 0x0b, 2, 0x3d, t2, a0, x0
    add a3, a0, a4
    bne x0, a1, L37
    add a0, t1, a5
    addi a4, t1, -4
L37:
    .insn r 0x0b, 0, 0x37, a1, a3, a1
    .insn r 0x0b, 0, 0x3f, t0, a4, x0
    .insn r 0x0b, 0, 0x3d, a3, x0, a4
    .insn r 0x0b, 5, 0x6, a2, x0, x0
    lw a1, 12(a6)
    li t6, 0xe8594069
    beq a3, t6, L38
    li a0, 0xe
    ret
L38:
    .insn r 0x0b, 1, 0x18, t2, a1, a3
    .insn r 0x0b, 1, 0x18, a5, a0, t2
    add a0, a1, a4
    .insn r 0x0b, 3, 0, t0, a3, a1
    .insn r 0x0b, 0, 0x2d, a0, a5, t0
    .insn r 0x0b, 0, 0x37, a5, t1, a2
    .insn r 0x0b, 0, 0x3e, a3, a4, x0
    .insn r 0x0b, 5, 0x7, x0, x0, x0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x80c000c3
    beq a0, t6, L39
    li a0, 0xf
    ret
L39:
    addi x28, x28, 1
    li t6, 0x80c00000
    beq a4, t6, L40
    li a0, 0x10
    ret
L40:
    addi a4, a0, 45
    beq a5, a5, L41
    .insn r 0x0b, 2, 0x36, t0, a5, x0
    .insn r 0x0b, 5, 0x5, a3, x0, x0
    addi a3, t1, 48
L41:
    lui t1, 0x364a
    addi a3, a2, -95
    add a0, a5, a1
    .insn r 0x0b, 3, 0, a1, a2, a4
    addi t1, a3, -16
    addi a5, a0, 97
    addi x28, x28, 1
    add t1, t0, t2
    .insn r 0x0b, 6, 0x5, x0, a5, x0
    add t2, a3, a0
    .insn r 0x0b, 1, 0x1e, a0, t0, a5
    lw a3, 8(a6)
    bne a2, a2, L42
    add t0, x0, a3
L42:
    sw t1, 12(a6)
    .insn r 0x0b, 0, 0x3d, a1, a1, a5
    .insn r 0x0b, 0, 0x35, t0, t1, a3
    bne a0, t1, L43
    sw a0, 0(a6)
L43:
    bne a1, a2, L44
    .insn r 0x0b, 0, 0x3d, t0, a3, a1
L44:
    beq x0, x0, L45
    .insn r 0x0b, 1, 0x1d, t0, a0, a5
L45:
    .insn r 0x0b, 2, 0x3c, t2, t1, x0
    jal a3, L46
L46:
    auipc t4, 0
    sub t4, t4, a3
    li t6, 0x0
    beq t4, t6, L47
    li a0, 0x11
    ret
L47:
    li a3, 0xdcce8239
    bne x0, x0, L48
    lui a2, 0xdcc99
L48:
    add a3, a1, t0
    add t2, a2, a4
    .insn r 0x0b, 0, 0x2d, a5, a0, a3
    jal a2, L49
L49:
    auipc t4, 0
    sub t4, t4, a2
    li t6, 0x0
    beq t4, t6, L50
    li a0, 0x12
    ret
L50:
    li a2, 0x4df0d471
    .insn r 0x0b, 0, 0x35, a4, a1, a5
    addi a2, a3, 41
    .insn r 0x0b, 2, 0x39, t2, a5, x0
    .insn r 0x0b, 1, 0x18, a0, a2, a4
    lw a0, 0(a6)
    addi t0, x0, -28
    sw a0, 12(a6)
    addi t2, a5, 24
    addi t2, a0, -72
    .insn r 0x0b, 0, 0x3e, a5, a3, a2
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 6, 0x5, x0, t1, x0
    add a1, a4, t0
    .insn r 0x0b, 4, 0x5, x0, a3, x0
    .insn r 0x0b, 3, 0, a3, t2, t1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xd7480000
    beq a4, t6, L51
    li a0, 0x13
    ret
L51:
    bne a3, t1, L52
    sw a1, 0(a6)
L52:
    lw t2, 4(a6)
    addi a5, t1, -40
    lw t2, 0(a6)
    .insn r 0x0b, 1, 0x19, a4, a5, a3
    jal a2, L53
L53:
    auipc t4, 0
    sub t4, t4, a2
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L54
    li a0, 0x14
    ret
L54:
    li a2, 0x4f3fb32c
    .insn r 0x0b, 4, 0x5, x0, t2, x0
    .insn r 0x0b, 6, 0x5, x0, x0, x0
    add a5, a5, a5
    addi x28, x28, 1
    .insn r 0x0b, 3, 0, a3, a1, a1
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    bne t1, a1, L55
    addi a1, a3, 67
    add a4, a0, x0
    add a5, a4, t2
L55:
    .insn r 0x0b, 3, 0, a1, a0, t2
    lw a0, 4(a6)
    addi x0, a0, 18
    bne a2, t1, L56
    addi a0, t1, 27
    add t1, x0, a3
    .insn r 0x0b, 0, 0x3d, a4, a2, a1
L56:
    lw x0, 4(a6)
    add a1, a4, x0
    bne t2, x0, L57
    addi t2, a2, 37
    .insn r 0x0b, 2, 0x3c, a2, a1, x0
    sw a3, 0(a6)
L57:
    jal a4, L58
L58:
    auipc t4, 0
    sub t4, t4, a4
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L59
    li a0, 0x15
    ret
L59:
    li a4, 0xc5bc3181
    sw t0, 12(a6)
    jal t0, L60
L60:
    auipc t4, 0
    sub t4, t4, t0
    li t6, 0x0
    beq t4, t6, L61
    li a0, 0x16
    ret
L61:
    li t0, 0x4c77ddb
    .insn r 0x0b, 0, 0x2e, a0, t1, a0
    .insn r 0x0b, 0, 0x36, t0, x0, t1
    .insn r 0x0b, 2, 0x31, a3, x0, x0
    lui t1, 0xf15c3
    sw t1, 12(a6)
    addi a1, t0, 79
    .insn r 0x0b, 5, 0x5, t0, x0, x0
    .insn r 0x0b, 3, 0, t0, a3, a2
    .insn r 0x0b, 0, 0x37, t2, a5, a0
    add a2, a5, a1
    addi t0, a1, -64
    .insn r 0x0b, 4, 0x7, x0, t0, x0
    .insn r 0x0b, 0, 0x2f, a0, a0, t1
    addi a2, a1, -58
    lw a1, 4(a6)
    lw t1, 12(a6)
    addi x0, t0, -58
    add a5, a3, a2
    .insn r 0x0b, 0, 0x2e, t0, a1, a2
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 1, 0x19, a4, a1, t1
    xor a5, t2, a2
    xor a0, a5, a4
    add a4, a1, t1
    lw t1, 12(a6)
    .insn r 0x0b, 5, 0x7, t0, x0, x0
    add a3, x0, x0
    add a4, a0, a1
    lw a1, 0(a6)
    add t1, x0, a1
    add t1, a3, a5
    add a5, t1, a5
    .insn r 0x0b, 6, 0x6, x0, a0, x0
    .insn r 0x0b, 0, 0x3e, a0, t1, t0
    xor a0, x0, a1
    .insn r 0x0b, 2, 0x35, a0, t2, x0
    beq a5, a5, L62
    .insn r 0x0b, 3, 0, t1, a4, a3
    .insn r 0x0b, 0, 0x3e, a3, t0, t1
    add a2, a0, a4
L62:
    addi t0, a4, 26
    bne a1, t2, L63
    add a1, t2, a2
    sw t1, 12(a6)
    .insn r 0x0b, 2, 0x2f, a4, t0, x0
L63:
    jal t2, L64
L64:
    auipc t4, 0
    sub t4, t4, t2
    li t6, 0x0
    beq t4, t6, L65
    li a0, 0x17
    ret
L65:
    li t2, 0x65f6b043
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 3, 0, t1, a0, t1
    .insn r 0x0b, 5, 0x5, a0, x0, x0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    lw a2, 8(a6)
    .insn r 0x0b, 0, 0x2f, a2, a5, x0
    .insn r 0x0b, 2, 0x35, a2, a0, x0
    addi a0, t2, 5
    .insn r 0x0b, 1, 0x19, t2, a0, a1
    bne a5, a2, L66
    .insn r 0x0b, 0, 0x3e, t1, a1, a5
    .insn r 0x0b, 4, 0x5, x0, t0, x0
L66:
    bne t0, a1, L67
    add x0, a0, t0
    lw a2, 12(a6)
    .insn r 0x0b, 1, 0x1c, a5, a3, t0
L67:
    beq x0, x0, L68
    addi t1, a5, 5
L68:
    .insn r 0x0b, 2, 0x33, a4, a4, x0
    jal t1, L69
L69:
    auipc t4, 0
    sub t4, t4, t1
    li t6, 0x0
    beq t4, t6, L70
    li a0, 0x18
    ret
L70:
    li t1, 0x55174796
    .insn r 0x0b, 4, 0x6, x0, a3, x0
    .insn r 0x0b, 0, 0x36, a1, t0, a1
    .insn r 0x0b, 1, 0x1e, t0, a2, t1
    beq x0, a0, L71
    .insn r 0x0b, 4, 0x6, x0, a4, x0
    add a3, x0, a4
L71:
    lui a2, 0x1adf9
    add a0, x0, a3
    .insn r 0x0b, 0, 0x2f, a2, a5, a5
    add a0, t0, a5
    .insn r 0x0b, 1, 0x14, a2, t1, t0
    .insn r 0x0b, 1, 0x1c, t1, a1, a3
    lui a1, 0x71573
    .insn r 0x0b, 2, 0x32, t2, a3, x0
    .insn r 0x0b, 0, 0x3d, a5, a3, t1
    add a0, t2, a3
    lw a4, 8(a6)
    .insn r 0x0b, 5, 0x5, a3, x0, x0
    .insn r 0x0b, 1, 0x1e, a4, a0, a4
    beq x0, x0, L72
    .insn r 0x0b, 3, 0, x0, a4, t2
    .insn r 0x0b, 4, 0x5, x0, a1, x0
L72:
    .insn r 0x0b, 2, 0x28, t2, a2, x0
    lw a0, 4(a6)
    .insn r 0x0b, 0, 0x3f, t1, t1, a0
    add a0, a3, a2
    add t2, a2, a2
    sw a3, 12(a6)
    .insn r 0x0b, 3, 0, t1, x0, a2
    sw a3, 12(a6)
    add a3, a3, a1
    bne x0, x0, L73
    lui a3, 0xb3acf
L73:
    .insn r 0x0b, 2, 0x3a, t2, a2, x0
    sw a2, 8(a6)
    beq t1, t2, L74
    .insn r 0x0b, 2, 0x2b, a3, a5, x0
L74:
    .insn r 0x0b, 6, 0x5, x0, x0, x0
    .insn r 0x0b, 4, 0x5, x0, a4, x0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x71573000
    beq a1, t6, L75
    li a0, 0x19
    ret
L75:
    sw a4, 4(a6)
    lw a2, 0(a6)
    add t2, t0, a1
    add a1, x0, a5
    add a2, x0, x0
    .insn r 0x0b, 5, 0x7, a4, x0, x0
    lui a0, 0xe6d46
    xor a5, t0, x0
    .insn r 0x0b, 0, 0x2d, a2, a1, t1
    add t1, a4, a5
    add a1, x0, a4
    .insn r 0x0b, 1, 0x1d, a0, a5, a3
    lw t1, 0(a6)
    .insn r 0x0b, 2, 0x34, a1, a0, x0
    jal a0, L76
L76:
    auipc t4, 0
    sub t4, t4, a0
    li t6, 0x0
    beq t4, t6, L77
    li a0, 0x1a
    ret
L77:
    li a0, 0x7ddeac12
    .insn r 0x0b, 0, 0x2f, a5, a0, a1
    .insn r 0x0b, 4, 0x6, x0, x0, x0
    addi a3, a5, -7
    add a0, a1, a0
    jal a2, L78
L78:
    auipc t4, 0
    sub t4, t4, a2
    li t6, 0x0
    beq t4, t6, L79
    li a0, 0x1b
    ret
L79:
    li a2, 0xf2178f5d
    lw a1, 8(a6)
    sw a4, 12(a6)
    jal t0, L80
L80:
    auipc t4, 0
    sub t4, t4, t0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L81
    li a0, 0x1c
    ret
L81:
    li t0, 0x66b6bbeb
    .insn r 0x0b, 4, 0x6, x0, a1, x0
    lw t2, 0(a6)
    add a3, x0, a3
    addi x28, x28, 1
    lui a0, 0x684a6
    .insn r 0x0b, 1, 0x18, a4, a5, t1
    addi x28, x28, 1
    add a0, a3, a1
    lw a4, 12(a6)
    .insn r 0x0b, 0, 0x37, a2, t0, t0
    lui a4, 0x1ccc
    .insn r 0x0b, 0, 0x3e, t0, a5, a2
    .insn r 0x0b, 0, 0x35, t1, a3, a5
    .insn r 0x0b, 0, 0x3d, t0, a2, x0
    lw a5, 4(a6)
    bne a1, t1, L82
    add t1, a0, t1
    .insn r 0x0b, 0, 0x2d, a3, a0, t0
L82:
    .insn r 0x0b, 0, 0x2f, a1, x0, a2
    beq a1, a2, L83
    addi a5, t2, -19
L83:
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x7f800000
    beq t1, t6, L84
    li a0, 0x1d
    ret
L84:
    beq a0, a1, L85
    sw a3, 8(a6)
    .insn r 0x0b, 0, 0x3e, a3, a4, a5
    sw a1, 8(a6)
L85:
    .insn r 0x0b, 5, 0x7, a0, x0, x0
    .insn r 0x0b, 3, 0, t2, a2, a1
    .insn r 0x0b, 0, 0x3d, a5, t0, t2
    add a4, a4, x0
    .insn r 0x0b, 4, 0x5, x0, t2, x0
    bne x0, x0, L86
    lw a0, 12(a6)
    .insn r 0x0b, 1, 0x1e, a2, x0, t1
    xor a1, a1, a0
L86:
    .insn r 0x0b, 5, 0x6, a4, x0, x0
    jal a3, L87
L87:
    auipc t4, 0
    sub t4, t4, a3
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L88
    li a0, 0x1e
    ret
L88:
    li a3, 0x44af1f1c
    addi a3, x0, 29
    xor a3, t1, a3
    jal a5, L89
L89:
    auipc t4, 0
    sub t4, t4, a5
    li t6, 0x0
    beq t4, t6, L90
    li a0, 0x1f
    ret
L90:
    li a5, 0xc84a9fec
    .insn r 0x0b, 3, 0, a5, t2, t1
    beq a1, a4, L91
    lw a3, 0(a6)
    .insn r 0x0b, 1, 0x1a, a1, a3, a5
    .insn r 0x0b, 0, 0x2e, t1, a4, t1
L91:
    .insn r 0x0b, 0, 0x2f, x0, a2, a2
    .insn r 0x0b, 2, 0x30, x0, a1, x0
    .insn r 0x0b, 2, 0x2b, x0, a1, x0
    addi x0, a1, 77
    .insn r 0x0b, 0, 0x2e, a1, a3, a3
    .insn r 0x0b, 0, 0x2d, a0, a4, t1
    .insn r 0x0b, 0, 0x37, a1, t1, t0
    sw a4, 12(a6)
    .insn r 0x0b, 2, 0x36, a2, x0, x0
    beq t0, a3, L92
    lw t0, 0(a6)
L92:
    .insn r 0x0b, 0, 0x3e, t2, t1, a5
    .insn r 0x0b, 3, 0, a1, t1, x0
    bne t0, t2, L93
    add t1, a1, t1
L93:
    add t1, t0, a0
    bne x0, x0, L94
    .insn r 0x0b, 3, 0, a2, a4, x0
    add a5, a1, a1
L94:
    beq a3, t2, L95
    lw a5, 12(a6)
    .insn r 0x0b, 1, 0x1f, t1, t2, a5
    add a5, a1, t2
L95:
    lw a3, 0(a6)
    .insn r 0x0b, 3, 0, t2, x0, a5
    bne x0, x0, L96
    .insn r 0x0b, 0, 0x2e, a5, t2, a5
    add t0, a2, x0
L96:
    .insn r 0x0b, 0, 0x37, a2, t2, a4
    bne x0, t1, L97
    .insn r 0x0b, 1, 0x19, t1, t2, t1
    .insn r 0x0b, 0, 0x36, a3, t1, a4
    .insn r 0x0b, 2, 0x37, a2, a5, x0
L97:
    addi t2, a4, -38
    .insn r 0x0b, 1, 0x1f, a4, t2, t0
    addi t2, a5, -6
    .insn r 0x0b, 1, 0x1c, t1, a1, x0
    .insn r 0x0b, 0, 0x36, t1, a1, t0
    .insn r 0x0b, 3, 0, a3, a1, a1
    jal a4, L98
L98:
    auipc t4, 0
    sub t4, t4, a4
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L99
    li a0, 0x20
    ret
L99:
    li a4, 0xa8533192
    .insn r 0x0b, 0, 0x2e, t2, x0, a2
    .insn r 0x0b, 3, 0, a1, a1, t2
    beq x0, x0, L100
    addi a0, a5, -72
    .insn r 0x0b, 2, 0x3c, t1, t0, x0
L100:
    .insn r 0x0b, 2, 0x33, t0, a0, x0
    lw t2, 0(a6)
    add a4, a0, t2
    add a4, a4, a4
    add a2, a2, t1
    .insn r 0x0b, 0, 0x37, t2, t2, t2
    add t1, a0, t0
    .insn r 0x0b, 1, 0x18, t0, a2, a5
    .insn r 0x0b, 2, 0x3b, a5, a5, x0
    lui a2, 0x65fb6
    .insn r 0x0b, 2, 0x39, a2, a5, x0
    lw a4, 8(a6)
    .insn r 0x0b, 0, 0x36, a1, a4, a5
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 6, 0x6, x0, a5, x0
    add t1, a3, t0
    .insn r 0x0b, 0, 0x3f, a4, a5, a1
    .insn r 0x0b, 3, 0, t2, t1, t1
    .insn r 0x0b, 1, 0x1b, t2, t0, x0
    sw a2, 4(a6)
    .insn r 0x0b, 3, 0, a1, a1, t1
    .insn r 0x0b, 0, 0x37, t2, a5, a0
    .insn r 0x0b, 0, 0x35, t0, a0, a3
    sw a2, 0(a6)
    sw a2, 0(a6)
    add a5, t1, a0
    .insn r 0x0b, 0, 0x2d, t1, t1, t2
    add a4, a0, a2
    lw t0, 0(a6)
    add t0, x0, a5
    .insn r 0x0b, 0, 0x37, a3, a4, t1
    .insn r 0x0b, 1, 0x1c, a3, a2, a0
    addi t1, a0, -26
    lw t2, 0(a6)
    add a3, t2, a5
    .insn r 0x0b, 6, 0x5, x0, a0, x0
    .insn r 0x0b, 5, 0x6, a0, x0, x0
    .insn r 0x0b, 1, 0x1a, t0, t2, a1
    .insn r 0x0b, 3, 0, t1, x0, x0
    xor a3, a3, a5
    .insn r 0x0b, 0, 0x37, a1, a1, a5
    addi x0, a0, 23
    add t1, a1, a5
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x7fc00000
    beq a5, t6, L101
    li a0, 0x21
    ret
L101:
    add a0, t2, t2
    .insn r 0x0b, 2, 0x2f, a1, a1, x0
    .insn r 0x0b, 3, 0, t1, a4, a3
    xor t1, a2, a1
    .insn r 0x0b, 6, 0x7, x0, a2, x0
    lui t0, 0x7e45d
    sw t0, 12(a6)
    beq a4, a2, L102
    add a5, t2, a4
    .insn r 0x0b, 0, 0x2d, a2, x0, a2
    add a1, t1, a3
L102:
    .insn r 0x0b, 1, 0x15, x0, a0, t0
    jal a2, L103
L103:
    auipc t4, 0
    sub t4, t4, a2
    li t6, 0x0
    beq t4, t6, L104
    li a0, 0x22
    ret
L104:
    li a2, 0xce1844d8
    .insn r 0x0b, 2, 0x31, t0, a4, x0
    beq a5, t2, L105
    add a0, t0, x0
L105:
    add a1, a3, x0
    .insn r 0x0b, 0, 0x3f, a3, a5, a4
    lw a5, 8(a6)
    .insn r 0x0b, 2, 0x33, a3, a3, x0
    .insn r 0x0b, 0, 0x37, t1, a2, a0
    .insn r 0x0b, 2, 0x35, a4, x0, x0
    lw a2, 0(a6)
    .insn r 0x0b, 0, 0x2e, a4, t0, a4
    jal t1, L106
L106:
    auipc t4, 0
    sub t4, t4, t1
    li t6, 0x0
    beq t4, t6, L107
    li a0, 0x23
    ret
L107:
    li t1, 0x723b20e5
    .insn r 0x0b, 1, 0x1f, x0, t0, x0
    xor a5, x0, a3
    .insn r 0x0b, 6, 0x7, x0, a0, x0
    .insn r 0x0b, 1, 0x18, a0, a1, x0
    jal x0, L108
L108:
    addi t1, t1, 25
    add t1, t1, a5
    lw t2, 8(a6)
    .insn r 0x0b, 3, 0, a1, a0, t1
    .insn r 0x0b, 4, 0x7, x0, a3, x0
    .insn r 0x0b, 1, 0x17, a1, x0, t2
    lw t2, 8(a6)
    addi x0, t1, 11
    add t2, a1, a4
    add a2, a0, a0
    lw t0, 0(a6)
    jal t1, L109
L109:
    auipc t4, 0
    sub t4, t4, t1
    li t6, 0x0
    beq t4, t6, L110
    li a0, 0x24
    ret
L110:
    li t1, 0x45160aeb
    addi a5, t2, 90
    .insn r 0x0b, 0, 0x35, t2, a3, a3
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq a0, t6, L111
    li a0, 0x25
    ret
L111:
    li t6, 0x700000e4
    beq a1, t6, L112
    li a0, 0x26
    ret
L112:
    li t6, 0x0
    beq a2, t6, L113
    li a0, 0x27
    ret
L113:
    li t6, 0x0
    beq a3, t6, L114
    li a0, 0x28
    ret
L114:
    li t6, 0x0
    beq a4, t6, L115
    li a0, 0x29
    ret
L115:
    li t6, 0x7000013e
    beq a5, t6, L116
    li a0, 0x2a
    ret
L116:
    li t6, 0x0
    beq t0, t6, L117
    li a0, 0x2b
    ret
L117:
    li t6, 0x45160aeb
    beq t1, t6, L118
    li a0, 0x2c
    ret
L118:
    li t6, 0x700000e4
    beq t2, t6, L119
    li a0, 0x2d
    ret
L119:
    lw t4, 0(a6)
    li t6, 0x0
    beq t4, t6, L120
    li a0, 0x2e
    ret
L120:
    lw t4, 4(a6)
    li t6, 0x0
    beq t4, t6, L121
    li a0, 0x2f
    ret
L121:
    lw t4, 8(a6)
    li t6, 0x379480f7
    beq t4, t6, L122
    li a0, 0x30
    ret
L122:
    lw t4, 12(a6)
    li t6, 0x7e45d000
    beq t4, t6, L123
    li a0, 0x31
    ret
L123:
    .insn r 0x0b, 5, 0x5, t4, x0, x0
    li t6, 0x0
    beq t4, t6, L124
    li a0, 0x32
    ret
L124:
    .insn r 0x0b, 5, 0x6, t4, x0, x0
    li t6, 0x0
    beq t4, t6, L125
    li a0, 0x33
    ret
L125:
    .insn r 0x0b, 5, 0x7, t4, x0, x0
    li t6, 0x0
    beq t4, t6, L126
    li a0, 0x34
    ret
L126:
    li a0, 0x0
    addi sp, sp, 128
    ret
