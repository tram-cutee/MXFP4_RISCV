#!/usr/bin/env python3
# Sinh chuong trinh tu kiem Phase 6 (kien truc B, lenh MX ghi GPR di qua X1/X2/X3): p6_hazard.S (cac test co dinh theo
# MXFP4_B_pipeline_schedule.md) va p6_rand_<seed>.S (chuong trinh ngau nhien, mo hinh tham chieu Python tinh trang thai cuoi).
# Gia tri mong doi lay tu golden model. Chuong trinh tra a0 = 0 neu dung, sai thi a0 = so thu tu CHK (xem *.map).
import os, sys, random
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import gen_p3_tests as g3
m = g3.m
M32 = 0xFFFFFFFF

def ex(d, stall):
    """So chu ky do duoc cho cua so [MX, d-1 nop, lenh o khoang cach d, lw doc dem]: (d+1) lenh + 1 (lw) + stall.
    Them 1 neu chinh lenh `lw s3` (lenh ghi GPR o khoang cach d+1) roi vao dung chu ky MX o X1 (xung dot cong ghi): d + stall == 2."""
    return (d + 1) + 1 + stall + (1 if d + stall == 2 else 0)

class P6(g3.Prog):
    def nop(self, n=1):                                    # nop dung rd = x0: khong tao xung dot cong ghi, khong gay hazard
        for _ in range(n): self.a('addi x0, x0, 0')
    def nopw(self, n=1):                                   # nop ghi GPR (t3): dung trong chuong trinh ngau nhien de tao xung dot that
        for _ in range(n): self.a('addi x28, x28, 1')
    def measure(self, build, expected, what, setup=None):
        self.li('a0', ACC); self.li('a1', A1); self.li('a2', B1); self.li('a3', ACC); self.li('t0', 0)
        self.cycles_begin(); build(); self.cycles_end(expected, what)

A1, B1, ACC = 0x23456789, 0x1357BDF2, 0x3F800000
S = 127

def prologue(p):
    p.raw('    .text'); p.raw('    .globl main'); p.raw('main:')
    p.a('addi sp, sp, -128'); p.a('mv a6, sp')
    for k in range(0, 64, 4): p.a('sw x0, %d(a6)' % k)
    p.li('t4', 0x5A5A1234); p.a('sw t4, 8(a6)')
    for i in range(8): p.li('t0', S); p.sset('t0', i)
    p.nop(6)

def epilogue(p):
    p.li('a0', 0); p.a('addi sp, sp, 128'); p.a('ret')

# producer: (ten, ham sinh lenh ghi a0, gia tri a0 mong doi khi a0 ban dau = ACC, a1 = A1, a2 = B1)
PRODS = [
    ('dot',     lambda p: p.dot('a0', 'a1', 'a2', 6, 7),     m.dot(ACC, A1, B1, S, S)),
    ('cvt.f32', lambda p: p.cvtf32('a0', 'a1', 6, 2),        m.cvt_f32(A1, 2, S)),
    ('sget',    lambda p: p.sget('a0', 6),                   S),
    ('amax',    lambda p: p.amax('a0', 'a1', 'a2'),          m.amax(ACC, A1, B1)),
    ('cvt.mx',  lambda p: p.cvtmx('a0', 'a1', 'a2', 6, 1),   m.cvt_mx(ACC, A1, B1, S, 1)),
]

def build_hazard(secs, plist):
    p = P6(); prologue(p)
    stallraw = lambda d: max(0, 5 - d)
    if '1' in secs:
        # ===== 1. RAW: ket qua MX o a0 -> lenh o khoang cach d. stall = 5 - d (d <= 5), d = 6 khong stall
        for pn, pf, pv in plist:
            cons = [
                ('rs1 ALU',   lambda p: p.a('addi t0, a0, 0'),            lambda: p.chk('t0', pv, '%s -> addi rs1' % pn)),
                ('rs2 ALU',   lambda p: p.a('add t0, x0, a0'),            lambda: p.chk('t0', pv, '%s -> add rs2' % pn)),
                ('store',     lambda p: p.a('sw a0, 4(a6)'),              lambda: (p.a('lw t0, 4(a6)'), p.chk('t0', pv, '%s -> sw data' % pn))),
                ('rs1 dot',   lambda p: p.dot('a3', 'a0', 'a2', 6, 7),    lambda: p.chk('a3', m.dot(ACC, pv, B1, S, S), '%s -> dot rs1' % pn)),
                ('rs2 dot',   lambda p: p.dot('a3', 'a1', 'a0', 6, 7),    lambda: p.chk('a3', m.dot(ACC, A1, pv, S, S), '%s -> dot rs2' % pn)),
                ('acc dot',   lambda p: p.dot('a0', 'a1', 'a2', 6, 7),    lambda: p.chk('a0', m.dot(pv, A1, B1, S, S), '%s -> dot acc (rd)' % pn)),
                ('acc amax',  lambda p: p.amax('a0', 'a1', 'a2'),         lambda: p.chk('a0', m.amax(pv, A1, B1), '%s -> amax acc (rd)' % pn)),
                ('acc cvt.mx', lambda p: p.cvtmx('a0', 'a1', 'a2', 6, 3), lambda: p.chk('a0', m.cvt_mx(pv, A1, B1, S, 3), '%s -> cvt.mx acc (rd)' % pn)),
            ]
            for cn, cf, chk in cons:
                for d in range(1, 7):
                    def b(d=d, cf=cf): pf(p); p.nop(d - 1); cf(p)
                    p.measure(b, ex(d, stallraw(d)), 'RAW %s -> %s d=%d (stall %d)' % (pn, cn, d, stallraw(d)))
                    chk()
    if '2' in secs:
        # ===== 2. MX -> MX cung rd nhung lenh sau khong dung rd (cvt.f32, sget): khong stall, lenh sau thang
        for d in (1, 2, 3, 4, 5):
            def b(d=d): p.dot('a0', 'a1', 'a2', 6, 7); p.nop(d - 1); p.sget('a0', 6)
            p.measure(b, ex(d, 0), 'MX -> MX WAW (sget sau dot), d=%d (0 stall)' % d)
            p.nop(8); p.chk('a0', S, 'MX WAW: lenh MX sau thang, d=%d' % d)
    if '3' in secs:
        # ===== 3. chuoi accumulator dai, vs golden
        for kind in ('dot', 'cvt.mx', 'amax'):
            for d in (1, 2, 4):
                p.li('a0', ACC); p.li('a1', A1); p.li('a2', B1); p.li('a3', 0x6543210F)
                acc = ACC
                for k in range(8):
                    if kind == 'dot':
                        p.dot('a0', 'a1' if k % 2 == 0 else 'a3', 'a2', 6, 7); p.nop(d - 1)
                        acc = m.dot(acc, A1 if k % 2 == 0 else 0x6543210F, B1, S, S)
                    elif kind == 'cvt.mx':
                        p.cvtmx('a0', 'a1', 'a3', 6, k % 4); p.nop(d - 1); acc = m.cvt_mx(acc, A1, 0x6543210F, S, k % 4)
                    else:
                        p.amax('a0', 'a1', 'a3'); p.nop(d - 1); acc = m.amax(acc, A1, 0x6543210F)
                p.nop(8); p.chk('a0', acc, 'chuoi 8 %s cung acc, d=%d' % (kind, d))
    if '4' in secs:
        # ===== 4. WAW: MX ghi a0, lenh sau (khong phai MX) ghi cung a0. stall = 4 - d (d <= 3). Lenh sau phai thang.
        p.li('t4', 0x5A5A1234); p.a('sw t4, 8(a6)')
        writers = [('addi', lambda p: p.a('addi a0, x0, 7'), 7), ('lui', lambda p: p.a('lui a0, 0x12345'), 0x12345000),
                   ('lw', lambda p: p.a('lw a0, 8(a6)'), 0x5A5A1234), ('add', lambda p: p.a('add a0, a1, a2'), (A1 + B1) & M32)]
        for pn, pf, pv in plist:
            for wn, wf, wv in writers:
                for d in range(1, 6):
                    def b(d=d): pf(p); p.nop(d - 1); wf(p)
                    p.measure(b, ex(d, max(0, 4 - d)), 'WAW %s -> %s cung a0 d=%d (stall %d)' % (pn, wn, d, max(0, 4 - d)))
                    p.nop(8); p.chk('a0', wv, 'WAW %s -> %s: lenh sau thang, d=%d' % (pn, wn, d))
        # WAW qua jal (ghi link vao a0): kiem tra gia tri thay vi dem chu ky
        for pn, pf, pv in plist:
            for d in (1, 2, 3, 4):
                lab = p.label()
                p.li('a0', ACC); p.li('a1', A1); p.li('a2', B1)
                pf(p); p.nop(d - 1); p.a('jal a0, %s' % lab); p.raw(lab + ':'); p.a('auipc t4, 0'); p.a('sub t4, t4, a0')
                p.nop(8); p.chk('t4', 0, 'WAW %s -> jal a0 (link thang), d=%d' % (pn, d))
    if '5' in secs:
        # ===== 5. xung dot cong ghi W: lenh MX o X1 va lenh sau (rd khac) ghi GPR den W cung chu ky => stall 1 khi d = 3
        wr_other = [('addi', lambda p: p.a('addi t0, x0, 9'), 9), ('lui', lambda p: p.a('lui t0, 0x7'), 0x7000),
                    ('lw', lambda p: p.a('lw t0, 8(a6)'), 0x5A5A1234), ('add', lambda p: p.a('add t0, a1, a2'), (A1 + B1) & M32),
                    ('sget', lambda p: p.sget('t0', 6), S)]
        for pn, pf, pv in plist:
            for wn, wf, wv in wr_other:
                for d in range(1, 6):
                    stall = 1 if (d == 3 and wn != 'sget') else 0
                    def b(d=d): pf(p); p.nop(d - 1); wf(p)
                    p.measure(b, ex(d, stall), 'conflict WB %s, %s rd khac d=%d (stall %d)' % (pn, wn, d, stall))
                    p.nop(8); p.chk('a0', pv, 'conflict WB %s/%s: a0 khong mat, d=%d' % (pn, wn, d)); p.chk('t0', wv, 'conflict WB %s/%s: t0 dung, d=%d' % (pn, wn, d))
        for pn, pf, pv in plist:                              # jal rd khac (co flush): ca hai ket qua phai dung
            for d in (1, 2, 3, 4):
                lab = p.label()
                p.li('a0', ACC); p.li('a1', A1); p.li('a2', B1); p.li('t0', 0)
                pf(p); p.nop(d - 1); p.a('jal t0, %s' % lab); p.raw(lab + ':'); p.a('auipc t4, 0'); p.a('sub t4, t4, t0')
                p.nop(8); p.chk('t4', 0, 'conflict WB %s -> jal t0, d=%d' % (pn, d)); p.chk('a0', pv, 'conflict WB %s/jal: a0, d=%d' % (pn, d))
        # lenh khong ghi GPR (sw, beq khong nhay, ghi x0) o d=3: khong stall
        for pn, pf, pv in plist[:2]:
            for wn, wf in (('sw', lambda p: p.a('sw a1, 12(a6)')), ('beq not taken', lambda p: p.a('beq a1, a2, 1f\n1:')),
                           ('addi x0', lambda p: p.a('addi x0, a1, 5')), ('mx.sset', lambda p: p.sset('a1', 3))):
                def b(): pf(p); p.nop(2); wf(p)
                p.measure(b, 4 + 1 + 0, 'd=3 %s sau %s (0 stall)' % (wn, pn))
                p.nop(8); p.chk('a0', pv, 'd=3 %s: a0 dung' % wn)
        p.li('t0', S); p.sset('t0', 3)
        # hai MX lien tiep rd khac nhau: khong stall, ca hai duoc ghi
        for d in (1, 2, 3):
            def b(d=d): p.dot('a0', 'a1', 'a2', 6, 7); p.nop(d - 1); p.cvtf32('t0', 'a1', 6, 2)
            p.measure(b, ex(d, 0), 'MX, MX rd khac d=%d (0 stall)' % d)
            p.nop(8); p.chk('a0', m.dot(ACC, A1, B1, S, S), 'hai MX: a0, d=%d' % d); p.chk('t0', m.cvt_f32(A1, 2, S), 'hai MX: t0, d=%d' % d)
    if '6' in secs:
        # ===== 6. MX bi stall / flush
        for pn, pf, pv in plist:
            # (a) MX trong bong branch taken (d=1 va d=2) khong co tac dung
            for sh in (1, 2):
                lab = p.label(); p.li('a0', ACC); p.li('a1', A1); p.li('a2', B1); p.li('t0', 1234)
                p.a('beq x0, x0, %s' % lab)
                if sh == 1: pf(p); p.a('addi t0, t0, 1')
                else: p.a('addi t0, t0, 1'); pf(p)
                p.raw(lab + ':'); p.nop(8); p.chk('a0', ACC, 'MX trong bong branch (%s, vi tri %d): khong thuc thi' % (pn, sh)); p.chk('t0', 1234, 'bong branch: addi khong thuc thi')
            # (b) MX ngay truoc branch taken (d=1..3) phai hoan thanh
            for d in (1, 2, 3):
                lab = p.label(); p.li('a0', ACC); p.li('a1', A1); p.li('a2', B1); p.li('t1', 0)
                pf(p); p.nop(d - 1); p.a('beq x0, x0, %s' % lab); p.a('addi t1, t1, 100'); p.a('addi t1, t1, 100'); p.raw(lab + ':')
                p.a('addi t1, t1, 1'); p.nop(8); p.chk('a0', pv, 'MX truoc branch taken d=%d (%s)' % (d, pn)); p.chk('t1', 1, 'branch taken, bong khong thuc thi')
            # (c) lenh phu thuoc MX (dang bi RAW stall) nam trong bong branch taken: stall khong duoc thang flush
            for d in (1, 2):
                lab = p.label(); p.li('a0', ACC); p.li('a1', A1); p.li('a2', B1); p.li('t1', 0); p.li('t0', 77)
                pf(p); p.nop(d - 1); p.a('beq x0, x0, %s' % lab); p.a('addi t0, a0, 1'); p.a('addi t1, t1, 100'); p.raw(lab + ':')
                p.a('addi t1, t1, 1'); p.nop(8); p.chk('a0', pv, 'RAW trong bong branch d=%d (%s): MX hoan thanh' % (d, pn))
                p.chk('t0', 77, 'RAW trong bong branch: lenh bong khong ghi'); p.chk('t1', 1, 'RAW trong bong branch: branch khong bi mat')
            # (d) branch bi stall boi RAW (ngay sau MX), roi nhay: MX hoan thanh, nhanh sai khong chay
            lab = p.label(); p.li('a0', ACC); p.li('a1', A1); p.li('a2', B1); p.li('t1', 0)
            pf(p); p.a('bne a0, a0, %s' % lab); p.a('addi t1, t1, 5'); p.raw(lab + ':'); p.a('addi t1, t1, 1'); p.nop(8)
            p.chk('t1', 6, 'branch phu thuoc MX (bne a0,a0 khong nhay) (%s)' % pn)
            lab = p.label(); p.li('a0', ACC); p.li('a1', A1); p.li('a2', B1); p.li('t1', 0)
            pf(p); p.a('beq a0, a0, %s' % lab); p.a('addi t1, t1, 5'); p.raw(lab + ':'); p.a('addi t1, t1, 1'); p.nop(8)
            p.chk('t1', 1, 'branch phu thuoc MX (beq a0,a0 nhay) (%s)' % pn)
            # (e) load-use stall ngay sau MX va truoc MX
            p.li('t4', 0x1357BDF2); p.a('sw t4, 16(a6)'); p.li('a0', ACC); p.li('a1', A1); p.li('a2', B1)
            pf(p); p.a('lw t2, 16(a6)'); p.a('add t0, t2, x0'); p.nop(8); p.chk('a0', pv, 'load-use xen sau MX (%s): a0' % pn); p.chk('t0', 0x1357BDF2, 'load-use xen sau MX (%s): t0' % pn)
            p.li('a0', ACC); p.li('a1', A1); p.li('a2', B1)
            p.a('lw a2, 16(a6)'); pf(p); p.nop(8); p.chk('a0', pv, 'load-use truoc MX (%s)' % pn)
    if '7' in secs:
        # ===== 7. rd = x0
        for d in (1, 2, 3):
            p.li('a0', ACC); p.li('a1', A1); p.li('a2', B1); p.li('t0', 55)
            p.dot('x0', 'a1', 'a2', 6, 7); p.nop(d - 1); p.a('addi t0, x0, 3'); p.a('add t1, x0, x0'); p.sget('x0', 6); p.cvtf32('x0', 'a1', 6, 1); p.amax('x0', 'a1', 'a2'); p.cvtmx('x0', 'a1', 'a2', 6, 0)
            p.nop(8); p.chk('t0', 3, 'rd=x0: addi t0 khong stall/khong bi mat, d=%d' % d); p.chk('t1', 0, 'x0 van = 0, d=%d' % d)
        def b0(): p.dot('x0', 'a1', 'a2', 6, 7); p.a('addi t0, x0, 3')
        p.measure(b0, 2 + 1 + 0, 'rd=x0: consumer doc x0 khong stall'); p.nop(8)
        def b1(): p.dot('x0', 'a1', 'a2', 6, 7); p.nop(2); p.a('addi t0, x0, 3')
        p.measure(b1, 4 + 1 + 0, 'rd=x0: ghi x0 d=3 khong conflict'); p.nop(8)
    if '8' in secs:
        # ===== 8. lenh scale giu nguyen (xem them p3_func/p4_func): sget/sscale/sset khong bi anh huong boi tag MX
        for d in (1, 2, 3):
            def b(d=d): p.dot('a0', 'a1', 'a2', 6, 7); p.nop(d - 1); p.sscale('a1', 4)
            p.measure(b, ex(d, 0), 'dot -> sscale rs1=a1 khong lien quan, d=%d' % d)
    epilogue(p)
    return p

# ---------------------------------------------------------------- chuong trinh ngau nhien + mo hinh tham chieu
POOL = ['a0', 'a1', 'a2', 'a3', 'a4', 'a5', 't0', 't1', 't2']

def build_random(seed, n_instr=700):
    r = random.Random(seed)
    p = P6(); prologue(p)
    reg = {k: 0 for k in POOL}; reg['x0'] = 0
    scale = [S] * 8
    mem = {0: 0, 4: 0, 8: 0, 12: 0}
    for k in POOL:
        v = r.getrandbits(32); reg[k] = v; p.li(k, v)
    for off in mem:
        v = r.getrandbits(32); mem[off] = v; p.li('t4', v); p.a('sw t4, %d(a6)' % off)
    def rr(include_x0=False):
        return r.choice(POOL + (['x0'] if include_x0 else []))
    def rd_():
        return r.choice(POOL + POOL + ['x0'])
    def setreg(rd, v):
        if rd != 'x0': reg[rd] = v & M32
    def sgn(v): return v - (1 << 32) if v & 0x80000000 else v
    def emit_simple(allow_mx=True):
        k = r.random()
        if k < 0.20:
            rd, a, b = rd_(), rr(True), rr(True); p.a('add %s, %s, %s' % (rd, a, b)); setreg(rd, reg[a] + reg[b])
        elif k < 0.30:
            rd, a = rd_(), rr(True); imm = r.randint(-100, 100); p.a('addi %s, %s, %d' % (rd, a, imm)); setreg(rd, reg[a] + imm)
        elif k < 0.34:
            rd = rd_(); imm = r.getrandbits(20); p.a('lui %s, %#x' % (rd, imm)); setreg(rd, imm << 12)
        elif k < 0.38:
            rd, a, b = rd_(), rr(True), rr(True); p.a('xor %s, %s, %s' % (rd, a, b)); setreg(rd, reg[a] ^ reg[b])
        elif k < 0.46:
            rd = rd_(); off = r.choice(list(mem)); p.a('lw %s, %d(a6)' % (rd, off)); setreg(rd, mem[off])
        elif k < 0.52:
            a = rr(True); off = r.choice(list(mem)); p.a('sw %s, %d(a6)' % (a, off)); mem[off] = reg[a]
        elif not allow_mx:
            rd, a, b = rd_(), rr(True), rr(True); p.a('sub %s, %s, %s' % (rd, a, b)); setreg(rd, reg[a] - reg[b])
        elif k < 0.70:
            rd, a, b = rd_(), rr(True), rr(True); ia, ib = r.choice((5, 6, 7)), r.choice((5, 6, 7))
            v = m.dot(reg[rd], reg[a], reg[b], scale[ia], scale[ib]); p.dot(rd, a, b, ia, ib); setreg(rd, v)
        elif k < 0.76:
            rd, a = rd_(), rr(True); e = r.randrange(8); si = r.choice((5, 6, 7))
            v = m.cvt_f32(reg[a], e, scale[si]); p.cvtf32(rd, a, si, e); setreg(rd, v)
        elif k < 0.81:
            rd = rd_(); si = r.choice((5, 6, 7)); p.sget(rd, si); setreg(rd, scale[si])
        elif k < 0.87:
            rd, a, b = rd_(), rr(True), rr(True); v = m.amax(reg[rd], reg[a], reg[b]); p.amax(rd, a, b); setreg(rd, v)
        elif k < 0.94:
            rd, a, b = rd_(), rr(True), rr(True); si = r.choice((5, 6, 7)); pp = r.randrange(4)
            v = m.cvt_mx(reg[rd], reg[a], reg[b], scale[si], pp); p.cvtmx(rd, a, b, si, pp); setreg(rd, v)
        elif k < 0.97:
            a = rr(True); si = r.choice((5, 6, 7)); p.sscale(a, si); scale[si] = m.sscale(reg[a])
        else:
            a = rr(True); si = r.choice((5, 6, 7)); p.sset(a, si); scale[si] = reg[a] & 0xFF
    cnt = 0
    while cnt < n_instr:
        k = r.random()
        if k < 0.80:
            emit_simple(); cnt += 1
        elif k < 0.90:                                   # branch dieu kien ngan, 1-3 lenh bong
            a, b = rr(True), rr(True); kind = r.choice(('beq', 'bne', 'beq0', 'bne0'))
            if kind == 'beq0': a = b = 'x0'; kind = 'beq'
            if kind == 'bne0': a = b = 'x0'; kind = 'bne'
            taken = (reg[a] == reg[b]) if kind == 'beq' else (reg[a] != reg[b])
            lab = p.label(); p.a('%s %s, %s, %s' % (kind, a, b, lab))
            saved = (dict(reg), list(scale), dict(mem))
            for _ in range(r.randint(1, 3)): emit_simple()
            p.raw(lab + ':')
            if taken: reg.clear(); reg.update(saved[0]); scale[:] = saved[1]; mem.clear(); mem.update(saved[2])
            cnt += 3
        elif k < 0.95:                                   # jal, rd co the la thanh ghi dang chua MX in-flight; kiem tra gia tri link bang auipc
            rd = r.choice(POOL + ['x0']); lab = p.label()
            p.a('jal %s, %s' % (rd, lab)); p.raw(lab + ':')
            if rd != 'x0':
                p.a('auipc t4, 0'); p.a('sub t4, t4, %s' % rd); p.nopw(6 if r.random() < 0.5 else 0); p.chk('t4', 0, 'jal link %s' % rd)
                v = r.getrandbits(32); p.li(rd, v); reg[rd] = v
            cnt += 3
        elif k < 0.98:                                   # chk mot thanh ghi bat ky (xen giua, tao khoang cach ngau nhien)
            a = rr(); p.nopw(r.randint(0, 6)); p.chk(a, reg[a], 'ktra giua chuong trinh %s' % a); cnt += 4
        else:
            p.nopw(r.randint(1, 3)); cnt += 2
    p.nopw(8)
    for k in POOL: p.chk(k, reg[k], 'cuoi: %s' % k)
    for off in mem: p.a('lw t4, %d(a6)' % off); p.chk('t4', mem[off], 'cuoi: mem[%d]' % off)
    for si in (5, 6, 7): p.sget('t4', si); p.chk('t4', scale[si], 'cuoi: scale %d' % si)
    epilogue(p)
    return p

SEEDS = (1, 2, 3, 4, 5, 6, 7, 8)
# chia thanh nhieu chuong trinh vi IMEM chi 64 KB: (ten, cac muc, chi so producer)
HAZ_PARTS = [('raw_%s' % PRODS[i][0].replace('.', ''), '1', [i]) for i in range(5)] + \
            [('misc', '2378', [0, 1, 2, 3, 4])] + \
            [('waw_%s' % PRODS[i][0].replace('.', ''), '4', [i]) for i in range(5)] + \
            [('wb_%s' % PRODS[i][0].replace('.', ''), '5', [i]) for i in range(5)] + \
            [('flush_%s' % PRODS[i][0].replace('.', ''), '6', [i]) for i in range(5)]

if __name__ == '__main__':
    for nm, secs, pl in HAZ_PARTS:
        p = build_hazard(secs, [PRODS[i] for i in pl])
        open(os.path.join(HERE, 'p6_hazard_%s.S' % nm), 'w').write('\n'.join(p.L) + '\n')
        open(os.path.join(HERE, 'p6_hazard_%s.map' % nm), 'w').write('\n'.join(p.map) + '\n')
        print('p6_hazard_%s: %d dong, %d CHK' % (nm, len(p.L), p.chk_id))
    for s in SEEDS:
        q = build_random(s)
        open(os.path.join(HERE, 'p6_rand_%d.S' % s), 'w').write('\n'.join(q.L) + '\n')
        open(os.path.join(HERE, 'p6_rand_%d.map' % s), 'w').write('\n'.join(q.map) + '\n')
        print('p6_rand_%d: %d dong, %d CHK' % (s, len(q.L), q.chk_id))
