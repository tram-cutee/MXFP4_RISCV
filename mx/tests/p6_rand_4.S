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
    li a0, 0x3c6da5d7
    li a1, 0x4da4f9fc
    li a2, 0x1a6916c7
    li a3, 0xb8a1abcd
    li a4, 0x656412a9
    li a5, 0x7a97c643
    li t0, 0x27ac435a
    li t1, 0x1710cf53
    li t2, 0x11072231
    li t4, 0x512bd13
    sw t4, 0(a6)
    li t4, 0x66ceab36
    sw t4, 4(a6)
    li t4, 0x8ca59966
    sw t4, 8(a6)
    li t4, 0xeaff1a09
    sw t4, 12(a6)
    .insn r 0x0b, 6, 0x5, x0, a0, x0
    xor a5, a1, a4
    .insn r 0x0b, 1, 0x16, t2, a4, a3
    .insn r 0x0b, 3, 0, a2, a1, x0
    lw t1, 4(a6)
    addi t2, a4, -99
    jal x0, L1
L1:
    lui t1, 0x31f3b
    .insn r 0x0b, 0, 0x35, a4, t1, a2
    .insn r 0x0b, 5, 0x5, a2, x0, x0
    .insn r 0x0b, 6, 0x7, x0, t2, x0
    .insn r 0x0b, 2, 0x31, a4, a3, x0
    jal t1, L2
L2:
    auipc t4, 0
    sub t4, t4, t1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L3
    li a0, 0x1
    ret
L3:
    li t1, 0x5b17b966
    .insn r 0x0b, 0, 0x2d, t2, a3, a5
    addi x0, x0, -40
    .insn r 0x0b, 1, 0x16, a0, t1, a0
    .insn r 0x0b, 1, 0x1a, a0, a5, a0
    add a4, x0, a1
    add a5, a4, a2
    .insn r 0x0b, 0, 0x35, a5, a5, x0
    add a2, a4, x0
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    add a5, x0, a2
    .insn r 0x0b, 0, 0x2d, x0, a3, a5
    bne a4, t0, L4
    addi a5, t0, 25
    add a4, t1, a3
L4:
    lw t0, 12(a6)
    add t2, a3, t2
    addi t2, a2, -17
    .insn r 0x0b, 1, 0x18, x0, a1, x0
    add t0, x0, a2
    .insn r 0x0b, 0, 0x3d, a1, t0, t2
    bne x0, x0, L5
    add t2, a3, a0
    lw a4, 8(a6)
L5:
    add a5, t1, x0
    lw a3, 4(a6)
    addi a5, a0, 56
    bne x0, x0, L6
    .insn r 0x0b, 0, 0x3e, t0, a2, x0
L6:
    sw t2, 12(a6)
    add a3, t1, t2
    beq x0, a2, L7
    add t1, a0, a4
    .insn r 0x0b, 3, 0, a2, a1, t2
L7:
    addi a0, t0, -41
    .insn r 0x0b, 3, 0, a3, a1, a1
    .insn r 0x0b, 0, 0x3e, a2, t2, t0
    add t0, a4, t1
    .insn r 0x0b, 5, 0x6, a5, x0, x0
    beq x0, x0, L8
    .insn r 0x0b, 3, 0, t2, t2, a0
    .insn r 0x0b, 2, 0x39, a0, a4, x0
L8:
    .insn r 0x0b, 5, 0x7, t0, x0, x0
    addi a0, a5, -42
    .insn r 0x0b, 6, 0x7, x0, a0, x0
    .insn r 0x0b, 1, 0x1b, t2, t1, x0
    lw a4, 8(a6)
    xor a1, a2, t0
    add a5, a4, a5
    .insn r 0x0b, 5, 0x5, a2, x0, x0
    .insn r 0x0b, 1, 0x19, a5, a5, a5
    add a0, t2, a1
    bne a1, a2, L9
    .insn r 0x0b, 6, 0x5, x0, x0, x0
    .insn r 0x0b, 5, 0x5, a3, x0, x0
    .insn r 0x0b, 0, 0x37, t1, x0, a4
L9:
    bne a3, t1, L10
    xor a1, t2, t2
    .insn r 0x0b, 6, 0x7, x0, t0, x0
L10:
    .insn r 0x0b, 3, 0, a0, t1, t0
    addi t2, t1, 77
    .insn r 0x0b, 3, 0, a3, t0, x0
    sw t1, 8(a6)
    lui a2, 0xc16ca
    addi t0, x0, 99
    .insn r 0x0b, 1, 0x15, a2, a4, a2
    .insn r 0x0b, 0, 0x3d, t2, t2, a4
    .insn r 0x0b, 2, 0x2d, t0, a0, x0
    add a0, x0, a2
    .insn r 0x0b, 0, 0x3e, a4, a1, t2
    .insn r 0x0b, 1, 0x15, a4, t2, t0
    beq t1, t2, L11
    add t2, t2, t0
    .insn r 0x0b, 0, 0x35, a0, t0, a5
L11:
    .insn r 0x0b, 6, 0x7, x0, a4, x0
    .insn r 0x0b, 4, 0x5, x0, a2, x0
    .insn r 0x0b, 3, 0, a0, a3, a3
    sw t2, 4(a6)
    beq x0, x0, L12
    .insn r 0x0b, 3, 0, x0, a3, a1
L12:
    .insn r 0x0b, 1, 0x1c, a2, a4, t0
    beq x0, x0, L13
    .insn r 0x0b, 0, 0x2e, a1, a1, a3
    .insn r 0x0b, 0, 0x37, a1, x0, a5
L13:
    addi x28, x28, 1
    addi x28, x28, 1
    jal a2, L14
L14:
    auipc t4, 0
    sub t4, t4, a2
    li t6, 0x0
    beq t4, t6, L15
    li a0, 0x2
    ret
L15:
    li a2, 0x7f8288ed
    .insn r 0x0b, 3, 0, t1, a0, a3
    lui a4, 0xb25b9
    sw t2, 0(a6)
    addi t2, x0, -96
    bne x0, x0, L16
    add a2, a3, a5
    .insn r 0x0b, 3, 0, a0, t0, x0
    lw a5, 12(a6)
L16:
    add t1, t2, a4
    addi t0, t0, -18
    add a4, a4, a5
    lw a4, 8(a6)
    addi t2, t2, -78
    addi a0, a2, 56
    add a5, x0, a1
    .insn r 0x0b, 1, 0x16, t2, a3, t1
    .insn r 0x0b, 0, 0x3d, t0, a2, a1
    beq x0, x0, L17
    .insn r 0x0b, 0, 0x3f, a4, a1, a2
    add a5, a3, a4
    add a1, a5, x0
L17:
    bne a2, a2, L18
    .insn r 0x0b, 4, 0x7, x0, a2, x0
L18:
    jal a0, L19
L19:
    auipc t4, 0
    sub t4, t4, a0
    li t6, 0x0
    beq t4, t6, L20
    li a0, 0x3
    ret
L20:
    li a0, 0x430bd2e0
    .insn r 0x0b, 0, 0x35, t0, a1, a3
    .insn r 0x0b, 0, 0x3e, t2, a5, a5
    add a1, a2, a2
    addi a2, x0, -51
    jal a5, L21
L21:
    auipc t4, 0
    sub t4, t4, a5
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L22
    li a0, 0x4
    ret
L22:
    li a5, 0x891b634a
    .insn r 0x0b, 4, 0x6, x0, a3, x0
    .insn r 0x0b, 0, 0x35, a0, a0, a1
    bne x0, x0, L23
    .insn r 0x0b, 4, 0x5, x0, t0, x0
L23:
    xor a5, a5, a5
    .insn r 0x0b, 0, 0x2d, a5, a0, t0
    .insn r 0x0b, 0, 0x3d, a1, a1, t1
    add t1, x0, a5
    .insn r 0x0b, 2, 0x2e, a0, t0, x0
    beq a2, x0, L24
    add a0, a3, t0
L24:
    .insn r 0x0b, 0, 0x3f, a2, a2, a5
    .insn r 0x0b, 0, 0x3e, a2, a4, x0
    add x0, a3, t1
    add t0, a2, a2
    add a1, t2, a5
    bne a1, a0, L25
    add a1, a4, t1
    .insn r 0x0b, 1, 0x18, t2, a3, t1
    .insn r 0x0b, 1, 0x16, a0, t0, a0
L25:
    .insn r 0x0b, 3, 0, a2, a1, a3
    add a4, a0, a4
    .insn r 0x0b, 0, 0x3f, t0, a2, a3
    jal a1, L26
L26:
    auipc t4, 0
    sub t4, t4, a1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L27
    li a0, 0x5
    ret
L27:
    li a1, 0xec441f
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x7fc00000
    beq t2, t6, L28
    li a0, 0x6
    ret
L28:
    add t1, a5, a2
    sw t2, 0(a6)
    add a4, a2, a1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x7fc00000
    beq t2, t6, L29
    li a0, 0x7
    ret
L29:
    .insn r 0x0b, 0, 0x3d, a4, x0, x0
    add a0, a2, a0
    .insn r 0x0b, 0, 0x2e, a4, a4, x0
    .insn r 0x0b, 0, 0x35, t1, x0, t1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x3f, x0, a3, a4
    .insn r 0x0b, 0, 0x2e, a5, a5, a2
    lui a1, 0xb4af3
    sw a4, 8(a6)
    .insn r 0x0b, 0, 0x3e, a1, a1, a3
    beq a2, t1, L30
    add a0, a0, a0
    .insn r 0x0b, 1, 0x16, t2, a2, a3
L30:
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xff800000
    beq t0, t6, L31
    li a0, 0x8
    ret
L31:
    lw a4, 8(a6)
    xor a1, a1, a2
    add a5, t0, a0
    .insn r 0x0b, 6, 0x7, x0, a5, x0
    .insn r 0x0b, 0, 0x35, a0, a5, a5
    sw x0, 12(a6)
    add a5, a1, t1
    addi a0, a1, -27
    add a5, a5, t0
    .insn r 0x0b, 0, 0x3e, a3, a1, a5
    beq x0, x0, L32
    .insn r 0x0b, 0, 0x35, a5, t0, a4
L32:
    .insn r 0x0b, 0, 0x2e, t1, x0, a2
    bne x0, x0, L33
    .insn r 0x0b, 0, 0x37, a3, t1, a0
    .insn r 0x0b, 5, 0x7, t0, x0, x0
L33:
    add a1, a5, a2
    .insn r 0x0b, 2, 0x32, x0, t1, x0
    jal t1, L34
L34:
    auipc t4, 0
    sub t4, t4, t1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L35
    li a0, 0x9
    ret
L35:
    li t1, 0x82219d1e
    beq x0, x0, L36
    .insn r 0x0b, 0, 0x35, a5, t2, a2
    .insn r 0x0b, 4, 0x6, x0, x0, x0
    add a0, a3, a5
L36:
    .insn r 0x0b, 3, 0, a5, x0, a3
    add a2, a0, t1
    .insn r 0x0b, 2, 0x3f, t1, a3, x0
    .insn r 0x0b, 0, 0x3d, a5, a3, a0
    addi a0, t2, 23
    addi a3, x0, -67
    .insn r 0x0b, 1, 0x1a, a1, a1, x0
    .insn r 0x0b, 3, 0, a1, a0, t0
    .insn r 0x0b, 2, 0x36, a1, t1, x0
    .insn r 0x0b, 3, 0, a2, a2, t1
    lw a3, 0(a6)
    add a5, t2, t2
    lw x0, 12(a6)
    .insn r 0x0b, 0, 0x36, t2, x0, a0
    lui a0, 0xc91c5
    jal a1, L37
L37:
    auipc t4, 0
    sub t4, t4, a1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L38
    li a0, 0xa
    ret
L38:
    li a1, 0xc7564e1c
    .insn r 0x0b, 1, 0x15, a5, t0, t2
    add a2, t2, a1
    bne x0, x0, L39
    add t1, a0, a4
    addi t0, a3, -71
    .insn r 0x0b, 3, 0, x0, t0, a4
L39:
    addi a3, t0, -8
    add t0, x0, a5
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x7fbfffb1
    beq a3, t6, L40
    li a0, 0xb
    ret
L40:
    addi x28, x28, 1
    li t6, 0x7fbfffb1
    beq a3, t6, L41
    li a0, 0xc
    ret
L41:
    jal a2, L42
L42:
    auipc t4, 0
    sub t4, t4, a2
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L43
    li a0, 0xd
    ret
L43:
    li a2, 0x82a0961
    jal a3, L44
L44:
    auipc t4, 0
    sub t4, t4, a3
    li t6, 0x0
    beq t4, t6, L45
    li a0, 0xe
    ret
L45:
    li a3, 0x7717468d
    jal a5, L46
L46:
    auipc t4, 0
    sub t4, t4, a5
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L47
    li a0, 0xf
    ret
L47:
    li a5, 0x2bf4873c
    bne x0, x0, L48
    lw a1, 0(a6)
    .insn r 0x0b, 5, 0x6, t0, x0, x0
    addi a3, a4, 91
L48:
    .insn r 0x0b, 4, 0x7, x0, x0, x0
    .insn r 0x0b, 0, 0x3e, a5, a1, a4
    .insn r 0x0b, 0, 0x2f, a0, a2, t0
    sw a0, 8(a6)
    addi t2, a2, -52
    .insn r 0x0b, 0, 0x36, a0, t0, a4
    .insn r 0x0b, 0, 0x3d, x0, a0, t2
    bne x0, x0, L49
    addi a1, a2, -5
    add a3, t0, a5
L49:
    lw a3, 0(a6)
    add t0, t0, a4
    .insn r 0x0b, 2, 0x35, a5, t2, x0
    add a5, a2, a4
    sw a2, 0(a6)
    .insn r 0x0b, 2, 0x3c, t2, a0, x0
    .insn r 0x0b, 6, 0x6, x0, a0, x0
    sw a0, 0(a6)
    lw t2, 12(a6)
    jal a1, L50
L50:
    auipc t4, 0
    sub t4, t4, a1
    li t6, 0x0
    beq t4, t6, L51
    li a0, 0x10
    ret
L51:
    li a1, 0x425fa3cb
    .insn r 0x0b, 1, 0x1a, a5, a2, a0
    lw a1, 4(a6)
    addi a3, a3, 46
    sw x0, 8(a6)
    .insn r 0x0b, 2, 0x3f, a3, t0, x0
    .insn r 0x0b, 0, 0x35, a5, t1, t2
    bne x0, x0, L52
    sw t2, 4(a6)
    addi t2, t0, -34
    .insn r 0x0b, 0, 0x3e, t1, a5, a0
L52:
    .insn r 0x0b, 0, 0x3d, a2, a2, a3
    add t2, t0, t1
    lw a5, 12(a6)
    lw a0, 8(a6)
    .insn r 0x0b, 1, 0x17, t2, t1, a3
    sw a2, 0(a6)
    .insn r 0x0b, 0, 0x36, a4, a5, t0
    add t1, a0, t1
    .insn r 0x0b, 2, 0x3d, a2, a1, x0
    .insn r 0x0b, 0, 0x3f, a5, t1, t2
    add a1, t0, a2
    bne a4, t1, L53
    addi a5, a3, 62
L53:
    .insn r 0x0b, 0, 0x3d, a0, a2, t2
    add t1, a5, t0
    jal a1, L54
L54:
    auipc t4, 0
    sub t4, t4, a1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L55
    li a0, 0x11
    ret
L55:
    li a1, 0x82afcf44
    addi x28, x28, 1
    .insn r 0x0b, 2, 0x39, t0, a2, x0
    .insn r 0x0b, 3, 0, a2, a0, a2
    jal x0, L56
L56:
    addi x28, x28, 1
    addi a5, a0, 74
    bne x0, x0, L57
    add a3, t2, a5
    .insn r 0x0b, 6, 0x6, x0, x0, x0
L57:
    li t6, 0xec451e
    beq a4, t6, L58
    li a0, 0x12
    ret
L58:
    .insn r 0x0b, 0, 0x37, a5, a4, a0
    addi a1, t2, 98
    jal t2, L59
L59:
    auipc t4, 0
    sub t4, t4, t2
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L60
    li a0, 0x13
    ret
L60:
    li t2, 0xab83d69d
    lw t1, 12(a6)
    .insn r 0x0b, 3, 0, t0, a5, x0
    addi x0, a2, 1
    .insn r 0x0b, 6, 0x6, x0, x0, x0
    add a4, t0, a3
    .insn r 0x0b, 3, 0, a3, a3, t0
    addi x0, t1, -70
    add a2, t1, a2
    add t1, x0, t2
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    add t2, a2, a4
    add x0, a1, t0
    lw a0, 12(a6)
    li t6, 0x1f
    beq a3, t6, L61
    li a0, 0x14
    ret
L61:
    lw t1, 12(a6)
    addi a2, a3, -31
    sw t2, 4(a6)
    bne a5, t0, L62
    sw a4, 4(a6)
    .insn r 0x0b, 4, 0x5, x0, t1, x0
L62:
    .insn r 0x0b, 0, 0x3d, t1, t2, t2
    sw t0, 0(a6)
    lui a4, 0xfd245
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x1f
    beq a3, t6, L63
    li a0, 0x15
    ret
L63:
    .insn r 0x0b, 1, 0x14, a3, t1, a4
    .insn r 0x0b, 3, 0, t1, a3, a5
    .insn r 0x0b, 0, 0x2e, t2, a0, a5
    bne t0, a4, L64
    .insn r 0x0b, 3, 0, a5, a4, a1
    .insn r 0x0b, 3, 0, a3, a3, a1
L64:
    lw t2, 4(a6)
    .insn r 0x0b, 2, 0x30, t2, x0, x0
    lw t1, 4(a6)
    lw a0, 12(a6)
    add a3, x0, a0
    add t0, t2, a5
    add a4, a3, a4
    .insn r 0x0b, 0, 0x2d, t0, a3, t0
    .insn r 0x0b, 3, 0, t1, a4, a1
    .insn r 0x0b, 0, 0x2f, t0, a2, a1
    sw t0, 0(a6)
    add a0, t0, a1
    add a5, x0, t1
    sw a4, 12(a6)
    add a3, t1, t2
    addi t2, a4, 92
    sw a2, 0(a6)
    add a1, a3, t2
    jal t2, L65
L65:
    auipc t4, 0
    sub t4, t4, t2
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L66
    li a0, 0x16
    ret
L66:
    li t2, 0x6d4b03b6
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x6d4b03b6
    beq t2, t6, L67
    li a0, 0x17
    ret
L67:
    lw a4, 8(a6)
    add a5, a2, a2
    lw a3, 8(a6)
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq a4, t6, L68
    li a0, 0x18
    ret
L68:
    xor a0, a0, a5
    sw x0, 12(a6)
    .insn r 0x0b, 0, 0x37, a5, t0, a2
    sw a4, 8(a6)
    jal x0, L69
L69:
    sw t0, 12(a6)
    .insn r 0x0b, 2, 0x2a, a4, a2, x0
    add x0, a5, a0
    .insn r 0x0b, 1, 0x19, t1, a5, t2
    .insn r 0x0b, 0, 0x2f, a3, t2, a4
    addi x28, x28, 1
    bne t2, a2, L70
    .insn r 0x0b, 0, 0x3e, a1, a4, a0
L70:
    addi t1, a4, 11
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    add a0, a2, a3
    .insn r 0x0b, 6, 0x6, x0, a2, x0
    .insn r 0x0b, 3, 0, a0, a4, a4
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq a0, t6, L71
    li a0, 0x19
    ret
L71:
    .insn r 0x0b, 0, 0x3d, t0, x0, t2
    add a1, a3, x0
    beq x0, x0, L72
    .insn r 0x0b, 0, 0x35, a3, a5, a4
L72:
    bne x0, x0, L73
    xor a0, a3, a3
    sw a5, 0(a6)
L73:
    beq a3, a0, L74
    .insn r 0x0b, 3, 0, a4, t1, a4
L74:
    jal a2, L75
L75:
    auipc t4, 0
    sub t4, t4, a2
    li t6, 0x0
    beq t4, t6, L76
    li a0, 0x1a
    ret
L76:
    li a2, 0x8bedeba7
    .insn r 0x0b, 5, 0x5, t0, x0, x0
    .insn r 0x0b, 4, 0x6, x0, a5, x0
    .insn r 0x0b, 5, 0x7, a4, x0, x0
    bne a1, a0, L77
    .insn r 0x0b, 3, 0, t0, a3, a1
    add x0, a0, t1
L77:
    beq x0, x0, L78
    addi t0, a0, 10
    xor t1, a0, a4
L78:
    add a3, t1, a1
    .insn r 0x0b, 1, 0x19, a5, t1, a2
    add a2, t1, a2
    .insn r 0x0b, 1, 0x1a, a4, a1, a5
    .insn r 0x0b, 0, 0x3e, a0, a4, a4
    .insn r 0x0b, 0, 0x2f, a2, t2, a3
    .insn r 0x0b, 2, 0x3c, a4, x0, x0
    add a0, a2, a2
    add a3, t0, a0
    bne a3, a1, L79
    xor a4, a4, t2
L79:
    add t2, a0, a2
    bne x0, x0, L80
    .insn r 0x0b, 2, 0x39, t2, a4, x0
L80:
    addi a5, a2, -39
    bne x0, x0, L81
    add t1, t0, x0
    lw a1, 4(a6)
L81:
    sw t1, 8(a6)
    addi x28, x28, 1
    add t0, a2, a4
    bne a0, a1, L82
    .insn r 0x0b, 0, 0x2e, t1, a4, t1
    .insn r 0x0b, 0, 0x3e, a1, x0, a2
    .insn r 0x0b, 1, 0x15, a1, t1, t2
L82:
    lui a4, 0x913b9
    beq x0, x0, L83
    .insn r 0x0b, 0, 0x3f, a2, a5, t2
L83:
    addi a1, a5, 59
    lw a2, 4(a6)
    add a5, x0, a5
    li t6, 0x8bedebb2
    beq t0, t6, L84
    li a0, 0x1b
    ret
L84:
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t2, t6, L85
    li a0, 0x1c
    ret
L85:
    .insn r 0x0b, 0, 0x3d, a3, a2, a3
    lui t2, 0xd5f3f
    add t1, a4, a0
    .insn r 0x0b, 5, 0x7, a1, x0, x0
    beq x0, x0, L86
    addi a4, t0, 75
    .insn r 0x0b, 0, 0x37, a1, a0, a2
    .insn r 0x0b, 1, 0x1a, a1, t2, a4
L86:
    lw a1, 4(a6)
    .insn r 0x0b, 5, 0x5, a5, x0, x0
    sw a3, 8(a6)
    addi a1, a5, -30
    .insn r 0x0b, 3, 0, t1, a3, t0
    bne t1, a1, L87
    .insn r 0x0b, 0, 0x37, t0, t1, t1
    .insn r 0x0b, 1, 0x1e, x0, a5, t1
L87:
    add a2, a5, a0
    xor x0, t2, t0
    .insn r 0x0b, 2, 0x2b, a0, t2, x0
    beq x0, x0, L88
    .insn r 0x0b, 0, 0x2d, t2, a0, a1
    add a2, t2, t2
L88:
    addi a3, x0, 78
    .insn r 0x0b, 3, 0, t1, x0, a3
    .insn r 0x0b, 2, 0x30, a5, x0, x0
    .insn r 0x0b, 0, 0x37, a4, a5, a4
    .insn r 0x0b, 1, 0x1a, t1, x0, a5
    sw a1, 12(a6)
    sw a4, 0(a6)
    lui t1, 0xbbf01
    add t0, t0, t0
    sw a1, 0(a6)
    beq x0, x0, L89
    .insn r 0x0b, 2, 0x38, a4, t2, x0
    .insn r 0x0b, 1, 0x18, x0, a4, a4
    add a1, a4, a5
L89:
    .insn r 0x0b, 0, 0x2f, a2, a5, a2
    .insn r 0x0b, 2, 0x39, a4, x0, x0
    lw a1, 0(a6)
    .insn r 0x0b, 6, 0x5, x0, a1, x0
    .insn r 0x0b, 0, 0x3e, a5, a5, a0
    .insn r 0x0b, 0, 0x2f, t0, a5, a0
    add a0, t2, t2
    .insn r 0x0b, 0, 0x2e, a1, t2, a5
    sw t0, 12(a6)
    addi a1, t0, -94
    .insn r 0x0b, 2, 0x38, a0, a3, x0
    .insn r 0x0b, 1, 0x19, t0, a4, a2
    add a4, a0, x0
    .insn r 0x0b, 0, 0x2e, a2, a2, t2
    .insn r 0x0b, 2, 0x29, a1, a4, x0
    .insn r 0x0b, 2, 0x31, a3, a1, x0
    beq a1, t0, L90
    .insn r 0x0b, 3, 0, a3, a1, a0
    .insn r 0x0b, 5, 0x6, t1, x0, x0
    .insn r 0x0b, 0, 0x2e, a2, t0, t1
L90:
    .insn r 0x0b, 1, 0x1d, x0, t0, a3
    addi t2, t2, -40
    addi a0, x0, -90
    add a0, t2, a3
    addi t1, a3, 51
    lw a5, 8(a6)
    xor a3, a0, a0
    .insn r 0x0b, 0, 0x3e, a3, t2, a0
    jal t1, L91
L91:
    auipc t4, 0
    sub t4, t4, t1
    li t6, 0x0
    beq t4, t6, L92
    li a0, 0x1d
    ret
L92:
    li t1, 0x527510f3
    lw t2, 8(a6)
    addi t0, a3, 10
    .insn r 0x0b, 2, 0x38, a1, a1, x0
    jal x0, L93
L93:
    .insn r 0x0b, 0, 0x2f, a2, a5, t2
    beq x0, x0, L94
    .insn r 0x0b, 0, 0x3f, a1, t0, t2
L94:
    add a0, t0, a1
    .insn r 0x0b, 6, 0x5, x0, a4, x0
    addi a2, a2, 61
    beq a1, t1, L95
    .insn r 0x0b, 0, 0x2e, a3, a1, a3
L95:
    .insn r 0x0b, 0, 0x3f, a2, a3, a2
    sw a1, 0(a6)
    .insn r 0x0b, 4, 0x5, x0, x0, x0
    jal t2, L96
L96:
    auipc t4, 0
    sub t4, t4, t2
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L97
    li a0, 0x1e
    ret
L97:
    li t2, 0x2a4dd85c
    jal a5, L98
L98:
    auipc t4, 0
    sub t4, t4, a5
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L99
    li a0, 0x1f
    ret
L99:
    li a5, 0x29f60468
    .insn r 0x0b, 0, 0x2e, a2, t2, t0
    addi x28, x28, 1
    .insn r 0x0b, 1, 0x1e, a4, x0, a0
    jal x0, L100
L100:
    lui a5, 0xbb5a7
    bne x0, x0, L101
    .insn r 0x0b, 1, 0x1a, a5, a4, a5
    sw a1, 4(a6)
    add t1, a5, a5
L101:
    addi a4, a0, -88
    sw t0, 0(a6)
    .insn r 0x0b, 6, 0x7, x0, a5, x0
    bne a1, t1, L102
    .insn r 0x0b, 0, 0x35, t1, t0, a1
    .insn r 0x0b, 0, 0x3e, t1, a1, t2
    addi a3, a3, 74
L102:
    addi a4, t0, 9
    addi a0, t2, 6
    beq x0, x0, L103
    add a5, t0, t0
    add x0, a5, t1
L103:
    .insn r 0x0b, 2, 0x36, a4, a2, x0
    addi x28, x28, 1
    addi x28, x28, 1
    addi a0, a1, -3
    .insn r 0x0b, 6, 0x5, x0, t2, x0
    addi x28, x28, 1
    bne x0, x0, L104
    sw t0, 0(a6)
    .insn r 0x0b, 6, 0x7, x0, a1, x0
    .insn r 0x0b, 0, 0x2d, t0, x0, a0
L104:
    .insn r 0x0b, 5, 0x5, a3, x0, x0
    sw t0, 12(a6)
    addi t2, t1, 16
    .insn r 0x0b, 2, 0x2e, x0, t1, x0
    .insn r 0x0b, 5, 0x6, a5, x0, x0
    .insn r 0x0b, 0, 0x2d, a5, a0, a2
    addi x28, x28, 1
    addi x28, x28, 1
    xor x0, a3, a0
    xor a2, a0, a5
    bne x0, x0, L105
    .insn r 0x0b, 2, 0x32, a2, a2, x0
    .insn r 0x0b, 1, 0x1e, t0, a5, a4
    .insn r 0x0b, 1, 0x19, a2, a3, t1
L105:
    add a4, a2, t1
    .insn r 0x0b, 2, 0x31, t2, x0, x0
    lui t0, 0x400a7
    lw a5, 0(a6)
    .insn r 0x0b, 1, 0x1d, a0, x0, a5
    .insn r 0x0b, 5, 0x6, t2, x0, x0
    xor t1, t1, a4
    .insn r 0x0b, 0, 0x2f, t1, t0, t0
    jal t1, L106
L106:
    auipc t4, 0
    sub t4, t4, t1
    li t6, 0x0
    beq t4, t6, L107
    li a0, 0x20
    ret
L107:
    li t1, 0xa5b5cf29
    .insn r 0x0b, 0, 0x3f, a0, a5, a1
    sw t1, 0(a6)
    add a4, a1, x0
    .insn r 0x0b, 1, 0x15, t2, a1, a0
    .insn r 0x0b, 1, 0x19, a3, a0, a0
    addi x0, a4, -55
    .insn r 0x0b, 0, 0x36, a3, t0, a4
    lui a3, 0x33c
    .insn r 0x0b, 0, 0x2e, a0, t0, a3
    .insn r 0x0b, 2, 0x2b, t0, a1, x0
    sw t1, 12(a6)
    .insn r 0x0b, 0, 0x3f, a4, x0, t2
    .insn r 0x0b, 4, 0x7, x0, t2, x0
    .insn r 0x0b, 2, 0x2e, a4, a2, x0
    .insn r 0x0b, 2, 0x3c, t0, x0, x0
    .insn r 0x0b, 4, 0x7, x0, a5, x0
    add a0, a1, a0
    sw t2, 12(a6)
    .insn r 0x0b, 4, 0x7, x0, a0, x0
    add a2, a3, a4
    .insn r 0x0b, 0, 0x2e, t0, t1, a5
    .insn r 0x0b, 0, 0x2d, a3, t0, t1
    .insn r 0x0b, 1, 0x1f, x0, a3, t1
    .insn r 0x0b, 3, 0, a3, a2, t0
    .insn r 0x0b, 2, 0x38, t1, a1, x0
    .insn r 0x0b, 3, 0, a4, t2, t2
    add a4, a4, t2
    add a4, x0, a2
    .insn r 0x0b, 0, 0x35, a1, a0, a1
    .insn r 0x0b, 5, 0x6, t2, x0, x0
    .insn r 0x0b, 0, 0x37, a4, a5, x0
    .insn r 0x0b, 5, 0x6, t0, x0, x0
    jal t2, L108
L108:
    auipc t4, 0
    sub t4, t4, t2
    li t6, 0x0
    beq t4, t6, L109
    li a0, 0x21
    ret
L109:
    li t2, 0xd8e57c7a
    beq t2, x0, L110
    .insn r 0x0b, 0, 0x3f, t0, a4, a4
    .insn r 0x0b, 3, 0, a4, t1, x0
L110:
    add a0, a4, t0
    addi t0, a4, -41
    addi a0, t1, 51
    .insn r 0x0b, 0, 0x2d, a3, x0, t2
    jal t1, L111
L111:
    auipc t4, 0
    sub t4, t4, t1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L112
    li a0, 0x22
    ret
L112:
    li t1, 0x4b1ecebf
    .insn r 0x0b, 0, 0x37, x0, a3, t1
    .insn r 0x0b, 0, 0x36, a0, a0, t2
    addi t2, a5, 84
    sw a1, 12(a6)
    jal a1, L113
L113:
    auipc t4, 0
    sub t4, t4, a1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L114
    li a0, 0x23
    ret
L114:
    li a1, 0xed13f596
    sw t0, 12(a6)
    bne a1, a1, L115
    .insn r 0x0b, 2, 0x2a, a0, a5, x0
    .insn r 0x0b, 1, 0x19, t2, a2, a1
L115:
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq a0, t6, L116
    li a0, 0x24
    ret
L116:
    li t6, 0xed13f596
    beq a1, t6, L117
    li a0, 0x25
    ret
L117:
    li t6, 0x2db3c000
    beq a2, t6, L118
    li a0, 0x26
    ret
L118:
    li t6, 0x5b
    beq a3, t6, L119
    li a0, 0x27
    ret
L119:
    li t6, 0x0
    beq a4, t6, L120
    li a0, 0x28
    ret
L120:
    li t6, 0xa
    beq a5, t6, L121
    li a0, 0x29
    ret
L121:
    li t6, 0xffffffd7
    beq t0, t6, L122
    li a0, 0x2a
    ret
L122:
    li t6, 0x4b1ecebf
    beq t1, t6, L123
    li a0, 0x2b
    ret
L123:
    li t6, 0xf75e
    beq t2, t6, L124
    li a0, 0x2c
    ret
L124:
    lw t4, 0(a6)
    li t6, 0xa5b5cf29
    beq t4, t6, L125
    li a0, 0x2d
    ret
L125:
    lw t4, 4(a6)
    li t6, 0x0
    beq t4, t6, L126
    li a0, 0x2e
    ret
L126:
    lw t4, 8(a6)
    li t6, 0x17dbd764
    beq t4, t6, L127
    li a0, 0x2f
    ret
L127:
    lw t4, 12(a6)
    li t6, 0xffffffd7
    beq t4, t6, L128
    li a0, 0x30
    ret
L128:
    .insn r 0x0b, 5, 0x5, t4, x0, x0
    li t6, 0x5c
    beq t4, t6, L129
    li a0, 0x31
    ret
L129:
    .insn r 0x0b, 5, 0x6, t4, x0, x0
    li t6, 0x0
    beq t4, t6, L130
    li a0, 0x32
    ret
L130:
    .insn r 0x0b, 5, 0x7, t4, x0, x0
    li t6, 0x0
    beq t4, t6, L131
    li a0, 0x33
    ret
L131:
    li a0, 0x0
    addi sp, sp, 128
    ret
