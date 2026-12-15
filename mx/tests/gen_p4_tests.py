#!/usr/bin/env python3
# Sinh chuong trinh tu kiem Phase 4: p4_func.S (mx.lds / mx.sts, hazard scale voi load/store) va p4_illegal.S (encoding illegal cua opcode 0x2B).
import os, sys
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import gen_p3_tests as g3
m = g3.m

class P4(g3.Prog):
    def lds(self, s, base, imm=0): self.a('.insn i 0x2b, 4, x%d, %s, %d' % (s, base, imm))
    def sts(self, s, base, imm=0): self.a('.insn s 0x2b, 0, x%d, %d(%s)' % (s, imm, base))
    def measure(self, build, expected, what):
        self.li('a1', A1); self.li('a2', B1); self.li('a0', 0)
        self.cycles_begin(); build(); self.cycles_end(expected, what)
    def lbu_chk(self, off, exp, what, reg='a0'):
        self.a('lbu %s, %d(a6)' % (reg, off)); self.chk(reg, exp, what)

A1, B1 = 0x23456789, 0x1357BDF2
ACC = 0x3F800000

def build_func():
    p = P4()
    p.raw('    .text'); p.raw('    .globl main'); p.raw('main:')
    p.a('addi sp, sp, -128'); p.a('mv a6, sp'); p.a('mv s5, sp'); p.a('mv s6, ra')
    for k in range(0, 128, 4): p.a('sw x0, %d(a6)' % k)
    for i in range(8): p.li('t0', 33); p.sset('t0', i)          # scale = 33: de thay lds/sts co ghi nham

    # ===== 1. mx.lds: dung byte lane, zero-extend, imm am, gia tri bien
    p.li('t4', 0x44332211); p.a('sw t4, 0(a6)'); p.li('t4', 0x88776655); p.a('sw t4, 4(a6)')
    exp = [0x11, 0x22, 0x33, 0x44, 0x55, 0x66, 0x77, 0x88]
    for off in range(8):
        s = (off * 3 + 1) % 8
        p.lds(s, 'a6', off); p.sget('a0', s); p.chk('a0', exp[off], 'lds byte lane off=%d s=%d' % (off, s))
    p.a('addi a7, a6, 8'); p.lds(4, 'a7', -5); p.sget('a0', 4); p.chk('a0', 0x44, 'lds imm am (-5)')
    for k, v in enumerate((0x80, 0xFF, 0x00, 0x7F)):
        p.li('t4', v); p.a('sb t4, %d(a6)' % (8 + k))
        p.lds(k + 1, 'a6', 8 + k); p.sget('a0', k + 1); p.chk('a0', v, 'lds zero-extend, byte %#x' % v)

    # ===== 2. mx.sts: dung byte lane, khong ghi de byte ke ben
    for k, v in enumerate((0xA7, 0x01, 0x80, 0xFF)):
        p.li('t4', 0xFFFFFFFF); p.a('sw t4, 16(a6)'); p.li('t0', v); p.sset('t0', 5)
        p.sts(5, 'a6', 16 + k)
        p.a('lw a3, 16(a6)'); p.chk('a3', (0xFFFFFFFF & ~(0xFF << (8 * k))) | (v << (8 * k)), 'sts byte lane %d value %#x' % (k, v))
    # 4 sts lien tiep (chi so khac nhau) vao 4 byte cua mot word
    vals = (0x12, 0x34, 0x56, 0x9A)
    for i, v in enumerate(vals): p.li('t0', v); p.sset('t0', i)
    for i in range(4): p.sts(i, 'a6', 60 + i)
    p.a('lw a3, 60(a6)'); p.chk('a3', 0x9A563412, '4 sts lien tiep')
    for i in range(8): p.li('t0', 33); p.sset('t0', i)

    # ===== 3. lds -> dot voi scale nap tu bo nho (khong NOP, dua vao scoreboard)
    p.li('t4', 124); p.a('sb t4, 40(a6)'); p.li('t4', 130); p.a('sb t4, 41(a6)')
    p.li('a1', A1); p.li('a2', B1); p.li('a0', ACC)
    p.lds(1, 'a6', 40); p.lds(2, 'a6', 41); p.dot('a0', 'a1', 'a2', 1, 2)
    p.chk('a0', m.dot(ACC, A1, B1, 124, 130), 'lds, lds, dot khong NOP')
    p.li('a1', A1); p.li('a2', B1); p.li('a0', ACC)
    p.lds(1, 'a6', 41); p.cvtf32('a0', 'a1', 1, 3); p.chk('a0', m.cvt_f32(A1, 3, 130), 'lds -> cvt.f32')
    p.a('sub t6, sp, s5'); p.chk('t6', 0, 'sp khong bi lds s=2 ghi'); p.a('sub t6, ra, s6'); p.chk('t6', 0, 'ra khong bi lds s=1 ghi')

    # ===== 4. do chu ky scoreboard voi lds / sts
    p.li('t4', 100); p.a('sb t4, 32(a6)')
    for d, stall in ((1, 3), (2, 2), (3, 1), (4, 0)):
        def b(d=d): p.lds(5, 'a6', 32); p.nop(d - 1); p.dot('a0', 'a1', 'a2', 5, 6)
        p.measure(b, (1 + d) + 1 + stall, 'lds -> dot cung chi so, d=%d (stall %d)' % (d, stall))
    def b1(): p.lds(5, 'a6', 32); p.dot('a0', 'a1', 'a2', 6, 7)
    p.measure(b1, 2 + 1 + 0, 'lds -> dot khac chi so (0 stall)')
    def b2(): p.lds(5, 'a6', 32); p.sts(5, 'a6', 24)
    p.measure(b2, 2 + 1 + 3, 'lds -> sts cung chi so (sts la reader, stall 3)')
    p.lbu_chk(24, 100, 'sts sau lds: gia tri dung')
    def b3(): p.lds(5, 'a6', 32); p.sts(6, 'a6', 25)
    p.measure(b3, 2 + 1 + 0, 'lds -> sts khac chi so (0 stall)')
    def b4(): p.sts(5, 'a6', 26); p.sts(5, 'a6', 27)
    p.measure(b4, 2 + 1 + 0, 'sts -> sts (khong ghi scale, 0 stall)')
    def b5(): p.lds(5, 'a6', 32); p.lds(5, 'a6', 32)
    p.measure(b5, 2 + 1 + 0, 'lds -> lds cung chi so (WAW, 0 stall)')
    def b6(): p.lds(5, 'a6', 32); p.sts(5, 'a6', 28)
    p.li('t0', 61); p.sset('t0', 5)
    p.measure(b6, 2 + 1 + 3, 'lds sau sset')
    # lds khong ghi GPR va ResultSrc = 00: lenh sau doc thanh ghi trung chi so scale (rd field) KHONG bi stall
    for sidx, reg in ((5, 't0'), (6, 't1'), (7, 't2'), (3, 'gp')):
        def b7(sidx=sidx, reg=reg): p.lds(sidx, 'a6', 32); p.a('add a3, %s, %s' % (reg, reg))
        p.measure(b7, 2 + 1 + 0, 'lds s=%d -> lenh doc x%d: 0 stall' % (sidx, sidx))
    p.li('t0', 90); p.sscale('t0', 4); p.sts(4, 'a6', 29)
    p.lbu_chk(29, m.sscale(90), 'sscale -> sts cung chi so: gia tri dung')
    p.li('t0', 77); p.sset('t0', 3); p.sts(3, 'a6', 30)
    p.lbu_chk(30, 77, 'sset -> sts khong NOP')

    # ===== 5. sts truoc load: thu tu bo nho dung
    p.li('t0', 201); p.sset('t0', 1)
    p.sts(1, 'a6', 64); p.a('lbu a0, 64(a6)'); p.chk('a0', 201, 'sts -> lbu ngay sau')
    p.sts(1, 'a6', 68); p.a('lw a0, 68(a6)'); p.chk('a0', 201, 'sts -> lw ngay sau (word 0)')

    # ===== 6. thanh ghi nen rs1 cua lds/sts: ALU -> rs1 (d=1,2,3), lw -> rs1 (load-use)
    p.li('t4', 0x5A); p.a('sb t4, 4(a6)'); p.li('t4', 0x6B); p.a('sb t4, 5(a6)')
    for d in (1, 2, 3):
        p.a('addi a7, a6, 4'); p.nop(d - 1); p.lds(2, 'a7', 1); p.sget('a0', 2); p.chk('a0', 0x6B, 'ALU -> rs1 cua lds, d=%d' % d)
        p.li('t0', 140 + d); p.sset('t0', 6)
        p.a('addi a7, a6, 72'); p.nop(d - 1); p.sts(6, 'a7', d); p.lbu_chk(72 + d, 140 + d, 'ALU -> rs1 cua sts, d=%d' % d)
    p.a('sw a6, 56(a6)'); p.a('lw a7, 56(a6)'); p.lds(3, 'a7', 4); p.sget('a0', 3); p.chk('a0', 0x5A, 'lw -> rs1 cua lds (load-use)')
    p.li('t0', 150); p.sset('t0', 6)
    p.a('lw a7, 56(a6)'); p.sts(6, 'a7', 76); p.lbu_chk(76, 150, 'lw -> rs1 cua sts (load-use)')

    # ===== 7. truong rs2 cua sts / rd cua lds trung thanh ghi that: khong duoc anh huong du lieu
    p.li('t0', 66); p.sset('t0', 5)
    p.a('addi t0, x0, 0x55'); p.sts(5, 'a6', 80); p.lbu_chk(80, 66, 'sts s=5: du lieu la S[5], khong phai x5 (ALU d=1)')
    p.a('sw t0, 84(a6)')
    p.a('lw t0, 84(a6)'); p.sts(5, 'a6', 81); p.lbu_chk(81, 66, 'sts s=5 ngay sau lw x5 (stall gia, du lieu van dung)')
    p.sget('a0', 5); p.chk('a0', 66, 'scale[5] khong doi')

    # ===== 8. lenh trong bong branch taken khong co tac dung; branch taken khi writer la lds
    p.li('t4', 0x42); p.a('sb t4, 48(a6)'); p.li('t0', 77); p.sset('t0', 3)
    L = p.label()
    p.a('beq x0, x0, %s' % L); p.lds(3, 'a6', 48); p.sts(3, 'a6', 49); p.raw(L + ':')
    p.sget('a4', 3); p.chk('a4', 77, 'lds trong bong branch khong ghi scale'); p.lbu_chk(49, 0, 'sts trong bong branch khong ghi bo nho')
    p.li('t4', 0x21); p.a('sb t4, 52(a6)'); p.li('a3', 0x2222); p.li('a0', 0x1111); p.li('a1', A1); p.li('a2', B1)
    for nm, gap in (('writer o M', 0), ('writer o W', 1)):
        L = p.label()
        p.lds(5, 'a6', 52); p.nop(gap); p.a('beq x0, x0, %s' % L)
        p.dot('a0', 'a1', 'a2', 5, 5); p.li('a3', 999); p.raw(L + ':')
        p.sget('a4', 5); p.chk('a4', 0x21, 'branch taken khi lds %s: scale da ghi' % nm)
        p.chk('a0', 0x1111, 'branch taken khi lds %s: dot nhanh sai khong chay' % nm); p.chk('a3', 0x2222, 'lenh sau dot nhanh sai khong chay')
        p.li('t0', 9); p.sset('t0', 5)
    L = p.label()
    p.a('beq x0, x0, %s' % L); p.a('.word 0x0000F02B'); p.a('.word 0x0000F02B'); p.raw(L + ':')    # illegal 0x2B trong bong branch

    # ===== 9. thu tu ghi scale (WAW) giua lds va sscale/sset
    p.li('t4', 0x37); p.a('sb t4, 33(a6)'); p.li('t0', 200)
    p.lds(6, 'a6', 33); p.sset('t0', 6); p.sget('a0', 6); p.chk('a0', 200, 'lds roi sset: sset thang')
    p.sset('t0', 6); p.lds(6, 'a6', 33); p.sget('a0', 6); p.chk('a0', 0x37, 'sset roi lds: lds thang')
    p.lds(7, 'a6', 4); p.a('lw a3, 8(a6)'); p.chk('a3', 0x7F00FF80, 'lw ngay sau lds khong bi anh huong')

    p.li('a0', 0); p.a('addi sp, sp, 128'); p.a('ret')
    return p

# ---------------------------------------------------------------- illegal 0x2B
def encI(imm, rs1, f3, rd):  return ((imm & 0xFFF) << 20) | (rs1 << 15) | (f3 << 12) | (rd << 7) | 0x2B
def encS(imm, rs2, rs1, f3): return (((imm >> 5) & 0x7F) << 25) | (rs2 << 20) | (rs1 << 15) | (f3 << 12) | ((imm & 0x1F) << 7) | 0x2B

def build_illegal():
    p = P4(); ill = []
    p.raw('    .text'); p.raw('    .globl main'); p.raw('main:')
    p.a('addi sp, sp, -64'); p.a('mv a6, sp')
    for k in range(0, 64, 4): p.li('t4', 0xDEADBEEF); p.a('sw t4, %d(a6)' % k)
    p.li('a0', 0x0A0A0A0A); p.li('a1', 0x0B0B0B0B); p.li('a2', 0x0C0C0C0C)
    for i in range(8): p.li('t0', 33); p.sset('t0', i)
    for rs2 in (8, 16, 24, 31, 10, 12, 9):                    # sts voi bit du tru rs2[4:3] != 0
        for imm in (0, 4, 8): ill.append(('sts rs2[4:3]!=0', encS(imm, rs2, 16, 0)))
    for rd in (8, 16, 24, 31, 10, 11, 9):                      # lds voi bit du tru rd[4:3] != 0 (ke ca rd la thanh ghi that a0/a1)
        for imm in (0, 4): ill.append(('lds rd[4:3]!=0', encI(imm, 16, 4, rd)))
    for f3 in (1, 2, 3, 5, 6, 7):                              # funct3 khong hop le (dang S va dang I)
        for rs2 in (0, 5, 10): ill.append(('f3=%d S-form' % f3, encS(8, rs2, 16, f3)))
        for rd in (0, 3, 10): ill.append(('f3=%d I-form' % f3, encI(4, 16, f3, rd)))
    for k, (nm, w) in enumerate(ill):
        p.a('.word %#010x    # %s' % (w, nm))
        if k % 9 == 8: p.sts(0, 'a6', 48 + (k % 4))            # lenh hop le xen giua, ghi vao vung khong phai sentinel
        if k % 13 == 12: p.nop(1)
    for k in range(0, 16, 4): p.a('lw a3, %d(a6)' % k); p.chk('a3', 0xDEADBEEF, 'illegal khong ghi bo nho word %d' % k)
    for i in range(8): p.sget('a4', i); p.chk('a4', 33, 'illegal khong ghi scale[%d]' % i)
    p.chk('a0', 0x0A0A0A0A, 'a0'); p.chk('a1', 0x0B0B0B0B, 'a1'); p.chk('a2', 0x0C0C0C0C, 'a2')
    p.a('lbu a3, 48(a6)'); p.chk('a3', 33, 'lenh sts hop le xen giua van chay')
    p.li('a0', 0); p.a('addi sp, sp, 64'); p.a('ret')
    return p, len(ill)

if __name__ == '__main__':
    p = build_func()
    open(os.path.join(HERE, 'p4_func.S'), 'w').write('\n'.join(p.L) + '\n')
    open(os.path.join(HERE, 'p4_func.map'), 'w').write('\n'.join(p.map) + '\n')
    q, nill = build_illegal()
    open(os.path.join(HERE, 'p4_illegal.S'), 'w').write('\n'.join(q.L) + '\n')
    open(os.path.join(HERE, 'p4_illegal.map'), 'w').write('\n'.join(q.map) + '\n')
    open(os.path.join(HERE, 'p4_illegal.count'), 'w').write('%d\n' % nill)
    print('p4_func: %d dong, %d CHK; p4_illegal: %d dong, %d CHK, %d lenh illegal' % (len(p.L), p.chk_id, len(q.L), q.chk_id, nill))
