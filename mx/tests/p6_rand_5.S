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
    li a0, 0x9f767c45
    li a1, 0x4164d839
    li a2, 0xbde5c099
    li a3, 0x5bc8fbbc
    li a4, 0xcb91ce37
    li a5, 0xb0c11fde
    li t0, 0xf1446bea
    li t1, 0xd76d4330
    li t2, 0xbd69fe29
    li t4, 0xa6eb8c9e
    sw t4, 0(a6)
    li t4, 0xec1d7da0
    sw t4, 4(a6)
    li t4, 0x87b0b125
    sw t4, 8(a6)
    li t4, 0x76ce2ef
    sw t4, 12(a6)
    bne a3, a0, L1
    xor t1, t0, t2
L1:
    addi t0, t0, -29
    .insn r 0x0b, 3, 0, a3, a2, a1
    .insn r 0x0b, 0, 0x2d, a4, a2, a0
    .insn r 0x0b, 4, 0x5, x0, a2, x0
    .insn r 0x0b, 4, 0x7, x0, t2, x0
    add t0, t0, a4
    lw a4, 8(a6)
    lui x0, 0xddb
    .insn r 0x0b, 2, 0x35, a2, a4, x0
    lui t0, 0x78f84
    add a0, a5, t0
    .insn r 0x0b, 5, 0x6, a2, x0, x0
    add a1, a2, x0
    li t6, 0xbc
    beq a3, t6, L2
    li a0, 0x1
    ret
L2:
    .insn r 0x0b, 1, 0x1a, a5, a5, t2
    add a2, a4, a0
    .insn r 0x0b, 6, 0x6, x0, a3, x0
    xor a4, a5, a4
    jal t2, L3
L3:
    auipc t4, 0
    sub t4, t4, t2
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
    li t2, 0xaf9b74f8
    add a2, a2, a4
    addi x28, x28, 1
    add t2, t0, a0
    .insn r 0x0b, 0, 0x2d, t2, t1, t0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x29b95fde
    beq a0, t6, L5
    li a0, 0x3
    ret
L5:
    .insn r 0x0b, 3, 0, a4, x0, a2
    .insn r 0x0b, 5, 0x5, a3, x0, x0
    add a4, a4, a2
    .insn r 0x0b, 6, 0x7, x0, a2, x0
    sw a5, 12(a6)
    sw a2, 0(a6)
    .insn r 0x0b, 6, 0x7, x0, a2, x0
    jal a5, L6
L6:
    auipc t4, 0
    sub t4, t4, a5
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L7
    li a0, 0x4
    ret
L7:
    li a5, 0x7deaab64
    .insn r 0x0b, 5, 0x6, t1, x0, x0
    .insn r 0x0b, 5, 0x7, a2, x0, x0
    add a0, a5, t2
    addi t0, a4, 97
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 4, 0x7, x0, a2, x0
    beq x0, x0, L8
    .insn r 0x0b, 0, 0x3f, a5, a4, t2
    .insn r 0x0b, 5, 0x6, a2, x0, x0
L8:
    .insn r 0x0b, 2, 0x3a, a4, a5, x0
    xor a1, t2, a2
    add a2, t1, a4
    .insn r 0x0b, 2, 0x36, a4, a2, x0
    .insn r 0x0b, 5, 0x7, t2, x0, x0
    addi x28, x28, 1
    lw a5, 4(a6)
    add a1, t1, a3
    .insn r 0x0b, 1, 0x19, a3, a5, a2
    lw a2, 12(a6)
    add t0, a3, a5
    lw t2, 12(a6)
    beq t2, a5, L9
    .insn r 0x0b, 0, 0x37, a3, a4, t2
    .insn r 0x0b, 4, 0x6, x0, a4, x0
    .insn r 0x0b, 3, 0, a4, t0, x0
L9:
    xor a4, a2, x0
    sw a3, 4(a6)
    xor a0, t0, a1
    .insn r 0x0b, 1, 0x1f, t2, a2, a5
    .insn r 0x0b, 6, 0x6, x0, t1, x0
    .insn r 0x0b, 2, 0x3c, a3, a2, x0
    addi x28, x28, 1
    addi x28, x28, 1
    add a0, t1, a4
    add a5, a3, a4
    add a3, a0, t1
    addi t0, a0, -38
    .insn r 0x0b, 3, 0, a0, a4, t1
    sw x0, 0(a6)
    add a0, t2, a5
    .insn r 0x0b, 2, 0x35, a0, t1, x0
    .insn r 0x0b, 3, 0, a4, a0, a0
    lw a3, 4(a6)
    .insn r 0x0b, 5, 0x7, a4, x0, x0
    .insn r 0x0b, 2, 0x37, t0, t0, x0
    .insn r 0x0b, 2, 0x31, a0, t1, x0
    beq x0, x0, L10
    .insn r 0x0b, 5, 0x5, a0, x0, x0
    add t2, t1, a5
    .insn r 0x0b, 0, 0x2d, a4, x0, t2
L10:
    addi a2, a1, 69
    jal a5, L11
L11:
    auipc t4, 0
    sub t4, t4, a5
    li t6, 0x0
    beq t4, t6, L12
    li a0, 0x5
    ret
L12:
    li a5, 0xfa8b2a4a
    lw t0, 0(a6)
    add a3, a2, a4
    lw a5, 4(a6)
    add t0, a0, t2
    xor a2, a4, a0
    add a3, x0, a2
    add t0, t1, a5
    jal a5, L13
L13:
    auipc t4, 0
    sub t4, t4, a5
    li t6, 0x0
    beq t4, t6, L14
    li a0, 0x6
    ret
L14:
    li a5, 0x2363325f
    add t1, a4, t2
    addi a2, t2, -40
    .insn r 0x0b, 2, 0x33, t1, a2, x0
    lw a4, 0(a6)
    add a1, a1, a1
    lw a3, 12(a6)
    lui t1, 0x78ac
    lw a4, 12(a6)
    addi a3, a1, 70
    addi a3, a5, -40
    .insn r 0x0b, 1, 0x16, a2, t0, t0
    .insn r 0x0b, 5, 0x6, a4, x0, x0
    .insn r 0x0b, 0, 0x2e, x0, a3, a2
    add t0, a3, a0
    .insn r 0x0b, 1, 0x1a, a2, a0, t0
    beq x0, x0, L15
    sw a3, 4(a6)
    .insn r 0x0b, 0, 0x2e, a2, a5, t0
L15:
    add a5, a4, a3
    .insn r 0x0b, 1, 0x14, a2, a5, a5
    sw a2, 0(a6)
    lui a5, 0xaca9c
    .insn r 0x0b, 6, 0x5, x0, a0, x0
    .insn r 0x0b, 0, 0x37, a2, x0, t0
    add a2, a4, a1
    .insn r 0x0b, 2, 0x3a, a5, a3, x0
    add a4, a4, a0
    lw a4, 4(a6)
    .insn r 0x0b, 0, 0x3d, t1, x0, a5
    .insn r 0x0b, 1, 0x15, t0, a1, t1
    sw a0, 0(a6)
    lw a0, 0(a6)
    bne x0, x0, L16
    .insn r 0x0b, 0, 0x3d, a2, a5, a1
L16:
    addi x28, x28, 1
    .insn r 0x0b, 3, 0, t0, x0, a0
    xor a4, x0, t0
    add a0, a4, t1
    beq a3, t2, L17
    lui a2, 0xc7a7e
L17:
    .insn r 0x0b, 3, 0, a1, a2, a2
    sw a1, 12(a6)
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x23633237
    beq a3, t6, L18
    li a0, 0x7
    ret
L18:
    .insn r 0x0b, 2, 0x34, a1, a3, x0
    beq x0, x0, L19
    .insn r 0x0b, 2, 0x3c, t2, a0, x0
    .insn r 0x0b, 4, 0x7, x0, a2, x0
L19:
    add a0, a0, t0
    .insn r 0x0b, 3, 0, a3, t2, a2
    lui a4, 0x43393
    lui a1, 0x10431
    .insn r 0x0b, 2, 0x29, a0, a0, x0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x7e000000
    beq a5, t6, L20
    li a0, 0x8
    ret
L20:
    bne x0, a0, L21
    lw a2, 4(a6)
    lui a0, 0x29cdb
    .insn r 0x0b, 0, 0x3f, a5, a1, a4
L21:
    .insn r 0x0b, 2, 0x2e, a5, t0, x0
    lw t1, 12(a6)
    add a1, a2, t2
    sw a0, 0(a6)
    .insn r 0x0b, 3, 0, a1, a3, a0
    .insn r 0x0b, 0, 0x2e, t0, a5, t0
    .insn r 0x0b, 3, 0, a0, t2, t2
    .insn r 0x0b, 2, 0x2d, t1, a5, x0
    bne x0, x0, L22
    xor a4, a3, t1
    lw a3, 4(a6)
L22:
    .insn r 0x0b, 2, 0x35, a0, a3, x0
    .insn r 0x0b, 3, 0, a2, a3, t0
    add x0, x0, a2
    beq a0, a5, L23
    lui a3, 0x804db
    sw t0, 12(a6)
    .insn r 0x0b, 6, 0x7, x0, x0, x0
L23:
    add a4, t0, a5
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x80000000
    beq a0, t6, L24
    li a0, 0x9
    ret
L24:
    addi a0, a1, -94
    xor x0, t0, a4
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x80
    beq a0, t6, L25
    li a0, 0xa
    ret
L25:
    jal a3, L26
L26:
    auipc t4, 0
    sub t4, t4, a3
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L27
    li a0, 0xb
    ret
L27:
    li a3, 0xc0de652a
    .insn r 0x0b, 4, 0x6, x0, a4, x0
    .insn r 0x0b, 3, 0, t2, a3, t1
    .insn r 0x0b, 1, 0x1b, t1, a5, t2
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xbc
    beq t0, t6, L28
    li a0, 0xc
    ret
L28:
    .insn r 0x0b, 0, 0x36, t0, x0, a5
    .insn r 0x0b, 0, 0x2d, t2, a5, a3
    .insn r 0x0b, 5, 0x5, a2, x0, x0
    lw a5, 4(a6)
    .insn r 0x0b, 0, 0x35, t2, t0, t0
    .insn r 0x0b, 0, 0x2e, t1, a4, t0
    .insn r 0x0b, 4, 0x6, x0, a2, x0
    add x0, t2, x0
    lw a1, 0(a6)
    .insn r 0x0b, 0, 0x3d, a2, a0, t1
    addi x28, x28, 1
    li t6, 0x7f800000
    beq a5, t6, L29
    li a0, 0xd
    ret
L29:
    bne x0, x0, L30
    add a5, a1, a1
L30:
    xor a3, x0, t1
    .insn r 0x0b, 3, 0, a5, t2, x0
    .insn r 0x0b, 4, 0x6, x0, a1, x0
    add t0, a5, a5
    .insn r 0x0b, 1, 0x1f, a2, a3, t0
    add a2, a2, a0
    .insn r 0x0b, 4, 0x6, x0, a1, x0
    .insn r 0x0b, 2, 0x31, a0, a0, x0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    xor a4, a4, t1
    .insn r 0x0b, 5, 0x7, a2, x0, x0
    lw a2, 12(a6)
    lw t1, 8(a6)
    add t2, a1, t2
    .insn r 0x0b, 6, 0x6, x0, t2, x0
    bne x0, x0, L31
    add a2, a0, a2
    xor a0, a0, a4
L31:
    .insn r 0x0b, 4, 0x5, x0, t2, x0
    addi a5, a0, 20
    .insn r 0x0b, 4, 0x7, x0, x0, x0
    add a5, t0, t2
    .insn r 0x0b, 0, 0x35, x0, a0, a3
    lw a4, 12(a6)
    .insn r 0x0b, 3, 0, a5, a5, a2
    add a2, a5, a3
    add a4, t1, a5
    .insn r 0x0b, 0, 0x2d, a3, a2, t1
    add a4, a2, a3
    .insn r 0x0b, 2, 0x2f, t0, a5, x0
    add a2, x0, a0
    .insn r 0x0b, 3, 0, a2, a4, a2
    xor t0, a2, a4
    .insn r 0x0b, 6, 0x5, x0, t2, x0
    add a3, a5, a4
    sw x0, 12(a6)
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x3d9000f4
    beq a3, t6, L32
    li a0, 0xe
    ret
L32:
    add a0, t0, a2
    .insn r 0x0b, 0, 0x35, a1, a0, a0
    .insn r 0x0b, 2, 0x38, t1, a4, x0
    .insn r 0x0b, 0, 0x36, a2, a0, t2
    .insn r 0x0b, 0, 0x3e, a2, x0, t2
    .insn r 0x0b, 0, 0x3d, a3, t0, a4
    jal a1, L33
L33:
    auipc t4, 0
    sub t4, t4, a1
    li t6, 0x0
    beq t4, t6, L34
    li a0, 0xf
    ret
L34:
    li a1, 0xe21fd0c
    .insn r 0x0b, 0, 0x3e, a3, a1, t2
    lw a5, 8(a6)
    add x0, a3, x0
    add a2, a1, a5
    beq x0, x0, L35
    sw a2, 0(a6)
    addi a0, a4, -1
L35:
    .insn r 0x0b, 5, 0x7, t2, x0, x0
    bne t1, a2, L36
    add a2, t2, a1
    add a1, x0, t1
    .insn r 0x0b, 0, 0x2e, a1, a0, x0
L36:
    .insn r 0x0b, 0, 0x3d, a5, x0, x0
    jal a1, L37
L37:
    auipc t4, 0
    sub t4, t4, a1
    li t6, 0x0
    beq t4, t6, L38
    li a0, 0x10
    ret
L38:
    li a1, 0xb81dca84
    add a2, t1, a4
    .insn r 0x0b, 1, 0x1a, a2, a4, a1
    addi a0, a5, 32
    sw t0, 4(a6)
    .insn r 0x0b, 4, 0x7, x0, a5, x0
    add a2, a1, t0
    sw t0, 4(a6)
    .insn r 0x0b, 1, 0x1e, a5, t2, t1
    jal a2, L39
L39:
    auipc t4, 0
    sub t4, t4, a2
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L40
    li a0, 0x11
    ret
L40:
    li a2, 0x902d09e7
    .insn r 0x0b, 0, 0x2f, t0, t2, a3
    .insn r 0x0b, 5, 0x6, a1, x0, x0
    add a4, a5, t2
    .insn r 0x0b, 0, 0x2e, a2, a1, a1
    .insn r 0x0b, 0, 0x37, x0, a2, a0
    lui t2, 0x198fa
    lui a3, 0x4fda9
    .insn r 0x0b, 2, 0x29, a4, t0, x0
    add a3, t2, t0
    lw t1, 12(a6)
    .insn r 0x0b, 0, 0x36, a0, a1, t2
    jal t1, L41
L41:
    auipc t4, 0
    sub t4, t4, t1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L42
    li a0, 0x12
    ret
L42:
    li t1, 0x2b90083e
    add t2, a1, a1
    .insn r 0x0b, 0, 0x36, a3, t0, a1
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    sw a2, 12(a6)
    add t0, a5, t2
    lui a5, 0x4e70e
    .insn r 0x0b, 1, 0x19, x0, t2, a4
    addi t0, t0, 94
    add t0, t1, a1
    addi t1, a2, 64
    lw a5, 4(a6)
    beq x0, x0, L43
    .insn r 0x0b, 1, 0x1c, a2, a0, t2
    addi a0, a5, 47
    .insn r 0x0b, 0, 0x3e, t0, t2, x0
L43:
    .insn r 0x0b, 1, 0x1b, a4, t2, t0
    .insn r 0x0b, 5, 0x7, a0, x0, x0
    .insn r 0x0b, 4, 0x5, x0, a0, x0
    add a4, a4, t0
    beq x0, x0, L44
    .insn r 0x0b, 0, 0x3d, a1, x0, a0
    sw a0, 12(a6)
    .insn r 0x0b, 5, 0x5, a2, x0, x0
L44:
    add a3, a3, a2
    addi x28, x28, 1
    li t6, 0x0
    beq t2, t6, L45
    li a0, 0x13
    ret
L45:
    lw a3, 12(a6)
    .insn r 0x0b, 3, 0, t2, a0, a3
    .insn r 0x0b, 0, 0x37, t1, a5, t0
    add t2, x0, t2
    lw a1, 8(a6)
    add a4, a0, t1
    .insn r 0x0b, 5, 0x5, a3, x0, x0
    lw t0, 12(a6)
    add a5, x0, x0
    .insn r 0x0b, 1, 0x1d, t0, a0, t1
    addi x28, x28, 1
    li t6, 0x0
    beq a5, t6, L46
    li a0, 0x14
    ret
L46:
    xor a2, a2, a3
    add a1, a4, a3
    lw a5, 0(a6)
    bne a3, a3, L47
    .insn r 0x0b, 1, 0x1b, a4, t0, a0
    .insn r 0x0b, 0, 0x35, t0, a4, a1
L47:
    lw t2, 12(a6)
    addi x0, a4, 83
    .insn r 0x0b, 5, 0x7, t0, x0, x0
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x902d09c6
    beq a2, t6, L48
    li a0, 0x15
    ret
L48:
    .insn r 0x0b, 2, 0x3a, a4, a5, x0
    add a4, t0, a1
    .insn r 0x0b, 2, 0x31, a5, a5, x0
    add a1, x0, a5
    sw x0, 12(a6)
    bne x0, x0, L49
    lw t2, 12(a6)
L49:
    addi x28, x28, 1
    li t6, 0x23
    beq a0, t6, L50
    li a0, 0x16
    ret
L50:
    add t1, a1, t2
    add a1, a1, a1
    lw a1, 8(a6)
    beq a0, a4, L51
    .insn r 0x0b, 1, 0x1f, a2, a0, t1
    addi a0, a2, 8
    addi a5, x0, -82
L51:
    addi x28, x28, 1
    li t6, 0x0
    beq t2, t6, L52
    li a0, 0x17
    ret
L52:
    beq x0, x0, L53
    .insn r 0x0b, 1, 0x16, a0, t0, a1
L53:
    lw a1, 4(a6)
    add a1, a1, t1
    .insn r 0x0b, 0, 0x35, a5, a0, x0
    lw t1, 8(a6)
    add t1, x0, t1
    add a3, t0, a1
    lw a1, 8(a6)
    lw x0, 0(a6)
    lw a0, 0(a6)
    .insn r 0x0b, 0, 0x3e, a1, a1, a1
    lw t1, 0(a6)
    addi a1, t2, 77
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    bne x0, x0, L54
    add t0, a5, x0
L54:
    lw t2, 8(a6)
    jal a5, L55
L55:
    auipc t4, 0
    sub t4, t4, a5
    li t6, 0x0
    beq t4, t6, L56
    li a0, 0x18
    ret
L56:
    li a5, 0xf0b1ffa3
    lw a5, 8(a6)
    .insn r 0x0b, 2, 0x35, t2, t1, x0
    .insn r 0x0b, 6, 0x7, x0, a0, x0
    addi a4, t0, 57
    add a3, a0, a3
    bne x0, x0, L57
    .insn r 0x0b, 0, 0x2e, a0, a1, t2
    lui a2, 0x298e3
    .insn r 0x0b, 3, 0, a0, a0, a3
L57:
    addi t1, a3, -89
    jal a5, L58
L58:
    auipc t4, 0
    sub t4, t4, a5
    li t6, 0x0
    beq t4, t6, L59
    li a0, 0x19
    ret
L59:
    li a5, 0x38954725
    add a3, a3, a1
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 1, 0x1a, a3, x0, a5
    .insn r 0x0b, 5, 0x5, a0, x0, x0
    addi t0, a0, 96
    .insn r 0x0b, 3, 0, a1, t2, a3
    .insn r 0x0b, 0, 0x37, a0, t1, a0
    add a2, a3, a5
    .insn r 0x0b, 4, 0x5, x0, t1, x0
    beq x0, x0, L60
    lw a1, 8(a6)
    .insn r 0x0b, 0, 0x3d, x0, a4, t1
    add x0, a3, a3
L60:
    jal x0, L61
L61:
    addi t0, t0, 70
    addi a4, a3, 94
    jal a1, L62
L62:
    auipc t4, 0
    sub t4, t4, a1
    li t6, 0x0
    beq t4, t6, L63
    li a0, 0x1a
    ret
L63:
    li a1, 0x9d75f47a
    .insn r 0x0b, 2, 0x3f, t0, a3, x0
    addi a5, x0, 19
    bne x0, x0, L64
    .insn r 0x0b, 6, 0x6, x0, a0, x0
    add a5, x0, a2
    .insn r 0x0b, 0, 0x3e, a0, t0, a4
L64:
    lui t0, 0x7235e
    .insn r 0x0b, 0, 0x2e, a3, x0, a0
    add t2, a2, a4
    .insn r 0x0b, 1, 0x1c, a2, a5, a4
    add t1, a4, t0
    addi t0, t0, 24
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x7235e018
    beq t0, t6, L65
    li a0, 0x1b
    ret
L65:
    beq t1, t2, L66
    .insn r 0x0b, 0, 0x37, a1, a3, t2
    lui a5, 0x5e286
L66:
    .insn r 0x0b, 5, 0x6, a5, x0, x0
    .insn r 0x0b, 2, 0x30, t1, x0, x0
    addi t0, t1, 34
    bne x0, x0, L67
    lw x0, 4(a6)
    .insn r 0x0b, 6, 0x7, x0, a5, x0
L67:
    .insn r 0x0b, 4, 0x5, x0, a1, x0
    .insn r 0x0b, 0, 0x35, t2, a0, a2
    .insn r 0x0b, 0, 0x35, a4, a1, a0
    add a3, a0, a5
    lw t1, 8(a6)
    .insn r 0x0b, 6, 0x7, x0, t1, x0
    .insn r 0x0b, 0, 0x37, t2, a5, a0
    .insn r 0x0b, 6, 0x5, x0, a3, x0
    addi a0, a3, 71
    .insn r 0x0b, 0, 0x35, x0, t1, t1
    addi a4, a0, -20
    add a1, a4, a3
    jal a5, L68
L68:
    auipc t4, 0
    sub t4, t4, a5
    li t6, 0x0
    beq t4, t6, L69
    li a0, 0x1c
    ret
L69:
    li a5, 0xfe3748ca
    .insn r 0x0b, 0, 0x3f, t0, a4, a1
    add a3, a1, t1
    add t1, a5, a5
    jal a0, L70
L70:
    auipc t4, 0
    sub t4, t4, a0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L71
    li a0, 0x1d
    ret
L71:
    li a0, 0xa6a9f7e3
    add t2, t2, t0
    .insn r 0x0b, 3, 0, a0, a5, a4
    add a4, a5, t2
    bne x0, x0, L72
    .insn r 0x0b, 4, 0x6, x0, a0, x0
    sw t1, 0(a6)
L72:
    .insn r 0x0b, 5, 0x6, t1, x0, x0
    .insn r 0x0b, 0, 0x2f, t1, x0, t0
    .insn r 0x0b, 0, 0x2d, t1, t2, a5
    add a3, t0, a0
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x4d40001
    beq t1, t6, L73
    li a0, 0x1e
    ret
L73:
    .insn r 0x0b, 1, 0x17, t0, a4, a3
    add a2, x0, x0
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    sw a0, 4(a6)
    lw x0, 4(a6)
    addi a2, t2, 9
    lw t0, 4(a6)
    add a2, t1, a1
    bne x0, x0, L74
    .insn r 0x0b, 0, 0x3d, a2, x0, a3
    addi a2, a4, 74
L74:
    .insn r 0x0b, 2, 0x2a, a2, a5, x0
    lw t2, 12(a6)
    .insn r 0x0b, 4, 0x5, x0, x0, x0
    .insn r 0x0b, 1, 0x15, a0, a5, a0
    jal t0, L75
L75:
    auipc t4, 0
    sub t4, t4, t0
    li t6, 0x0
    beq t4, t6, L76
    li a0, 0x1f
    ret
L76:
    li t0, 0x9d642ba7
    bne a1, t0, L77
    addi a3, x0, -91
    xor a1, a3, a5
L77:
    lui a0, 0x7e0e1
    addi a1, t1, -17
    .insn r 0x0b, 0, 0x2e, a2, a4, a1
    sw t1, 4(a6)
    .insn r 0x0b, 4, 0x6, x0, t1, x0
    jal x0, L78
L78:
    jal a0, L79
L79:
    auipc t4, 0
    sub t4, t4, a0
    li t6, 0x0
    beq t4, t6, L80
    li a0, 0x20
    ret
L80:
    li a0, 0xb63ea2db
    add a5, t2, a0
    .insn r 0x0b, 0, 0x3f, t2, a0, a0
    lw a3, 4(a6)
    .insn r 0x0b, 2, 0x3c, x0, a5, x0
    bne x0, t0, L81
    .insn r 0x0b, 0, 0x3e, t0, a4, x0
L81:
    .insn r 0x0b, 2, 0x30, a1, a5, x0
    sw t2, 4(a6)
    add a3, a1, x0
    lw a3, 8(a6)
    addi x28, x28, 1
    addi x28, x28, 1
    beq x0, x0, L82
    .insn r 0x0b, 5, 0x6, x0, x0, x0
    add t1, t2, a3
L82:
    .insn r 0x0b, 0, 0x2f, a3, t1, a2
    add t1, a0, t0
    lw a2, 4(a6)
    jal t1, L83
L83:
    auipc t4, 0
    sub t4, t4, t1
    li t6, 0x0
    beq t4, t6, L84
    li a0, 0x21
    ret
L84:
    li t1, 0x45f87de1
    add t1, a3, x0
    .insn r 0x0b, 0, 0x37, x0, t0, t2
    addi t2, t1, 55
    .insn r 0x0b, 0, 0x37, t0, a0, a2
    add a1, t0, a0
    .insn r 0x0b, 6, 0x7, x0, x0, x0
    sw t0, 4(a6)
    xor a4, a1, a0
    jal a0, L85
L85:
    auipc t4, 0
    sub t4, t4, a0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L86
    li a0, 0x22
    ret
L86:
    li a0, 0xceaabc00
    lw a4, 8(a6)
    .insn r 0x0b, 1, 0x1b, a4, a1, a5
    add a2, a1, t2
    add t0, t0, a5
    .insn r 0x0b, 0, 0x3f, t0, a3, a1
    add a4, x0, t0
    .insn r 0x0b, 0, 0x2d, a4, x0, x0
    .insn r 0x0b, 0, 0x36, a1, a0, a5
    add t2, a1, a5
    .insn r 0x0b, 5, 0x7, a1, x0, x0
    add a1, a1, a1
    .insn r 0x0b, 1, 0x1f, a0, t2, a3
    beq x0, x0, L87
    add a3, a3, t1
L87:
    addi x0, t1, 50
    .insn r 0x0b, 6, 0x5, x0, a2, x0
    .insn r 0x0b, 0, 0x37, t0, a0, a4
    addi t2, t0, -61
    .insn r 0x0b, 1, 0x1c, t2, a2, a5
    addi t0, a5, 66
    bne x0, x0, L88
    add t1, a5, a0
    add t1, t2, a4
    .insn r 0x0b, 6, 0x5, x0, a2, x0
L88:
    jal a1, L89
L89:
    auipc t4, 0
    sub t4, t4, a1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L90
    li a0, 0x23
    ret
L90:
    li a1, 0x201d0fc1
    .insn r 0x0b, 5, 0x5, t2, x0, x0
    bne a3, t1, L91
    add a5, a4, a5
    .insn r 0x0b, 0, 0x35, t0, t0, a0
L91:
    addi a3, x0, -99
    .insn r 0x0b, 2, 0x31, x0, a5, x0
    sw t1, 12(a6)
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
    li a0, 0x24
    ret
L93:
    li t2, 0xb8955afe
    .insn r 0x0b, 0, 0x2e, t0, a3, t0
    jal a5, L94
L94:
    auipc t4, 0
    sub t4, t4, a5
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L95
    li a0, 0x25
    ret
L95:
    li a5, 0xd3a87d6b
    .insn r 0x0b, 6, 0x5, x0, a3, x0
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xdb537fde
    beq a2, t6, L96
    li a0, 0x26
    ret
L96:
    .insn r 0x0b, 2, 0x32, t0, a1, x0
    add t2, x0, a4
    .insn r 0x0b, 2, 0x31, t2, t0, x0
    .insn r 0x0b, 6, 0x6, x0, t1, x0
    .insn r 0x0b, 4, 0x5, x0, a1, x0
    .insn r 0x0b, 0, 0x36, t1, t2, a3
    xor a3, x0, a2
    xor t1, a5, a2
    .insn r 0x0b, 3, 0, a3, a1, t2
    beq a4, a2, L97
    .insn r 0x0b, 0, 0x36, t1, a3, a0
    .insn r 0x0b, 3, 0, a1, a5, a2
    addi a5, t2, -98
L97:
    sw t0, 8(a6)
    bne a5, t2, L98
    .insn r 0x0b, 1, 0x15, t2, a3, a3
    .insn r 0x0b, 2, 0x36, a5, a4, x0
    .insn r 0x0b, 0, 0x2f, t1, a2, t0
L98:
    bne a2, a5, L99
    .insn r 0x0b, 5, 0x7, t0, x0, x0
L99:
    addi x28, x28, 1
    li t6, 0xf7aabc00
    beq a0, t6, L100
    li a0, 0x27
    ret
L100:
    addi a4, a1, 83
    addi x28, x28, 1
    addi x28, x28, 1
    add t0, t1, a3
    .insn r 0x0b, 1, 0x1d, t0, t1, a1
    addi a2, a2, -78
    .insn r 0x0b, 0, 0x3d, a4, t1, a3
    lw t0, 0(a6)
    sw a5, 4(a6)
    .insn r 0x0b, 4, 0x5, x0, a2, x0
    .insn r 0x0b, 3, 0, a2, x0, x0
    .insn r 0x0b, 0, 0x3d, a3, a3, t1
    .insn r 0x0b, 0, 0x36, t0, a3, a5
    xor a1, x0, a3
    jal a3, L101
L101:
    auipc t4, 0
    sub t4, t4, a3
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0x0
    beq t4, t6, L102
    li a0, 0x28
    ret
L102:
    li a3, 0xac8897f4
    .insn r 0x0b, 4, 0x6, x0, t2, x0
    addi t2, a4, 86
    addi x0, a5, -52
    xor a3, x0, a4
    beq x0, x0, L103
    add a1, t0, a3
L103:
    lw t1, 4(a6)
    .insn r 0x0b, 4, 0x7, x0, a2, x0
    lw a3, 4(a6)
    sw t0, 0(a6)
    addi x0, a5, -62
    beq t0, a3, L104
    sw a5, 4(a6)
    sw t0, 0(a6)
    add a0, t1, a1
L104:
    beq a2, x0, L105
    add a1, x0, t0
L105:
    .insn r 0x0b, 0, 0x36, t1, x0, a5
    jal a4, L106
L106:
    auipc t4, 0
    sub t4, t4, a4
    li t6, 0x0
    beq t4, t6, L107
    li a0, 0x29
    ret
L107:
    li a4, 0x18f95dd9
    lw t1, 8(a6)
    .insn r 0x0b, 2, 0x29, a4, x0, x0
    .insn r 0x0b, 5, 0x6, t2, x0, x0
    bne x0, x0, L108
    add a4, a5, a3
L108:
    .insn r 0x0b, 2, 0x37, a5, a3, x0
    .insn r 0x0b, 0, 0x3d, t1, a3, x0
    .insn r 0x0b, 0, 0x35, a0, t2, t2
    lw a5, 0(a6)
    beq x0, x0, L109
    .insn r 0x0b, 5, 0x7, a1, x0, x0
    addi t2, t1, -22
L109:
    jal a0, L110
L110:
    auipc t4, 0
    sub t4, t4, a0
    li t6, 0x0
    beq t4, t6, L111
    li a0, 0x2a
    ret
L111:
    li a0, 0xb9b4de53
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    li t6, 0xb9b4de53
    beq a0, t6, L112
    li a0, 0x2b
    ret
L112:
    li t6, 0xfc6e9194
    beq a1, t6, L113
    li a0, 0x2c
    ret
L113:
    li t6, 0x90
    beq a2, t6, L114
    li a0, 0x2d
    ret
L114:
    li t6, 0xffffff9e
    beq a3, t6, L115
    li a0, 0x2e
    ret
L115:
    li t6, 0xffffff3c
    beq a4, t6, L116
    li a0, 0x2f
    ret
L116:
    li t6, 0xfc6e9194
    beq a5, t6, L117
    li a0, 0x30
    ret
L117:
    li t6, 0xfc6e9194
    beq t0, t6, L118
    li a0, 0x31
    ret
L118:
    li t6, 0x81400000
    beq t1, t6, L119
    li a0, 0x32
    ret
L119:
    li t6, 0x0
    beq t2, t6, L120
    li a0, 0x33
    ret
L120:
    lw t4, 0(a6)
    li t6, 0xfc6e9194
    beq t4, t6, L121
    li a0, 0x34
    ret
L121:
    lw t4, 4(a6)
    li t6, 0xffffff9e
    beq t4, t6, L122
    li a0, 0x35
    ret
L122:
    lw t4, 8(a6)
    li t6, 0x81400000
    beq t4, t6, L123
    li a0, 0x36
    ret
L123:
    lw t4, 12(a6)
    li t6, 0xa7459d81
    beq t4, t6, L124
    li a0, 0x37
    ret
L124:
    .insn r 0x0b, 5, 0x5, t4, x0, x0
    li t6, 0x8e
    beq t4, t6, L125
    li a0, 0x38
    ret
L125:
    .insn r 0x0b, 5, 0x6, t4, x0, x0
    li t6, 0x0
    beq t4, t6, L126
    li a0, 0x39
    ret
L126:
    .insn r 0x0b, 5, 0x7, t4, x0, x0
    li t6, 0x8e
    beq t4, t6, L127
    li a0, 0x3a
    ret
L127:
    li a0, 0x0
    addi sp, sp, 128
    ret
