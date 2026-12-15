    .text
    .globl main
main:
    addi sp, sp, -16
    li a0, 0xa0a0a0a
    li a1, 0xb0b0b0b
    li a2, 0xc0c0c0c
    li t0, 0x21
    .insn r 0x0b, 6, 0x0, x0, t0, x0
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    .insn r 0x0b, 6, 0x3, x0, t0, x0
    .insn r 0x0b, 6, 0x4, x0, t0, x0
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    .insn r 0x0b, 6, 0x7, x0, t0, x0
    .word 0x00c5f50b    # f3=111
    .word 0x02c5f50b    # f3=111
    .word 0xfec5f50b    # f3=111
    .word 0xaac5f50b    # f3=111
    .word 0x54c5f50b    # f3=111
    .word 0x80c5850b    # dot f7[6]
    .word 0xfec5850b    # dot f7[6]
    addi x28, x28, 1
    .word 0x82c5850b    # dot f7[6]
    .word 0x90c5850b    # dot f7[6]
    .word 0xecc5850b    # dot f7[6]
    .word 0x40c5950b    # cvt.mx f7[6:5]
    .insn r 0x0b, 5, 0x2, a5, x0, x0
    .word 0x80c5950b    # cvt.mx f7[6:5]
    .word 0xc0c5950b    # cvt.mx f7[6:5]
    .word 0xf8c5950b    # cvt.mx f7[6:5]
    addi x28, x28, 1
    .word 0x42c5950b    # cvt.mx f7[6:5]
    .word 0x80c5a50b    # cvt.f32 f7[6]
    .word 0xfec5a50b    # cvt.f32 f7[6]
    .word 0x82c5a50b    # cvt.f32 f7[6]
    .word 0x02c5b50b    # amax f7!=0
    .word 0x04c5b50b    # amax f7!=0
    .word 0x08c5b50b    # amax f7!=0
    addi x28, x28, 1
    .word 0x10c5b50b    # amax f7!=0
    .insn r 0x0b, 5, 0x5, a5, x0, x0
    .word 0x20c5b50b    # amax f7!=0
    .word 0x40c5b50b    # amax f7!=0
    .word 0x80c5b50b    # amax f7!=0
    .word 0xfec5b50b    # amax f7!=0
    .word 0x10c5c50b    # sscale f7[6:3]
    .word 0x20c5c50b    # sscale f7[6:3]
    addi x28, x28, 1
    .word 0x40c5c50b    # sscale f7[6:3]
    .word 0x80c5c50b    # sscale f7[6:3]
    .word 0xf0c5c50b    # sscale f7[6:3]
    .word 0xfec5c50b    # sscale f7[6:3]
    .word 0x1ec5c50b    # sscale f7[6:3]
    .insn r 0x0b, 5, 0x0, a5, x0, x0
    .word 0x10c5d50b    # sget f7[6:3]
    .word 0x20c5d50b    # sget f7[6:3]
    addi x28, x28, 1
    .word 0x40c5d50b    # sget f7[6:3]
    .word 0x80c5d50b    # sget f7[6:3]
    .word 0xf0c5d50b    # sget f7[6:3]
    .word 0xfec5d50b    # sget f7[6:3]
    .word 0x1ec5d50b    # sget f7[6:3]
    .word 0x10c5e50b    # sset f7[6:3]
    .word 0x20c5e50b    # sset f7[6:3]
    addi x28, x28, 1
    .word 0x40c5e50b    # sset f7[6:3]
    .word 0x80c5e50b    # sset f7[6:3]
    .insn r 0x0b, 5, 0x3, a5, x0, x0
    .word 0xf0c5e50b    # sset f7[6:3]
    .word 0xfec5e50b    # sset f7[6:3]
    .word 0x1ec5e50b    # sset f7[6:3]
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    .word 0xfec5f50b    # illegal truoc bubble
    .insn r 0x0b, 0, 0x12, a5, a1, a2
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    .word 0xfec5f50b    # illegal truoc bubble
    .insn r 0x0b, 0, 0x12, a5, a1, a2
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    .word 0xfec5f50b    # illegal truoc bubble
    .insn r 0x0b, 0, 0x12, a5, a1, a2
    .insn r 0x0b, 5, 0x0, a4, x0, x0
    li t6, 0x21
    beq a4, t6, L1
    li a0, 0x1
    ret
L1:
    .insn r 0x0b, 5, 0x1, a4, x0, x0
    li t6, 0x21
    beq a4, t6, L2
    li a0, 0x2
    ret
L2:
    .insn r 0x0b, 5, 0x2, a4, x0, x0
    li t6, 0x21
    beq a4, t6, L3
    li a0, 0x3
    ret
L3:
    .insn r 0x0b, 5, 0x3, a4, x0, x0
    li t6, 0x21
    beq a4, t6, L4
    li a0, 0x4
    ret
L4:
    .insn r 0x0b, 5, 0x4, a4, x0, x0
    li t6, 0x21
    beq a4, t6, L5
    li a0, 0x5
    ret
L5:
    .insn r 0x0b, 5, 0x5, a4, x0, x0
    li t6, 0x21
    beq a4, t6, L6
    li a0, 0x6
    ret
L6:
    .insn r 0x0b, 5, 0x6, a4, x0, x0
    li t6, 0x21
    beq a4, t6, L7
    li a0, 0x7
    ret
L7:
    .insn r 0x0b, 5, 0x7, a4, x0, x0
    li t6, 0x21
    beq a4, t6, L8
    li a0, 0x8
    ret
L8:
    li t6, 0xa0a0a0a
    beq a0, t6, L9
    li a0, 0x9
    ret
L9:
    li t6, 0xb0b0b0b
    beq a1, t6, L10
    li a0, 0xa
    ret
L10:
    li t6, 0xc0c0c0c
    beq a2, t6, L11
    li a0, 0xb
    ret
L11:
    li a0, 0x0
    addi sp, sp, 16
    ret
