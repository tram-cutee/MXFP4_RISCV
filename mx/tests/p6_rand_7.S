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
    li a0, 0x52e6b438
    li a1, 0xf2a74de4
    li a2, 0x269e0d37
    li a3, 0x6513270e
    li a4, 0xa6a3a450
    li a5, 0xc5c7fd0
    li t0, 0x128b2f33
    li t1, 0xd23f0824
    li t2, 0x892f902b
    li t4, 0x1818e811
    sw t4, 0(a6)
    li t4, 0x5d9dc9f8
    sw t4, 4(a6)
    li t4, 0x9531985d
    sw t4, 8(a6)
    li t4, 0xed90475
    sw t4, 12(a6)
    jal a3, L1
L1:
    auipc t4, 0
    sub t4, t4, a3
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
    li a3, 0x6f03675a
    addi t2, t0, -85
    beq a1, a3, L3
    .insn r 0x0b, 0, 0x2f, a1, a3, a0
    addi a4, t2, -70
    .insn r 0x0b, 0, 0x3f, t2, a2, a1
L3:
    xor t2, a1, x0
    addi t2, t0, 98
    .insn r 0x0b, 0, 0x2d, a5, a5, a4
    addi x0, a4, 34
    xor a5, a4, x0
    addi x28, x28, 1
    add a1, a2, t1
    .insn r 0x0b, 4, 0x7, x0, a1, x0
    .insn r 0x0b, 1, 0x1f, a1, a5, a5
    lw a2, 8(a6)
    .insn r 0x0b, 0, 0x37, a1, a4, x0
    lw a2, 0(a6)
    jal a5, L4
L4:
    auipc t4, 0
    sub t4, t4, a5
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L5
    li a0, 0x2
    ret
L5:
    li a5, 0x1df9fd78
    addi a0, a2, 89
    lw t0, 0(a6)
    lw t2, 4(a6)
    bne x0, x0, L6
    .insn r 0x0b, 0, 0x2d, a3, a3, a2
    add t1, a0, t1
L6:
    beq x0, x0, L7
    add t2, a5, x0
L7:
    .insn r 0x0b, 4, 0x7, x0, t2, x0
    .insn r 0x0b, 2, 0x36, a5, t2, x0
    add a3, a0, a3
    addi a5, a1, -13
    add x0, a2, t2
    xor a0, a1, a3
    add t2, a5, x0
    add t0, t1, t1
    add a3, a5, a4
    .insn r 0x0b, 0, 0x37, t1, a0, a3
    .insn r 0x0b, 0, 0x2f, a0, t2, a4
    addi a2, a2, -9
    .insn r 0x0b, 0, 0x2f, t1, a5, a3
    bne t0, a3, L8
    sw a0, 0(a6)
    .insn r 0x0b, 5, 0x6, t0, x0, x0
    add a2, t1, a5
L8:
    li t6, 0xdd154e
    beq a5, t6, L9
    li a0, 0x3
    ret
L9:
    addi t0, a5, -48
    .insn r 0x0b, 6, 0x5, x0, x0, x0
    .insn r 0x0b, 0, 0x2f, a2, a1, t0
    add a1, a1, t0
    .insn r 0x0b, 2, 0x2a, a2, a2, x0
    .insn r 0x0b, 0, 0x37, a5, a2, x0
    xor t2, t2, a2
    .insn r 0x0b, 5, 0x7, a3, x0, x0
    add t0, a3, a0
    addi t1, x0, -17
    lw a4, 0(a6)
    jal a5, L10
L10:
    auipc t4, 0
    sub t4, t4, a5
    li t6, 0x0
    beq t4, t6, L11
    li a0, 0x4
    ret
L11:
    li a5, 0xa997f351
    .insn r 0x0b, 1, 0x1d, a4, t2, a2
    add a5, a2, x0
    .insn r 0x0b, 5, 0x5, a5, x0, x0
    .insn r 0x0b, 2, 0x3d, t2, a0, x0
    .insn r 0x0b, 0, 0x2d, a3, t2, a0
    .insn r 0x0b, 5, 0x6, t1, x0, x0
    .insn r 0x0b, 2, 0x3d, a2, t1, x0
    addi x28, x28, 1
    li t6, 0x80000000
    beq t2, t6, L12
    li a0, 0x5
    ret
L12:
    lw t2, 12(a6)
    addi t1, a4, 43
    bne a3, t1, L13
    add a5, a5, a1
    .insn r 0x0b, 0, 0x37, a4, a1, a3
L13:
    .insn r 0x0b, 1, 0x19, a4, a5, a2
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xf6
    beq a3, t6, L14
    li a0, 0x6
    ret
L14:
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xfc8000f6
    beq t0, t6, L15
    li a0, 0x7
    ret
L15:
    .insn r 0x0b, 0, 0x37, t1, a2, t0
    add a1, a1, a5
    .insn r 0x0b, 0, 0x3e, a5, a0, t0
    sw a1, 0(a6)
    addi x28, x28, 1
    li t6, 0x1ba2a79
    beq a1, t6, L16
    li a0, 0x8
    ret
L16:
    add a5, a4, a2
    bne a4, t0, L17
    .insn r 0x0b, 1, 0x16, x0, t1, a5
    add a5, t0, a1
    addi a0, a1, -34
L17:
    .insn r 0x0b, 3, 0, a2, a4, a1
    lui t2, 0x6af25
    jal a4, L18
L18:
    auipc t4, 0
    sub t4, t4, a4
    li t6, 0x0
    beq t4, t6, L19
    li a0, 0x9
    ret
L19:
    li a4, 0xb0f873b
    addi a3, a2, -33
    addi a0, a4, 35
    addi t1, a2, -31
    add t2, a0, a0
    sw a3, 12(a6)
    lw a4, 12(a6)
    .insn r 0x0b, 1, 0x16, t1, a4, a3
    .insn r 0x0b, 1, 0x15, a4, t0, a5
    .insn r 0x0b, 0, 0x2d, t2, t0, a2
    lw t1, 8(a6)
    .insn r 0x0b, 0, 0x35, a1, t1, a2
    addi a1, t2, -18
    .insn r 0x0b, 4, 0x5, x0, a4, x0
    add a3, a1, t1
    .insn r 0x0b, 0, 0x35, t1, t2, a0
    beq a2, t0, L20
    add a0, a3, a1
    .insn r 0x0b, 0, 0x36, t1, a2, x0
L20:
    sw a4, 4(a6)
    .insn r 0x0b, 3, 0, t1, t0, t2
    .insn r 0x0b, 0, 0x3f, t1, x0, a0
    .insn r 0x0b, 2, 0x28, t1, a1, x0
    xor a3, t0, t1
    .insn r 0x0b, 0, 0x2e, t2, a3, t1
    add t1, t2, a1
    add t0, a4, a1
    bne a3, a3, L21
    .insn r 0x0b, 0, 0x35, a5, t1, t0
    .insn r 0x0b, 1, 0x1d, a0, a0, x0
    add a4, a5, a4
L21:
    .insn r 0x0b, 0, 0x2e, x0, a2, a0
    .insn r 0x0b, 6, 0x7, x0, a1, x0
    sw t2, 8(a6)
    sw a1, 4(a6)
    add t0, a0, a4
    .insn r 0x0b, 3, 0, a5, a4, t0
    .insn r 0x0b, 4, 0x5, x0, a3, x0
    add t1, a4, a5
    .insn r 0x0b, 3, 0, t1, a4, a1
    addi t0, t0, -94
    .insn r 0x0b, 4, 0x6, x0, t1, x0
    add a2, t0, a5
    lui a1, 0xc0301
    lw t0, 0(a6)
    jal a4, L22
L22:
    auipc t4, 0
    sub t4, t4, a4
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L23
    li a0, 0xa
    ret
L23:
    li a4, 0x10a25b19
    .insn r 0x0b, 6, 0x5, x0, x0, x0
    lw t2, 0(a6)
    add a0, a2, a3
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x1ba2a79
    beq t0, t6, L24
    li a0, 0xb
    ret
L24:
    .insn r 0x0b, 5, 0x5, a4, x0, x0
    bne t0, t2, L25
    add a4, t1, x0
    .insn r 0x0b, 2, 0x38, a0, t1, x0
    add t0, t0, a5
L25:
    addi t2, t0, 67
    sw t0, 0(a6)
    add t0, t2, t1
    lw a1, 12(a6)
    .insn r 0x0b, 0, 0x3e, t1, a1, a2
    addi t2, x0, -49
    bne x0, x0, L26
    .insn r 0x0b, 0, 0x35, a3, a4, a5
    addi a2, a2, 75
    sw a3, 0(a6)
L26:
    addi a3, t1, 10
    addi x28, x28, 1
    li t6, 0x55400000
    beq a0, t6, L27
    li a0, 0xc
    ret
L27:
    .insn r 0x0b, 2, 0x2f, t0, x0, x0
    .insn r 0x0b, 1, 0x14, t1, t1, t1
    add a3, t1, a1
    add a4, a3, x0
    jal a4, L28
L28:
    auipc t4, 0
    sub t4, t4, a4
    li t6, 0x0
    beq t4, t6, L29
    li a0, 0xd
    ret
L29:
    li a4, 0xa060846c
    .insn r 0x0b, 0, 0x3e, a3, a1, a1
    jal a3, L30
L30:
    auipc t4, 0
    sub t4, t4, a3
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L31
    li a0, 0xe
    ret
L31:
    li a3, 0x393cbcdd
    add t2, a4, t1
    lui t1, 0x79ad8
    .insn r 0x0b, 0, 0x2d, a0, t0, a4
    .insn r 0x0b, 1, 0x17, a4, a1, a4
    jal a3, L32
L32:
    auipc t4, 0
    sub t4, t4, a3
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L33
    li a0, 0xf
    ret
L33:
    li a3, 0xb2217139
    lw a3, 4(a6)
    addi t1, a1, -48
    addi t0, a3, 19
    .insn r 0x0b, 5, 0x5, a0, x0, x0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xffffffdf
    beq t1, t6, L34
    li a0, 0x10
    ret
L34:
    addi a4, a0, 52
    lw t0, 0(a6)
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xd9878871
    beq a2, t6, L35
    li a0, 0x11
    ret
L35:
    add a3, t1, a5
    .insn r 0x0b, 6, 0x6, x0, a2, x0
    .insn r 0x0b, 0, 0x3e, t1, t1, a0
    .insn r 0x0b, 3, 0, a1, t1, a2
    add a2, a5, t0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xff
    beq a1, t6, L36
    li a0, 0x12
    ret
L36:
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x92
    beq a3, t6, L37
    li a0, 0x13
    ret
L37:
    .insn r 0x0b, 3, 0, a4, a1, a0
    add t2, t1, a3
    .insn r 0x0b, 2, 0x2e, t0, a0, x0
    bne x0, x0, L38
    sw a0, 8(a6)
L38:
    add a1, a5, a4
    .insn r 0x0b, 4, 0x6, x0, a0, x0
    .insn r 0x0b, 0, 0x3f, t2, a4, a0
    jal a1, L39
L39:
    auipc t4, 0
    sub t4, t4, a1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L40
    li a0, 0x14
    ret
L40:
    li a1, 0x3bdea8c3
    .insn r 0x0b, 2, 0x34, a5, t0, x0
    bne a2, t1, L41
    .insn r 0x0b, 5, 0x7, a0, x0, x0
L41:
    .insn r 0x0b, 0, 0x3e, a1, a5, t1
    add a5, a3, t0
    add t2, t2, a5
    lw a3, 0(a6)
    add a3, t0, t1
    addi x28, x28, 1
    addi x28, x28, 1
    add a5, x0, a3
    .insn r 0x0b, 3, 0, a3, a4, a4
    addi t2, a4, -50
    add t1, a2, a4
    beq x0, x0, L42
    lw t1, 4(a6)
L42:
    add a5, a0, a1
    .insn r 0x0b, 1, 0x16, t1, t1, a5
    add x0, a3, a1
    .insn r 0x0b, 3, 0, a5, x0, a4
    .insn r 0x0b, 0, 0x3f, a0, a1, x0
    add a1, a2, a0
    addi t0, a0, -17
    xor a0, a1, a3
    sw t1, 0(a6)
    .insn r 0x0b, 5, 0x5, t2, x0, x0
    add a5, t0, a4
    addi a0, t0, -87
    .insn r 0x0b, 0, 0x35, a2, t0, t0
    lw a3, 4(a6)
    jal t0, L43
L43:
    auipc t4, 0
    sub t4, t4, t0
    li t6, 0x0
    beq t4, t6, L44
    li a0, 0x15
    ret
L44:
    li t0, 0x6c7b31e2
    add x0, a5, t1
    add a1, t2, a2
    .insn r 0x0b, 1, 0x19, a2, x0, x0
    addi t1, a2, -83
    sw a3, 8(a6)
    .insn r 0x0b, 4, 0x6, x0, t1, x0
    .insn r 0x0b, 1, 0x1d, a3, a1, x0
    .insn r 0x0b, 3, 0, a3, x0, a3
    bne a2, x0, L45
    lw t1, 4(a6)
L45:
    add t1, a3, a0
    beq a0, a5, L46
    .insn r 0x0b, 0, 0x3e, t2, a4, t0
    addi a3, a5, 14
L46:
    add a0, x0, t1
    lw a5, 4(a6)
    beq t0, a1, L47
    xor a2, a1, t1
L47:
    .insn r 0x0b, 0, 0x37, a1, a2, a1
    sw a0, 12(a6)
    .insn r 0x0b, 5, 0x5, a0, x0, x0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    add a4, t1, a4
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x7a0001eb
    beq a2, t6, L48
    li a0, 0x16
    ret
L48:
    .insn r 0x0b, 1, 0x19, a2, a5, x0
    .insn r 0x0b, 0, 0x37, a5, a2, a4
    addi t1, a3, -19
    add a3, a2, a4
    .insn r 0x0b, 1, 0x1c, a5, a4, a1
    xor a5, t2, t2
    .insn r 0x0b, 1, 0x1f, a3, a4, t2
    xor a3, a5, x0
    lui a2, 0x71395
    .insn r 0x0b, 0, 0x36, a1, a4, t2
    .insn r 0x0b, 6, 0x7, x0, x0, x0
    bne a0, a0, L49
    addi a4, t0, 31
L49:
    add t0, a3, x0
    add a0, x0, a5
    .insn r 0x0b, 0, 0x37, t2, a3, t0
    addi t0, a2, -66
    .insn r 0x0b, 5, 0x6, a4, x0, x0
    .insn r 0x0b, 0, 0x2d, t2, t0, a4
    .insn r 0x0b, 0, 0x3e, a2, x0, x0
    jal t1, L50
L50:
    auipc t4, 0
    sub t4, t4, t1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L51
    li a0, 0x17
    ret
L51:
    li t1, 0xe74c00f4
    add a0, t0, a2
    add a3, a0, x0
    .insn r 0x0b, 4, 0x6, x0, a2, x0
    .insn r 0x0b, 0, 0x3d, t1, t0, x0
    lui a1, 0xfe7ac
    beq t1, t2, L52
    .insn r 0x0b, 3, 0, a5, a1, t1
    add a3, a4, a3
L52:
    add t2, a0, a4
    .insn r 0x0b, 0, 0x2f, t1, a4, a4
    sw a2, 8(a6)
    jal a3, L53
L53:
    auipc t4, 0
    sub t4, t4, a3
    li t6, 0x0
    beq t4, t6, L54
    li a0, 0x18
    ret
L54:
    li a3, 0xbf03c644
    jal a3, L55
L55:
    auipc t4, 0
    sub t4, t4, a3
    li t6, 0x0
    beq t4, t6, L56
    li a0, 0x19
    ret
L56:
    li a3, 0x541c18d5
    xor t2, t1, t1
    bne x0, x0, L57
    addi a0, a3, 0
    .insn r 0x0b, 0, 0x2d, a2, x0, a2
    add a3, x0, a2
L57:
    add a0, a0, a0
    .insn r 0x0b, 0, 0x3d, a1, a1, a0
    add t2, a1, t0
    addi a3, a0, -92
    jal a1, L58
L58:
    auipc t4, 0
    sub t4, t4, a1
    li t6, 0x0
    beq t4, t6, L59
    li a0, 0x1a
    ret
L59:
    li a1, 0xa1ac6036
    sw a2, 0(a6)
    .insn r 0x0b, 0, 0x36, a0, a5, a5
    addi a0, a0, 83
    .insn r 0x0b, 1, 0x1c, t1, t1, a4
    add t1, a1, a5
    add x0, a3, a1
    addi a4, a0, 34
    .insn r 0x0b, 5, 0x5, a1, x0, x0
    add a5, t1, x0
    .insn r 0x0b, 3, 0, t2, x0, a2
    addi t1, t1, -58
    .insn r 0x0b, 0, 0x3d, a2, t1, t2
    add a3, a1, t0
    bne a0, a5, L60
    addi t2, t2, -57
    xor t1, t1, a2
L60:
    .insn r 0x0b, 2, 0x3d, a1, a5, x0
    .insn r 0x0b, 3, 0, t2, a5, a2
    .insn r 0x0b, 0, 0x35, t2, x0, a3
    .insn r 0x0b, 1, 0x1a, t1, t2, a3
    .insn r 0x0b, 3, 0, a4, a2, a3
    .insn r 0x0b, 0, 0x2e, a2, a2, a3
    .insn r 0x0b, 4, 0x5, x0, a1, x0
    addi x28, x28, 1
    li t6, 0x80400000
    beq a1, t6, L61
    li a0, 0x1b
    ret
L61:
    .insn r 0x0b, 6, 0x7, x0, a4, x0
    addi a3, a1, -29
    lw a1, 0(a6)
    .insn r 0x0b, 5, 0x7, t1, x0, x0
    addi x28, x28, 1
    addi x28, x28, 1
    add a3, a0, a3
    jal t0, L62
L62:
    auipc t4, 0
    sub t4, t4, t0
    li t6, 0x0
    beq t4, t6, L63
    li a0, 0x1c
    ret
L63:
    li t0, 0x96619afb
    lw t1, 4(a6)
    .insn r 0x0b, 0, 0x3e, a5, t0, a5
    .insn r 0x0b, 1, 0x1b, t1, t0, a2
    add a4, t2, a2
    bne x0, x0, L64
    .insn r 0x0b, 1, 0x1d, a3, a0, a4
    add t0, t2, a5
L64:
    .insn r 0x0b, 0, 0x2f, t2, a3, t1
    .insn r 0x0b, 3, 0, t1, a5, t0
    lw a5, 12(a6)
    .insn r 0x0b, 1, 0x1b, a2, a0, a4
    add a4, t0, a5
    add a0, t0, t2
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xb37800e2
    beq t0, t6, L65
    li a0, 0x1d
    ret
L65:
    add a2, a3, t1
    .insn r 0x0b, 2, 0x36, a4, a5, x0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 5, 0x6, t0, x0, x0
    addi a3, a4, 9
    sw a4, 8(a6)
    lui t0, 0x7c23a
    .insn r 0x0b, 0, 0x2e, a2, a2, a4
    .insn r 0x0b, 0, 0x3e, a1, a2, t2
    .insn r 0x0b, 0, 0x3e, t0, a1, a4
    add t1, a2, t1
    add a3, t2, a2
    .insn r 0x0b, 0, 0x35, a2, t2, a4
    .insn r 0x0b, 0, 0x35, a5, a1, t2
    .insn r 0x0b, 3, 0, t0, t1, t2
    sw a2, 12(a6)
    add a0, a2, a5
    .insn r 0x0b, 0, 0x36, a0, t1, a5
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x3d, a0, a0, x0
    .insn r 0x0b, 6, 0x7, x0, a1, x0
    .insn r 0x0b, 2, 0x3b, a4, a0, x0
    add a3, a5, a5
    .insn r 0x0b, 0, 0x36, t0, a4, t0
    add a0, a4, a5
    beq x0, x0, L66
    xor t0, t1, a1
    lui a1, 0xb6930
    addi x0, a1, 100
L66:
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 1, 0x1a, t2, x0, a0
    add t0, x0, a0
    .insn r 0x0b, 1, 0x1c, a3, x0, a2
    .insn r 0x0b, 0, 0x2f, a5, a2, a1
    beq t0, a1, L67
    .insn r 0x0b, 1, 0x1e, a4, a4, t2
    .insn r 0x0b, 3, 0, a5, t0, a0
L67:
    lw x0, 0(a6)
    .insn r 0x0b, 0, 0x37, a3, t0, x0
    add a3, x0, x0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x3d, a2, t1, a3
    add a3, a1, a3
    beq a2, t1, L68
    .insn r 0x0b, 2, 0x2a, t1, t1, x0
    xor a4, a1, a4
L68:
    .insn r 0x0b, 2, 0x38, a5, a4, x0
    add a2, t0, a4
    .insn r 0x0b, 0, 0x36, t0, x0, a0
    jal t1, L69
L69:
    auipc t4, 0
    sub t4, t4, t1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L70
    li a0, 0x1e
    ret
L70:
    li t1, 0x2a9dcb87
    .insn r 0x0b, 5, 0x7, a2, x0, x0
    .insn r 0x0b, 5, 0x6, t0, x0, x0
    lw t2, 8(a6)
    add a1, x0, a0
    bne x0, x0, L71
    xor a3, x0, a3
L71:
    beq x0, x0, L72
    addi a5, x0, 95
    .insn r 0x0b, 1, 0x1d, a1, a4, a2
L72:
    .insn r 0x0b, 3, 0, t2, t1, a5
    .insn r 0x0b, 0, 0x2f, t0, t0, a3
    add a3, t1, a3
    jal x0, L73
L73:
    .insn r 0x0b, 5, 0x7, a5, x0, x0
    .insn r 0x0b, 5, 0x5, a2, x0, x0
    .insn r 0x0b, 0, 0x3e, t2, t2, a5
    add t0, a1, a2
    beq x0, x0, L74
    .insn r 0x0b, 5, 0x5, a4, x0, x0
    add t0, a5, a1
L74:
    sw a1, 4(a6)
    add t2, t2, x0
    add x0, t1, x0
    addi t2, t0, -76
    jal x0, L75
L75:
    beq a2, a4, L76
    addi a5, t0, -79
    add a1, t2, a5
L76:
    beq t1, t1, L77
    .insn r 0x0b, 0, 0x3e, a3, a1, a4
    addi a2, t2, 0
    add a5, a5, a3
L77:
    addi x28, x28, 1
    .insn r 0x0b, 4, 0x5, x0, a5, x0
    jal a0, L78
L78:
    auipc t4, 0
    sub t4, t4, a0
    li t6, 0x0
    beq t4, t6, L79
    li a0, 0x1f
    ret
L79:
    li a0, 0xc0af636
    sw t1, 0(a6)
    lui a0, 0xf07b3
    .insn r 0x0b, 2, 0x3f, x0, x0, x0
    lui t2, 0x63da3
    sw a2, 12(a6)
    add a0, t1, a3
    add t1, a1, x0
    beq a2, t1, L80
    .insn r 0x0b, 3, 0, a2, t1, a5
    lui t1, 0x7a3ff
L80:
    xor a1, a3, a0
    lw a4, 12(a6)
    bne x0, x0, L81
    add t2, x0, a4
L81:
    add t0, a1, a5
    sw a2, 0(a6)
    .insn r 0x0b, 5, 0x7, t0, x0, x0
    addi t2, a3, -7
    addi t1, a3, -76
    lw a5, 0(a6)
    beq a4, a2, L82
    .insn r 0x0b, 5, 0x7, a1, x0, x0
    add a0, t2, a4
L82:
    lw a4, 4(a6)
    add a5, t2, a3
    add a2, a1, x0
    .insn r 0x0b, 5, 0x5, a5, x0, x0
    .insn r 0x0b, 0, 0x2d, t0, x0, a4
    .insn r 0x0b, 2, 0x35, a4, a0, x0
    .insn r 0x0b, 0, 0x36, t0, a1, a0
    .insn r 0x0b, 0, 0x2e, t1, a2, x0
    xor a0, a5, t2
    jal t2, L83
L83:
    auipc t4, 0
    sub t4, t4, t2
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L84
    li a0, 0x20
    ret
L84:
    li t2, 0x5b51e2c0
    .insn r 0x0b, 3, 0, a1, t0, x0
    add a3, t1, t1
    .insn r 0x0b, 0, 0x2d, t2, a2, a0
    add a3, a4, a4
    .insn r 0x0b, 4, 0x5, x0, a0, x0
    jal a3, L85
L85:
    auipc t4, 0
    sub t4, t4, a3
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L86
    li a0, 0x21
    ret
L86:
    li a3, 0xd65b6171
    .insn r 0x0b, 0, 0x35, t1, a3, t1
    beq x0, x0, L87
    sw x0, 8(a6)
L87:
    add a4, t2, x0
    addi x0, t1, 91
    .insn r 0x0b, 4, 0x7, x0, a0, x0
    lw t1, 0(a6)
    .insn r 0x0b, 4, 0x6, x0, a5, x0
    .insn r 0x0b, 3, 0, a4, x0, a5
    beq x0, x0, L88
    add a2, a3, t0
    .insn r 0x0b, 0, 0x2f, a0, a5, a1
    add a4, a3, t2
L88:
    addi a4, t0, 98
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 5, 0x5, a1, x0, x0
    beq x0, x0, L89
    .insn r 0x0b, 0, 0x2e, a1, x0, a1
    .insn r 0x0b, 0, 0x2e, a4, a3, a0
    lui a5, 0x1ed14
L89:
    .insn r 0x0b, 4, 0x6, x0, t2, x0
    .insn r 0x0b, 0, 0x2f, a4, t1, a1
    beq x0, x0, L90
    addi a2, t2, -27
    .insn r 0x0b, 3, 0, x0, a3, t0
L90:
    .insn r 0x0b, 2, 0x3c, a5, t2, x0
    .insn r 0x0b, 3, 0, a0, a3, a5
    sw t0, 12(a6)
    xor t1, a5, t2
    addi t0, a4, -86
    add a2, x0, a5
    add a3, t1, a5
    add t1, a2, t0
    xor t0, x0, x0
    bne x0, x0, L91
    .insn r 0x0b, 5, 0x6, a4, x0, x0
    .insn r 0x0b, 1, 0x1c, a0, t0, t2
L91:
    .insn r 0x0b, 4, 0x5, x0, x0, x0
    .insn r 0x0b, 5, 0x6, a3, x0, x0
    beq x0, x0, L92
    xor t1, t2, x0
    lw a1, 0(a6)
L92:
    .insn r 0x0b, 3, 0, t0, t0, t1
    .insn r 0x0b, 0, 0x3e, a4, t0, x0
    .insn r 0x0b, 3, 0, a1, a5, x0
    bne x0, x0, L93
    add t2, x0, t1
L93:
    .insn r 0x0b, 0, 0x3e, a0, t2, x0
    bne x0, x0, L94
    add a2, t1, a0
    .insn r 0x0b, 0, 0x36, t1, a3, a1
L94:
    .insn r 0x0b, 0, 0x36, x0, a2, a3
    .insn r 0x0b, 5, 0x6, x0, x0, x0
    .insn r 0x0b, 2, 0x35, a2, a2, x0
    add a0, t2, a2
    .insn r 0x0b, 1, 0x1d, a1, t2, t0
    .insn r 0x0b, 3, 0, t0, t2, a3
    add x0, x0, a1
    .insn r 0x0b, 6, 0x7, x0, a0, x0
    .insn r 0x0b, 5, 0x7, a0, x0, x0
    add a0, t0, a1
    .insn r 0x0b, 0, 0x3f, t0, a2, t1
    .insn r 0x0b, 0, 0x2f, t2, t2, a2
    add a5, t2, t2
    add a5, t2, t1
    beq x0, t0, L95
    add x0, a5, a2
    .insn r 0x0b, 2, 0x2a, a2, a4, x0
    addi a3, x0, -84
L95:
    lw a3, 0(a6)
    .insn r 0x0b, 1, 0x15, x0, a0, t1
    add x0, a2, a5
    .insn r 0x0b, 3, 0, a5, a4, t0
    .insn r 0x0b, 4, 0x5, x0, t1, x0
    lw x0, 4(a6)
    lw t0, 0(a6)
    addi a5, a2, -9
    add a0, t0, t2
    lui a3, 0x55fc4
    add a3, t0, a5
    lw a5, 8(a6)
    lw t2, 0(a6)
    add a4, a1, a3
    .insn r 0x0b, 3, 0, a4, t2, t1
    .insn r 0x0b, 5, 0x5, t1, x0, x0
    addi a3, t0, 61
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x3e
    beq a3, t6, L96
    li a0, 0x22
    ret
L96:
    addi x28, x28, 1
    li t6, 0x1
    beq t2, t6, L97
    li a0, 0x23
    ret
L97:
    lw a4, 8(a6)
    lw a2, 4(a6)
    sw a2, 0(a6)
    add t2, t0, a0
    .insn r 0x0b, 0, 0x2f, a0, a0, t0
    .insn r 0x0b, 5, 0x6, t1, x0, x0
    .insn r 0x0b, 1, 0x1e, a2, t2, a5
    .insn r 0x0b, 2, 0x2c, a2, a3, x0
    beq x0, x0, L98
    .insn r 0x0b, 3, 0, a5, a2, a4
    add a2, a5, t0
L98:
    .insn r 0x0b, 2, 0x36, a5, a3, x0
    jal a1, L99
L99:
    auipc t4, 0
    sub t4, t4, a1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L100
    li a0, 0x24
    ret
L100:
    li a1, 0x1d7fd35e
    .insn r 0x0b, 0, 0x3d, t1, a0, t0
    add a0, a2, t0
    .insn r 0x0b, 0, 0x37, a5, x0, a3
    addi a4, x0, -11
    jal a1, L101
L101:
    auipc t4, 0
    sub t4, t4, a1
    li t6, 0x0
    beq t4, t6, L102
    li a0, 0x25
    ret
L102:
    li a1, 0xc6c6f4d0
    .insn r 0x0b, 1, 0x14, x0, x0, a0
    lui a2, 0xbfe0d
    jal t0, L103
L103:
    auipc t4, 0
    sub t4, t4, t0
    li t6, 0x0
    beq t4, t6, L104
    li a0, 0x26
    ret
L104:
    li t0, 0x64c54b68
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    beq a4, t2, L105
    .insn r 0x0b, 4, 0x6, x0, t0, x0
    .insn r 0x0b, 1, 0x15, t1, t1, t2
L105:
    sw a2, 12(a6)
    add t2, a4, a2
    .insn r 0x0b, 4, 0x7, x0, a3, x0
    .insn r 0x0b, 4, 0x6, x0, a2, x0
    add a0, a2, a2
    sw t1, 4(a6)
    add a5, a2, a5
    add a4, x0, x0
    .insn r 0x0b, 0, 0x3d, a3, t2, t0
    .insn r 0x0b, 0, 0x3d, a5, t0, a3
    xor t0, a0, a0
    beq a4, a3, L106
    lui a3, 0x294c3
    lui a5, 0x91b62
    xor a5, t2, a1
L106:
    sw t1, 0(a6)
    lui x0, 0x43b1b
    sw t0, 12(a6)
    .insn r 0x0b, 0, 0x37, a0, a5, a1
    .insn r 0x0b, 1, 0x14, t2, a3, a1
    lw a4, 8(a6)
    .insn r 0x0b, 4, 0x7, x0, t2, x0
    .insn r 0x0b, 5, 0x7, a0, x0, x0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xf5
    beq a0, t6, L107
    li a0, 0x27
    ret
L107:
    li t6, 0xc6c6f4d0
    beq a1, t6, L108
    li a0, 0x28
    ret
L108:
    li t6, 0xbfe0d000
    beq a2, t6, L109
    li a0, 0x29
    ret
L109:
    li t6, 0x294c3000
    beq a3, t6, L110
    li a0, 0x2a
    ret
L110:
    li t6, 0x0
    beq a4, t6, L111
    li a0, 0x2b
    ret
L111:
    li t6, 0x79263b25
    beq a5, t6, L112
    li a0, 0x2c
    ret
L112:
    li t6, 0x0
    beq t0, t6, L113
    li a0, 0x2d
    ret
L113:
    li t6, 0x9540ff00
    beq t1, t6, L114
    li a0, 0x2e
    ret
L114:
    li t6, 0xbfe0cff7
    beq t2, t6, L115
    li a0, 0x2f
    ret
L115:
    lw t4, 0(a6)
    li t6, 0x9540ff00
    beq t4, t6, L116
    li a0, 0x30
    ret
L116:
    lw t4, 4(a6)
    li t6, 0x9540ff00
    beq t4, t6, L117
    li a0, 0x31
    ret
L117:
    lw t4, 8(a6)
    li t6, 0x0
    beq t4, t6, L118
    li a0, 0x32
    ret
L118:
    lw t4, 12(a6)
    li t6, 0x0
    beq t4, t6, L119
    li a0, 0x33
    ret
L119:
    .insn r 0x0b, 5, 0x5, t4, x0, x0
    li t6, 0x0
    beq t4, t6, L120
    li a0, 0x34
    ret
L120:
    .insn r 0x0b, 5, 0x6, t4, x0, x0
    li t6, 0x0
    beq t4, t6, L121
    li a0, 0x35
    ret
L121:
    .insn r 0x0b, 5, 0x7, t4, x0, x0
    li t6, 0xf5
    beq t4, t6, L122
    li a0, 0x36
    ret
L122:
    li a0, 0x0
    addi sp, sp, 128
    ret
