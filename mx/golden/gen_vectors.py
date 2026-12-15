"""Sinh test vector *.hex cho khoi MX tu golden model mxfp4.py.

Chay:  python3 gen_vectors.py [thu_muc_dau_ra]      (mac dinh: ../vectors)

Dinh dang moi file (doc bang $readmemh, moi dong mot word 32 bit hex):
  - dong comment bat dau bang // mo ta layout
  - word dau tien = so vector N
  - tiep theo la N vector, moi vector la STRIDE word lien tiep

  dot.hex      STRIDE 5: acc, A, B, ctl, expected      ctl = {16'b0, Sb[7:0], Sa[7:0]}
  cvt_mx.hex   STRIDE 5: rd_old, rs1, rs2, ctl, exp    ctl = {22'b0, p[1:0], S[7:0]}
  cvt_f32.hex  STRIDE 3: word, ctl, expected           ctl = {21'b0, e[2:0], S[7:0]}
  amax.hex     STRIDE 4: rd, rs1, rs2, expected        expected = {24'b0, max}
  sscale.hex   STRIDE 2: rs1, expected                 expected = {24'b0, S}
"""
import os
import random
import sys
from fractions import Fraction

import mxfp4 as m

SEED = 20261214

# FP32 dac biet: 0, -0, subnormal (nho nhat / lon nhat), normal nho nhat, 1.0, max huu han, Inf, NaN (q/s, am/duong)
SPECIAL_F32 = [0x00000000, 0x80000000, 0x00000001, 0x80000001, 0x007FFFFF, 0x807FFFFF,
               0x00800000, 0x80800000, 0x3F800000, 0xBF800000, 0x7F7FFFFF, 0xFF7FFFFF,
               0x7F800000, 0xFF800000, 0x7FC00000, 0xFFC00000, 0x7F800001, 0xFF800001, 0x7FFFFFFF]

SCALE_BOUNDARY = [0, 1, 2, 63, 126, 127, 128, 129, 252, 253, 254, 255]

ACC_LIST = [0x00000000, 0x80000000, 0x00000001, 0x007FFFFF, 0x00800000, 0x3F800000,
            0xBF800000, 0x7F7FFFFF, 0x7F800000, 0xFF800000, 0x7FC00000]

# Diem hoa cua luoi E2M1 (gia tri thuc truoc khi nhan scale) va cac gia tri sat bien
TIE_VALUES = [Fraction(1, 4), Fraction(3, 4), Fraction(5, 4), Fraction(7, 4), Fraction(5, 2),
              Fraction(7, 2), Fraction(5), Fraction(6), Fraction(79, 10)]


def write_vectors(path, stride, layout, vectors):
    """vectors: list cac tuple, moi tuple co `stride` word."""
    with open(path, "w") as f:
        f.write(f"// {layout}\n")
        f.write(f"{len(vectors):08x}\n")
        for v in vectors:
            assert len(v) == stride
            for w in v:
                assert 0 <= w <= 0xFFFFFFFF
                f.write(f"{w:08x}\n")


def pair_of_specials():
    return [(a, b) for a in SPECIAL_F32 for b in SPECIAL_F32]


# ----------------------------------------------------------------------------- dot
def gen_dot(rng):
    vecs = []

    def add(acc, a, b, sa, sb):
        vecs.append((acc, a, b, (sb << 8) | sa, m.dot(acc, a, b, sa, sb)))

    # 1. toan bo 256 cap phan tu FP4 (acc = 0, Sa = Sb = 127), dat o vi tri 0..7 xoay vong
    for ca in range(16):
        for cb in range(16):
            pos = (ca + cb) % 8
            add(0, ca << (4 * pos), cb << (4 * pos), 127, 127)

    # 2. to hop scale bien x acc dac biet, A/B ngau nhien
    for sa in SCALE_BOUNDARY:
        for sb in SCALE_BOUNDARY:
            for acc in ACC_LIST:
                add(acc, rng.getrandbits(32), rng.getrandbits(32), sa, sb)

    # 3. gan diem hoa cua lam tron FP32 (ke ca vung subnormal): B = 1/4, 1/2, 3/4, 1 ulp(acc)/2 ...
    #    T = 1 (0.5*0.5), T = 2 (1.0*0.5), T = 3 (1.5*0.5); B = T/4 * 2^(s-254) = T * 2^(s-256)
    t_cases = {1: (0x1, 0x1), 2: (0x2, 0x1), 3: (0x3, 0x1)}
    for e in range(-134, 126, 7):
        e_eff = max(e, -126)
        s_tie = e_eff + 232                      # T = 1 cho B = 2^(e_eff-24) = nua ulp cua acc
        for t, (a, b) in t_cases.items():
            for ds in (-1, 0, 1):
                s = s_tie + ds
                if not 0 <= s <= 508:
                    continue
                sa, sb = s // 2, s - s // 2
                for lsb in (0, 1):               # hoa: chan hay le
                    mant = (rng.getrandbits(22) << 1) | lsb
                    exp_field = e + 127 if e >= -126 else 0
                    for acc_neg in (0, 1):
                        for prod_neg in (0, 1):
                            acc = (acc_neg << 31) | (exp_field << 23) | mant
                            add(acc, a, b | (prod_neg << 3), sa, sb)

    # 4. ngau nhien nhung acc cung bac do voi tich (de co cong that su)
    for _ in range(1500):
        sa = rng.randint(0, 254)
        sb = rng.randint(0, 254)
        exp_field = max(0, min(254, 127 + (sa + sb - 254) + rng.randint(-8, 10)))
        acc = (rng.getrandbits(1) << 31) | (exp_field << 23) | rng.getrandbits(23)
        add(acc, rng.getrandbits(32), rng.getrandbits(32), sa, sb)

    # 5. hoan toan ngau nhien (ke ca NaN/Inf/scale 0xFF)
    for _ in range(500):
        add(rng.getrandbits(32), rng.getrandbits(32), rng.getrandbits(32),
            rng.randint(0, 255), rng.randint(0, 255))

    # 6. (bo sung o Phase 2, sau khi mutation test lo ra thieu) trien tieu chinh xac va tich T = 0.
    #    Khong dung rng de khong doi cac vector sinh sau do (cvt_mx, ...).
    pair_list = [(0x2, 0x2), (0x3, 0x7), (0x1, 0x1), (0x5, 0x6), (0x7, 0x7)]
    for sa, sb in [(127, 127), (100, 154), (0, 0), (1, 2), (60, 60), (200, 100), (254, 129), (60, 1), (0, 100)]:
        for ca, cb in pair_list:
            for sign_b in (0, 1):
                a, b = ca, cb | (sign_b << 3)
                p = m.dot(0, a, b, sa, sb)                 # gia tri tich, tron FP32 (neu bieu dien chinh xac)
                if (p & 0x7F800000) == 0x7F800000:         # Inf: khong con la phep triet tieu
                    continue
                add(p ^ 0x80000000, a, b, sa, sb)          # acc = -p: tong chinh xac bang 0
    for acc in (0x00000000, 0x80000000, 0x3F800000, 0xBF800000, 0x00000001, 0x80000001,
                0x7F7FFFFF, 0xFF7FFFFF, 0x7F800000, 0xFF800000, 0x7FC00000):
        for sa, sb in [(127, 127), (0, 0), (254, 254), (3, 200)]:
            for a, b in [(0x0, 0x7), (0x8, 0x2), (0x8, 0xA), (0x00000000, 0x22222222),
                         (0x70000000, 0x00000007)]:
                if m.dot_T(a, b) == 0:
                    add(acc, a, b, sa, sb)
    return vecs


# ----------------------------------------------------------------------------- cvt_mx
def exact_f32_bits(value):
    """Fraction -> bit pattern FP32 neu bieu dien dung duoc, nguoc lai None."""
    bits = m.fraction_to_f32(value)
    if m.f32_is_inf(bits) or m.f32_to_fraction(bits) != value:
        return None
    return bits


def gen_cvt_mx(rng):
    vecs = []

    def add(rd, rs1, rs2, s, p):
        vecs.append((rd, rs1, rs2, (p << 8) | s, m.cvt_mx(rd, rs1, rs2, s, p)))

    # 1. moi cap gia tri dac biet voi S = 127
    for a, b in pair_of_specials():
        add(rng.getrandbits(32), a, b, 127, rng.randint(0, 3))

    # 2. cac scale bien, cap dac biet ngau nhien
    for s in SCALE_BOUNDARY:
        for _ in range(30):
            a, b = rng.choice(SPECIAL_F32), rng.choice(SPECIAL_F32)
            add(rng.getrandbits(32), a, b, s, rng.randint(0, 3))

    # 3. diem hoa x 2^(S-127): chinh no, ke tren, ke duoi (bit pattern +-1), ca hai dau
    s_list = sorted(set(SCALE_BOUNDARY[:-1] + [rng.randint(0, 254) for _ in range(20)]))
    for s in s_list:
        cands = []
        for v in TIE_VALUES:
            base = exact_f32_bits(v * Fraction(2) ** (s - 127))
            if base is None:
                continue
            for bits in (base - 1, base, base + 1):
                if bits <= 0:
                    continue
                cands += [bits, bits | 0x80000000]
        for x in cands:
            add(rng.getrandbits(32), x, rng.choice(cands), s, rng.randint(0, 3))

    # 4. ngau nhien, exponent gan scale de khong toan ve 0 hoac bao hoa
    for _ in range(1000):
        s = rng.randint(0, 254)

        def rand_x():
            if rng.random() < 0.2:
                return rng.getrandbits(32)
            ef = max(0, min(254, s + rng.randint(-4, 4)))
            return (rng.getrandbits(1) << 31) | (ef << 23) | rng.getrandbits(23)
        add(rng.getrandbits(32), rand_x(), rand_x(), s, rng.randint(0, 3))
    return vecs


# ----------------------------------------------------------------------------- cvt_f32
def gen_cvt_f32(rng):
    vecs = []
    s_list = sorted(set(SCALE_BOUNDARY + list(range(0, 255, 7))))
    for s in s_list:
        for e in range(8):
            for code in range(16):
                word = (rng.getrandbits(32) & ~(0xF << (4 * e))) | (code << (4 * e))
                vecs.append((word, (e << 8) | s, m.cvt_f32(word, e, s)))
    return vecs


# ----------------------------------------------------------------------------- amax, sscale
def gen_amax(rng):
    vecs = []
    rd_list = [0, 127, 128, 255, 0xFFFFFF00, 0xFFFFFF7F]
    for a, b in pair_of_specials():
        rd = rng.choice(rd_list)
        vecs.append((rd, a, b, m.amax(rd, a, b)))
    for _ in range(1000):
        rd = rng.getrandbits(32)
        a, b = rng.getrandbits(32), rng.getrandbits(32)
        vecs.append((rd, a, b, m.amax(rd, a, b)))
    return vecs


def gen_sscale(rng):
    return [((rng.getrandbits(24) << 8) | low, m.sscale(low)) for low in range(256)]


# ----------------------------------------------------------------------------- main
def main():
    out_dir = sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "vectors")
    os.makedirs(out_dir, exist_ok=True)
    rng = random.Random(SEED)
    files = [
        ("dot.hex", 5, "dot: acc, A, B, {16'b0,Sb,Sa}, expected", gen_dot),
        ("cvt_mx.hex", 5, "cvt_mx: rd_old, rs1, rs2, {22'b0,p[1:0],S}, expected", gen_cvt_mx),
        ("cvt_f32.hex", 3, "cvt_f32: word, {21'b0,e[2:0],S}, expected", gen_cvt_f32),
        ("amax.hex", 4, "amax: rd, rs1, rs2, expected", gen_amax),
        ("sscale.hex", 2, "sscale: rs1, expected", gen_sscale),
    ]
    log = [f"seed = {SEED}", f"python = {sys.version.split()[0]}", ""]
    for name, stride, layout, gen in files:
        vecs = gen(rng)
        write_vectors(os.path.join(out_dir, name), stride, f"{layout} (stride {stride})", vecs)
        log.append(f"{name:12s} vectors = {len(vecs):6d}  stride = {stride}  words = {1 + stride * len(vecs)}")
    with open(os.path.join(out_dir, "gen.log"), "w") as f:
        f.write("\n".join(log) + "\n")
    print("\n".join(log))


if __name__ == "__main__":
    main()
