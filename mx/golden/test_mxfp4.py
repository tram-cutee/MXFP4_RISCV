"""Unit test cho chinh golden model mxfp4.py. Chay: python3 test_mxfp4.py"""
import math
import random
import struct
import unittest
from fractions import Fraction

import mxfp4 as m


def f2b(x):
    """float Python -> bit pattern FP32 (struct lam tron RNE, dung lam tham chieu doc lap)."""
    try:
        return struct.unpack("<I", struct.pack("<f", x))[0]
    except OverflowError:
        return m.NEG_INF if x < 0 else m.POS_INF


def b2f(bits):
    return struct.unpack("<f", struct.pack("<I", bits))[0]


# Gia tri E2M1 tu bang 4.1 (khong dung E2M1_MAG cua model de test khong "tu doc chinh minh")
TABLE_4_1 = {0b000: 0.0, 0b001: 0.5, 0b010: 1.0, 0b011: 1.5,
             0b100: 2.0, 0b101: 3.0, 0b110: 4.0, 0b111: 6.0}

TABLE_4_1_FRAC = {c: Fraction(v) for c, v in TABLE_4_1.items()}


class TestE2M1(unittest.TestCase):
    def test_table_4_1(self):
        for code, val in TABLE_4_1.items():
            self.assertEqual(m.e2m1_decode(code), (False, Fraction(val)))
            self.assertEqual(m.e2m1_decode(0b1000 | code), (True, Fraction(val)))

    def test_two_zeros(self):
        self.assertEqual(m.e2m1_decode(0b0000), (False, 0))
        self.assertEqual(m.e2m1_decode(0b1000), (True, 0))

    def test_rounding_ties_to_even(self):
        # (v, code ky vong): 0.25->0, 0.75->1, 1.25->1, 1.75->2, 2.5->2, 3.5->4, 5->4
        cases = [(Fraction(1, 4), 0b000), (Fraction(3, 4), 0b010), (Fraction(5, 4), 0b010),
                 (Fraction(7, 4), 0b100), (Fraction(5, 2), 0b100), (Fraction(7, 2), 0b110),
                 (Fraction(5), 0b110)]
        for v, code in cases:
            self.assertEqual(m.round_to_e2m1(v), code, f"v={v}")

    def test_rounding_just_around_ties(self):
        eps = Fraction(1, 1 << 30)
        ties = {Fraction(1, 4): (0b000, 0b001), Fraction(3, 4): (0b001, 0b010),
                Fraction(5, 4): (0b010, 0b011), Fraction(7, 4): (0b011, 0b100),
                Fraction(5, 2): (0b100, 0b101), Fraction(7, 2): (0b101, 0b110),
                Fraction(5): (0b110, 0b111)}
        for t, (lo, hi) in ties.items():
            self.assertEqual(m.round_to_e2m1(t - eps), lo)
            self.assertEqual(m.round_to_e2m1(t + eps), hi)

    def test_grid_points_exact(self):
        for code, val in TABLE_4_1.items():
            self.assertEqual(m.round_to_e2m1(Fraction(val)), code)

    def test_saturate(self):
        for v in (Fraction(6), Fraction(13, 2), Fraction(79, 10), Fraction(8), Fraction(10 ** 9)):
            self.assertEqual(m.round_to_e2m1(v), 0b111)


class TestFp32Helpers(unittest.TestCase):
    def test_fraction_to_f32_vs_struct_random(self):
        """Doi chieu lam tron FP32 (RNE, subnormal, tran) voi struct tren double ngau nhien."""
        rng = random.Random(1)
        for _ in range(20000):
            e = rng.randint(-190, 135)
            x = math.ldexp(rng.getrandbits(53) | (1 << 52), e - 52)      # double chinh xac
            x = -x if rng.random() < 0.5 else x
            if math.isinf(x) or x == 0:
                continue
            self.assertEqual(m.fraction_to_f32(Fraction(x)), f2b(x), f"x={x!r}")

    def test_boundaries(self):
        two = Fraction(2)
        self.assertEqual(m.fraction_to_f32(two ** -149), 0x00000001)          # subnormal nho nhat
        self.assertEqual(m.fraction_to_f32(two ** -150), 0x00000000)          # hoa -> chan (0)
        self.assertEqual(m.fraction_to_f32(-(two ** -150)), 0x80000000)       # giu dau
        self.assertEqual(m.fraction_to_f32(two ** -150 + two ** -200), 0x00000001)
        self.assertEqual(m.fraction_to_f32(two ** -126), 0x00800000)          # normal nho nhat
        fmax = (two - two ** -23) * two ** 127
        self.assertEqual(m.fraction_to_f32(fmax), 0x7F7FFFFF)
        self.assertEqual(m.fraction_to_f32(fmax + two ** 103), m.POS_INF)     # dung nua ulp -> Inf (chan)
        self.assertEqual(m.fraction_to_f32(fmax + two ** 103 - 1), 0x7F7FFFFF)
        self.assertEqual(m.fraction_to_f32(-two ** 128), m.NEG_INF)

    def test_roundtrip_all_special_patterns(self):
        for bits in (0x00000001, 0x007FFFFF, 0x00800000, 0x3F800000, 0x7F7FFFFF,
                     0x80000001, 0x807FFFFF, 0x80800000, 0xBF800000, 0xFF7FFFFF):
            self.assertEqual(m.fraction_to_f32(m.f32_to_fraction(bits)), bits)

    def test_exp_fp32(self):
        self.assertEqual(m.exp_fp32(0x00000000), 0)
        self.assertEqual(m.exp_fp32(0x80000000), 0)       # -0
        self.assertEqual(m.exp_fp32(0x007FFFFF), 0)       # subnormal
        self.assertEqual(m.exp_fp32(0x00800000), 1)
        self.assertEqual(m.exp_fp32(0xBF800000), 127)     # -1.0, bo dau
        self.assertEqual(m.exp_fp32(0x7F800000), 255)     # Inf
        self.assertEqual(m.exp_fp32(0x7FC00000), 255)     # NaN


class TestScale(unittest.TestCase):
    def test_sscale_formula_all(self):
        for e in range(256):
            expect = 0xFF if e == 255 else max(e - 2, 0)
            self.assertEqual(m.sscale(e), expect)
        self.assertEqual(m.sscale(0xABCDEF03), 1)         # chi dung rs1[7:0]

    def test_sscale_edges(self):
        self.assertEqual([m.sscale(e) for e in (0, 1, 2, 3)], [0, 0, 0, 1])
        self.assertEqual(m.sscale(254), 252)
        self.assertEqual(m.sscale(255), 0xFF)

    def test_amax(self):
        self.assertEqual(m.amax(0, 0x3F800000, 0x40000000), 128)         # max(127,128)
        self.assertEqual(m.amax(200, 0x3F800000, 0x40000000), 200)       # acc lon hon
        self.assertEqual(m.amax(0xFFFFFF05, 0, 0), 5)                    # rd[31:8] bi bo qua
        self.assertEqual(m.amax(0, 0x00000001, 0x80000000), 0)           # subnormal va -0 cho 0
        self.assertEqual(m.amax(0, 0xFF800000, 0), 255)                  # -Inf
        self.assertEqual(m.amax(0, 0, 0x7FC00000), 255)                  # NaN
        self.assertEqual(m.amax(255, 0x3F800000, 0x3F800000), 255)

    def test_scale_selection_matches_math(self):
        """S = floor(log2(max)) - 2 + 127 (kep 0), kiem bang math cho cac so normal."""
        rng = random.Random(2)
        for _ in range(2000):
            x = b2f(f2b(math.ldexp(rng.random() + 1, rng.randint(-126, 126))))   # gia tri FP32 that su
            floor_log2 = math.frexp(x)[1] - 1                                    # chinh xac, khong dung log2
            expect = max(floor_log2 - 2 + 127, 0)
            self.assertEqual(m.sscale(m.amax(0, f2b(x), 0)), expect)


class TestQuantize(unittest.TestCase):
    ONE = 0x3F800000
    S127 = 127

    def test_basic_values(self):
        for code, val in TABLE_4_1.items():
            self.assertEqual(m.quantize_elem(f2b(val), 127), code)
            self.assertEqual(m.quantize_elem(f2b(-val), 127), 0b1000 | code)

    def test_ties_scaled(self):
        for s in (0, 1, 60, 127, 200, 253):
            sc = math.ldexp(1.0, s - 127)
            for v, code in ((0.25, 0), (0.75, 2), (1.25, 2), (1.75, 4), (2.5, 4), (3.5, 6), (5.0, 6)):
                x = v * sc
                if b2f(f2b(x)) != x:                    # chi xet khi x bieu dien dung trong FP32
                    continue
                self.assertEqual(m.quantize_elem(f2b(x), s), code, f"s={s} v={v}")

    def test_saturate(self):
        for x in (6.0, 6.5, 7.9, 100.0, 1e30):
            self.assertEqual(m.quantize_elem(f2b(x), 127), 0b0111)
            self.assertEqual(m.quantize_elem(f2b(-x), 127), 0b1111)

    def test_zero_sign(self):
        self.assertEqual(m.quantize_elem(0x00000000, 127), 0b0000)
        self.assertEqual(m.quantize_elem(0x80000000, 127), 0b1000)
        self.assertEqual(m.quantize_elem(f2b(-0.1), 127), 0b1000)         # am lam tron ve 0 giu dau
        self.assertEqual(m.quantize_elem(f2b(0.1), 127), 0b0000)

    def test_inf_nan(self):
        self.assertEqual(m.quantize_elem(m.POS_INF, 127), 0b0111)          # Inf saturate
        self.assertEqual(m.quantize_elem(m.NEG_INF, 127), 0b1111)
        self.assertEqual(m.quantize_elem(0x7FC00000, 127), 0b0000)         # NaN -> 0000
        self.assertEqual(m.quantize_elem(0xFFC00001, 127), 0b0000)         # NaN am, payload khac
        self.assertEqual(m.quantize_elem(0x7F800001, 127), 0b0000)         # sNaN

    def test_scale_nan_all_zero_nibbles(self):
        for x in (self.ONE, 0xBF800000, m.POS_INF, 0x7FC00000, 0x80000000, 0x00000001):
            self.assertEqual(m.quantize_elem(x, 0xFF), 0b0000)

    def test_subnormal_inputs_not_flushed(self):
        # S = 0: v = x * 2^127. x = 2^-127 (subnormal) -> v = 1.0 -> code 010
        self.assertEqual(m.quantize_elem(0x00400000, 0), 0b0010)
        self.assertEqual(m.quantize_elem(0x00200000, 0), 0b0001)           # 2^-128 -> 0.5
        self.assertEqual(m.quantize_elem(0x00600000, 0), 0b0011)           # 1.5 * 2^-127 -> 1.5
        self.assertEqual(m.quantize_elem(0x00100000, 0), 0b0000)           # 2^-129 -> 0.25 hoa -> 0
        self.assertEqual(m.quantize_elem(0x00100001, 0), 0b0001)           # lon hon hoa mot chut -> 0.5
        self.assertEqual(m.quantize_elem(0x80400000, 0), 0b1010)
        self.assertEqual(m.quantize_elem(0x00000001, 0), 0b0000)           # 2^-149 qua nho -> 0
        self.assertEqual(m.quantize_elem(0x80000001, 0), 0b1000)
        self.assertEqual(m.quantize_elem(0x00400000, 5), 0b0000)           # scale lon: subnormal ve 0

    def test_roundtrip_all_codes_all_scales(self):
        for s in range(0, 253):                       # s <= 252: 6*2^(s-127) con huu han
            for code in range(16):
                word = code                           # phan tu 0
                x = m.cvt_f32(word, 0, s)
                self.assertEqual(m.quantize_elem(x, s), code, f"s={s} code={code:04b}")


class TestCvtMx(unittest.TestCase):
    def test_nibble_order_and_merge(self):
        rs1 = f2b(1.0)       # -> 0010
        rs2 = f2b(-6.0)      # -> 1111
        base = 0xFFFFFFFF
        for p in range(4):
            got = m.cvt_mx(base, rs1, rs2, 127, p)
            expect = base & ~(0xFF << (8 * p)) | ((0xF << 4 | 0x2) << (8 * p))
            self.assertEqual(got, expect & 0xFFFFFFFF)
            got0 = m.cvt_mx(0, rs1, rs2, 127, p)
            self.assertEqual((got0 >> (8 * p)) & 0xF, 0b0010)              # rs1 -> nibble 2p
            self.assertEqual((got0 >> (8 * p + 4)) & 0xF, 0b1111)          # rs2 -> nibble 2p+1
            self.assertEqual(got0 & ~(0xFF << (8 * p)) & 0xFFFFFFFF, 0)    # nibble khac giu nguyen

    def test_scale_nan_zero_nibbles_keep_others(self):
        got = m.cvt_mx(0xAAAAAAAA, f2b(1.0), f2b(2.0), 0xFF, 1)
        self.assertEqual(got, 0xAAAAAAAA & ~(0xFF << 8) & 0xFFFFFFFF)       # 2 nibble cua p=1 thanh 0, con lai giu


class TestCvtF32(unittest.TestCase):
    def test_exact_values(self):
        for e in range(8):
            for code, val in TABLE_4_1.items():
                w = code << (4 * e)
                self.assertEqual(m.cvt_f32(w, e, 127), f2b(val))
                self.assertEqual(m.cvt_f32((0b1000 | code) << (4 * e), e, 127), f2b(-val))

    def test_ignores_other_nibbles(self):
        self.assertEqual(m.cvt_f32(0xF7FFFFFF, 6, 127), f2b(6.0))

    def test_scale_edges(self):
        self.assertEqual(m.cvt_f32(0b0001, 0, 0), 0x00200000)             # 0.5*2^-127 = 2^-128 subnormal
        self.assertEqual(m.cvt_f32(0b0010, 0, 0), 0x00400000)             # 2^-127 subnormal
        self.assertEqual(m.cvt_f32(0b0110, 0, 0), 0x01000000)             # 4*2^-127 = 2^-125 normal
        self.assertEqual(m.cvt_f32(0b0010, 0, 254), 0x7F000000)           # 2^127
        self.assertEqual(m.cvt_f32(0b0011, 0, 254), 0x7F400000)           # 1.5*2^127
        self.assertEqual(m.cvt_f32(0b0100, 0, 254), m.POS_INF)            # 2*2^127 = 2^128 tran
        self.assertEqual(m.cvt_f32(0b1111, 0, 254), m.NEG_INF)
        self.assertEqual(m.cvt_f32(0b0110, 0, 253), m.POS_INF)            # 4*2^126 = 2^128 tran
        self.assertEqual(m.cvt_f32(0b0101, 0, 253), f2b(3 * 2.0 ** 126))   # 3*2^126 = 1.5*2^127 con huu han

    def test_zero_sign(self):
        self.assertEqual(m.cvt_f32(0b0000, 0, 127), 0x00000000)
        self.assertEqual(m.cvt_f32(0b1000, 0, 127), 0x80000000)

    def test_scale_nan(self):
        for w in (0, 0x7777_7777, 0x8888_8888):
            self.assertEqual(m.cvt_f32(w, 3, 0xFF), m.NAN_CANON)

    def test_all_exact_representable(self):
        for s in range(0, 253):
            for code in range(8):
                x = m.cvt_f32(code, 0, s)
                self.assertEqual(m.f32_to_fraction(x), TABLE_4_1_FRAC[code] * Fraction(2) ** (s - 127))



class TestDot(unittest.TestCase):
    def pack(self, vals):
        """8 gia tri E2M1 (code 4 bit) -> word."""
        w = 0
        for i, c in enumerate(vals):
            w |= (c & 0xF) << (4 * i)
        return w

    def test_T_bound_and_simple(self):
        a = b = 0x77777777                                           # 8 x (6*6) = 288 -> T = 1152
        self.assertEqual(m.dot_T(a, b), 1152)
        self.assertEqual(m.dot_T(a, 0xFFFFFFFF), -1152)
        self.assertEqual(m.dot_T(0x22222222, 0x22222222), 32)        # 8 * 1.0 = 8.0 = 32 * 0.25
        self.assertEqual(m.dot_T(0x11111111, 0x11111111), 8)         # 8 * 0.25 = 2.0 = 8 * 0.25

    def test_all_256_element_pairs(self):
        for ca in range(16):
            for cb in range(16):
                va = TABLE_4_1[ca & 7] * (-1 if ca & 8 else 1)
                vb = TABLE_4_1[cb & 7] * (-1 if cb & 8 else 1)
                got = m.dot(0, ca, cb, 127, 127)
                exp = va * vb
                expect = 0x00000000 if exp == 0 else f2b(exp)     # tich bang 0 (T = 0) -> +0
                self.assertEqual(got, expect, f"{ca:04b}*{cb:04b}")

    def test_basic(self):
        self.assertEqual(m.dot(0, 0x22222222, 0x22222222, 127, 127), f2b(8.0))
        self.assertEqual(m.dot(f2b(1.0), 0x22222222, 0x22222222, 127, 127), f2b(9.0))
        self.assertEqual(m.dot(0, 0x77777777, 0x77777777, 127, 127), f2b(288.0))
        self.assertEqual(m.dot(0, 0x77777777, 0xFFFFFFFF, 127, 127), f2b(-288.0))
        self.assertEqual(m.dot(0, 0x2, 0x2, 128, 127), f2b(2.0))              # Sa=128 -> nhan 2
        self.assertEqual(m.dot(0, 0x2, 0x2, 126, 126), f2b(0.25))

    def test_single_rounding_ties(self):
        two24 = f2b(2.0 ** 24)
        # +1.0: 2^24 + 1 la hoa giua 2^24 va 2^24 + 2 -> chon chan = 2^24
        self.assertEqual(m.dot(two24, 0x2, 0x2, 127, 127), two24)
        # +3.0: 2^24 + 3 la hoa giua +2 va +4 -> chon +4 (mantissa chan)
        three = self.pack([0x2, 0x2, 0x2, 0, 0, 0, 0, 0])               # 3 phan tu 1.0 * 1.0
        self.assertEqual(m.dot(two24, three, three, 127, 127), f2b(2.0 ** 24 + 4))

    def test_nan_scale_and_acc(self):
        self.assertEqual(m.dot(0, 0x2, 0x2, 0xFF, 127), m.NAN_CANON)
        self.assertEqual(m.dot(f2b(1.0), 0x2, 0x2, 127, 0xFF), m.NAN_CANON)
        self.assertEqual(m.dot(m.POS_INF, 0x2, 0x2, 0xFF, 0xFF), m.NAN_CANON)
        self.assertEqual(m.dot(0x7F800001, 0x2, 0x2, 127, 127), m.NAN_CANON)    # acc sNaN
        self.assertEqual(m.dot(0xFFC12345, 0x2, 0x2, 127, 127), m.NAN_CANON)

    def test_inf_acc(self):
        self.assertEqual(m.dot(m.POS_INF, 0x77777777, 0xFFFFFFFF, 254, 254), m.POS_INF)
        self.assertEqual(m.dot(m.NEG_INF, 0x77777777, 0x77777777, 254, 254), m.NEG_INF)

    def test_overflow(self):
        self.assertEqual(m.dot(0, 0x77777777, 0x77777777, 254, 254), m.POS_INF)
        self.assertEqual(m.dot(0, 0x77777777, 0xFFFFFFFF, 254, 254), m.NEG_INF)
        fmax = 0x7F7FFFFF
        self.assertEqual(m.dot(fmax, 0x1, 0x1, 127, 127), fmax)               # +0.25 khong lam tran

    def test_zero_signs(self):
        self.assertEqual(m.dot(0x80000000, 0, 0, 127, 127), 0x00000000)       # (-0) + (+0) = +0
        self.assertEqual(m.dot(0x00000000, 0, 0, 127, 127), 0x00000000)
        self.assertEqual(m.dot(f2b(8.0), 0x2, 0x2, 127, 127), f2b(9.0))
        # trien tieu chinh xac -> +0
        self.assertEqual(m.dot(f2b(-8.0), 0x22222222, 0x22222222, 127, 127), 0x00000000)
        # tong khac 0 lam tron ve 0 mang dau cua tong: acc = 0, T < 0, scale rat nho
        self.assertEqual(m.dot(0, 0x1, 0x9, 0, 0), 0x80000000)
        self.assertEqual(m.dot(0, 0x1, 0x1, 0, 0), 0x00000000)

    def test_subnormal_results(self):
        sub = 0x00000003                                                       # 3 * 2^-149
        self.assertEqual(m.dot(sub, 0x1, 0x1, 0, 0), sub)                     # B = 2^-258: nho hon nhieu
        # acc = 0, B = 0.25 * 2^(Sa+Sb-254) = 2^(Sa+Sb-256). Sa+Sb = 107 -> 2^-149 chinh xac
        self.assertEqual(m.dot(0, 0x1, 0x1, 53, 54), 0x00000001)
        self.assertEqual(m.dot(0, 0x1, 0x1, 53, 53), 0x00000000)              # 2^-150: hoa -> chan (0)
        self.assertEqual(m.dot(0x00000001, 0x1, 0x1, 53, 53), 0x00000002)     # 1.5 * 2^-149: hoa giua 1 va 2 -> chan = 2
        self.assertEqual(m.dot(0x00000003, 0x1, 0x1, 53, 53), 0x00000004)     # 3.5 * 2^-149: hoa giua 3 va 4 -> chan = 4

    def test_against_double_reference(self):
        """Doi chieu voi double khi tong double la chinh xac (khong lam tron hai lan)."""
        rng = random.Random(3)
        checked = 0
        for _ in range(60000):
            a = rng.getrandbits(32)
            b = rng.getrandbits(32)
            s = rng.randint(0, 508)
            sa = min(s // 2 + rng.randint(0, 3), 254)
            sb = min(s - s // 2, 254)
            sab = sa + sb
            exp_field = max(0, min(254, 127 + (sab - 254) + rng.randint(-8, 10)))
            acc = (rng.getrandbits(1) << 31) | (exp_field << 23) | rng.getrandbits(23)
            t = m.dot_T(a, b)
            addend = math.ldexp(t, sab - 256)
            accf = b2f(acc)
            total = accf + addend
            if Fraction(total) != Fraction(accf) + Fraction(addend):         # double khong chinh xac -> bo
                continue
            checked += 1
            expect = f2b(total)
            if total == 0:
                expect = 0                                                    # tong chinh xac 0 -> +0
            self.assertEqual(m.dot(acc, a, b, sa, sb), expect,
                             f"acc={acc:08x} a={a:08x} b={b:08x} sa={sa} sb={sb}")
        self.assertGreater(checked, 20000)


class TestBlockFlow(unittest.TestCase):
    """amax -> sscale -> cvt_mx -> cvt_f32 tren block 32 phan tu: sai so luong tu bi chan."""

    def test_flow_error_bound(self):
        rng = random.Random(4)
        for _ in range(300):
            e0 = rng.randint(-100, 100)
            vals = [f2b(math.ldexp(rng.uniform(-2, 2), e0)) for _ in range(32)]
            mx_e = 0
            for i in range(0, 32, 2):
                mx_e = m.amax(mx_e, vals[i], vals[i + 1])
            s = m.sscale(mx_e)
            words = []
            for w in range(4):
                rd = 0
                for p in range(4):
                    i = 8 * w + 2 * p
                    rd = m.cvt_mx(rd, vals[i], vals[i + 1], s, p)
                words.append(rd)
            unit = math.ldexp(1.0, s - 127)
            for w in range(4):
                for e in range(8):
                    x = b2f(vals[8 * w + e])
                    xq = b2f(m.cvt_f32(words[w], e, s))
                    # |x/unit| < 8 va luoi toi da cach nhau 2, bi saturate o 6 -> sai so <= 2 * unit
                    self.assertLessEqual(abs(x - xq), 2 * unit)

    def test_block_with_nan_scale(self):
        vals = [f2b(1.0)] * 30 + [m.POS_INF, f2b(2.0)]
        mx_e = 0
        for i in range(0, 32, 2):
            mx_e = m.amax(mx_e, vals[i], vals[i + 1])
        self.assertEqual(m.sscale(mx_e), 0xFF)


if __name__ == "__main__":
    unittest.main(verbosity=1)
