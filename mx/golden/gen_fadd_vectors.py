#!/usr/bin/env python3
"""Sinh vector kiem tra mx.fadd: mx/vectors/fadd.hex (dong dau = so vector N, sau do N bo ba acc, y, ket qua mong doi).
Ket qua mong doi tu golden model (mxfp4.fadd). Kiem tra cheo golden bang numpy float32 (phep cong IEEE RNE) cho moi
truong hop huu han voi tong khac 0 - ngoai le duy nhat cua quy uoc la tong bang 0 (luon +0) va NaN (luon NaN chuan).
Dung: python3 gen_fadd_vectors.py [thu_muc_vectors]"""
import os, random, struct, sys
import numpy as np
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import mxfp4 as m

SEED = 20261217
rng = random.Random(SEED)

def f(b): return np.frombuffer(struct.pack('<I', b), dtype=np.float32)[0]
def b(x): return struct.unpack('<I', np.float32(x).tobytes())[0]

def rnd_f32(kind):
    s = rng.getrandbits(1) << 31
    if kind == 'norm':   return s | (rng.randrange(1, 255) << 23) | rng.getrandbits(23)
    if kind == 'sub':    return s | rng.getrandbits(23)
    if kind == 'small':  return s | (rng.randrange(1, 40) << 23) | rng.getrandbits(23)
    if kind == 'big':    return s | (rng.randrange(215, 255) << 23) | rng.getrandbits(23)
    if kind == 'mid':    return s | (rng.randrange(100, 150) << 23) | rng.getrandbits(23)
    if kind == 'special': return rng.choice([0x00000000, 0x80000000, 0x7F800000, 0xFF800000, 0x7FC00000, 0xFFC00000,
                                             0x7F800001, 0xFFBFFFFF, 0x00000001, 0x80000001, 0x007FFFFF, 0x00800000,
                                             0x7F7FFFFF, 0xFF7FFFFF, 0x3F800000, 0xBF800000])
    raise ValueError(kind)

def with_exp_diff(d):
    """cap (acc, y) co chenh lech so mu d (y nho hon), mantissa ngau nhien, dau ngau nhien."""
    ea = rng.randrange(max(1, 1 + d), 255)
    ey = ea - d
    sa, sy = rng.getrandbits(1) << 31, rng.getrandbits(1) << 31
    return sa | (ea << 23) | rng.getrandbits(23), sy | (ey << 23) | rng.getrandbits(23)

def main(outdir):
    V = []
    kinds = ['norm', 'sub', 'small', 'big', 'mid', 'special']
    for k1 in kinds:                                   # moi cap loai x moi cap loai, nhieu mau
        for k2 in kinds:
            for _ in range(250): V.append((rnd_f32(k1), rnd_f32(k2)))
    for d in list(range(0, 40)) + [60, 100, 200]:      # chenh lech so mu, quanh cac nguong 24, 25, 26, 27
        for _ in range(300):
            a, y = with_exp_diff(d)
            V.append((a, y) if rng.random() < 0.5 else (y, a))
    for _ in range(3000):                              # triet tieu gan: y = -acc +- vai ulp
        a = rnd_f32(rng.choice(['norm', 'small', 'mid', 'sub']))
        y = (a ^ 0x80000000) + rng.choice([-3, -2, -1, 0, 1, 2, 3])
        V.append((a, y & 0xFFFFFFFF))
    for _ in range(2000):                              # hoa nua ulp: kiem tra lam tron hoa (RNE, tie)
        a = rnd_f32('mid'); e = (a >> 23) & 0xFF
        if e <= 30: continue
        y = (a & 0x80000000) | ((e - 24) << 23)        # y = 2^-24 * |a|-binade -> 1/2 ulp cua a
        V.append((a, y | (rng.getrandbits(1) << 31)))
        V.append((a, (y | (rng.getrandbits(1) << 31)) + rng.choice([0, 1, -1])))
    for _ in range(1500):                              # tran / gan tran / ket qua subnormal
        a = (rng.getrandbits(1) << 31) | (rng.choice([253, 254]) << 23) | rng.getrandbits(23)
        V.append((a, (a & 0x80000000) | (rng.choice([252, 253, 254]) << 23) | rng.getrandbits(23)))
        s = rng.getrandbits(1) << 31
        V.append((s | rng.getrandbits(23), (rng.getrandbits(1) << 31) | rng.getrandbits(23)))
    rng.shuffle(V)
    out, n_zero, n_cmp = [], 0, 0
    for a, y in V:
        e = m.fadd(a, y); out += [a, y, e]
        fa, fy = f(a), f(y)
        if not (m.f32_is_nan(a) or m.f32_is_nan(y) or m.f32_is_inf(a) or m.f32_is_inf(y)):
            with np.errstate(over='ignore'):
                r = np.float32(fa) + np.float32(fy)
            rb = b(r)
            if (e & 0x7FFFFFFF) == 0:
                n_zero += 1; assert (rb & 0x7FFFFFFF) == 0 and e == 0, (hex(a), hex(y), hex(e), hex(rb))
            else:
                assert rb == e, (hex(a), hex(y), hex(e), hex(rb)); n_cmp += 1
    os.makedirs(outdir, exist_ok=True)
    with open(os.path.join(outdir, 'fadd.hex'), 'w') as fh:
        fh.write('%08x\n' % len(V))
        for w in out: fh.write('%08x\n' % w)
    print('fadd.hex: %d vector (seed %d); doi chieu numpy float32 khop o %d vector, %d vector tong = 0 (+0 theo quy uoc)' % (len(V), SEED, n_cmp, n_zero))

if __name__ == '__main__':
    main(sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'vectors'))
