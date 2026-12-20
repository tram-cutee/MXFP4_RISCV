#!/usr/bin/env python3
# Sinh chuong trinh tu kiem cho mx.fadd (MXFP4): p7_fadd.S (chuc nang + hazard qua CPU) va p7_fadd_illegal.S (encoding funct3 = 111 khong hop le).
# Gia tri mong doi tu golden model (mx/golden/mxfp4.py: fadd, dot) va vector mx/vectors/fadd.hex. Tra ve 0 trong a0 neu dung; sai thi ma so CHK.
import os, sys, random
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import gen_p3_tests as g3
m = g3.m
rng = random.Random(20261217)

def fadd(p, rd, rs1): p.a('.insn r 0x0b, 7, 0, %s, %s, x0' % (rd, rs1))

def load_fadd():
    w = [int(l, 16) for l in open(os.path.join(g3.VEC, 'fadd.hex')) if l.strip()]
    n = w[0]; v = w[1:]
    return [(v[3 * i], v[3 * i + 1], v[3 * i + 2]) for i in range(n)]

def build_func():
    p = g3.Prog(); V = load_fadd()
    p.raw('    .text'); p.raw('    .globl main'); p.raw('main:'); p.a('addi sp, sp, -64')
    # 1. mau tu vector golden (acc = a0, y = a1), chon moi 128 vector va them cac vector dac biet
    for k in range(0, len(V), 128):
        a, y, e = V[k]
        p.li('a0', a); p.li('a1', y); fadd(p, 'a0', 'a1'); p.chk('a0', e, 'mx.fadd vec %d' % k)
    # 2. chuoi fadd lien tiep (RAW qua acc): c = c + y1 + y2 + ... bang chuoi lenh back-to-back
    for t in range(6):
        ys = [V[rng.randrange(len(V))][1] for _ in range(6)]
        c = V[rng.randrange(len(V))][0]
        p.li('a0', c)
        for i, y in enumerate(ys): p.li('a%d' % (1 + i), y)
        for i in range(6): fadd(p, 'a0', 'a%d' % (1 + i))
        e = c
        for y in ys: e = m.fadd(e, y)
        p.chk('a0', e, 'chuoi 6 mx.fadd #%d' % t)
    # 3. mx.dot -> mx.fadd (RAW len acc) va mx.fadd -> mx.dot
    n, v = g3.load_hex('dot.hex')
    for t in range(8):
        k = rng.randrange(n); acc, A, B, ctl, e = v[5 * k:5 * k + 5]; sa, sb = ctl & 0xFF, (ctl >> 8) & 0xFF
        y = V[rng.randrange(len(V))][1]
        p.li('a0', acc); p.li('a1', A); p.li('a2', B); p.li('a3', y); p.li('t0', sa); p.li('t1', sb)
        p.sset('t0', 0); p.sset('t1', 1)
        p.dot('a0', 'a1', 'a2', 0, 1); fadd(p, 'a0', 'a3')
        p.chk('a0', m.fadd(e, y), 'dot -> fadd #%d' % t)
        p.li('a0', acc); p.li('a3', y)
        fadd(p, 'a0', 'a3'); p.dot('a0', 'a1', 'a2', 0, 1)
        p.chk('a0', m.dot(m.fadd(acc, y), A, B, sa, sb), 'fadd -> dot #%d' % t)
    # 4. ket qua mx.fadd dung ngay boi lenh ALU (RAW), va xung dot cong ghi: lenh cach 3 khoang ghi thanh ghi khac
    a, y, e = V[rng.randrange(len(V))]
    p.li('a0', a); p.li('a1', y)
    fadd(p, 'a0', 'a1'); p.a('add a4, a0, x0'); p.chk('a4', e, 'fadd -> ALU RAW (add a4, a0, x0)')
    p.li('a0', a); p.li('a1', y); p.li('a5', 0)
    fadd(p, 'a0', 'a1'); p.nop(2); p.a('addi a5, x0, 77')          # lenh thu 3 sau fadd ghi GPR: xung dot cong ghi, phai stall dung
    p.chk('a5', 77, 'xung dot cong ghi: lenh ALU cach mx.fadd 3 lenh'); p.chk('a0', e, 'xung dot cong ghi: ket qua fadd')
    # 5. rd == rs1 (nhan doi), rd = x0 (khong ghi), WAW voi lenh ALU
    a = V[3][0]
    p.li('a0', a); fadd(p, 'a0', 'a0'); p.chk('a0', m.fadd(a, a), 'fadd a0, a0 (nhan doi)')
    p.li('a1', a); p.li('a2', V[5][1]); fadd(p, 'x0', 'a2'); p.a('addi a3, x0, 5'); p.chk('a3', 5, 'fadd rd = x0 khong anh huong lenh sau')
    a, y, e = V[rng.randrange(len(V))]
    p.li('a0', a); p.li('a1', y); fadd(p, 'a0', 'a1'); p.a('addi a0, x0, 9'); p.chk('a0', 9, 'WAW: ALU ghi a0 sau mx.fadd (lenh ALU thang)')
    # 6. flush: mx.fadd trong bong cua branch taken khong ghi GPR
    p.li('a0', 0x1111); p.li('a1', V[7][1])
    L = p.label(); p.a('beq x0, x0, %s' % L); fadd(p, 'a0', 'a1'); fadd(p, 'a0', 'a1'); p.raw(L + ':')
    p.chk('a0', 0x1111, 'mx.fadd trong bong branch khong ghi GPR')
    p.li('a0', 0); p.a('addi sp, sp, 64'); p.a('ret')
    return p

def enc(f7, rs2, rs1, f3, rd, op=0x0B): return (f7 << 25) | (rs2 << 20) | (rs1 << 15) | (f3 << 12) | (rd << 7) | op

def build_illegal():
    p = g3.Prog(); ill = []
    p.raw('    .text'); p.raw('    .globl main'); p.raw('main:')
    for f7, rs2 in ((1, 0), (0x40, 0), (0x7F, 0), (0, 1), (0, 12), (0, 31), (1, 12), (0x55, 13)):   # chi funct7 = 0 va rs2 = x0 moi hop le
        ill.append(('fadd f7=%#x rs2=%d' % (f7, rs2), enc(f7, rs2, 11, 7, 10)))
    p.a('addi sp, sp, -16'); p.li('a0', 0x0A0A0A0A); p.li('a1', 0x0B0B0B0B); p.li('t0', 33)
    for i in range(8): p.sset('t0', i)
    for k, (nm, w) in enumerate(ill): p.a('.word %#010x    # %s' % (w, nm))
    p.chk('a0', 0x0A0A0A0A, 'illegal khong ghi rd'); p.chk('a1', 0x0B0B0B0B, 'a1')
    for i in range(8): p.sget('a4', i); p.chk('a4', 33, 'illegal khong ghi scale[%d]' % i)
    p.li('a0', 0); p.a('addi sp, sp, 16'); p.a('ret')
    return p, len(ill)

if __name__ == '__main__':
    p = build_func()
    open(os.path.join(HERE, 'p7_fadd.S'), 'w').write('\n'.join(p.L) + '\n')
    open(os.path.join(HERE, 'p7_fadd.map'), 'w').write('\n'.join(p.map) + '\n')
    q, n = build_illegal()
    open(os.path.join(HERE, 'p7_fadd_illegal.S'), 'w').write('\n'.join(q.L) + '\n')
    open(os.path.join(HERE, 'p7_fadd_illegal.map'), 'w').write('\n'.join(q.map) + '\n')
    open(os.path.join(HERE, 'p7_fadd_illegal.count'), 'w').write('%d\n' % n)
    print('p7_fadd: %d dong, %d CHK; p7_fadd_illegal: %d lenh illegal' % (len(p.L), p.chk_id, n))
