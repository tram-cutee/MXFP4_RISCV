#!/usr/bin/env python3
# Sinh chuong trinh assembly tu kiem cho Phase 3: p3_func.S (lenh hop le + hazard) va p3_illegal.S (encoding illegal).
# Gia tri mong doi lay tu golden model (mx/golden/mxfp4.py) va tu vector golden (mx/vectors/*.hex).
# Chuong trinh tra ve 0 trong a0 neu dung; sai thi tra ve ma so lenh CHK bi sai (xem p3_func.map).
import os, sys, random
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..', 'golden'))
import mxfp4 as m

VEC = os.path.join(HERE, '..', 'vectors')
rng = random.Random(20261215)

def load_hex(name):
    w = [int(l, 16) for l in open(os.path.join(VEC, name)) if not l.startswith('//') and l.strip()]
    return w[0], w[1:]

# ---------------------------------------------------------------- bo phat asm
class Prog:
    def __init__(self):
        self.L = []; self.chk_id = 0; self.map = []; self.lab = 0; self.scale = [127] * 8
    def a(self, s):  self.L.append('    ' + s)
    def raw(self, s): self.L.append(s)
    def label(self):
        self.lab += 1; return 'L%d' % self.lab
    def li(self, r, v): self.a('li %s, %#x' % (r, v & 0xFFFFFFFF))
    def nop(self, n=1):
        for _ in range(n): self.a('addi x28, x28, 1')       # lenh doc lap (t3), dung de tao khoang cach
    # --- lenh MX (.insn r opcode, funct3, funct7, rd, rs1, rs2)
    def dot(self, rd, rs1, rs2, ia, ib):   self.a('.insn r 0x0b, 0, %#x, %s, %s, %s' % ((ib << 3) | ia, rd, rs1, rs2))
    def cvtmx(self, rd, rs1, rs2, s, p):   self.a('.insn r 0x0b, 1, %#x, %s, %s, %s' % ((s << 2) | p, rd, rs1, rs2))
    def cvtf32(self, rd, rs1, s, e, rs2='x0'): self.a('.insn r 0x0b, 2, %#x, %s, %s, %s' % ((s << 3) | e, rd, rs1, rs2))
    def amax(self, rd, rs1, rs2):          self.a('.insn r 0x0b, 3, 0, %s, %s, %s' % (rd, rs1, rs2))
    def sscale(self, rs1, s, rd='x0', rs2='x0'): self.a('.insn r 0x0b, 4, %#x, %s, %s, %s' % (s, rd, rs1, rs2))
    def sget(self, rd, s, rs1='x0', rs2='x0'):   self.a('.insn r 0x0b, 5, %#x, %s, %s, %s' % (s, rd, rs1, rs2))
    def sset(self, rs1, s, rd='x0', rs2='x0'):   self.a('.insn r 0x0b, 6, %#x, %s, %s, %s' % (s, rd, rs1, rs2))
    # --- kiem tra: sai thi ret voi a0 = id
    def chk(self, r, exp, what=''):
        self.chk_id += 1
        self.map.append('%d: %s (exp %#x)' % (self.chk_id, what, exp & 0xFFFFFFFF))
        self.li('t6', exp)
        l = self.label()
        self.a('beq %s, t6, %s' % (r, l)); self.li('a0', self.chk_id); self.a('ret'); self.raw(l + ':')
    def cycles_begin(self):
        self.li('t5', 0x10000008); self.a('lw s2, 0(t5)')
    def cycles_end(self, expected, what):
        self.a('lw s3, 0(t5)'); self.a('sub s4, s3, s2'); self.chk('s4', expected, 'chu ky: ' + what)

def sset_model(p, idx, v):  p.scale[idx] = v & 0xFF

# ---------------------------------------------------------------- chuong trinh chuc nang
def build_func():
    p = Prog()
    p.raw('    .text'); p.raw('    .globl main'); p.raw('main:')
    p.a('addi sp, sp, -64')
    for i in range(8):                                    # gia tri reset cua scale file = 127
        p.sget('a0', i); p.chk('a0', 127, 'scale[%d] sau reset' % i)

    # ===== 1. chuc nang qua CPU: mau tu vector golden, scale duoc nap bang mx.sset ngay truoc lenh (khong nop, phu thuoc scoreboard)
    n, v = load_hex('dot.hex')
    idxs = sorted(set(list(range(0, n - 300, 190)) + list(range(n - 302, n, 9))))
    for k in idxs:
        acc, A, B, ctl, e = v[5 * k:5 * k + 5]; sa, sb = ctl & 0xFF, (ctl >> 8) & 0xFF
        ia = rng.randrange(8); ib = ia if (sa == sb and rng.random() < 0.3) else (ia + 1 + rng.randrange(7)) % 8
        p.li('a0', acc); p.li('a1', A); p.li('a2', B); p.li('t0', sa); p.li('t1', sb)
        p.sset('t0', ia); sset_model(p, ia, sa); p.sset('t1', ib); sset_model(p, ib, sb)
        p.dot('a0', 'a1', 'a2', ia, ib)
        p.chk('a0', e, 'mx.dot vec %d' % k)
    n, v = load_hex('cvt_mx.hex')
    for k in list(range(0, n, 83)):
        rd, x0, x1, ctl, e = v[5 * k:5 * k + 5]; s, pp = ctl & 0xFF, (ctl >> 8) & 3
        i = rng.randrange(8)
        p.li('a0', rd); p.li('a1', x0); p.li('a2', x1); p.li('t0', s)
        p.sset('t0', i); sset_model(p, i, s)
        p.cvtmx('a0', 'a1', 'a2', i, pp)
        p.chk('a0', e, 'mx.cvt.mx vec %d' % k)
    n, v = load_hex('cvt_f32.hex')
    for k in list(range(0, n, 140)):
        w, ctl, e = v[3 * k:3 * k + 3]; s, ee = ctl & 0xFF, (ctl >> 8) & 7
        i = rng.randrange(8)
        p.li('a1', w); p.li('t0', s); p.sset('t0', i); sset_model(p, i, s)
        p.cvtf32('a0', 'a1', i, ee)
        p.chk('a0', e, 'mx.cvt.f32 vec %d' % k)
    n, v = load_hex('amax.hex')
    for k in list(range(0, n, 45)):
        rd, r1, r2, e = v[4 * k:4 * k + 4]
        p.li('a0', rd); p.li('a1', r1); p.li('a2', r2); p.amax('a0', 'a1', 'a2')
        p.chk('a0', e, 'mx.amax vec %d' % k)
    n, v = load_hex('sscale.hex')
    for k in range(0, n, 5):
        r1, e = v[2 * k:2 * k + 2]; i = k % 8
        p.li('t0', r1); p.sscale('t0', i); sset_model(p, i, e)
        p.sget('a0', i); p.chk('a0', e, 'mx.sscale then mx.sget, E=%d' % (r1 & 0xFF))

    # dua scale 6, 7 ve 127 de cac test hazard dung chung
    p.li('t0', 127); p.sset('t0', 6); p.sset('t0', 7); p.scale[6] = p.scale[7] = 127

    # ===== 2. hazard du lieu GPR
    A1, B1, A2, B2 = 0x23456789, 0x1357BDF2, 0x6543210F, 0x7E5A3C19
    ACC = 0x3F800000
    r1 = m.dot(ACC, A1, B1, 127, 127); r2 = m.dot(r1, A2, B2, 127, 127)
    for d in (1, 2, 3):                                   # acc (rd) phu thuoc ket qua MX truoc, khoang cach d
        p.li('a1', A1); p.li('a2', B1); p.li('a3', A2); p.li('a4', B2); p.li('a0', ACC)
        p.dot('a0', 'a1', 'a2', 6, 7); p.nop(d - 1); p.dot('a0', 'a3', 'a4', 6, 7)
        p.chk('a0', r2, 'acc chain d=%d' % d)
    cw = 0x0000C3A5
    for e_ in (0, 3, 7):
        f = m.cvt_f32(cw, e_, 127)
        for d in (1, 2, 3):                               # ket qua MX -> rs1 / rs2 cua mx.dot
            p.li('a5', cw); p.li('a2', B1); p.li('a0', ACC)
            p.cvtf32('a1', 'a5', 6, e_); p.nop(d - 1); p.dot('a0', 'a1', 'a2', 6, 7)
            p.chk('a0', m.dot(ACC, f, B1, 127, 127), 'cvt.f32 -> rs1 of dot, e=%d d=%d' % (e_, d))
            p.li('a5', cw); p.li('a2', A1); p.li('a0', ACC)
            p.cvtf32('a1', 'a5', 6, e_); p.nop(d - 1); p.dot('a0', 'a2', 'a1', 6, 7)
            p.chk('a0', m.dot(ACC, A1, f, 127, 127), 'cvt.f32 -> rs2 of dot, e=%d d=%d' % (e_, d))
    for d in (1, 2, 3):                                   # ALU -> acc: forward tu M (d=1), W (d=2), regfile (d=3)
        p.li('a1', A1); p.li('a2', B1)
        p.a('lui a0, 0x3f800'); p.nop(d - 1); p.dot('a0', 'a1', 'a2', 6, 7)
        p.chk('a0', m.dot(0x3F800000, A1, B1, 127, 127), 'ALU -> acc d=%d' % d)
    p.li('a1', A1); p.li('a2', B1)                        # uu tien M tren W: hai ghi lien tiep cung rd
    p.a('lui a0, 0x3f800'); p.a('lui a0, 0x40000'); p.dot('a0', 'a1', 'a2', 6, 7)
    p.chk('a0', m.dot(0x40000000, A1, B1, 127, 127), 'ALU M-over-W priority for acc')
    p.a('sw a0, 8(sp)')
    for what in ('acc', 'rs1', 'rs2'):
        p.li('t4', 0x3F800000 if what == 'acc' else A1)   # lw -> MX (load-use) cho tung toan hang
        p.a('sw t4, 12(sp)'); p.li('a1', A1); p.li('a2', B1); p.li('a0', 0x3F800000); p.li('a3', 0)
        dst = {'acc': 'a0', 'rs1': 'a1', 'rs2': 'a2'}[what]
        p.a('lw %s, 12(sp)' % dst)
        if what == 'acc':  p.dot('a0', 'a1', 'a2', 6, 7); exp = m.dot(0x3F800000, A1, B1, 127, 127)
        if what == 'rs1':  p.dot('a3', 'a1', 'a2', 6, 7); exp = m.dot(0, A1, B1, 127, 127)
        if what == 'rs2':  p.dot('a3', 'a1', 'a2', 6, 7); exp = m.dot(0, A1, A1, 127, 127)       # rs2 duoc nap tu lw = A1
        p.chk('a0' if what == 'acc' else 'a3', exp, 'lw -> %s of dot, d=1' % what)
    # ket qua MX -> store / ALU
    p.li('a5', cw); p.cvtf32('a0', 'a5', 6, 3); p.a('sw a0, 16(sp)'); p.a('lw a3, 16(sp)')
    p.chk('a3', m.cvt_f32(cw, 3, 127), 'cvt.f32 -> sw -> lw')
    for d in (1, 2):
        p.sget('a0', 6); p.nop(d - 1); p.a('add a3, a0, a0'); p.chk('a3', 254, 'sget -> add d=%d' % d)
    # WAW: lenh MX ghi a0 roi lenh ALU ghi a0 -> lenh sau thang
    p.sget('a0', 6); p.a('addi a0, x0, 7'); p.chk('a0', 7, 'WAW sget then addi')
    # amax -> sscale -> sget
    for r1v, r2v, rdv in ((0x40490FDB, 0x3F800000, 5), (0x7F7FFFFF, 0xC0000000, 0xF0), (0x00000001, 0x80000000, 0)):
        am = m.amax(rdv, r1v, r2v); p.li('a0', rdv); p.li('a1', r1v); p.li('a2', r2v)
        p.amax('a0', 'a1', 'a2'); p.sscale('a0', 3); sset_model(p, 3, m.sscale(am)); p.sget('a4', 3)
        p.chk('a4', m.sscale(am), 'amax -> sscale -> sget (amax=%d)' % am)
    # rd = x0 khong anh huong gi
    p.li('a1', A1); p.li('a2', B1); p.li('a0', 0x1234)
    p.dot('x0', 'a1', 'a2', 6, 7); p.sget('x0', 6); p.cvtf32('x0', 'a1', 6, 0); p.a('add a3, x0, x0'); p.chk('a3', 0, 'x0 con 0')
    # truong bo qua (rd, rs2 cua sscale/sset; rs1, rs2 cua sget) mang gia tri bat ky khong lam ghi GPR
    p.li('a5', 0x1234); p.li('a6', 0x5678); p.li('t0', 100)
    p.sscale('t0', 2, rd='a5', rs2='a6'); sset_model(p, 2, m.sscale(100))
    p.sset('t0', 4, rd='a5', rs2='a6'); sset_model(p, 4, 100)
    p.chk('a5', 0x1234, 'sscale/sset khong ghi rd'); p.chk('a6', 0x5678, 'rs2 bo qua khong bi ghi')
    p.sget('a4', 2, rs1='a5', rs2='a6'); p.chk('a4', m.sscale(100), 'sget voi rs1/rs2 tuy y')
    p.sget('a4', 4); p.chk('a4', 100, 'sset 100')
    # cac lenh MX doc lap lien tiep, rd khac nhau
    p.li('a1', A1); p.li('a2', B1); p.li('a0', ACC); p.li('a3', A2); p.li('a4', B2); p.li('a5', cw)
    p.dot('a0', 'a1', 'a2', 6, 7); p.dot('a3', 'a3', 'a4', 6, 7); p.cvtf32('a6', 'a5', 6, 5); p.sget('a7', 6)
    p.chk('a0', m.dot(ACC, A1, B1, 127, 127), 'indep 1'); p.chk('a3', m.dot(A2, A2, B2, 127, 127), 'indep 2 (rd=rs1)')
    p.chk('a6', m.cvt_f32(cw, 5, 127), 'indep 3'); p.chk('a7', 127, 'indep 4')

    # ===== 3. do so chu ky cua scoreboard (3/2/1 khi cung chi so, 0 khi khac chi so)
    def measure(build, expected, what):
        p.li('t0', 100); p.li('t1', 101); p.li('a1', A1); p.li('a2', B1); p.li('a0', 0)
        p.cycles_begin(); n0 = len(p.L); build(); p.cycles_end(expected, what)
    for d, stall in ((1, 3), (2, 2), (3, 1), (4, 0)):
        def b(d=d):
            p.sset('t0', 5); p.nop(d - 1); p.dot('a0', 'a1', 'a2', 5, 6)
        measure(b, (1 + d) + 1 + stall, 'sset -> dot cung chi so, d=%d (stall %d)' % (d, stall)); p.scale[5] = 100
    def b2(): p.sset('t0', 5); p.dot('a0', 'a1', 'a2', 6, 7)
    measure(b2, 2 + 1 + 0, 'sset -> dot khac chi so (0 stall)')
    def b3(): p.sset('t0', 5); p.dot('a0', 'a1', 'a2', 5, 7)
    measure(b3, 2 + 1 + 3, 'dot: chi Sa pending (stall 3)')
    def b4(): p.sset('t0', 5); p.dot('a0', 'a1', 'a2', 7, 5)
    measure(b4, 2 + 1 + 3, 'dot: chi Sb pending (stall 3)')
    for nm, bf in (('cvt.mx', lambda: p.cvtmx('a0', 'a1', 'a2', 5, 0)), ('cvt.f32', lambda: p.cvtf32('a0', 'a1', 5, 0)),
                   ('sget', lambda: p.sget('a0', 5))):
        def b5(bf=bf): p.sset('t0', 5); bf()
        measure(b5, 2 + 1 + 3, '%s doc scale pending (stall 3)' % nm)
    for d in (1, 2):                                       # truong funct7[5:3] cua reader khong phai chi so B: khong duoc gay stall
        def b8(d=d): p.sset('t0', 0); p.nop(d - 1); p.sget('a0', 3)
        measure(b8, (1 + d) + 1 + 0, 'sget idx 3 khi sset idx 0 dang pending, d=%d (0 stall)' % d)
        def b9(d=d): p.sset('t0', 0); p.nop(d - 1); p.cvtmx('a0', 'a1', 'a2', 1, 0)
        measure(b9, (1 + d) + 1 + 0, 'cvt.mx s=1 khi sset idx 0 dang pending, d=%d (0 stall)' % d)
    def b6(): p.sset('t0', 5); p.amax('a0', 'a1', 'a2')
    measure(b6, 2 + 1 + 0, 'amax khong doc scale (0 stall)')
    def b7(): p.sset('t0', 5); p.sset('t1', 5)
    measure(b7, 2 + 1 + 0, 'sset -> sset cung chi so (WAW, 0 stall)')
    p.sget('a4', 5); p.chk('a4', 101, 'WAW: lenh sset sau thang')

    # ===== 4. branch/jump va scoreboard
    p.li('a3', 0x2222); p.li('a0', 0x1111); p.li('a1', A1); p.li('a2', B1); p.li('t0', 77)
    for nm, gap in (('writer o M', 0), ('writer o W', 1)):
        L = p.label()
        p.sset('t0', 5); p.nop(gap); p.a('beq x0, x0, %s' % L)
        p.dot('a0', 'a1', 'a2', 5, 5); p.li('a3', 999); p.a('.word 0x0000007F'); p.a('.word 0x0000F00B'); p.raw(L + ':')
        p.sget('a4', 5); p.chk('a4', 77, 'branch taken khi %s: sset da ghi' % nm)
        p.chk('a0', 0x1111, 'branch taken khi %s: dot nhanh sai khong chay' % nm); p.chk('a3', 0x2222, 'nhanh sai: lenh sau dot khong chay')
        p.li('t0', 77)
    L = p.label()
    p.sset('t0', 5); p.a('jal x0, %s' % L); p.dot('a0', 'a1', 'a2', 5, 5); p.li('a3', 999); p.raw(L + ':')
    p.chk('a0', 0x1111, 'jal khi writer o M: dot nhanh sai khong chay'); p.chk('a3', 0x2222, 'jal: lenh sau khong chay')
    L = p.label()
    p.a('la t3, %s' % L); p.sset('t0', 5); p.a('jalr x0, 0(t3)'); p.dot('a0', 'a1', 'a2', 5, 5); p.li('a3', 999); p.raw(L + ':')
    p.chk('a0', 0x1111, 'jalr khi writer o M: dot nhanh sai khong chay'); p.chk('a3', 0x2222, 'jalr: lenh sau khong chay')
    # branch KHONG taken: stall van phai xay ra va ket qua dung
    p.li('a0', ACC); p.li('t0', 90); L = p.label()
    p.sset('t0', 5); p.a('beq a0, a1, %s' % L); p.dot('a0', 'a1', 'a2', 5, 5); p.raw(L + ':')
    p.chk('a0', m.dot(ACC, A1, B1, 90, 90), 'branch khong taken: dot van doi scale')
    # branch taken bo qua MX (khong scoreboard): lenh MX trong bong branch khong co tac dung
    p.li('a0', 0x1111); p.li('t0', 55); p.sset('t0', 4); L = p.label()
    p.nop(3); p.a('bne a0, x0, %s' % L); p.sset('a0', 4); p.dot('a0', 'a1', 'a2', 4, 4); p.cvtf32('a0', 'a1', 4, 0); p.raw(L + ':')
    p.sget('a4', 4); p.chk('a4', 55, 'sset trong bong branch khong ghi scale'); p.chk('a0', 0x1111, 'MX trong bong branch khong ghi GPR')
    # lenh illegal nam trong bong branch taken khong duoc bat co illegal_seen
    L = p.label()
    p.a('beq x0, x0, %s' % L); p.a('.word 0x0000F00B'); p.a('.word 0x0000F00B'); p.raw(L + ':')
    p.nop(2)

    p.li('a0', 0); p.a('addi sp, sp, 64'); p.a('ret')
    return p

# ---------------------------------------------------------------- chuong trinh illegal
def enc(f7, rs2, rs1, f3, rd, op=0x0B):
    return (f7 << 25) | (rs2 << 20) | (rs1 << 15) | (f3 << 12) | (rd << 7) | op

def build_illegal():
    p = Prog(); ill = []
    p.raw('    .text'); p.raw('    .globl main'); p.raw('main:')
    for f7 in (0, 1, 0x7F, 0x55, 0x2A): ill.append(('f3=111', enc(f7, 12, 11, 7, 10)))
    for f7 in (0x40, 0x7F, 0x41, 0x48, 0x76): ill.append(('dot f7[6]', enc(f7, 12, 11, 0, 10)))
    for f7 in (0x20, 0x40, 0x60, 0x7C, 0x21): ill.append(('cvt.mx f7[6:5]', enc(f7, 12, 11, 1, 10)))
    for f7 in (0x40, 0x7F, 0x41): ill.append(('cvt.f32 f7[6]', enc(f7, 12, 11, 2, 10)))
    for f7 in (1, 2, 4, 8, 0x10, 0x20, 0x40, 0x7F): ill.append(('amax f7!=0', enc(f7, 12, 11, 3, 10)))
    for f3, nm in ((4, 'sscale'), (5, 'sget'), (6, 'sset')):
        for f7 in (0x08, 0x10, 0x20, 0x40, 0x78, 0x7F, 0x0F): ill.append((nm + ' f7[6:3]', enc(f7, 12, 11, f3, 10)))
    p.a('addi sp, sp, -16')
    p.li('a0', 0x0A0A0A0A); p.li('a1', 0x0B0B0B0B); p.li('a2', 0x0C0C0C0C); p.li('t0', 33)
    for i in range(8): p.sset('t0', i)             # scale = 33 de nhan ra neu bi ghi de
    for k, (nm, w) in enumerate(ill):
        p.a('.word %#010x    # %s' % (w, nm))
        if k % 7 == 6: p.nop(1)
        if k % 11 == 10: p.sget('a5', k % 8)       # lenh hop le xen giua van chay dung
    for k in range(3):                                     # illegal o E, lenh sau bi scoreboard stall -> bubble khong duoc dem them
        p.sset('t0', 2); ill.append(('illegal truoc bubble', enc(0x7F, 12, 11, 7, 10))); p.a('.word %#010x    # illegal truoc bubble' % ill[-1][1])
        p.dot('a5', 'a1', 'a2', 2, 2)
    for i in range(8):
        p.sget('a4', i); p.chk('a4', 33, 'illegal khong ghi scale[%d]' % i)
    p.chk('a0', 0x0A0A0A0A, 'illegal khong ghi rd (a0)'); p.chk('a1', 0x0B0B0B0B, 'a1'); p.chk('a2', 0x0C0C0C0C, 'a2')
    p.li('a0', 0); p.a('addi sp, sp, 16'); p.a('ret')
    return p, len(ill)

if __name__ == '__main__':
    p, = (build_func(),)
    open(os.path.join(HERE, 'p3_func.S'), 'w').write('\n'.join(p.L) + '\n')
    open(os.path.join(HERE, 'p3_func.map'), 'w').write('\n'.join(p.map) + '\n')
    q, nill = build_illegal()
    open(os.path.join(HERE, 'p3_illegal.S'), 'w').write('\n'.join(q.L) + '\n')
    open(os.path.join(HERE, 'p3_illegal.map'), 'w').write('\n'.join(q.map) + '\n')
    open(os.path.join(HERE, 'p3_illegal.count'), 'w').write('%d\n' % nill)
    print('p3_func: %d dong, %d CHK; p3_illegal: %d dong, %d CHK, %d lenh illegal' % (len(p.L), p.chk_id, len(q.L), q.chk_id, nill))
