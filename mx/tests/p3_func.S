    .text
    .globl main
main:
    addi sp, sp, -64
    .insn r 0x0b, 5, 0x0, a0, x0, x0
    li t6, 0x7f
    beq a0, t6, L1
    li a0, 0x1
    ret
L1:
    .insn r 0x0b, 5, 0x1, a0, x0, x0
    li t6, 0x7f
    beq a0, t6, L2
    li a0, 0x2
    ret
L2:
    .insn r 0x0b, 5, 0x2, a0, x0, x0
    li t6, 0x7f
    beq a0, t6, L3
    li a0, 0x3
    ret
L3:
    .insn r 0x0b, 5, 0x3, a0, x0, x0
    li t6, 0x7f
    beq a0, t6, L4
    li a0, 0x4
    ret
L4:
    .insn r 0x0b, 5, 0x4, a0, x0, x0
    li t6, 0x7f
    beq a0, t6, L5
    li a0, 0x5
    ret
L5:
    .insn r 0x0b, 5, 0x5, a0, x0, x0
    li t6, 0x7f
    beq a0, t6, L6
    li a0, 0x6
    ret
L6:
    .insn r 0x0b, 5, 0x6, a0, x0, x0
    li t6, 0x7f
    beq a0, t6, L7
    li a0, 0x7
    ret
L7:
    .insn r 0x0b, 5, 0x7, a0, x0, x0
    li t6, 0x7f
    beq a0, t6, L8
    li a0, 0x8
    ret
L8:
    li a0, 0x0
    li a1, 0x0
    li a2, 0x0
    li t0, 0x7f
    li t1, 0x7f
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 6, 0x5, x0, t1, x0
    .insn r 0x0b, 0, 0x2d, a0, a1, a2
    li t6, 0x0
    beq a0, t6, L9
    li a0, 0x9
    ret
L9:
    li a0, 0x0
    li a1, 0xb0
    li a2, 0xe0
    li t0, 0x7f
    li t1, 0x7f
    .insn r 0x0b, 6, 0x4, x0, t0, x0
    .insn r 0x0b, 6, 0x2, x0, t1, x0
    .insn r 0x0b, 0, 0x14, a0, a1, a2
    li t6, 0x40c00000
    beq a0, t6, L10
    li a0, 0xa
    ret
L10:
    li a0, 0x7fffff
    li a1, 0xc00a26bb
    li a2, 0x1d6e050f
    li t0, 0x0
    li t1, 0xff
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 6, 0x2, x0, t1, x0
    .insn r 0x0b, 0, 0x15, a0, a1, a2
    li t6, 0x7fc00000
    beq a0, t6, L11
    li a0, 0xb
    ret
L11:
    li a0, 0xbf800000
    li a1, 0x5fde21a8
    li a2, 0x281b51b8
    li t0, 0x2
    li t1, 0x7e
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    .insn r 0x0b, 6, 0x1, x0, t1, x0
    .insn r 0x0b, 0, 0xa, a0, a1, a2
    li t6, 0xbf800000
    beq a0, t6, L12
    li a0, 0xc
    ret
L12:
    li a0, 0xff800000
    li a1, 0xe64bc3d9
    li a2, 0x6e2f6480
    li t0, 0x3f
    li t1, 0xfd
    .insn r 0x0b, 6, 0x3, x0, t0, x0
    .insn r 0x0b, 6, 0x2, x0, t1, x0
    .insn r 0x0b, 0, 0x13, a0, a1, a2
    li t6, 0xff800000
    beq a0, t6, L13
    li a0, 0xd
    ret
L13:
    li a0, 0x80000000
    li a1, 0x4d7b77a4
    li a2, 0xf47f7830
    li t0, 0x7f
    li t1, 0x3f
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn r 0x0b, 6, 0x6, x0, t1, x0
    .insn r 0x0b, 0, 0x31, a0, a1, a2
    li t6, 0x22760000
    beq a0, t6, L14
    li a0, 0xe
    ret
L14:
    li a0, 0x800000
    li a1, 0xc613c35
    li a2, 0x3911f55d
    li t0, 0x80
    li t1, 0xfc
    .insn r 0x0b, 6, 0x4, x0, t0, x0
    .insn r 0x0b, 6, 0x5, x0, t1, x0
    .insn r 0x0b, 0, 0x2c, a0, a1, a2
    li t6, 0xff800000
    beq a0, t6, L15
    li a0, 0xf
    ret
L15:
    li a0, 0x7f7fffff
    li a1, 0x73ab603
    li a2, 0xff5120b9
    li t0, 0xfc
    li t1, 0x1
    .insn r 0x0b, 6, 0x4, x0, t0, x0
    .insn r 0x0b, 6, 0x5, x0, t1, x0
    .insn r 0x0b, 0, 0x2c, a0, a1, a2
    li t6, 0x7f7fffff
    beq a0, t6, L16
    li a0, 0x10
    ret
L16:
    li a0, 0x7fc00000
    li a1, 0x2740bd17
    li a2, 0xd76cceb0
    li t0, 0xfd
    li t1, 0x80
    .insn r 0x0b, 6, 0x3, x0, t0, x0
    .insn r 0x0b, 6, 0x1, x0, t1, x0
    .insn r 0x0b, 0, 0xb, a0, a1, a2
    li t6, 0x7fc00000
    beq a0, t6, L17
    li a0, 0x11
    ret
L17:
    li a0, 0x1
    li a1, 0x90dba27c
    li a2, 0x7e9289e4
    li t0, 0xff
    li t1, 0x0
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn r 0x0b, 6, 0x7, x0, t1, x0
    .insn r 0x0b, 0, 0x39, a0, a1, a2
    li t6, 0x7fc00000
    beq a0, t6, L18
    li a0, 0x12
    ret
L18:
    li a0, 0x4b5355
    li a1, 0x3
    li a2, 0x1
    li t0, 0x35
    li t1, 0x35
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    .insn r 0x0b, 6, 0x3, x0, t1, x0
    .insn r 0x0b, 0, 0x1e, a0, a1, a2
    li t6, 0x4b5356
    beq a0, t6, L19
    li a0, 0x13
    ret
L19:
    li a0, 0x873d26f8
    li a1, 0x2
    li a2, 0x1
    li t0, 0x3b
    li t1, 0x3c
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    .insn r 0x0b, 6, 0x6, x0, t1, x0
    .insn r 0x0b, 0, 0x32, a0, a1, a2
    li t6, 0x873d26f7
    beq a0, t6, L20
    li a0, 0x14
    ret
L20:
    li a0, 0x11a06c24
    li a1, 0x1
    li a2, 0x1
    li t0, 0x46
    li t1, 0x46
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 6, 0x6, x0, t1, x0
    .insn r 0x0b, 0, 0x35, a0, a1, a2
    li t6, 0x11a06c24
    beq a0, t6, L21
    li a0, 0x15
    ret
L21:
    li a0, 0x98dfe857
    li a1, 0x3
    li a2, 0x1
    li t0, 0x4c
    li t1, 0x4d
    .insn r 0x0b, 6, 0x0, x0, t0, x0
    .insn r 0x0b, 6, 0x6, x0, t1, x0
    .insn r 0x0b, 0, 0x30, a0, a1, a2
    li t6, 0x98dfe856
    beq a0, t6, L22
    li a0, 0x16
    ret
L22:
    li a0, 0x236c7949
    li a1, 0x2
    li a2, 0x1
    li t0, 0x57
    li t1, 0x57
    .insn r 0x0b, 6, 0x3, x0, t0, x0
    .insn r 0x0b, 6, 0x3, x0, t1, x0
    .insn r 0x0b, 0, 0x1b, a0, a1, a2
    li t6, 0x236c794a
    beq a0, t6, L23
    li a0, 0x17
    ret
L23:
    li a0, 0xadc4409e
    li a1, 0x1
    li a2, 0x1
    li t0, 0x61
    li t1, 0x62
    .insn r 0x0b, 6, 0x7, x0, t0, x0
    .insn r 0x0b, 6, 0x3, x0, t1, x0
    .insn r 0x0b, 0, 0x1f, a0, a1, a2
    li t6, 0xadc4409e
    beq a0, t6, L24
    li a0, 0x18
    ret
L24:
    li a0, 0x34ef7838
    li a1, 0x3
    li a2, 0x1
    li t0, 0x68
    li t1, 0x69
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    .insn r 0x0b, 6, 0x7, x0, t1, x0
    .insn r 0x0b, 0, 0x3a, a0, a1, a2
    li t6, 0x34ef7839
    beq a0, t6, L25
    li a0, 0x19
    ret
L25:
    li a0, 0xbf523ef1
    li a1, 0x1
    li a2, 0x1
    li t0, 0x74
    li t1, 0x74
    .insn r 0x0b, 6, 0x7, x0, t0, x0
    .insn r 0x0b, 6, 0x0, x0, t1, x0
    .insn r 0x0b, 0, 0x7, a0, a1, a2
    li t6, 0xbf523ef0
    beq a0, t6, L26
    li a0, 0x1a
    ret
L26:
    li a0, 0x465e694f
    li a1, 0x3
    li a2, 0x1
    li t0, 0x7b
    li t1, 0x7b
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    .insn r 0x0b, 6, 0x0, x0, t1, x0
    .insn r 0x0b, 0, 0x6, a0, a1, a2
    li t6, 0x465e6952
    beq a0, t6, L27
    li a0, 0x1b
    ret
L27:
    li a0, 0xd0ad0416
    li a1, 0x2
    li a2, 0x1
    li t0, 0x85
    li t1, 0x86
    .insn r 0x0b, 6, 0x3, x0, t0, x0
    .insn r 0x0b, 6, 0x1, x0, t1, x0
    .insn r 0x0b, 0, 0xb, a0, a1, a2
    li t6, 0xd0ad0414
    beq a0, t6, L28
    li a0, 0x1c
    ret
L28:
    li a0, 0x5b433366
    li a1, 0x1
    li a2, 0x1
    li t0, 0x90
    li t1, 0x90
    .insn r 0x0b, 6, 0x3, x0, t0, x0
    .insn r 0x0b, 6, 0x3, x0, t1, x0
    .insn r 0x0b, 0, 0x1b, a0, a1, a2
    li t6, 0x5b433367
    beq a0, t6, L29
    li a0, 0x1d
    ret
L29:
    li a0, 0xe243d031
    li a1, 0x3
    li a2, 0x1
    li t0, 0x96
    li t1, 0x97
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn r 0x0b, 6, 0x5, x0, t1, x0
    .insn r 0x0b, 0, 0x29, a0, a1, a2
    li t6, 0xe243d030
    beq a0, t6, L30
    li a0, 0x1e
    ret
L30:
    li a0, 0x6caf0d4b
    li a1, 0x2
    li a2, 0x1
    li t0, 0xa1
    li t1, 0xa1
    .insn r 0x0b, 6, 0x7, x0, t0, x0
    .insn r 0x0b, 6, 0x5, x0, t1, x0
    .insn r 0x0b, 0, 0x2f, a0, a1, a2
    li t6, 0x6caf0d4c
    beq a0, t6, L31
    li a0, 0x1f
    ret
L31:
    li a0, 0xf72952a2
    li a1, 0x1
    li a2, 0x1
    li t0, 0xab
    li t1, 0xac
    .insn r 0x0b, 6, 0x7, x0, t0, x0
    .insn r 0x0b, 6, 0x5, x0, t1, x0
    .insn r 0x0b, 0, 0x2f, a0, a1, a2
    li t6, 0xf72952a2
    beq a0, t6, L32
    li a0, 0x20
    ret
L32:
    li a0, 0x7e4076c0
    li a1, 0x3
    li a2, 0x1
    li t0, 0xb2
    li t1, 0xb3
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn r 0x0b, 6, 0x3, x0, t1, x0
    .insn r 0x0b, 0, 0x19, a0, a1, a2
    li t6, 0x7e4076c2
    beq a0, t6, L33
    li a0, 0x21
    ret
L33:
    li a0, 0xe8a9f2a4
    li a1, 0x59111d98
    li a2, 0x4c491caf
    li t0, 0xbb
    li t1, 0x8e
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 6, 0x0, x0, t1, x0
    .insn r 0x0b, 0, 0x5, a0, a1, a2
    li t6, 0xe89b72a4
    beq a0, t6, L34
    li a0, 0x22
    ret
L34:
    li a0, 0x3b61f0
    li a1, 0x1124a5b9
    li a2, 0xe92a5a3f
    li t0, 0x60
    li t1, 0x7
    .insn r 0x0b, 6, 0x0, x0, t0, x0
    .insn r 0x0b, 6, 0x3, x0, t1, x0
    .insn r 0x0b, 0, 0x18, a0, a1, a2
    li t6, 0x3b61ee
    beq a0, t6, L35
    li a0, 0x23
    ret
L35:
    li a0, 0xff1bbc90
    li a1, 0xade27801
    li a2, 0x49d033c9
    li t0, 0xe2
    li t1, 0xe5
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn r 0x0b, 6, 0x5, x0, t1, x0
    .insn r 0x0b, 0, 0x29, a0, a1, a2
    li t6, 0x7f800000
    beq a0, t6, L36
    li a0, 0x24
    ret
L36:
    li a0, 0xebf8aa3f
    li a1, 0x431cda69
    li a2, 0xd7da6a4f
    li t0, 0xaf
    li t1, 0xac
    .insn r 0x0b, 6, 0x4, x0, t0, x0
    .insn r 0x0b, 6, 0x0, x0, t1, x0
    .insn r 0x0b, 0, 0x4, a0, a1, a2
    li t6, 0x6edc1d57
    beq a0, t6, L37
    li a0, 0x25
    ret
L37:
    li a0, 0x43bb68f1
    li a1, 0x7b875051
    li a2, 0xfc5ac9b2
    li t0, 0xc3
    li t1, 0x42
    .insn r 0x0b, 6, 0x0, x0, t0, x0
    .insn r 0x0b, 6, 0x7, x0, t1, x0
    .insn r 0x0b, 0, 0x38, a0, a1, a2
    li t6, 0xc5b84971
    beq a0, t6, L38
    li a0, 0x26
    ret
L38:
    li a0, 0x803bc939
    li a1, 0xc121dbcb
    li a2, 0x6b8ed255
    li t0, 0x51
    li t1, 0x23
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    .insn r 0x0b, 6, 0x0, x0, t1, x0
    .insn r 0x0b, 0, 0x6, a0, a1, a2
    li t6, 0x803c3739
    beq a0, t6, L39
    li a0, 0x27
    ret
L39:
    li a0, 0x9ceac32a
    li a1, 0xdc55c13c
    li a2, 0x2a612d88
    li t0, 0x27
    li t1, 0x92
    .insn r 0x0b, 6, 0x0, x0, t0, x0
    .insn r 0x0b, 6, 0x7, x0, t1, x0
    .insn r 0x0b, 0, 0x38, a0, a1, a2
    li t6, 0x1e8153cd
    beq a0, t6, L40
    li a0, 0x28
    ret
L40:
    li a0, 0x1f69d001
    li a1, 0xdabe73c
    li a2, 0x1e67a34d
    li t0, 0x1c
    li t1, 0xdb
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    .insn r 0x0b, 6, 0x3, x0, t1, x0
    .insn r 0x0b, 0, 0x1e, a0, a1, a2
    li t6, 0x3e280000
    beq a0, t6, L41
    li a0, 0x29
    ret
L41:
    li a0, 0x7b7ff210
    li a1, 0x64a5f08a
    li a2, 0x67556e7
    li t0, 0x6c
    li t1, 0xe1
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 6, 0x0, x0, t1, x0
    .insn r 0x0b, 0, 0x5, a0, a1, a2
    li t6, 0x7b7ff210
    beq a0, t6, L42
    li a0, 0x2a
    ret
L42:
    li a0, 0xcf95e3fb
    li a1, 0x52e74841
    li a2, 0x463faa04
    li t0, 0xb1
    li t1, 0xda
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    .insn r 0x0b, 6, 0x6, x0, t1, x0
    .insn r 0x0b, 0, 0x32, a0, a1, a2
    li t6, 0xff800000
    beq a0, t6, L43
    li a0, 0x2b
    ret
L43:
    li a0, 0xbf800000
    li a1, 0x2
    li a2, 0x2
    li t0, 0x7f
    li t1, 0x7f
    .insn r 0x0b, 6, 0x4, x0, t0, x0
    .insn r 0x0b, 6, 0x7, x0, t1, x0
    .insn r 0x0b, 0, 0x3c, a0, a1, a2
    li t6, 0x0
    beq a0, t6, L44
    li a0, 0x2c
    ret
L44:
    li a0, 0x42100000
    li a1, 0x7
    li a2, 0xf
    li t0, 0x7f
    li t1, 0x7f
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn r 0x0b, 6, 0x5, x0, t1, x0
    .insn r 0x0b, 0, 0x29, a0, a1, a2
    li t6, 0x0
    beq a0, t6, L45
    li a0, 0x2d
    ret
L45:
    li a0, 0xc2100000
    li a1, 0x7
    li a2, 0x7
    li t0, 0x64
    li t1, 0x9a
    .insn r 0x0b, 6, 0x0, x0, t0, x0
    .insn r 0x0b, 6, 0x6, x0, t1, x0
    .insn r 0x0b, 0, 0x30, a0, a1, a2
    li t6, 0x0
    beq a0, t6, L46
    li a0, 0x2e
    ret
L46:
    li a0, 0x0
    li a1, 0x5
    li a2, 0xe
    li t0, 0x0
    li t1, 0x0
    .insn r 0x0b, 6, 0x4, x0, t0, x0
    .insn r 0x0b, 6, 0x4, x0, t1, x0
    .insn r 0x0b, 0, 0x24, a0, a1, a2
    li t6, 0x80000000
    beq a0, t6, L47
    li a0, 0x2f
    ret
L47:
    li a0, 0x80000000
    li a1, 0x5
    li a2, 0x6
    li t0, 0x1
    li t1, 0x2
    .insn r 0x0b, 6, 0x7, x0, t0, x0
    .insn r 0x0b, 6, 0x3, x0, t1, x0
    .insn r 0x0b, 0, 0x1f, a0, a1, a2
    li t6, 0x0
    beq a0, t6, L48
    li a0, 0x30
    ret
L48:
    li a0, 0x2000
    li a1, 0x1
    li a2, 0x9
    li t0, 0x3c
    li t1, 0x3c
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 6, 0x6, x0, t1, x0
    .insn r 0x0b, 0, 0x35, a0, a1, a2
    li t6, 0x0
    beq a0, t6, L49
    li a0, 0x31
    ret
L49:
    li a0, 0xd5800000
    li a1, 0x1
    li a2, 0x1
    li t0, 0xc8
    li t1, 0x64
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    .insn r 0x0b, 6, 0x6, x0, t1, x0
    .insn r 0x0b, 0, 0x32, a0, a1, a2
    li t6, 0x0
    beq a0, t6, L50
    li a0, 0x32
    ret
L50:
    li a0, 0x0
    li a1, 0x2
    li a2, 0xa
    li t0, 0x3c
    li t1, 0x1
    .insn r 0x0b, 6, 0x0, x0, t0, x0
    .insn r 0x0b, 6, 0x4, x0, t1, x0
    .insn r 0x0b, 0, 0x20, a0, a1, a2
    li t6, 0x80000000
    beq a0, t6, L51
    li a0, 0x33
    ret
L51:
    li a0, 0x80000000
    li a1, 0x2
    li a2, 0x2
    li t0, 0x0
    li t1, 0x64
    .insn r 0x0b, 6, 0x0, x0, t0, x0
    .insn r 0x0b, 6, 0x6, x0, t1, x0
    .insn r 0x0b, 0, 0x30, a0, a1, a2
    li t6, 0x0
    beq a0, t6, L52
    li a0, 0x34
    ret
L52:
    li a0, 0x1
    li a1, 0x7
    li a2, 0xf
    li t0, 0x0
    li t1, 0x64
    .insn r 0x0b, 6, 0x3, x0, t0, x0
    .insn r 0x0b, 6, 0x5, x0, t1, x0
    .insn r 0x0b, 0, 0x2b, a0, a1, a2
    li t6, 0x80000000
    beq a0, t6, L53
    li a0, 0x35
    ret
L53:
    li a0, 0x0
    li a1, 0x0
    li a2, 0x22222222
    li t0, 0x0
    li t1, 0x0
    .insn r 0x0b, 6, 0x3, x0, t0, x0
    .insn r 0x0b, 6, 0x5, x0, t1, x0
    .insn r 0x0b, 0, 0x2b, a0, a1, a2
    li t6, 0x0
    beq a0, t6, L54
    li a0, 0x36
    ret
L54:
    li a0, 0x0
    li a1, 0x8
    li a2, 0xa
    li t0, 0x3
    li t1, 0xc8
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    .insn r 0x0b, 6, 0x1, x0, t1, x0
    .insn r 0x0b, 0, 0xe, a0, a1, a2
    li t6, 0x0
    beq a0, t6, L55
    li a0, 0x37
    ret
L55:
    li a0, 0x80000000
    li a1, 0x8
    li a2, 0x2
    li t0, 0x0
    li t1, 0x0
    .insn r 0x0b, 6, 0x7, x0, t0, x0
    .insn r 0x0b, 6, 0x0, x0, t1, x0
    .insn r 0x0b, 0, 0x7, a0, a1, a2
    li t6, 0x0
    beq a0, t6, L56
    li a0, 0x38
    ret
L56:
    li a0, 0x80000000
    li a1, 0x0
    li a2, 0x7
    li t0, 0x3
    li t1, 0xc8
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn r 0x0b, 6, 0x5, x0, t1, x0
    .insn r 0x0b, 0, 0x29, a0, a1, a2
    li t6, 0x0
    beq a0, t6, L57
    li a0, 0x39
    ret
L57:
    li a0, 0x3f800000
    li a1, 0x70000000
    li a2, 0x7
    li t0, 0x7f
    li t1, 0x7f
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    .insn r 0x0b, 6, 0x5, x0, t1, x0
    .insn r 0x0b, 0, 0x2a, a0, a1, a2
    li t6, 0x3f800000
    beq a0, t6, L58
    li a0, 0x3a
    ret
L58:
    li a0, 0x3f800000
    li a1, 0x0
    li a2, 0x22222222
    li t0, 0xfe
    li t1, 0xfe
    .insn r 0x0b, 6, 0x0, x0, t0, x0
    .insn r 0x0b, 6, 0x0, x0, t1, x0
    .insn r 0x0b, 0, 0x0, a0, a1, a2
    li t6, 0x3f800000
    beq a0, t6, L59
    li a0, 0x3b
    ret
L59:
    li a0, 0xbf800000
    li a1, 0x8
    li a2, 0xa
    li t0, 0x7f
    li t1, 0x7f
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    .insn r 0x0b, 6, 0x7, x0, t1, x0
    .insn r 0x0b, 0, 0x3a, a0, a1, a2
    li t6, 0xbf800000
    beq a0, t6, L60
    li a0, 0x3c
    ret
L60:
    li a0, 0xbf800000
    li a1, 0x8
    li a2, 0x2
    li t0, 0xfe
    li t1, 0xfe
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    .insn r 0x0b, 6, 0x2, x0, t1, x0
    .insn r 0x0b, 0, 0x16, a0, a1, a2
    li t6, 0xbf800000
    beq a0, t6, L61
    li a0, 0x3d
    ret
L61:
    li a0, 0x1
    li a1, 0x0
    li a2, 0x7
    li t0, 0x7f
    li t1, 0x7f
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 6, 0x5, x0, t1, x0
    .insn r 0x0b, 0, 0x2d, a0, a1, a2
    li t6, 0x1
    beq a0, t6, L62
    li a0, 0x3e
    ret
L62:
    li a0, 0x1
    li a1, 0x70000000
    li a2, 0x7
    li t0, 0x0
    li t1, 0x0
    .insn r 0x0b, 6, 0x7, x0, t0, x0
    .insn r 0x0b, 6, 0x7, x0, t1, x0
    .insn r 0x0b, 0, 0x3f, a0, a1, a2
    li t6, 0x1
    beq a0, t6, L63
    li a0, 0x3f
    ret
L63:
    li a0, 0x1
    li a1, 0x0
    li a2, 0x22222222
    li t0, 0x3
    li t1, 0xc8
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    .insn r 0x0b, 6, 0x0, x0, t1, x0
    .insn r 0x0b, 0, 0x2, a0, a1, a2
    li t6, 0x1
    beq a0, t6, L64
    li a0, 0x40
    ret
L64:
    li a0, 0x80000001
    li a1, 0x8
    li a2, 0xa
    li t0, 0x0
    li t1, 0x0
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn r 0x0b, 6, 0x1, x0, t1, x0
    .insn r 0x0b, 0, 0x9, a0, a1, a2
    li t6, 0x80000001
    beq a0, t6, L65
    li a0, 0x41
    ret
L65:
    li a0, 0x80000001
    li a1, 0x8
    li a2, 0x2
    li t0, 0x3
    li t1, 0xc8
    .insn r 0x0b, 6, 0x0, x0, t0, x0
    .insn r 0x0b, 6, 0x3, x0, t1, x0
    .insn r 0x0b, 0, 0x18, a0, a1, a2
    li t6, 0x80000001
    beq a0, t6, L66
    li a0, 0x42
    ret
L66:
    li a0, 0x7f7fffff
    li a1, 0x0
    li a2, 0x7
    li t0, 0x0
    li t1, 0x0
    .insn r 0x0b, 6, 0x7, x0, t0, x0
    .insn r 0x0b, 6, 0x1, x0, t1, x0
    .insn r 0x0b, 0, 0xf, a0, a1, a2
    li t6, 0x7f7fffff
    beq a0, t6, L67
    li a0, 0x43
    ret
L67:
    li a0, 0x7f7fffff
    li a1, 0x70000000
    li a2, 0x7
    li t0, 0xfe
    li t1, 0xfe
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    .insn r 0x0b, 6, 0x6, x0, t1, x0
    .insn r 0x0b, 0, 0x36, a0, a1, a2
    li t6, 0x7f7fffff
    beq a0, t6, L68
    li a0, 0x44
    ret
L68:
    li a0, 0xff7fffff
    li a1, 0x0
    li a2, 0x22222222
    li t0, 0x7f
    li t1, 0x7f
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 6, 0x4, x0, t1, x0
    .insn r 0x0b, 0, 0x25, a0, a1, a2
    li t6, 0xff7fffff
    beq a0, t6, L69
    li a0, 0x45
    ret
L69:
    li a0, 0xff7fffff
    li a1, 0x8
    li a2, 0xa
    li t0, 0xfe
    li t1, 0xfe
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn r 0x0b, 6, 0x4, x0, t1, x0
    .insn r 0x0b, 0, 0x21, a0, a1, a2
    li t6, 0xff7fffff
    beq a0, t6, L70
    li a0, 0x46
    ret
L70:
    li a0, 0x7f800000
    li a1, 0x8
    li a2, 0x2
    li t0, 0x7f
    li t1, 0x7f
    .insn r 0x0b, 6, 0x3, x0, t0, x0
    .insn r 0x0b, 6, 0x6, x0, t1, x0
    .insn r 0x0b, 0, 0x33, a0, a1, a2
    li t6, 0x7f800000
    beq a0, t6, L71
    li a0, 0x47
    ret
L71:
    li a0, 0x7f800000
    li a1, 0x0
    li a2, 0x7
    li t0, 0xfe
    li t1, 0xfe
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn r 0x0b, 6, 0x6, x0, t1, x0
    .insn r 0x0b, 0, 0x31, a0, a1, a2
    li t6, 0x7f800000
    beq a0, t6, L72
    li a0, 0x48
    ret
L72:
    li a0, 0x7f800000
    li a1, 0x70000000
    li a2, 0x7
    li t0, 0x3
    li t1, 0xc8
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn r 0x0b, 6, 0x6, x0, t1, x0
    .insn r 0x0b, 0, 0x31, a0, a1, a2
    li t6, 0x7f800000
    beq a0, t6, L73
    li a0, 0x49
    ret
L73:
    li a0, 0xff800000
    li a1, 0x0
    li a2, 0x22222222
    li t0, 0x0
    li t1, 0x0
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    .insn r 0x0b, 6, 0x2, x0, t1, x0
    .insn r 0x0b, 0, 0x12, a0, a1, a2
    li t6, 0xff800000
    beq a0, t6, L74
    li a0, 0x4a
    ret
L74:
    li a0, 0xff800000
    li a1, 0x8
    li a2, 0xa
    li t0, 0x3
    li t1, 0xc8
    .insn r 0x0b, 6, 0x4, x0, t0, x0
    .insn r 0x0b, 6, 0x1, x0, t1, x0
    .insn r 0x0b, 0, 0xc, a0, a1, a2
    li t6, 0xff800000
    beq a0, t6, L75
    li a0, 0x4b
    ret
L75:
    li a0, 0x7fc00000
    li a1, 0x8
    li a2, 0x2
    li t0, 0x0
    li t1, 0x0
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn r 0x0b, 6, 0x0, x0, t1, x0
    .insn r 0x0b, 0, 0x1, a0, a1, a2
    li t6, 0x7fc00000
    beq a0, t6, L76
    li a0, 0x4c
    ret
L76:
    li a0, 0x7fc00000
    li a1, 0x0
    li a2, 0x7
    li t0, 0x3
    li t1, 0xc8
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 6, 0x0, x0, t1, x0
    .insn r 0x0b, 0, 0x5, a0, a1, a2
    li t6, 0x7fc00000
    beq a0, t6, L77
    li a0, 0x4d
    ret
L77:
    li a0, 0x4c5bb7c1
    li a1, 0x0
    li a2, 0x0
    li t0, 0x7f
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    .insn r 0x0b, 1, 0x1a, a0, a1, a2
    li t6, 0x4c00b7c1
    beq a0, t6, L78
    li a0, 0x4e
    ret
L78:
    li a0, 0x7a0c1958
    li a1, 0x7fffff
    li a2, 0x80800000
    li t0, 0x7f
    .insn r 0x0b, 6, 0x4, x0, t0, x0
    .insn r 0x0b, 1, 0x11, a0, a1, a2
    li t6, 0x7a0c8058
    beq a0, t6, L79
    li a0, 0x4f
    ret
L79:
    li a0, 0x3dba6357
    li a1, 0x3f800000
    li a2, 0x7fc00000
    li t0, 0x7f
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 1, 0x15, a0, a1, a2
    li t6, 0x3dba0257
    beq a0, t6, L80
    li a0, 0x50
    ret
L80:
    li a0, 0x985217c5
    li a1, 0xff800000
    li a2, 0x1
    li t0, 0x7f
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    .insn r 0x0b, 1, 0x1b, a0, a1, a2
    li t6, 0xf5217c5
    beq a0, t6, L81
    li a0, 0x51
    ret
L81:
    li a0, 0xecf77b16
    li a1, 0xff800001
    li a2, 0xbf800000
    li t0, 0x7f
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn r 0x0b, 1, 0x6, a0, a1, a2
    li t6, 0xeca07b16
    beq a0, t6, L82
    li a0, 0x52
    ret
L82:
    li a0, 0xbff3a0ce
    li a1, 0x1
    li a2, 0xff7fffff
    li t0, 0x1
    .insn r 0x0b, 6, 0x7, x0, t0, x0
    .insn r 0x0b, 1, 0x1d, a0, a1, a2
    li t6, 0xbff3f0ce
    beq a0, t6, L83
    li a0, 0x53
    ret
L83:
    li a0, 0xdd754848
    li a1, 0xbf800000
    li a2, 0x7fffff
    li t0, 0x7e
    .insn r 0x0b, 6, 0x3, x0, t0, x0
    .insn r 0x0b, 1, 0xf, a0, a1, a2
    li t6, 0xc754848
    beq a0, t6, L84
    li a0, 0x54
    ret
L84:
    li a0, 0x5e478618
    li a1, 0x3f800000
    li a2, 0xff7fffff
    li t0, 0x81
    .insn r 0x0b, 6, 0x3, x0, t0, x0
    .insn r 0x0b, 1, 0xf, a0, a1, a2
    li t6, 0xf0478618
    beq a0, t6, L85
    li a0, 0x55
    ret
L85:
    li a0, 0xce3cb6c4
    li a1, 0x7fffffff
    li a2, 0x800000
    li t0, 0xfe
    .insn r 0x0b, 6, 0x0, x0, t0, x0
    .insn r 0x0b, 1, 0x2, a0, a1, a2
    li t6, 0xce00b6c4
    beq a0, t6, L86
    li a0, 0x56
    ret
L86:
    li a0, 0x4ace05ed
    li a1, 0xa00000
    li a2, 0x80500001
    li t0, 0x0
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 1, 0x14, a0, a1, a2
    li t6, 0x4ace05b4
    beq a0, t6, L87
    li a0, 0x57
    ret
L87:
    li a0, 0x18f961d3
    li a1, 0x811fffff
    li a2, 0xc00000
    li t0, 0x2
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    .insn r 0x0b, 1, 0x8, a0, a1, a2
    li t6, 0x18f9612a
    beq a0, t6, L88
    li a0, 0x58
    ret
L88:
    li a0, 0x8c3e42de
    li a1, 0xeffffff
    li a2, 0x8f000000
    li t0, 0x20
    .insn r 0x0b, 6, 0x0, x0, t0, x0
    .insn r 0x0b, 1, 0x0, a0, a1, a2
    li t6, 0x8c3e4280
    beq a0, t6, L89
    li a0, 0x59
    ret
L89:
    li a0, 0xb2579e11
    li a1, 0x95600001
    li a2, 0x15a00001
    li t0, 0x29
    .insn r 0x0b, 6, 0x0, x0, t0, x0
    .insn r 0x0b, 1, 0x0, a0, a1, a2
    li t6, 0xb2579e7e
    beq a0, t6, L90
    li a0, 0x5a
    ret
L90:
    li a0, 0xdd3ea937
    li a1, 0x1e600001
    li a2, 0x1cffffff
    li t0, 0x3c
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    .insn r 0x0b, 1, 0xa, a0, a1, a2
    li t6, 0xdd04a937
    beq a0, t6, L91
    li a0, 0x5b
    ret
L91:
    li a0, 0xe17a2d49
    li a1, 0x9f400000
    li a2, 0x201fffff
    li t0, 0x3f
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    .insn r 0x0b, 1, 0x9, a0, a1, a2
    li t6, 0xe17a4a49
    beq a0, t6, L92
    li a0, 0x5c
    ret
L92:
    li a0, 0xabaf856c
    li a1, 0x21400000
    li a2, 0xa0e00000
    li t0, 0x40
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn r 0x0b, 1, 0x7, a0, a1, a2
    li t6, 0xe7af856c
    beq a0, t6, L93
    li a0, 0x5d
    ret
L93:
    li a0, 0x8871b3ec
    li a1, 0xad5fffff
    li a2, 0x2d600001
    li t0, 0x59
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn r 0x0b, 1, 0x7, a0, a1, a2
    li t6, 0x6d71b3ec
    beq a0, t6, L94
    li a0, 0x5e
    ret
L94:
    li a0, 0x77182ee
    li a1, 0x325fffff
    li a2, 0xb1000000
    li t0, 0x64
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    .insn r 0x0b, 1, 0xb, a0, a1, a2
    li t6, 0x837182ee
    beq a0, t6, L95
    li a0, 0x5f
    ret
L95:
    li a0, 0x93d98b76
    li a1, 0xbe800001
    li a2, 0x40c00000
    li t0, 0x7f
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 1, 0x15, a0, a1, a2
    li t6, 0x93d97976
    beq a0, t6, L96
    li a0, 0x60
    ret
L96:
    li a0, 0xcb328114
    li a1, 0x41200001
    li a2, 0x413fffff
    li t0, 0x80
    .insn r 0x0b, 6, 0x7, x0, t0, x0
    .insn r 0x0b, 1, 0x1e, a0, a1, a2
    li t6, 0xcb778114
    beq a0, t6, L97
    li a0, 0x61
    ret
L97:
    li a0, 0x35c15966
    li a1, 0xc4a00000
    li a2, 0x45200000
    li t0, 0x88
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 1, 0x14, a0, a1, a2
    li t6, 0x35c1596c
    beq a0, t6, L98
    li a0, 0x62
    ret
L98:
    li a0, 0x813e4b1a
    li a1, 0x4ca00000
    li a2, 0x4dbfffff
    li t0, 0x99
    .insn r 0x0b, 6, 0x3, x0, t0, x0
    .insn r 0x0b, 1, 0xf, a0, a1, a2
    li t6, 0x723e4b1a
    beq a0, t6, L99
    li a0, 0x63
    ret
L99:
    li a0, 0xb904193a
    li a1, 0xda7fffff
    li a2, 0xda800001
    li t0, 0xb7
    .insn r 0x0b, 6, 0x4, x0, t0, x0
    .insn r 0x0b, 1, 0x13, a0, a1, a2
    li t6, 0x9804193a
    beq a0, t6, L100
    li a0, 0x64
    ret
L100:
    li a0, 0xe0b81f7d
    li a1, 0x611fffff
    li a2, 0x5effffff
    li t0, 0xc0
    .insn r 0x0b, 6, 0x7, x0, t0, x0
    .insn r 0x0b, 1, 0x1d, a0, a1, a2
    li t6, 0xe0b8067d
    beq a0, t6, L101
    li a0, 0x65
    ret
L101:
    li a0, 0x78501f64
    li a1, 0xfe600001
    li a2, 0xfe5fffff
    li t0, 0xfc
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 1, 0x15, a0, a1, a2
    li t6, 0x7850bc64
    beq a0, t6, L102
    li a0, 0x66
    ret
L102:
    li a0, 0x69f12ba1
    li a1, 0x7f600001
    li a2, 0x7f200000
    li t0, 0xfe
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn r 0x0b, 1, 0x7, a0, a1, a2
    li t6, 0x24f12ba1
    beq a0, t6, L103
    li a0, 0x67
    ret
L103:
    li a0, 0x9380de12
    li a1, 0xfc1f7164
    li a2, 0x5651ee02
    li t0, 0xac
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn r 0x0b, 1, 0x5, a0, a1, a2
    li t6, 0x93803f12
    beq a0, t6, L104
    li a0, 0x68
    ret
L104:
    li a0, 0x8e7d1ceb
    li a1, 0x945f34c8
    li a2, 0x955ed4c6
    li t0, 0x2b
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    .insn r 0x0b, 1, 0x9, a0, a1, a2
    li t6, 0x8e7da8eb
    beq a0, t6, L105
    li a0, 0x69
    ret
L105:
    li a0, 0x2c61640e
    li a1, 0x6b196ea2
    li a2, 0xebea8a3c
    li t0, 0xd8
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 1, 0x17, a0, a1, a2
    li t6, 0xa161640e
    beq a0, t6, L106
    li a0, 0x6a
    ret
L106:
    li a0, 0x7be2a11a
    li a1, 0xcf14a92e
    li a2, 0x3202da85
    li t0, 0xa0
    .insn r 0x0b, 6, 0x3, x0, t0, x0
    .insn r 0x0b, 1, 0xe, a0, a1, a2
    li t6, 0x7b09a11a
    beq a0, t6, L107
    li a0, 0x6b
    ret
L107:
    li a0, 0x172728c6
    li a1, 0xea9e4580
    li a2, 0xe90b24db
    li t0, 0xd5
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 1, 0x14, a0, a1, a2
    li t6, 0x1727288a
    beq a0, t6, L108
    li a0, 0x6c
    ret
L108:
    li a0, 0x11e543c2
    li a1, 0x7d110057
    li a2, 0x9f605b49
    li t0, 0xf9
    .insn r 0x0b, 6, 0x0, x0, t0, x0
    .insn r 0x0b, 1, 0x3, a0, a1, a2
    li t6, 0x84e543c2
    beq a0, t6, L109
    li a0, 0x6d
    ret
L109:
    li a0, 0x114131df
    li a1, 0xd5d895bb
    li a2, 0x54e91f6b
    li t0, 0xa7
    .insn r 0x0b, 6, 0x7, x0, t0, x0
    .insn r 0x0b, 1, 0x1f, a0, a1, a2
    li t6, 0x7f4131df
    beq a0, t6, L110
    li a0, 0x6e
    ret
L110:
    li a0, 0xeb2e7c6f
    li a1, 0xc330fa32
    li a2, 0x4137312e
    li t0, 0x82
    .insn r 0x0b, 6, 0x7, x0, t0, x0
    .insn r 0x0b, 1, 0x1f, a0, a1, a2
    li t6, 0x3f2e7c6f
    beq a0, t6, L111
    li a0, 0x6f
    ret
L111:
    li a0, 0xd902ab5f
    li a1, 0x49f113e2
    li a2, 0xfd843ae4
    li t0, 0xf9
    .insn r 0x0b, 6, 0x3, x0, t0, x0
    .insn r 0x0b, 1, 0xd, a0, a1, a2
    li t6, 0xd902e05f
    beq a0, t6, L112
    li a0, 0x70
    ret
L112:
    li a0, 0x19f1b427
    li a1, 0x11c1dd41
    li a2, 0x13f42819
    li t0, 0x27
    .insn r 0x0b, 6, 0x0, x0, t0, x0
    .insn r 0x0b, 1, 0x0, a0, a1, a2
    li t6, 0x19f1b440
    beq a0, t6, L113
    li a0, 0x71
    ret
L113:
    li a0, 0x8f9bda68
    li a1, 0x7375de48
    li a2, 0x720681d1
    li t0, 0xe3
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    .insn r 0x0b, 1, 0x18, a0, a1, a2
    li t6, 0x8f9bda47
    beq a0, t6, L114
    li a0, 0x72
    ret
L114:
    li a0, 0x8d62ed4c
    li a1, 0xe4432052
    li a2, 0x6cfbd41f
    li t0, 0xd9
    .insn r 0x0b, 6, 0x4, x0, t0, x0
    .insn r 0x0b, 1, 0x13, a0, a1, a2
    li t6, 0x4862ed4c
    beq a0, t6, L115
    li a0, 0x73
    ret
L115:
    li a1, 0x9102fe30
    li t0, 0x0
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    .insn r 0x0b, 2, 0x30, a0, a1, x0
    li t6, 0x0
    beq a0, t6, L116
    li a0, 0x74
    ret
L116:
    li a1, 0xbef819ac
    li t0, 0x1
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    .insn r 0x0b, 2, 0x30, a0, a1, x0
    li t6, 0x81000000
    beq a0, t6, L117
    li a0, 0x75
    ret
L117:
    li a1, 0x88b8bc89
    li t0, 0x2
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    .insn r 0x0b, 2, 0x11, a0, a1, x0
    li t6, 0x80000000
    beq a0, t6, L118
    li a0, 0x76
    ret
L118:
    li a1, 0x2fd2a4cf
    li t0, 0x7
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    .insn r 0x0b, 2, 0x12, a0, a1, x0
    li t6, 0x4000000
    beq a0, t6, L119
    li a0, 0x77
    ret
L119:
    li a1, 0x8de30bda
    li t0, 0xe
    .insn r 0x0b, 6, 0x0, x0, t0, x0
    .insn r 0x0b, 2, 0x3, a0, a1, x0
    li t6, 0x0
    beq a0, t6, L120
    li a0, 0x78
    ret
L120:
    li a1, 0x8926c5c8
    li t0, 0x15
    .insn r 0x0b, 6, 0x7, x0, t0, x0
    .insn r 0x0b, 2, 0x3b, a0, a1, x0
    li t6, 0x8b000000
    beq a0, t6, L121
    li a0, 0x79
    ret
L121:
    li a1, 0x54f843c0
    li t0, 0x1c
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn r 0x0b, 2, 0xc, a0, a1, x0
    li t6, 0x80000000
    beq a0, t6, L122
    li a0, 0x7a
    ret
L122:
    li a1, 0xa0482c66
    li t0, 0x23
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    .insn r 0x0b, 2, 0x15, a0, a1, x0
    li t6, 0x12000000
    beq a0, t6, L123
    li a0, 0x7b
    ret
L123:
    li a1, 0x602352e2
    li t0, 0x2a
    .insn r 0x0b, 6, 0x4, x0, t0, x0
    .insn r 0x0b, 2, 0x26, a0, a1, x0
    li t6, 0x0
    beq a0, t6, L124
    li a0, 0x7c
    ret
L124:
    li a1, 0x5cb5a556
    li t0, 0x31
    .insn r 0x0b, 6, 0x4, x0, t0, x0
    .insn r 0x0b, 2, 0x26, a0, a1, x0
    li t6, 0x99000000
    beq a0, t6, L125
    li a0, 0x7d
    ret
L125:
    li a1, 0x8377d61d
    li t0, 0x38
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    .insn r 0x0b, 2, 0x37, a0, a1, x0
    li t6, 0x80000000
    beq a0, t6, L126
    li a0, 0x7e
    ret
L126:
    li a1, 0xe36d89f4
    li t0, 0x46
    .insn r 0x0b, 6, 0x3, x0, t0, x0
    .insn r 0x0b, 2, 0x18, a0, a1, x0
    li t6, 0x23800000
    beq a0, t6, L127
    li a0, 0x7f
    ret
L127:
    li a1, 0x11d1540b
    li t0, 0x4d
    .insn r 0x0b, 6, 0x3, x0, t0, x0
    .insn r 0x0b, 2, 0x19, a0, a1, x0
    li t6, 0x0
    beq a0, t6, L128
    li a0, 0x80
    ret
L128:
    li a1, 0x9eca3cc7
    li t0, 0x54
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn r 0x0b, 2, 0x9, a0, a1, x0
    li t6, 0xaa800000
    beq a0, t6, L129
    li a0, 0x81
    ret
L129:
    li a1, 0x1f4f38b7
    li t0, 0x5b
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    .insn r 0x0b, 2, 0x32, a0, a1, x0
    li t6, 0x80000000
    beq a0, t6, L130
    li a0, 0x82
    ret
L130:
    li a1, 0x1aa14ee3
    li t0, 0x62
    .insn r 0x0b, 6, 0x7, x0, t0, x0
    .insn r 0x0b, 2, 0x3b, a0, a1, x0
    li t6, 0x31800000
    beq a0, t6, L131
    li a0, 0x83
    ret
L131:
    li a1, 0xef30997d
    li t0, 0x69
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 2, 0x2c, a0, a1, x0
    li t6, 0x0
    beq a0, t6, L132
    li a0, 0x84
    ret
L132:
    li a1, 0x56dc4e7d
    li t0, 0x70
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    .insn r 0x0b, 2, 0x34, a0, a1, x0
    li t6, 0xb8800000
    beq a0, t6, L133
    li a0, 0x85
    ret
L133:
    li a1, 0xb38d4e2b
    li t0, 0x77
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    .insn r 0x0b, 2, 0x15, a0, a1, x0
    li t6, 0x80000000
    beq a0, t6, L134
    li a0, 0x86
    ret
L134:
    li a1, 0x1444eb46
    li t0, 0x7e
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn r 0x0b, 2, 0xe, a0, a1, x0
    li t6, 0x3f800000
    beq a0, t6, L135
    li a0, 0x87
    ret
L135:
    li a1, 0x1d505e8
    li t0, 0x7f
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 2, 0x2f, a0, a1, x0
    li t6, 0x0
    beq a0, t6, L136
    li a0, 0x88
    ret
L136:
    li a1, 0xc8ff668c
    li t0, 0x80
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn r 0x0b, 2, 0xf, a0, a1, x0
    li t6, 0xc0800000
    beq a0, t6, L137
    li a0, 0x89
    ret
L137:
    li a1, 0x9ee2a7f8
    li t0, 0x85
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    .insn r 0x0b, 2, 0x30, a0, a1, x0
    li t6, 0x80000000
    beq a0, t6, L138
    li a0, 0x8a
    ret
L138:
    li a1, 0x1bd07748
    li t0, 0x8c
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    .insn r 0x0b, 2, 0x11, a0, a1, x0
    li t6, 0x46800000
    beq a0, t6, L139
    li a0, 0x8b
    ret
L139:
    li a1, 0xa0f00066
    li t0, 0x93
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    .insn r 0x0b, 2, 0x12, a0, a1, x0
    li t6, 0x0
    beq a0, t6, L140
    li a0, 0x8c
    ret
L140:
    li a1, 0x43c76c95
    li t0, 0x9a
    .insn r 0x0b, 6, 0x4, x0, t0, x0
    .insn r 0x0b, 2, 0x22, a0, a1, x0
    li t6, 0xcd800000
    beq a0, t6, L141
    li a0, 0x8d
    ret
L141:
    li a1, 0x2d7c81c0
    li t0, 0xa1
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn r 0x0b, 2, 0xb, a0, a1, x0
    li t6, 0x80000000
    beq a0, t6, L142
    li a0, 0x8e
    ret
L142:
    li a1, 0x1a64a210
    li t0, 0xa8
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn r 0x0b, 2, 0xc, a0, a1, x0
    li t6, 0x54800000
    beq a0, t6, L143
    li a0, 0x8f
    ret
L143:
    li a1, 0xc01b255
    li t0, 0xaf
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    .insn r 0x0b, 2, 0x35, a0, a1, x0
    li t6, 0x0
    beq a0, t6, L144
    li a0, 0x90
    ret
L144:
    li a1, 0x41c1d322
    li t0, 0xb6
    .insn r 0x0b, 6, 0x0, x0, t0, x0
    .insn r 0x0b, 2, 0x5, a0, a1, x0
    li t6, 0xdb800000
    beq a0, t6, L145
    li a0, 0x91
    ret
L145:
    li a1, 0xa862823e
    li t0, 0xbd
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    .insn r 0x0b, 2, 0x16, a0, a1, x0
    li t6, 0x80000000
    beq a0, t6, L146
    li a0, 0x92
    ret
L146:
    li a1, 0x49ddca36
    li t0, 0xc4
    .insn r 0x0b, 6, 0x3, x0, t0, x0
    .insn r 0x0b, 2, 0x1f, a0, a1, x0
    li t6, 0x62800000
    beq a0, t6, L147
    li a0, 0x93
    ret
L147:
    li a1, 0xe01d9a0
    li t0, 0xd2
    .insn r 0x0b, 6, 0x3, x0, t0, x0
    .insn r 0x0b, 2, 0x18, a0, a1, x0
    li t6, 0x0
    beq a0, t6, L148
    li a0, 0x94
    ret
L148:
    li a1, 0x5c9a21fc
    li t0, 0xd9
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn r 0x0b, 2, 0x8, a0, a1, x0
    li t6, 0xed000000
    beq a0, t6, L149
    li a0, 0x95
    ret
L149:
    li a1, 0x3867f586
    li t0, 0xe0
    .insn r 0x0b, 6, 0x7, x0, t0, x0
    .insn r 0x0b, 2, 0x39, a0, a1, x0
    li t6, 0x80000000
    beq a0, t6, L150
    li a0, 0x96
    ret
L150:
    li a1, 0x482694bc
    li t0, 0xe7
    .insn r 0x0b, 6, 0x7, x0, t0, x0
    .insn r 0x0b, 2, 0x3a, a0, a1, x0
    li t6, 0x74000000
    beq a0, t6, L151
    li a0, 0x97
    ret
L151:
    li a1, 0xa9200cf0
    li t0, 0xee
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn r 0x0b, 2, 0xb, a0, a1, x0
    li t6, 0x0
    beq a0, t6, L152
    li a0, 0x98
    ret
L152:
    li a1, 0x38dfc373
    li t0, 0xf5
    .insn r 0x0b, 6, 0x1, x0, t0, x0
    .insn r 0x0b, 2, 0xb, a0, a1, x0
    li t6, 0xfb000000
    beq a0, t6, L153
    li a0, 0x99
    ret
L153:
    li a1, 0x94e87bd6
    li t0, 0xfc
    .insn r 0x0b, 6, 0x4, x0, t0, x0
    .insn r 0x0b, 2, 0x24, a0, a1, x0
    li t6, 0x80000000
    beq a0, t6, L154
    li a0, 0x9a
    ret
L154:
    li a1, 0xef4d02af
    li t0, 0xfd
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    .insn r 0x0b, 2, 0x15, a0, a1, x0
    li t6, 0x7f000000
    beq a0, t6, L155
    li a0, 0x9b
    ret
L155:
    li a1, 0xe0013b0f
    li t0, 0xfe
    .insn r 0x0b, 6, 0x2, x0, t0, x0
    .insn r 0x0b, 2, 0x16, a0, a1, x0
    li t6, 0x0
    beq a0, t6, L156
    li a0, 0x9c
    ret
L156:
    li a1, 0x7cbd6238
    li t0, 0xff
    .insn r 0x0b, 6, 0x3, x0, t0, x0
    .insn r 0x0b, 2, 0x1e, a0, a1, x0
    li t6, 0x7fc00000
    beq a0, t6, L157
    li a0, 0x9d
    ret
L157:
    li a0, 0xffffff7f
    li a1, 0x0
    li a2, 0x0
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0x7f
    beq a0, t6, L158
    li a0, 0x9e
    ret
L158:
    li a0, 0xffffff00
    li a1, 0x1
    li a2, 0x80800000
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0x1
    beq a0, t6, L159
    li a0, 0x9f
    ret
L159:
    li a0, 0x80
    li a1, 0x7fffff
    li a2, 0x7fc00000
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0xff
    beq a0, t6, L160
    li a0, 0xa0
    ret
L160:
    li a0, 0x7f
    li a1, 0x80800000
    li a2, 0x1
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0x7f
    beq a0, t6, L161
    li a0, 0xa1
    ret
L161:
    li a0, 0xffffff00
    li a1, 0xbf800000
    li a2, 0xbf800000
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0x7f
    beq a0, t6, L162
    li a0, 0xa2
    ret
L162:
    li a0, 0x7f
    li a1, 0xff7fffff
    li a2, 0x7f800001
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0xff
    beq a0, t6, L163
    li a0, 0xa3
    ret
L163:
    li a0, 0xff
    li a1, 0x7fc00000
    li a2, 0x7fffff
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0xff
    beq a0, t6, L164
    li a0, 0xa4
    ret
L164:
    li a0, 0xffffff7f
    li a1, 0x7f800001
    li a2, 0xff7fffff
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0xff
    beq a0, t6, L165
    li a0, 0xa5
    ret
L165:
    li a0, 0xffffff00
    li a1, 0x7fffffff
    li a2, 0x7fffffff
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0xff
    beq a0, t6, L166
    li a0, 0xa6
    ret
L166:
    li a0, 0x9d7011af
    li a1, 0xecfa504e
    li a2, 0x915b51a0
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0xd9
    beq a0, t6, L167
    li a0, 0xa7
    ret
L167:
    li a0, 0xccde78e8
    li a1, 0x43e9c95c
    li a2, 0x13285ffd
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0xe8
    beq a0, t6, L168
    li a0, 0xa8
    ret
L168:
    li a0, 0x6158cc1b
    li a1, 0x26ce5edd
    li a2, 0xd3167516
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0xa6
    beq a0, t6, L169
    li a0, 0xa9
    ret
L169:
    li a0, 0x15e0c8da
    li a1, 0x3fd3e102
    li a2, 0x75c08db2
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0xeb
    beq a0, t6, L170
    li a0, 0xaa
    ret
L170:
    li a0, 0x4132d7b9
    li a1, 0x89c95da3
    li a2, 0xbd934ea2
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0xb9
    beq a0, t6, L171
    li a0, 0xab
    ret
L171:
    li a0, 0xec520b76
    li a1, 0x6da1d3ac
    li a2, 0x22252386
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0xdb
    beq a0, t6, L172
    li a0, 0xac
    ret
L172:
    li a0, 0x7557c23b
    li a1, 0xf334cfae
    li a2, 0xd5464e32
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0xe6
    beq a0, t6, L173
    li a0, 0xad
    ret
L173:
    li a0, 0x5e940c06
    li a1, 0x7800c5e4
    li a2, 0xacd3ad0
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0xf0
    beq a0, t6, L174
    li a0, 0xae
    ret
L174:
    li a0, 0xe23be1f3
    li a1, 0x6f371b07
    li a2, 0x775ea129
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0xf3
    beq a0, t6, L175
    li a0, 0xaf
    ret
L175:
    li a0, 0x8cef924e
    li a1, 0xe1a22444
    li a2, 0x9ea86ad3
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0xc3
    beq a0, t6, L176
    li a0, 0xb0
    ret
L176:
    li a0, 0x9f78ab2d
    li a1, 0xf21df296
    li a2, 0x37f8f8b
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0xe4
    beq a0, t6, L177
    li a0, 0xb1
    ret
L177:
    li a0, 0xb4a03433
    li a1, 0xa606f3e3
    li a2, 0x20547ac9
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0x4c
    beq a0, t6, L178
    li a0, 0xb2
    ret
L178:
    li a0, 0x3b8a3e2e
    li a1, 0xffa8847f
    li a2, 0x92274173
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0xff
    beq a0, t6, L179
    li a0, 0xb3
    ret
L179:
    li a0, 0xa5367799
    li a1, 0x22f241d3
    li a2, 0x3523aea7
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0x99
    beq a0, t6, L180
    li a0, 0xb4
    ret
L180:
    li a0, 0x5674e4e6
    li a1, 0x2bbdf033
    li a2, 0x4ea5823b
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0xe6
    beq a0, t6, L181
    li a0, 0xb5
    ret
L181:
    li a0, 0x598a4b3e
    li a1, 0x69b4e999
    li a2, 0xd2b79785
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0xd3
    beq a0, t6, L182
    li a0, 0xb6
    ret
L182:
    li a0, 0xe33e45e6
    li a1, 0x1210472
    li a2, 0x103dbc00
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0xe6
    beq a0, t6, L183
    li a0, 0xb7
    ret
L183:
    li a0, 0x4d66e633
    li a1, 0x47db0894
    li a2, 0x423ee675
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0x8f
    beq a0, t6, L184
    li a0, 0xb8
    ret
L184:
    li a0, 0x6a77933
    li a1, 0x9bf1db87
    li a2, 0xf0a18a3c
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0xe1
    beq a0, t6, L185
    li a0, 0xb9
    ret
L185:
    li a0, 0x3ff1a8b5
    li a1, 0x5667db66
    li a2, 0xe7ce3c4e
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0xcf
    beq a0, t6, L186
    li a0, 0xba
    ret
L186:
    li a0, 0x43bb1543
    li a1, 0xbde8395
    li a2, 0x1aca3ec
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0x43
    beq a0, t6, L187
    li a0, 0xbb
    ret
L187:
    li a0, 0xd2af9cfa
    li a1, 0x5a64fb0e
    li a2, 0x2f5f121e
    .insn r 0x0b, 3, 0, a0, a1, a2
    li t6, 0xfa
    beq a0, t6, L188
    li a0, 0xbc
    ret
L188:
    li t0, 0x2ff37700
    .insn r 0x0b, 4, 0x0, x0, t0, x0
    .insn r 0x0b, 5, 0x0, a0, x0, x0
    li t6, 0x0
    beq a0, t6, L189
    li a0, 0xbd
    ret
L189:
    li t0, 0xf24a8b05
    .insn r 0x0b, 4, 0x5, x0, t0, x0
    .insn r 0x0b, 5, 0x5, a0, x0, x0
    li t6, 0x3
    beq a0, t6, L190
    li a0, 0xbe
    ret
L190:
    li t0, 0x85a8250a
    .insn r 0x0b, 4, 0x2, x0, t0, x0
    .insn r 0x0b, 5, 0x2, a0, x0, x0
    li t6, 0x8
    beq a0, t6, L191
    li a0, 0xbf
    ret
L191:
    li t0, 0xf0bd6d0f
    .insn r 0x0b, 4, 0x7, x0, t0, x0
    .insn r 0x0b, 5, 0x7, a0, x0, x0
    li t6, 0xd
    beq a0, t6, L192
    li a0, 0xc0
    ret
L192:
    li t0, 0x1d25214
    .insn r 0x0b, 4, 0x4, x0, t0, x0
    .insn r 0x0b, 5, 0x4, a0, x0, x0
    li t6, 0x12
    beq a0, t6, L193
    li a0, 0xc1
    ret
L193:
    li t0, 0xff4b6919
    .insn r 0x0b, 4, 0x1, x0, t0, x0
    .insn r 0x0b, 5, 0x1, a0, x0, x0
    li t6, 0x17
    beq a0, t6, L194
    li a0, 0xc2
    ret
L194:
    li t0, 0x6d96a11e
    .insn r 0x0b, 4, 0x6, x0, t0, x0
    .insn r 0x0b, 5, 0x6, a0, x0, x0
    li t6, 0x1c
    beq a0, t6, L195
    li a0, 0xc3
    ret
L195:
    li t0, 0x9dbcae23
    .insn r 0x0b, 4, 0x3, x0, t0, x0
    .insn r 0x0b, 5, 0x3, a0, x0, x0
    li t6, 0x21
    beq a0, t6, L196
    li a0, 0xc4
    ret
L196:
    li t0, 0xcfaa1d28
    .insn r 0x0b, 4, 0x0, x0, t0, x0
    .insn r 0x0b, 5, 0x0, a0, x0, x0
    li t6, 0x26
    beq a0, t6, L197
    li a0, 0xc5
    ret
L197:
    li t0, 0x643c412d
    .insn r 0x0b, 4, 0x5, x0, t0, x0
    .insn r 0x0b, 5, 0x5, a0, x0, x0
    li t6, 0x2b
    beq a0, t6, L198
    li a0, 0xc6
    ret
L198:
    li t0, 0x4d9f4132
    .insn r 0x0b, 4, 0x2, x0, t0, x0
    .insn r 0x0b, 5, 0x2, a0, x0, x0
    li t6, 0x30
    beq a0, t6, L199
    li a0, 0xc7
    ret
L199:
    li t0, 0x89897d37
    .insn r 0x0b, 4, 0x7, x0, t0, x0
    .insn r 0x0b, 5, 0x7, a0, x0, x0
    li t6, 0x35
    beq a0, t6, L200
    li a0, 0xc8
    ret
L200:
    li t0, 0xe1e5223c
    .insn r 0x0b, 4, 0x4, x0, t0, x0
    .insn r 0x0b, 5, 0x4, a0, x0, x0
    li t6, 0x3a
    beq a0, t6, L201
    li a0, 0xc9
    ret
L201:
    li t0, 0xfee41941
    .insn r 0x0b, 4, 0x1, x0, t0, x0
    .insn r 0x0b, 5, 0x1, a0, x0, x0
    li t6, 0x3f
    beq a0, t6, L202
    li a0, 0xca
    ret
L202:
    li t0, 0xa3cd8a46
    .insn r 0x0b, 4, 0x6, x0, t0, x0
    .insn r 0x0b, 5, 0x6, a0, x0, x0
    li t6, 0x44
    beq a0, t6, L203
    li a0, 0xcb
    ret
L203:
    li t0, 0xc260014b
    .insn r 0x0b, 4, 0x3, x0, t0, x0
    .insn r 0x0b, 5, 0x3, a0, x0, x0
    li t6, 0x49
    beq a0, t6, L204
    li a0, 0xcc
    ret
L204:
    li t0, 0xf4fcee50
    .insn r 0x0b, 4, 0x0, x0, t0, x0
    .insn r 0x0b, 5, 0x0, a0, x0, x0
    li t6, 0x4e
    beq a0, t6, L205
    li a0, 0xcd
    ret
L205:
    li t0, 0x83099f55
    .insn r 0x0b, 4, 0x5, x0, t0, x0
    .insn r 0x0b, 5, 0x5, a0, x0, x0
    li t6, 0x53
    beq a0, t6, L206
    li a0, 0xce
    ret
L206:
    li t0, 0xe7bbf85a
    .insn r 0x0b, 4, 0x2, x0, t0, x0
    .insn r 0x0b, 5, 0x2, a0, x0, x0
    li t6, 0x58
    beq a0, t6, L207
    li a0, 0xcf
    ret
L207:
    li t0, 0x4277be5f
    .insn r 0x0b, 4, 0x7, x0, t0, x0
    .insn r 0x0b, 5, 0x7, a0, x0, x0
    li t6, 0x5d
    beq a0, t6, L208
    li a0, 0xd0
    ret
L208:
    li t0, 0xe857e464
    .insn r 0x0b, 4, 0x4, x0, t0, x0
    .insn r 0x0b, 5, 0x4, a0, x0, x0
    li t6, 0x62
    beq a0, t6, L209
    li a0, 0xd1
    ret
L209:
    li t0, 0x6c21e069
    .insn r 0x0b, 4, 0x1, x0, t0, x0
    .insn r 0x0b, 5, 0x1, a0, x0, x0
    li t6, 0x67
    beq a0, t6, L210
    li a0, 0xd2
    ret
L210:
    li t0, 0x6d17ac6e
    .insn r 0x0b, 4, 0x6, x0, t0, x0
    .insn r 0x0b, 5, 0x6, a0, x0, x0
    li t6, 0x6c
    beq a0, t6, L211
    li a0, 0xd3
    ret
L211:
    li t0, 0xb8ed3473
    .insn r 0x0b, 4, 0x3, x0, t0, x0
    .insn r 0x0b, 5, 0x3, a0, x0, x0
    li t6, 0x71
    beq a0, t6, L212
    li a0, 0xd4
    ret
L212:
    li t0, 0x3ac5a778
    .insn r 0x0b, 4, 0x0, x0, t0, x0
    .insn r 0x0b, 5, 0x0, a0, x0, x0
    li t6, 0x76
    beq a0, t6, L213
    li a0, 0xd5
    ret
L213:
    li t0, 0x9377117d
    .insn r 0x0b, 4, 0x5, x0, t0, x0
    .insn r 0x0b, 5, 0x5, a0, x0, x0
    li t6, 0x7b
    beq a0, t6, L214
    li a0, 0xd6
    ret
L214:
    li t0, 0x8671382
    .insn r 0x0b, 4, 0x2, x0, t0, x0
    .insn r 0x0b, 5, 0x2, a0, x0, x0
    li t6, 0x80
    beq a0, t6, L215
    li a0, 0xd7
    ret
L215:
    li t0, 0x511be887
    .insn r 0x0b, 4, 0x7, x0, t0, x0
    .insn r 0x0b, 5, 0x7, a0, x0, x0
    li t6, 0x85
    beq a0, t6, L216
    li a0, 0xd8
    ret
L216:
    li t0, 0x3ef0d88c
    .insn r 0x0b, 4, 0x4, x0, t0, x0
    .insn r 0x0b, 5, 0x4, a0, x0, x0
    li t6, 0x8a
    beq a0, t6, L217
    li a0, 0xd9
    ret
L217:
    li t0, 0xbf839491
    .insn r 0x0b, 4, 0x1, x0, t0, x0
    .insn r 0x0b, 5, 0x1, a0, x0, x0
    li t6, 0x8f
    beq a0, t6, L218
    li a0, 0xda
    ret
L218:
    li t0, 0x80dd5c96
    .insn r 0x0b, 4, 0x6, x0, t0, x0
    .insn r 0x0b, 5, 0x6, a0, x0, x0
    li t6, 0x94
    beq a0, t6, L219
    li a0, 0xdb
    ret
L219:
    li t0, 0x8135b99b
    .insn r 0x0b, 4, 0x3, x0, t0, x0
    .insn r 0x0b, 5, 0x3, a0, x0, x0
    li t6, 0x99
    beq a0, t6, L220
    li a0, 0xdc
    ret
L220:
    li t0, 0x4d728a0
    .insn r 0x0b, 4, 0x0, x0, t0, x0
    .insn r 0x0b, 5, 0x0, a0, x0, x0
    li t6, 0x9e
    beq a0, t6, L221
    li a0, 0xdd
    ret
L221:
    li t0, 0x3edea0a5
    .insn r 0x0b, 4, 0x5, x0, t0, x0
    .insn r 0x0b, 5, 0x5, a0, x0, x0
    li t6, 0xa3
    beq a0, t6, L222
    li a0, 0xde
    ret
L222:
    li t0, 0xbae928aa
    .insn r 0x0b, 4, 0x2, x0, t0, x0
    .insn r 0x0b, 5, 0x2, a0, x0, x0
    li t6, 0xa8
    beq a0, t6, L223
    li a0, 0xdf
    ret
L223:
    li t0, 0xffe84eaf
    .insn r 0x0b, 4, 0x7, x0, t0, x0
    .insn r 0x0b, 5, 0x7, a0, x0, x0
    li t6, 0xad
    beq a0, t6, L224
    li a0, 0xe0
    ret
L224:
    li t0, 0xef299eb4
    .insn r 0x0b, 4, 0x4, x0, t0, x0
    .insn r 0x0b, 5, 0x4, a0, x0, x0
    li t6, 0xb2
    beq a0, t6, L225
    li a0, 0xe1
    ret
L225:
    li t0, 0x2f4b0eb9
    .insn r 0x0b, 4, 0x1, x0, t0, x0
    .insn r 0x0b, 5, 0x1, a0, x0, x0
    li t6, 0xb7
    beq a0, t6, L226
    li a0, 0xe2
    ret
L226:
    li t0, 0x9de23dbe
    .insn r 0x0b, 4, 0x6, x0, t0, x0
    .insn r 0x0b, 5, 0x6, a0, x0, x0
    li t6, 0xbc
    beq a0, t6, L227
    li a0, 0xe3
    ret
L227:
    li t0, 0x3ab4e0c3
    .insn r 0x0b, 4, 0x3, x0, t0, x0
    .insn r 0x0b, 5, 0x3, a0, x0, x0
    li t6, 0xc1
    beq a0, t6, L228
    li a0, 0xe4
    ret
L228:
    li t0, 0x364029c8
    .insn r 0x0b, 4, 0x0, x0, t0, x0
    .insn r 0x0b, 5, 0x0, a0, x0, x0
    li t6, 0xc6
    beq a0, t6, L229
    li a0, 0xe5
    ret
L229:
    li t0, 0x596208cd
    .insn r 0x0b, 4, 0x5, x0, t0, x0
    .insn r 0x0b, 5, 0x5, a0, x0, x0
    li t6, 0xcb
    beq a0, t6, L230
    li a0, 0xe6
    ret
L230:
    li t0, 0xc4a458d2
    .insn r 0x0b, 4, 0x2, x0, t0, x0
    .insn r 0x0b, 5, 0x2, a0, x0, x0
    li t6, 0xd0
    beq a0, t6, L231
    li a0, 0xe7
    ret
L231:
    li t0, 0x8ed6f4d7
    .insn r 0x0b, 4, 0x7, x0, t0, x0
    .insn r 0x0b, 5, 0x7, a0, x0, x0
    li t6, 0xd5
    beq a0, t6, L232
    li a0, 0xe8
    ret
L232:
    li t0, 0x2dc5eadc
    .insn r 0x0b, 4, 0x4, x0, t0, x0
    .insn r 0x0b, 5, 0x4, a0, x0, x0
    li t6, 0xda
    beq a0, t6, L233
    li a0, 0xe9
    ret
L233:
    li t0, 0x2cacbbe1
    .insn r 0x0b, 4, 0x1, x0, t0, x0
    .insn r 0x0b, 5, 0x1, a0, x0, x0
    li t6, 0xdf
    beq a0, t6, L234
    li a0, 0xea
    ret
L234:
    li t0, 0x26375e6
    .insn r 0x0b, 4, 0x6, x0, t0, x0
    .insn r 0x0b, 5, 0x6, a0, x0, x0
    li t6, 0xe4
    beq a0, t6, L235
    li a0, 0xeb
    ret
L235:
    li t0, 0xa820d0eb
    .insn r 0x0b, 4, 0x3, x0, t0, x0
    .insn r 0x0b, 5, 0x3, a0, x0, x0
    li t6, 0xe9
    beq a0, t6, L236
    li a0, 0xec
    ret
L236:
    li t0, 0xc06f8cf0
    .insn r 0x0b, 4, 0x0, x0, t0, x0
    .insn r 0x0b, 5, 0x0, a0, x0, x0
    li t6, 0xee
    beq a0, t6, L237
    li a0, 0xed
    ret
L237:
    li t0, 0x94dc62f5
    .insn r 0x0b, 4, 0x5, x0, t0, x0
    .insn r 0x0b, 5, 0x5, a0, x0, x0
    li t6, 0xf3
    beq a0, t6, L238
    li a0, 0xee
    ret
L238:
    li t0, 0x122efcfa
    .insn r 0x0b, 4, 0x2, x0, t0, x0
    .insn r 0x0b, 5, 0x2, a0, x0, x0
    li t6, 0xf8
    beq a0, t6, L239
    li a0, 0xef
    ret
L239:
    li t0, 0x680808ff
    .insn r 0x0b, 4, 0x7, x0, t0, x0
    .insn r 0x0b, 5, 0x7, a0, x0, x0
    li t6, 0xff
    beq a0, t6, L240
    li a0, 0xf0
    ret
L240:
    li t0, 0x7f
    .insn r 0x0b, 6, 0x6, x0, t0, x0
    .insn r 0x0b, 6, 0x7, x0, t0, x0
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x6543210f
    li a4, 0x7e5a3c19
    li a0, 0x3f800000
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    .insn r 0x0b, 0, 0x3e, a0, a3, a4
    li t6, 0x41ba0000
    beq a0, t6, L241
    li a0, 0xf1
    ret
L241:
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x6543210f
    li a4, 0x7e5a3c19
    li a0, 0x3f800000
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x3e, a0, a3, a4
    li t6, 0x41ba0000
    beq a0, t6, L242
    li a0, 0xf2
    ret
L242:
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a3, 0x6543210f
    li a4, 0x7e5a3c19
    li a0, 0x3f800000
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x3e, a0, a3, a4
    li t6, 0x41ba0000
    beq a0, t6, L243
    li a0, 0xf3
    ret
L243:
    li a5, 0xc3a5
    li a2, 0x1357bdf2
    li a0, 0x3f800000
    .insn r 0x0b, 2, 0x30, a1, a5, x0
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    li t6, 0x41000000
    beq a0, t6, L244
    li a0, 0xf4
    ret
L244:
    li a5, 0xc3a5
    li a2, 0x23456789
    li a0, 0x3f800000
    .insn r 0x0b, 2, 0x30, a1, a5, x0
    .insn r 0x0b, 0, 0x3e, a0, a2, a1
    li t6, 0x40e00000
    beq a0, t6, L245
    li a0, 0xf5
    ret
L245:
    li a5, 0xc3a5
    li a2, 0x1357bdf2
    li a0, 0x3f800000
    .insn r 0x0b, 2, 0x30, a1, a5, x0
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    li t6, 0x41000000
    beq a0, t6, L246
    li a0, 0xf6
    ret
L246:
    li a5, 0xc3a5
    li a2, 0x23456789
    li a0, 0x3f800000
    .insn r 0x0b, 2, 0x30, a1, a5, x0
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x3e, a0, a2, a1
    li t6, 0x40e00000
    beq a0, t6, L247
    li a0, 0xf7
    ret
L247:
    li a5, 0xc3a5
    li a2, 0x1357bdf2
    li a0, 0x3f800000
    .insn r 0x0b, 2, 0x30, a1, a5, x0
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    li t6, 0x41000000
    beq a0, t6, L248
    li a0, 0xf8
    ret
L248:
    li a5, 0xc3a5
    li a2, 0x23456789
    li a0, 0x3f800000
    .insn r 0x0b, 2, 0x30, a1, a5, x0
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x3e, a0, a2, a1
    li t6, 0x40e00000
    beq a0, t6, L249
    li a0, 0xf9
    ret
L249:
    li a5, 0xc3a5
    li a2, 0x1357bdf2
    li a0, 0x3f800000
    .insn r 0x0b, 2, 0x33, a1, a5, x0
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    li t6, 0x0
    beq a0, t6, L250
    li a0, 0xfa
    ret
L250:
    li a5, 0xc3a5
    li a2, 0x23456789
    li a0, 0x3f800000
    .insn r 0x0b, 2, 0x33, a1, a5, x0
    .insn r 0x0b, 0, 0x3e, a0, a2, a1
    li t6, 0xbf800000
    beq a0, t6, L251
    li a0, 0xfb
    ret
L251:
    li a5, 0xc3a5
    li a2, 0x1357bdf2
    li a0, 0x3f800000
    .insn r 0x0b, 2, 0x33, a1, a5, x0
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    li t6, 0x0
    beq a0, t6, L252
    li a0, 0xfc
    ret
L252:
    li a5, 0xc3a5
    li a2, 0x23456789
    li a0, 0x3f800000
    .insn r 0x0b, 2, 0x33, a1, a5, x0
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x3e, a0, a2, a1
    li t6, 0xbf800000
    beq a0, t6, L253
    li a0, 0xfd
    ret
L253:
    li a5, 0xc3a5
    li a2, 0x1357bdf2
    li a0, 0x3f800000
    .insn r 0x0b, 2, 0x33, a1, a5, x0
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    li t6, 0x0
    beq a0, t6, L254
    li a0, 0xfe
    ret
L254:
    li a5, 0xc3a5
    li a2, 0x23456789
    li a0, 0x3f800000
    .insn r 0x0b, 2, 0x33, a1, a5, x0
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x3e, a0, a2, a1
    li t6, 0xbf800000
    beq a0, t6, L255
    li a0, 0xff
    ret
L255:
    li a5, 0xc3a5
    li a2, 0x1357bdf2
    li a0, 0x3f800000
    .insn r 0x0b, 2, 0x37, a1, a5, x0
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    li t6, 0x3f800000
    beq a0, t6, L256
    li a0, 0x100
    ret
L256:
    li a5, 0xc3a5
    li a2, 0x23456789
    li a0, 0x3f800000
    .insn r 0x0b, 2, 0x37, a1, a5, x0
    .insn r 0x0b, 0, 0x3e, a0, a2, a1
    li t6, 0x3f800000
    beq a0, t6, L257
    li a0, 0x101
    ret
L257:
    li a5, 0xc3a5
    li a2, 0x1357bdf2
    li a0, 0x3f800000
    .insn r 0x0b, 2, 0x37, a1, a5, x0
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    li t6, 0x3f800000
    beq a0, t6, L258
    li a0, 0x102
    ret
L258:
    li a5, 0xc3a5
    li a2, 0x23456789
    li a0, 0x3f800000
    .insn r 0x0b, 2, 0x37, a1, a5, x0
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x3e, a0, a2, a1
    li t6, 0x3f800000
    beq a0, t6, L259
    li a0, 0x103
    ret
L259:
    li a5, 0xc3a5
    li a2, 0x1357bdf2
    li a0, 0x3f800000
    .insn r 0x0b, 2, 0x37, a1, a5, x0
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    li t6, 0x3f800000
    beq a0, t6, L260
    li a0, 0x104
    ret
L260:
    li a5, 0xc3a5
    li a2, 0x23456789
    li a0, 0x3f800000
    .insn r 0x0b, 2, 0x37, a1, a5, x0
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x3e, a0, a2, a1
    li t6, 0x3f800000
    beq a0, t6, L261
    li a0, 0x105
    ret
L261:
    li a1, 0x23456789
    li a2, 0x1357bdf2
    lui a0, 0x3f800
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    li t6, 0x40500000
    beq a0, t6, L262
    li a0, 0x106
    ret
L262:
    li a1, 0x23456789
    li a2, 0x1357bdf2
    lui a0, 0x3f800
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    li t6, 0x40500000
    beq a0, t6, L263
    li a0, 0x107
    ret
L263:
    li a1, 0x23456789
    li a2, 0x1357bdf2
    lui a0, 0x3f800
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    li t6, 0x40500000
    beq a0, t6, L264
    li a0, 0x108
    ret
L264:
    li a1, 0x23456789
    li a2, 0x1357bdf2
    lui a0, 0x3f800
    lui a0, 0x40000
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    li t6, 0x40880000
    beq a0, t6, L265
    li a0, 0x109
    ret
L265:
    sw a0, 8(sp)
    li t4, 0x3f800000
    sw t4, 12(sp)
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x3f800000
    li a3, 0x0
    lw a0, 12(sp)
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    li t6, 0x40500000
    beq a0, t6, L266
    li a0, 0x10a
    ret
L266:
    li t4, 0x23456789
    sw t4, 12(sp)
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x3f800000
    li a3, 0x0
    lw a1, 12(sp)
    .insn r 0x0b, 0, 0x3e, a3, a1, a2
    li t6, 0x40100000
    beq a3, t6, L267
    li a0, 0x10b
    ret
L267:
    li t4, 0x23456789
    sw t4, 12(sp)
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x3f800000
    li a3, 0x0
    lw a2, 12(sp)
    .insn r 0x0b, 0, 0x3e, a3, a1, a2
    li t6, 0x42890000
    beq a3, t6, L268
    li a0, 0x10c
    ret
L268:
    li a5, 0xc3a5
    .insn r 0x0b, 2, 0x33, a0, a5, x0
    sw a0, 16(sp)
    lw a3, 16(sp)
    li t6, 0xc0000000
    beq a3, t6, L269
    li a0, 0x10d
    ret
L269:
    .insn r 0x0b, 5, 0x6, a0, x0, x0
    add a3, a0, a0
    li t6, 0xfe
    beq a3, t6, L270
    li a0, 0x10e
    ret
L270:
    .insn r 0x0b, 5, 0x6, a0, x0, x0
    addi x28, x28, 1
    add a3, a0, a0
    li t6, 0xfe
    beq a3, t6, L271
    li a0, 0x10f
    ret
L271:
    .insn r 0x0b, 5, 0x6, a0, x0, x0
    addi a0, x0, 7
    li t6, 0x7
    beq a0, t6, L272
    li a0, 0x110
    ret
L272:
    li a0, 0x5
    li a1, 0x40490fdb
    li a2, 0x3f800000
    .insn r 0x0b, 3, 0, a0, a1, a2
    .insn r 0x0b, 4, 0x3, x0, a0, x0
    .insn r 0x0b, 5, 0x3, a4, x0, x0
    li t6, 0x7e
    beq a4, t6, L273
    li a0, 0x111
    ret
L273:
    li a0, 0xf0
    li a1, 0x7f7fffff
    li a2, 0xc0000000
    .insn r 0x0b, 3, 0, a0, a1, a2
    .insn r 0x0b, 4, 0x3, x0, a0, x0
    .insn r 0x0b, 5, 0x3, a4, x0, x0
    li t6, 0xfc
    beq a4, t6, L274
    li a0, 0x112
    ret
L274:
    li a0, 0x0
    li a1, 0x1
    li a2, 0x80000000
    .insn r 0x0b, 3, 0, a0, a1, a2
    .insn r 0x0b, 4, 0x3, x0, a0, x0
    .insn r 0x0b, 5, 0x3, a4, x0, x0
    li t6, 0x0
    beq a4, t6, L275
    li a0, 0x113
    ret
L275:
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x1234
    .insn r 0x0b, 0, 0x3e, x0, a1, a2
    .insn r 0x0b, 5, 0x6, x0, x0, x0
    .insn r 0x0b, 2, 0x30, x0, a1, x0
    add a3, x0, x0
    li t6, 0x0
    beq a3, t6, L276
    li a0, 0x114
    ret
L276:
    li a5, 0x1234
    li a6, 0x5678
    li t0, 0x64
    .insn r 0x0b, 4, 0x2, a5, t0, a6
    .insn r 0x0b, 6, 0x4, a5, t0, a6
    li t6, 0x1234
    beq a5, t6, L277
    li a0, 0x115
    ret
L277:
    li t6, 0x5678
    beq a6, t6, L278
    li a0, 0x116
    ret
L278:
    .insn r 0x0b, 5, 0x2, a4, a5, a6
    li t6, 0x62
    beq a4, t6, L279
    li a0, 0x117
    ret
L279:
    .insn r 0x0b, 5, 0x4, a4, x0, x0
    li t6, 0x64
    beq a4, t6, L280
    li a0, 0x118
    ret
L280:
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x3f800000
    li a3, 0x6543210f
    li a4, 0x7e5a3c19
    li a5, 0xc3a5
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    .insn r 0x0b, 0, 0x3e, a3, a3, a4
    .insn r 0x0b, 2, 0x35, a6, a5, x0
    .insn r 0x0b, 5, 0x6, a7, x0, x0
    li t6, 0x40500000
    beq a0, t6, L281
    li a0, 0x119
    ret
L281:
    li t6, 0x6543210f
    beq a3, t6, L282
    li a0, 0x11a
    ret
L282:
    li t6, 0x0
    beq a6, t6, L283
    li a0, 0x11b
    ret
L283:
    li t6, 0x7f
    beq a7, t6, L284
    li a0, 0x11c
    ret
L284:
    li t0, 0x64
    li t1, 0x65
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 0, 0x35, a0, a1, a2
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L285
    li a0, 0x11d
    ret
L285:
    li t0, 0x64
    li t1, 0x65
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x35, a0, a1, a2
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L286
    li a0, 0x11e
    ret
L286:
    li t0, 0x64
    li t1, 0x65
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x35, a0, a1, a2
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L287
    li a0, 0x11f
    ret
L287:
    li t0, 0x64
    li t1, 0x65
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    .insn r 0x0b, 0, 0x35, a0, a1, a2
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L288
    li a0, 0x120
    ret
L288:
    li t0, 0x64
    li t1, 0x65
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 0, 0x3e, a0, a1, a2
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x3
    beq s4, t6, L289
    li a0, 0x121
    ret
L289:
    li t0, 0x64
    li t1, 0x65
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 0, 0x3d, a0, a1, a2
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L290
    li a0, 0x122
    ret
L290:
    li t0, 0x64
    li t1, 0x65
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 0, 0x2f, a0, a1, a2
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L291
    li a0, 0x123
    ret
L291:
    li t0, 0x64
    li t1, 0x65
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 1, 0x14, a0, a1, a2
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L292
    li a0, 0x124
    ret
L292:
    li t0, 0x64
    li t1, 0x65
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 2, 0x28, a0, a1, x0
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L293
    li a0, 0x125
    ret
L293:
    li t0, 0x64
    li t1, 0x65
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 5, 0x5, a0, x0, x0
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x6
    beq s4, t6, L294
    li a0, 0x126
    ret
L294:
    li t0, 0x64
    li t1, 0x65
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 6, 0x0, x0, t0, x0
    .insn r 0x0b, 5, 0x3, a0, x0, x0
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x3
    beq s4, t6, L295
    li a0, 0x127
    ret
L295:
    li t0, 0x64
    li t1, 0x65
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 6, 0x0, x0, t0, x0
    .insn r 0x0b, 1, 0x4, a0, a1, a2
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x3
    beq s4, t6, L296
    li a0, 0x128
    ret
L296:
    li t0, 0x64
    li t1, 0x65
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 6, 0x0, x0, t0, x0
    addi x28, x28, 1
    .insn r 0x0b, 5, 0x3, a0, x0, x0
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x4
    beq s4, t6, L297
    li a0, 0x129
    ret
L297:
    li t0, 0x64
    li t1, 0x65
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 6, 0x0, x0, t0, x0
    addi x28, x28, 1
    .insn r 0x0b, 1, 0x4, a0, a1, a2
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x4
    beq s4, t6, L298
    li a0, 0x12a
    ret
L298:
    li t0, 0x64
    li t1, 0x65
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 3, 0, a0, a1, a2
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x3
    beq s4, t6, L299
    li a0, 0x12b
    ret
L299:
    li t0, 0x64
    li t1, 0x65
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li a0, 0x0
    li t5, 0x10000008
    lw s2, 0(t5)
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    .insn r 0x0b, 6, 0x5, x0, t1, x0
    lw s3, 0(t5)
    sub s4, s3, s2
    li t6, 0x3
    beq s4, t6, L300
    li a0, 0x12c
    ret
L300:
    .insn r 0x0b, 5, 0x5, a4, x0, x0
    li t6, 0x65
    beq a4, t6, L301
    li a0, 0x12d
    ret
L301:
    li a3, 0x2222
    li a0, 0x1111
    li a1, 0x23456789
    li a2, 0x1357bdf2
    li t0, 0x4d
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    beq x0, x0, L302
    .insn r 0x0b, 0, 0x2d, a0, a1, a2
    li a3, 0x3e7
    .word 0x0000007F
    .word 0x0000F00B
L302:
    .insn r 0x0b, 5, 0x5, a4, x0, x0
    li t6, 0x4d
    beq a4, t6, L303
    li a0, 0x12e
    ret
L303:
    li t6, 0x1111
    beq a0, t6, L304
    li a0, 0x12f
    ret
L304:
    li t6, 0x2222
    beq a3, t6, L305
    li a0, 0x130
    ret
L305:
    li t0, 0x4d
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    addi x28, x28, 1
    beq x0, x0, L306
    .insn r 0x0b, 0, 0x2d, a0, a1, a2
    li a3, 0x3e7
    .word 0x0000007F
    .word 0x0000F00B
L306:
    .insn r 0x0b, 5, 0x5, a4, x0, x0
    li t6, 0x4d
    beq a4, t6, L307
    li a0, 0x131
    ret
L307:
    li t6, 0x1111
    beq a0, t6, L308
    li a0, 0x132
    ret
L308:
    li t6, 0x2222
    beq a3, t6, L309
    li a0, 0x133
    ret
L309:
    li t0, 0x4d
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    jal x0, L310
    .insn r 0x0b, 0, 0x2d, a0, a1, a2
    li a3, 0x3e7
L310:
    li t6, 0x1111
    beq a0, t6, L311
    li a0, 0x134
    ret
L311:
    li t6, 0x2222
    beq a3, t6, L312
    li a0, 0x135
    ret
L312:
    la t3, L313
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    jalr x0, 0(t3)
    .insn r 0x0b, 0, 0x2d, a0, a1, a2
    li a3, 0x3e7
L313:
    li t6, 0x1111
    beq a0, t6, L314
    li a0, 0x136
    ret
L314:
    li t6, 0x2222
    beq a3, t6, L315
    li a0, 0x137
    ret
L315:
    li a0, 0x3f800000
    li t0, 0x5a
    .insn r 0x0b, 6, 0x5, x0, t0, x0
    beq a0, a1, L316
    .insn r 0x0b, 0, 0x2d, a0, a1, a2
L316:
    li t6, 0x3f800000
    beq a0, t6, L317
    li a0, 0x138
    ret
L317:
    li a0, 0x1111
    li t0, 0x37
    .insn r 0x0b, 6, 0x4, x0, t0, x0
    addi x28, x28, 1
    addi x28, x28, 1
    addi x28, x28, 1
    bne a0, x0, L318
    .insn r 0x0b, 6, 0x4, x0, a0, x0
    .insn r 0x0b, 0, 0x24, a0, a1, a2
    .insn r 0x0b, 2, 0x20, a0, a1, x0
L318:
    .insn r 0x0b, 5, 0x4, a4, x0, x0
    li t6, 0x37
    beq a4, t6, L319
    li a0, 0x139
    ret
L319:
    li t6, 0x1111
    beq a0, t6, L320
    li a0, 0x13a
    ret
L320:
    beq x0, x0, L321
    .word 0x0000F00B
    .word 0x0000F00B
L321:
    addi x28, x28, 1
    addi x28, x28, 1
    li a0, 0x0
    addi sp, sp, 64
    ret
