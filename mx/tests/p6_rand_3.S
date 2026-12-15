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
    li a0, 0x3ceb3ffd
    li a1, 0x97b75092
    li a2, 0x8b529b4a
    li a3, 0x21636369
    li a4, 0x5eb561a4
    li a5, 0xea7b5bf5
    li t0, 0x9a9a80fd
    li t1, 0x795b929e
    li t2, 0xa02f34a6
    li t4, 0x94b2b8fd
    sw t4, 0(a6)
    li t4, 0x10c67fd9
    sw t4, 4(a6)
    li t4, 0x9b08923d
    sw t4, 8(a6)
    li t4, 0x35efa25
    sw t4, 12(a6)
    jal t1, L1
L1:
    auipc t4, 0
    sub t4, t4, t1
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
    li t1, 0x3bfd1d33
    .insn r 0x0b, 2, 0x37, t2, t2, x0
    add a4, t2, t0
    .insn r 0x0b, 0, 0x35, a2, a2, x0
    .insn r 0x0b, 3, 0, t2, t1, x0
    .insn r 0x0b, 1, 0x19, a4, t0, x0
    bne a1, a0, L3
    addi a4, a4, 7
    sw t0, 8(a6)
L3:
    lw t1, 8(a6)
    .insn r 0x0b, 1, 0x1e, t2, x0, a2
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x97b75092
    beq a1, t6, L4
    li a0, 0x2
    ret
L4:
    .insn r 0x0b, 0, 0x2d, x0, a4, a4
    .insn r 0x0b, 0, 0x35, t0, a1, a5
    bne x0, x0, L5
    .insn r 0x0b, 1, 0x17, a1, x0, x0
    .insn r 0x0b, 2, 0x3c, a1, t2, x0
L5:
    add a0, a1, a1
    add t0, t0, a4
    add a1, a5, a5
    add a3, t0, t1
    beq t0, x0, L6
    .insn r 0x0b, 6, 0x6, x0, t2, x0
    lw t1, 8(a6)
    lw t2, 8(a6)
L6:
    add a4, x0, a5
    .insn r 0x0b, 0, 0x36, a4, a0, a5
    xor t2, t1, a0
    .insn r 0x0b, 4, 0x6, x0, a0, x0
    lw x0, 8(a6)
    add a2, x0, a4
    xor a0, x0, a2
    addi t2, a3, -17
    lw a3, 0(a6)
    .insn r 0x0b, 4, 0x6, x0, a3, x0
    beq x0, x0, L7
    .insn r 0x0b, 0, 0x2d, x0, t1, a4
    add t0, a5, x0
    add t2, a5, a1
L7:
    bne a5, x0, L8
    addi t2, t1, -12
    .insn r 0x0b, 0, 0x2e, a0, t0, x0
L8:
    jal a2, L9
L9:
    auipc t4, 0
    sub t4, t4, a2
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L10
    li a0, 0x3
    ret
L10:
    li a2, 0x7a33c67c
    jal x0, L11
L11:
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 6, 0x5, x0, a3, x0
    .insn r 0x0b, 3, 0, t1, a4, t2
    addi a2, x0, -27
    addi a1, t2, -50
    beq t0, x0, L12
    sw a1, 4(a6)
L12:
    addi a0, t2, 37
    .insn r 0x0b, 1, 0x1b, a3, a5, a2
    bne a0, a5, L13
    add a3, a2, a3
L13:
    .insn r 0x0b, 1, 0x1f, a4, a0, t1
    addi t2, x0, 34
    add a1, a0, a0
    add a1, a1, t1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x6c053770
    beq a1, t6, L14
    li a0, 0x4
    ret
L14:
    lui a1, 0x125fd
    .insn r 0x0b, 0, 0x2e, x0, a4, a5
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x2d, a3, a1, x0
    .insn r 0x0b, 0, 0x37, t2, t0, a0
    .insn r 0x0b, 0, 0x2e, a1, t0, t0
    .insn r 0x0b, 0, 0x35, x0, a1, t0
    add a1, a5, t2
    addi a5, a1, 87
    .insn r 0x0b, 1, 0x1c, a3, a1, a5
    bne a0, t1, L15
    .insn r 0x0b, 5, 0x7, a1, x0, x0
L15:
    add a3, a2, a0
    .insn r 0x0b, 3, 0, a0, a1, t1
    beq x0, x0, L16
    add x0, t2, t2
L16:
    add a3, t2, a0
    .insn r 0x0b, 3, 0, a5, a1, a3
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x37, a3, a4, a5
    jal t2, L17
L17:
    auipc t4, 0
    sub t4, t4, t2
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
    li t2, 0x15508f3c
    addi a4, a2, 6
    .insn r 0x0b, 2, 0x3a, t1, t1, x0
    .insn r 0x0b, 1, 0x1f, a5, a1, t1
    jal t2, L19
L19:
    auipc t4, 0
    sub t4, t4, t2
    li t6, 0x0
    beq t4, t6, L20
    li a0, 0x6
    ret
L20:
    li t2, 0x9622c7ea
    add t2, a3, a2
    lui t1, 0xd9fb4
    .insn r 0x0b, 4, 0x7, x0, a4, x0
    lw x0, 8(a6)
    beq x0, x0, L21
    .insn r 0x0b, 5, 0x5, t0, x0, x0
    .insn r 0x0b, 0, 0x35, t1, a5, t1
L21:
    addi x28, x28, 1
    addi x28, x28, 1
    addi x0, t2, -93
    .insn r 0x0b, 2, 0x2f, a3, a0, x0
    beq x0, x0, L22
    .insn r 0x0b, 1, 0x1c, t2, a2, a2
L22:
    beq a4, a2, L23
    add a2, a1, a1
    add a0, a0, a5
L23:
    .insn r 0x0b, 2, 0x30, a1, a0, x0
    xor a2, a3, x0
    sw a2, 8(a6)
    addi a4, a1, 12
    beq x0, x0, L24
    .insn r 0x0b, 5, 0x6, a5, x0, x0
    .insn r 0x0b, 0, 0x3f, t2, a1, a5
    .insn r 0x0b, 0, 0x2e, a3, t1, t2
L24:
    .insn r 0x0b, 0, 0x35, x0, a2, a2
    beq t1, a1, L25
    add a1, x0, t0
    .insn r 0x0b, 0, 0x2e, a5, t1, t1
    .insn r 0x0b, 2, 0x36, a3, a2, x0
L25:
    addi a1, a2, -90
    addi t1, a5, -15
    jal t1, L26
L26:
    auipc t4, 0
    sub t4, t4, t1
    li t6, 0x0
    beq t4, t6, L27
    li a0, 0x7
    ret
L27:
    li t1, 0xc58ecfcb
    sw a1, 4(a6)
    add a3, x0, a1
    add a4, t0, a2
    add a3, a3, t2
    .insn r 0x0b, 0, 0x2e, t0, a4, a5
    bne x0, x0, L28
    .insn r 0x0b, 0, 0x3f, x0, a4, t1
    .insn r 0x0b, 2, 0x3b, t0, a0, x0
L28:
    add t1, t1, a2
    sw a3, 4(a6)
    sw t1, 0(a6)
    .insn r 0x0b, 4, 0x5, x0, a2, x0
    add a1, a0, a5
    sw t1, 0(a6)
    jal a5, L29
L29:
    auipc t4, 0
    sub t4, t4, a5
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L30
    li a0, 0x8
    ret
L30:
    li a5, 0x58037f62
    add a1, a1, a5
    addi x28, x28, 1
    jal a3, L31
L31:
    auipc t4, 0
    sub t4, t4, a3
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L32
    li a0, 0x9
    ret
L32:
    li a3, 0xc1c0e245
    lui a1, 0x6891e
    addi a5, t0, 27
    add a4, a3, t1
    sw t0, 12(a6)
    .insn r 0x0b, 1, 0x1a, t2, a5, a5
    addi a0, a3, -34
    add a5, t2, a3
    add x0, t0, t2
    add a3, x0, a2
    add a0, t0, t1
    add a1, a3, t0
    sw a3, 4(a6)
    sw a2, 8(a6)
    xor a3, x0, a0
    bne x0, x0, L33
    sw t2, 8(a6)
    add a1, a5, a5
L33:
    .insn r 0x0b, 0, 0x2d, a2, x0, x0
    add a5, t2, a0
    add t1, a5, a3
    bne x0, x0, L34
    .insn r 0x0b, 4, 0x6, x0, a0, x0
    lui a3, 0x1678b
L34:
    jal a2, L35
L35:
    auipc t4, 0
    sub t4, t4, a2
    li t6, 0x0
    beq t4, t6, L36
    li a0, 0xa
    ret
L36:
    li a2, 0x1d5b40ed
    .insn r 0x0b, 0, 0x3f, t2, t0, a2
    .insn r 0x0b, 1, 0x1b, a2, a2, a5
    .insn r 0x0b, 5, 0x6, t0, x0, x0
    add a3, t1, a0
    .insn r 0x0b, 2, 0x39, a0, t1, x0
    add t1, x0, a0
    bne x0, x0, L37
    .insn r 0x0b, 0, 0x35, a2, a0, a1
    .insn r 0x0b, 5, 0x6, a3, x0, x0
    .insn r 0x0b, 0, 0x2f, a3, t1, a1
L37:
    add a4, a2, x0
    addi x28, x28, 1
    .insn r 0x0b, 4, 0x7, x0, a3, x0
    sw x0, 8(a6)
    .insn r 0x0b, 0, 0x2f, t0, t1, a2
    .insn r 0x0b, 5, 0x5, a0, x0, x0
    .insn r 0x0b, 1, 0x19, a2, a1, t1
    bne x0, x0, L38
    .insn r 0x0b, 1, 0x1f, a2, t0, x0
    .insn r 0x0b, 5, 0x7, a0, x0, x0
    lw a3, 4(a6)
L38:
    add a0, a1, a5
    sw a1, 8(a6)
    .insn r 0x0b, 0, 0x2e, t1, a3, a3
    lw a2, 8(a6)
    add t0, a3, x0
    .insn r 0x0b, 2, 0x3b, a4, a5, x0
    jal t1, L39
L39:
    auipc t4, 0
    sub t4, t4, t1
    li t6, 0x0
    beq t4, t6, L40
    li a0, 0xb
    ret
L40:
    li t1, 0xfbaa0e2e
    .insn r 0x0b, 6, 0x6, x0, a0, x0
    addi x28, x28, 1
    li t6, 0xc6139404
    beq a0, t6, L41
    li a0, 0xc
    ret
L41:
    beq x0, x0, L42
    sw t1, 0(a6)
    add t0, a4, t1
    lw a2, 12(a6)
L42:
    .insn r 0x0b, 2, 0x31, a0, a2, x0
    lw a2, 4(a6)
    .insn r 0x0b, 5, 0x6, a0, x0, x0
    addi x28, x28, 1
    li t6, 0x448fcfb0
    beq a5, t6, L43
    li a0, 0xd
    ret
L43:
    .insn r 0x0b, 4, 0x7, x0, t1, x0
    addi x28, x28, 1
    .insn r 0x0b, 3, 0, a0, a0, t1
    xor a0, a3, t2
    add t1, a2, t2
    .insn r 0x0b, 4, 0x5, x0, a0, x0
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 4, 0x7, x0, a5, x0
    add a0, a4, t0
    jal a0, L44
L44:
    auipc t4, 0
    sub t4, t4, a0
    li t6, 0x0
    beq t4, t6, L45
    li a0, 0xe
    ret
L45:
    li a0, 0xcfac7ea7
    lui t1, 0xac068
    beq x0, x0, L46
    add a1, a2, x0
L46:
    add a4, t2, a5
    addi a5, a0, -96
    add a5, t1, t2
    .insn r 0x0b, 1, 0x1d, t1, t0, a5
    add a4, t2, a1
    xor a5, a4, a4
    .insn r 0x0b, 4, 0x7, x0, a2, x0
    .insn r 0x0b, 0, 0x3e, a4, t1, a3
    add x0, x0, t2
    add t2, a1, t0
    xor t1, t1, t1
    .insn r 0x0b, 1, 0x18, a5, t0, t0
    .insn r 0x0b, 4, 0x6, x0, a5, x0
    .insn r 0x0b, 0, 0x36, a1, a2, t0
    addi x28, x28, 1
    .insn r 0x0b, 4, 0x7, x0, a1, x0
    .insn r 0x0b, 2, 0x3c, a3, a0, x0
    addi t0, t1, -32
    .insn r 0x0b, 0, 0x2d, a5, a3, t1
    .insn r 0x0b, 2, 0x28, a5, t0, x0
    add a5, a4, a3
    add a4, a0, t2
    addi x28, x28, 1
    li t6, 0x8183c454
    beq t2, t6, L47
    li a0, 0xf
    ret
L47:
    add a3, a2, a0
    add a4, a4, a2
    .insn r 0x0b, 1, 0x19, a2, a3, a0
    li t6, 0xcfac7ea7
    beq a3, t6, L48
    li a0, 0x10
    ret
L48:
    .insn r 0x0b, 4, 0x5, x0, t1, x0
    lui a0, 0xbd4c2
    .insn r 0x0b, 2, 0x36, a5, x0, x0
    lui a4, 0x88d0c
    lw a0, 4(a6)
    .insn r 0x0b, 3, 0, a5, a5, a4
    beq a2, a0, L49
    .insn r 0x0b, 0, 0x2d, a5, a1, x0
    .insn r 0x0b, 3, 0, a3, x0, a5
L49:
    .insn r 0x0b, 5, 0x6, a2, x0, x0
    lw a4, 4(a6)
    sw a5, 8(a6)
    .insn r 0x0b, 2, 0x34, a2, a5, x0
    add t1, a3, a5
    addi a4, a4, 15
    lui a5, 0xfc8d4
    .insn r 0x0b, 0, 0x3e, a1, a1, t0
    bne a4, a0, L50
    lw a2, 8(a6)
    sw a0, 12(a6)
L50:
    beq x0, x0, L51
    lui t1, 0x5efe1
L51:
    xor a3, x0, t1
    addi a2, a1, 57
    .insn r 0x0b, 1, 0x19, t0, a5, t0
    .insn r 0x0b, 0, 0x37, a1, t2, t1
    beq x0, x0, L52
    .insn r 0x0b, 0, 0x2e, t1, t0, a3
    .insn r 0x0b, 1, 0x15, a0, t2, a3
    .insn r 0x0b, 0, 0x36, a2, t0, a0
L52:
    .insn r 0x0b, 3, 0, a5, t1, a4
    addi a4, x0, 60
    jal a4, L53
L53:
    auipc t4, 0
    sub t4, t4, a4
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L54
    li a0, 0x11
    ret
L54:
    li a4, 0x18d7829d
    .insn r 0x0b, 2, 0x3f, a2, a1, x0
    addi x28, x28, 1
    bne x0, x0, L55
    .insn r 0x0b, 1, 0x16, a1, t0, x0
    addi a3, a1, -87
    .insn r 0x0b, 0, 0x3d, a0, t2, t2
L55:
    bne x0, x0, L56
    lw a2, 12(a6)
    .insn r 0x0b, 0, 0x37, t1, a3, a3
    xor x0, a2, x0
L56:
    .insn r 0x0b, 0, 0x3f, a2, a5, x0
    lw a4, 8(a6)
    sw a3, 4(a6)
    bne x0, x0, L57
    lui a1, 0x53b4c
L57:
    lw a1, 4(a6)
    lw a5, 8(a6)
    addi a1, a1, -47
    lw x0, 4(a6)
    .insn r 0x0b, 0, 0x2d, t0, a5, x0
    .insn r 0x0b, 0, 0x3d, t2, t0, x0
    xor a2, t2, t1
    .insn r 0x0b, 0, 0x37, t2, t2, t0
    .insn r 0x0b, 3, 0, t0, a5, t0
    addi x28, x28, 1
    addi x28, x28, 1
    add a4, a5, a2
    add t1, a2, a4
    .insn r 0x0b, 0, 0x3d, a5, a5, t1
    .insn r 0x0b, 0, 0x3e, a2, t2, x0
    beq x0, x0, L58
    .insn r 0x0b, 3, 0, a0, a0, t0
    .insn r 0x0b, 0, 0x3e, a2, t0, t1
L58:
    addi t0, x0, -2
    lui a5, 0x51d65
    jal t1, L59
L59:
    auipc t4, 0
    sub t4, t4, t1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L60
    li a0, 0x12
    ret
L60:
    li t1, 0x64f700a8
    .insn r 0x0b, 1, 0x14, t2, x0, a5
    .insn r 0x0b, 2, 0x2a, a5, t2, x0
    .insn r 0x0b, 0, 0x36, a3, t2, t2
    sw a5, 4(a6)
    jal a1, L61
L61:
    auipc t4, 0
    sub t4, t4, a1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L62
    li a0, 0x13
    ret
L62:
    li a1, 0x1c2df2f3
    lw t2, 8(a6)
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x8183c4ec
    beq a2, t6, L63
    li a0, 0x14
    ret
L63:
    sw a3, 4(a6)
    addi a2, a5, -73
    .insn r 0x0b, 2, 0x37, a2, a3, x0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x800000
    beq a5, t6, L64
    li a0, 0x15
    ret
L64:
    add t0, a4, t2
    .insn r 0x0b, 1, 0x1f, a5, t0, t2
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x8183c50e
    beq t0, t6, L65
    li a0, 0x16
    ret
L65:
    addi a3, a2, -89
    lw a0, 4(a6)
    add t0, a5, a4
    .insn r 0x0b, 0, 0x2d, a2, a3, a1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    lw a0, 4(a6)
    lui a5, 0x4253f
    .insn r 0x0b, 0, 0x2f, a4, a1, a0
    sw t1, 12(a6)
    .insn r 0x0b, 2, 0x3c, a0, a1, x0
    add a1, a5, t2
    .insn r 0x0b, 3, 0, a2, a1, a0
    bne x0, x0, L66
    .insn r 0x0b, 2, 0x2f, t1, t1, x0
    .insn r 0x0b, 5, 0x5, a2, x0, x0
    addi a4, t0, -76
L66:
    .insn r 0x0b, 6, 0x7, x0, a1, x0
    addi a3, a0, 3
    lui t0, 0x74414
    addi a3, a3, 33
    .insn r 0x0b, 0, 0x3f, a2, a2, t1
    .insn r 0x0b, 1, 0x19, x0, x0, a2
    .insn r 0x0b, 0, 0x2e, t1, a5, t2
    add t1, t0, a0
    sw a0, 0(a6)
    .insn r 0x0b, 3, 0, a0, a0, a5
    lui t0, 0x7dcda
    lui a4, 0x4f1b3
    add a1, a1, a3
    add a3, t2, t2
    add a0, t2, t2
    add t0, a1, t0
    lui a3, 0x6f171
    .insn r 0x0b, 0, 0x3e, a0, a5, a4
    .insn r 0x0b, 5, 0x5, t2, x0, x0
    .insn r 0x0b, 0, 0x3d, t0, t0, t1
    add t1, x0, a0
    addi a5, a5, -75
    .insn r 0x0b, 1, 0x1a, a5, a4, t0
    .insn r 0x0b, 3, 0, a2, t0, a5
    jal t0, L67
L67:
    auipc t4, 0
    sub t4, t4, t0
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
    li t0, 0x38312611
    .insn r 0x0b, 1, 0x1f, a0, t0, a1
    xor t1, t2, t0
    sw a0, 4(a6)
    jal a3, L69
L69:
    auipc t4, 0
    sub t4, t4, a3
    li t6, 0x0
    beq t4, t6, L70
    li a0, 0x18
    ret
L70:
    li a3, 0xaf0427ee
    bne x0, x0, L71
    .insn r 0x0b, 1, 0x16, a3, a1, x0
    .insn r 0x0b, 0, 0x2d, a4, t0, t0
    addi a4, t1, -20
L71:
    sw a0, 8(a6)
    .insn r 0x0b, 0, 0x2e, a1, a5, t2
    addi x28, x28, 1
    li t6, 0x383125fd
    beq a4, t6, L72
    li a0, 0x19
    ret
L72:
    .insn r 0x0b, 1, 0x14, t1, a3, a5
    lui t0, 0xd5444
    .insn r 0x0b, 0, 0x37, a3, a0, t2
    beq x0, x0, L73
    add t2, a5, a3
    addi a2, a3, -49
    .insn r 0x0b, 1, 0x1a, t2, a1, t1
L73:
    .insn r 0x0b, 1, 0x1d, t2, x0, a4
    addi a2, a1, -73
    .insn r 0x0b, 5, 0x7, a2, x0, x0
    addi a3, x0, 47
    add a1, a5, x0
    lui a3, 0xc77bc
    .insn r 0x0b, 0, 0x2e, a4, a5, t2
    .insn r 0x0b, 5, 0x5, a5, x0, x0
    add a5, a5, t1
    .insn r 0x0b, 3, 0, t0, t1, t0
    .insn r 0x0b, 0, 0x3e, a0, t2, a5
    lw t0, 0(a6)
    add t2, a1, a2
    .insn r 0x0b, 5, 0x6, t2, x0, x0
    .insn r 0x0b, 0, 0x2f, t1, a5, a0
    addi x28, x28, 1
    .insn r 0x0b, 2, 0x2f, a5, a5, x0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x2f, a2, a1, a1
    add a2, a5, a0
    add a5, a0, a1
    .insn r 0x0b, 1, 0x1e, t0, a5, t1
    .insn r 0x0b, 0, 0x2f, a0, a3, t2
    .insn r 0x0b, 0, 0x3f, a4, a5, t1
    sw x0, 8(a6)
    bne a4, a1, L74
    .insn r 0x0b, 0, 0x3d, a1, t1, t0
L74:
    jal t2, L75
L75:
    auipc t4, 0
    sub t4, t4, t2
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L76
    li a0, 0x1a
    ret
L76:
    li t2, 0x561830f0
    .insn r 0x0b, 2, 0x2d, a5, a4, x0
    lw a0, 12(a6)
    .insn r 0x0b, 4, 0x5, x0, t0, x0
    jal a5, L77
L77:
    auipc t4, 0
    sub t4, t4, a5
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L78
    li a0, 0x1b
    ret
L78:
    li a5, 0xbbf44546
    .insn r 0x0b, 4, 0x7, x0, t1, x0
    .insn r 0x0b, 0, 0x37, t0, t2, t2
    .insn r 0x0b, 2, 0x31, a0, a1, x0
    lw a5, 4(a6)
    beq x0, x0, L79
    .insn r 0x0b, 6, 0x7, x0, a3, x0
L79:
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x3831267f
    beq t1, t6, L80
    li a0, 0x1c
    ret
L80:
    addi t0, t2, 71
    lui a0, 0x7d23f
    .insn r 0x0b, 1, 0x1f, a1, a4, a2
    sw t2, 12(a6)
    add t2, a0, a5
    beq a1, a5, L81
    add a5, a5, a1
L81:
    xor t1, t1, t2
    add t2, a3, a5
    addi t1, a5, 100
    bne x0, t0, L82
    lw a3, 0(a6)
    sw t0, 0(a6)
L82:
    jal x0, L83
L83:
    .insn r 0x0b, 1, 0x14, a4, a4, a5
    .insn r 0x0b, 5, 0x6, a3, x0, x0
    lw a4, 4(a6)
    .insn r 0x0b, 3, 0, a1, a4, a5
    .insn r 0x0b, 1, 0x16, a2, t0, a0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq a3, t6, L84
    li a0, 0x1d
    ret
L84:
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x56183137
    beq t0, t6, L85
    li a0, 0x1e
    ret
L85:
    addi a5, a3, -7
    bne a0, a3, L86
    addi a4, x0, 21
    .insn r 0x0b, 6, 0x7, x0, t2, x0
L86:
    bne x0, x0, L87
    .insn r 0x0b, 6, 0x6, x0, x0, x0
    add a3, a1, a3
L87:
    beq x0, x0, L88
    lui a3, 0xa5385
    .insn r 0x0b, 0, 0x2f, a4, a2, a5
L88:
    .insn r 0x0b, 6, 0x6, x0, x0, x0
    add a3, a3, a3
    xor x0, a4, t1
    .insn r 0x0b, 1, 0x1c, a3, a1, t2
    .insn r 0x0b, 0, 0x37, a1, x0, t2
    xor t1, a2, a4
    jal a2, L89
L89:
    auipc t4, 0
    sub t4, t4, a2
    li t6, 0x0
    beq t4, t6, L90
    li a0, 0x1f
    ret
L90:
    li a2, 0x790c065b
    .insn r 0x0b, 0, 0x3d, t2, t2, a3
    bne t1, a1, L91
    add x0, t1, a0
    .insn r 0x0b, 0, 0x36, a4, a1, x0
L91:
    lui x0, 0x669f5
    beq t1, a3, L92
    addi a3, a4, 39
    add t1, x0, t2
    xor t1, x0, a5
L92:
    beq a0, a1, L93
    add t1, a1, a3
L93:
    .insn r 0x0b, 0, 0x37, a2, a2, t0
    add a1, a3, t0
    lw t1, 0(a6)
    .insn r 0x0b, 2, 0x2b, t2, a4, x0
    add a2, a1, t1
    add t1, a3, t1
    .insn r 0x0b, 1, 0x1a, a1, a3, x0
    beq a2, a2, L94
    add t1, a1, a2
    .insn r 0x0b, 3, 0, t2, a5, a3
L94:
    lw a0, 8(a6)
    addi a5, a3, -70
    .insn r 0x0b, 3, 0, a5, a3, t2
    add a4, a0, x0
    .insn r 0x0b, 3, 0, t2, t0, a2
    .insn r 0x0b, 1, 0x1a, a0, a2, a3
    .insn r 0x0b, 0, 0x3e, a0, a1, a1
    add a2, a5, a0
    addi a0, a4, 75
    .insn r 0x0b, 6, 0x6, x0, a0, x0
    lw t2, 8(a6)
    .insn r 0x0b, 0, 0x37, t0, a1, a5
    .insn r 0x0b, 0, 0x3d, a4, t0, a4
    sw t2, 0(a6)
    .insn r 0x0b, 4, 0x7, x0, x0, x0
    .insn r 0x0b, 2, 0x3b, t1, a3, x0
    lw a0, 4(a6)
    .insn r 0x0b, 0, 0x3d, x0, a0, a3
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xee
    beq a5, t6, L95
    li a0, 0x20
    ret
L95:
    .insn r 0x0b, 0, 0x37, a3, t1, t2
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 4, 0x7, x0, a1, x0
    beq x0, a5, L96
    .insn r 0x0b, 1, 0x1b, a3, x0, t0
L96:
    .insn r 0x0b, 6, 0x7, x0, t1, x0
    .insn r 0x0b, 3, 0, a5, a1, x0
    sw t1, 8(a6)
    .insn r 0x0b, 1, 0x15, a0, a4, a1
    add a4, t2, t0
    xor a4, a0, a2
    xor a4, t1, a1
    .insn r 0x0b, 3, 0, a5, a5, a1
    xor a2, a0, a4
    add x0, a4, t1
    add a3, a0, a4
    jal a0, L97
L97:
    auipc t4, 0
    sub t4, t4, a0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L98
    li a0, 0x21
    ret
L98:
    li a0, 0xd15af798
    sw t1, 12(a6)
    .insn r 0x0b, 3, 0, a0, t1, t2
    lw a4, 12(a6)
    add a2, a1, a3
    beq x0, x0, L99
    .insn r 0x0b, 5, 0x6, a1, x0, x0
    addi a2, a5, -72
L99:
    .insn r 0x0b, 3, 0, t1, t0, a2
    beq x0, x0, L100
    .insn r 0x0b, 0, 0x35, a3, a2, t1
    .insn r 0x0b, 3, 0, a2, a3, a1
L100:
    beq x0, x0, L101
    sw a4, 0(a6)
    lw t0, 0(a6)
    .insn r 0x0b, 3, 0, x0, a3, a4
L101:
    .insn r 0x0b, 0, 0x2f, a5, a2, x0
    .insn r 0x0b, 3, 0, t0, a5, a5
    .insn r 0x0b, 2, 0x3e, a2, a2, x0
    .insn r 0x0b, 5, 0x5, a0, x0, x0
    .insn r 0x0b, 6, 0x6, x0, a5, x0
    lui x0, 0x70f35
    .insn r 0x0b, 1, 0x1e, a3, a5, a3
    sw x0, 12(a6)
    add a2, a1, t1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t2, t6, L102
    li a0, 0x22
    ret
L102:
    lui a4, 0xce79
    .insn r 0x0b, 3, 0, t2, a0, a3
    .insn r 0x0b, 1, 0x1d, a5, x0, t1
    addi x28, x28, 1
    addi x28, x28, 1
    xor t2, t2, a3
    .insn r 0x0b, 1, 0x14, a4, a1, t0
    .insn r 0x0b, 6, 0x5, x0, a1, x0
    sw a4, 8(a6)
    addi a2, a0, -70
    add t1, a2, x0
    sw a3, 8(a6)
    lw a1, 12(a6)
    xor t1, t2, a4
    .insn r 0x0b, 4, 0x6, x0, a2, x0
    .insn r 0x0b, 2, 0x3b, a5, a2, x0
    bne x0, x0, L103
    .insn r 0x0b, 4, 0x6, x0, t2, x0
    addi a1, t2, 63
L103:
    xor t0, x0, a3
    .insn r 0x0b, 3, 0, x0, t1, x0
    .insn r 0x0b, 0, 0x37, a0, t1, t1
    lui a2, 0x59b69
    bne x0, x0, L104
    xor a3, a0, x0
    .insn r 0x0b, 0, 0x36, a4, t2, a1
L104:
    beq t1, t1, L105
    addi a1, a5, 9
    addi t1, a5, -61
    .insn r 0x0b, 1, 0x18, t0, a3, t2
L105:
    add t0, x0, t0
    .insn r 0x0b, 0, 0x36, a3, x0, t0
    .insn r 0x0b, 0, 0x2f, a1, t2, t0
    addi a1, a5, -84
    addi t1, t0, -34
    lui t0, 0x1c3b
    .insn r 0x0b, 0, 0x37, a2, a5, x0
    bne t0, a1, L106
    .insn r 0x0b, 0, 0x3d, a2, a1, a2
    .insn r 0x0b, 5, 0x5, x0, x0, x0
    .insn r 0x0b, 0, 0x3d, a5, t1, a4
L106:
    .insn r 0x0b, 0, 0x3f, a2, a5, x0
    add a2, a2, a4
    jal a4, L107
L107:
    auipc t4, 0
    sub t4, t4, a4
    li t6, 0x0
    beq t4, t6, L108
    li a0, 0x23
    ret
L108:
    li a4, 0x6b33fa61
    sw t1, 0(a6)
    add a5, t1, x0
    xor a5, a5, a0
    add a3, a0, a1
    addi a5, t2, 18
    .insn r 0x0b, 2, 0x28, a1, a0, x0
    .insn r 0x0b, 0, 0x3d, a0, x0, t0
    bne t0, a5, L109
    .insn r 0x0b, 2, 0x2b, t1, a3, x0
    .insn r 0x0b, 6, 0x7, x0, a1, x0
    addi a5, a4, 68
L109:
    sw t1, 0(a6)
    xor a5, a4, a3
    add t2, a1, a3
    .insn r 0x0b, 1, 0x1c, a5, a2, t0
    bne x0, x0, L110
    add a0, a1, a0
    .insn r 0x0b, 0, 0x3d, x0, a5, a4
L110:
    xor t1, x0, a1
    .insn r 0x0b, 0, 0x2f, a3, t2, t1
    beq x0, x0, L111
    .insn r 0x0b, 3, 0, a1, t0, x0
    .insn r 0x0b, 2, 0x3c, a0, a5, x0
L111:
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq a0, t6, L112
    li a0, 0x24
    ret
L112:
    li t6, 0x0
    beq a1, t6, L113
    li a0, 0x25
    ret
L113:
    li t6, 0x669e2007
    beq a2, t6, L114
    li a0, 0x26
    ret
L114:
    li t6, 0x813fffac
    beq a3, t6, L115
    li a0, 0x27
    ret
L115:
    li t6, 0x6b33fa61
    beq a4, t6, L116
    li a0, 0x28
    ret
L116:
    li t6, 0xea0c0577
    beq a5, t6, L117
    li a0, 0x29
    ret
L117:
    li t6, 0x1c3b000
    beq t0, t6, L118
    li a0, 0x2a
    ret
L118:
    li t6, 0x0
    beq t1, t6, L119
    li a0, 0x2b
    ret
L119:
    li t6, 0x813fffac
    beq t2, t6, L120
    li a0, 0x2c
    ret
L120:
    lw t4, 0(a6)
    li t6, 0x4470a180
    beq t4, t6, L121
    li a0, 0x2d
    ret
L121:
    lw t4, 4(a6)
    li t6, 0xf7000022
    beq t4, t6, L122
    li a0, 0x2e
    ret
L122:
    lw t4, 8(a6)
    li t6, 0x4470a1a2
    beq t4, t6, L123
    li a0, 0x2f
    ret
L123:
    lw t4, 12(a6)
    li t6, 0x0
    beq t4, t6, L124
    li a0, 0x30
    ret
L124:
    .insn r 0x0b, 5, 0x5, t4, x0, x0
    li t6, 0x80
    beq t4, t6, L125
    li a0, 0x31
    ret
L125:
    .insn r 0x0b, 5, 0x6, t4, x0, x0
    li t6, 0x28
    beq t4, t6, L126
    li a0, 0x32
    ret
L126:
    .insn r 0x0b, 5, 0x7, t4, x0, x0
    li t6, 0x0
    beq t4, t6, L127
    li a0, 0x33
    ret
L127:
    li a0, 0x0
    addi sp, sp, 128
    ret
