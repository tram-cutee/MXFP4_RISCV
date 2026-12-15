    .text
    .globl main
main:
    addi sp, sp, -64
    mv a6, sp
    li t4, 0xdeadbeef
    sw t4, 0(a6)
    li t4, 0xdeadbeef
    sw t4, 4(a6)
    li t4, 0xdeadbeef
    sw t4, 8(a6)
    li t4, 0xdeadbeef
    sw t4, 12(a6)
    li t4, 0xdeadbeef
    sw t4, 16(a6)
    li t4, 0xdeadbeef
    sw t4, 20(a6)
    li t4, 0xdeadbeef
    sw t4, 24(a6)
    li t4, 0xdeadbeef
    sw t4, 28(a6)
    li t4, 0xdeadbeef
    sw t4, 32(a6)
    li t4, 0xdeadbeef
    sw t4, 36(a6)
    li t4, 0xdeadbeef
    sw t4, 40(a6)
    li t4, 0xdeadbeef
    sw t4, 44(a6)
    li t4, 0xdeadbeef
    sw t4, 48(a6)
    li t4, 0xdeadbeef
    sw t4, 52(a6)
    li t4, 0xdeadbeef
    sw t4, 56(a6)
    li t4, 0xdeadbeef
    sw t4, 60(a6)
    li a0, 0xa0a0a0a
    li a1, 0xb0b0b0b
    li a2, 0xc0c0c0c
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
    .word 0x0088002b    # sts rs2[4:3]!=0
    .word 0x0088022b    # sts rs2[4:3]!=0
    .word 0x0088042b    # sts rs2[4:3]!=0
    .word 0x0108002b    # sts rs2[4:3]!=0
    .word 0x0108022b    # sts rs2[4:3]!=0
    .word 0x0108042b    # sts rs2[4:3]!=0
    .word 0x0188002b    # sts rs2[4:3]!=0
    .word 0x0188022b    # sts rs2[4:3]!=0
    .word 0x0188042b    # sts rs2[4:3]!=0
    .insn s 0x2b, 0, x0, 48(a6)
    .word 0x01f8002b    # sts rs2[4:3]!=0
    .word 0x01f8022b    # sts rs2[4:3]!=0
    .word 0x01f8042b    # sts rs2[4:3]!=0
    .word 0x00a8002b    # sts rs2[4:3]!=0
    addi x28, x28, 1
    .word 0x00a8022b    # sts rs2[4:3]!=0
    .word 0x00a8042b    # sts rs2[4:3]!=0
    .word 0x00c8002b    # sts rs2[4:3]!=0
    .word 0x00c8022b    # sts rs2[4:3]!=0
    .word 0x00c8042b    # sts rs2[4:3]!=0
    .insn s 0x2b, 0, x0, 49(a6)
    .word 0x0098002b    # sts rs2[4:3]!=0
    .word 0x0098022b    # sts rs2[4:3]!=0
    .word 0x0098042b    # sts rs2[4:3]!=0
    .word 0x0008442b    # lds rd[4:3]!=0
    .word 0x0048442b    # lds rd[4:3]!=0
    .word 0x0008482b    # lds rd[4:3]!=0
    .word 0x0048482b    # lds rd[4:3]!=0
    .word 0x00084c2b    # lds rd[4:3]!=0
    addi x28, x28, 1
    .word 0x00484c2b    # lds rd[4:3]!=0
    .insn s 0x2b, 0, x0, 50(a6)
    .word 0x00084fab    # lds rd[4:3]!=0
    .word 0x00484fab    # lds rd[4:3]!=0
    .word 0x0008452b    # lds rd[4:3]!=0
    .word 0x0048452b    # lds rd[4:3]!=0
    .word 0x000845ab    # lds rd[4:3]!=0
    .word 0x004845ab    # lds rd[4:3]!=0
    .word 0x000844ab    # lds rd[4:3]!=0
    .word 0x004844ab    # lds rd[4:3]!=0
    .word 0x0008142b    # f3=1 S-form
    .insn s 0x2b, 0, x0, 51(a6)
    .word 0x0058142b    # f3=1 S-form
    .word 0x00a8142b    # f3=1 S-form
    .word 0x0048102b    # f3=1 I-form
    addi x28, x28, 1
    .word 0x004811ab    # f3=1 I-form
    .word 0x0048152b    # f3=1 I-form
    .word 0x0008242b    # f3=2 S-form
    .word 0x0058242b    # f3=2 S-form
    .word 0x00a8242b    # f3=2 S-form
    .word 0x0048202b    # f3=2 I-form
    .insn s 0x2b, 0, x0, 48(a6)
    .word 0x004821ab    # f3=2 I-form
    .word 0x0048252b    # f3=2 I-form
    .word 0x0008342b    # f3=3 S-form
    .word 0x0058342b    # f3=3 S-form
    .word 0x00a8342b    # f3=3 S-form
    .word 0x0048302b    # f3=3 I-form
    .word 0x004831ab    # f3=3 I-form
    addi x28, x28, 1
    .word 0x0048352b    # f3=3 I-form
    .word 0x0008542b    # f3=5 S-form
    .insn s 0x2b, 0, x0, 49(a6)
    .word 0x0058542b    # f3=5 S-form
    .word 0x00a8542b    # f3=5 S-form
    .word 0x0048502b    # f3=5 I-form
    .word 0x004851ab    # f3=5 I-form
    .word 0x0048552b    # f3=5 I-form
    .word 0x0008642b    # f3=6 S-form
    .word 0x0058642b    # f3=6 S-form
    .word 0x00a8642b    # f3=6 S-form
    .word 0x0048602b    # f3=6 I-form
    .insn s 0x2b, 0, x0, 50(a6)
    .word 0x004861ab    # f3=6 I-form
    .word 0x0048652b    # f3=6 I-form
    addi x28, x28, 1
    .word 0x0008742b    # f3=7 S-form
    .word 0x0058742b    # f3=7 S-form
    .word 0x00a8742b    # f3=7 S-form
    .word 0x0048702b    # f3=7 I-form
    .word 0x004871ab    # f3=7 I-form
    .word 0x0048752b    # f3=7 I-form
    lw a3, 0(a6)
    li t6, 0xdeadbeef
    beq a3, t6, L1
    li a0, 0x1
    ret
L1:
    lw a3, 4(a6)
    li t6, 0xdeadbeef
    beq a3, t6, L2
    li a0, 0x2
    ret
L2:
    lw a3, 8(a6)
    li t6, 0xdeadbeef
    beq a3, t6, L3
    li a0, 0x3
    ret
L3:
    lw a3, 12(a6)
    li t6, 0xdeadbeef
    beq a3, t6, L4
    li a0, 0x4
    ret
L4:
    .insn r 0x0b, 5, 0x0, a4, x0, x0
    li t6, 0x21
    beq a4, t6, L5
    li a0, 0x5
    ret
L5:
    .insn r 0x0b, 5, 0x1, a4, x0, x0
    li t6, 0x21
    beq a4, t6, L6
    li a0, 0x6
    ret
L6:
    .insn r 0x0b, 5, 0x2, a4, x0, x0
    li t6, 0x21
    beq a4, t6, L7
    li a0, 0x7
    ret
L7:
    .insn r 0x0b, 5, 0x3, a4, x0, x0
    li t6, 0x21
    beq a4, t6, L8
    li a0, 0x8
    ret
L8:
    .insn r 0x0b, 5, 0x4, a4, x0, x0
    li t6, 0x21
    beq a4, t6, L9
    li a0, 0x9
    ret
L9:
    .insn r 0x0b, 5, 0x5, a4, x0, x0
    li t6, 0x21
    beq a4, t6, L10
    li a0, 0xa
    ret
L10:
    .insn r 0x0b, 5, 0x6, a4, x0, x0
    li t6, 0x21
    beq a4, t6, L11
    li a0, 0xb
    ret
L11:
    .insn r 0x0b, 5, 0x7, a4, x0, x0
    li t6, 0x21
    beq a4, t6, L12
    li a0, 0xc
    ret
L12:
    li t6, 0xa0a0a0a
    beq a0, t6, L13
    li a0, 0xd
    ret
L13:
    li t6, 0xb0b0b0b
    beq a1, t6, L14
    li a0, 0xe
    ret
L14:
    li t6, 0xc0c0c0c
    beq a2, t6, L15
    li a0, 0xf
    ret
L15:
    lbu a3, 48(a6)
    li t6, 0x21
    beq a3, t6, L16
    li a0, 0x10
    ret
L16:
    li a0, 0x0
    addi sp, sp, 64
    ret
