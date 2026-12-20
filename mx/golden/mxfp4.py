"""Golden model bit-exact cho MXFP4 (E2M1 + scale UE8M0), theo docs/MXFP4_ISA.md (ban 3).

Quy uoc:
  - FP32 la so nguyen 32 bit (bit pattern), giong trong x-register.
  - Gia tri chinh xac dung fractions.Fraction, nen khong co sai so ngoai y muon.
  - Moi ham ung voi mot lenh: amax, sscale, cvt_mx, cvt_f32, dot.
"""
from fractions import Fraction

NAN_CANON = 0x7FC00000          # NaN FP32 canonical
POS_INF = 0x7F800000
NEG_INF = 0xFF800000
SCALE_NAN = 0xFF                # UE8M0: 0xFF = NaN (block NaN)

# ---------------------------------------------------------------- E2M1 (FP4)
# Do lon (khong dau) theo code[2:0]: 000 001 010 011 100 101 110 111
E2M1_MAG = [Fraction(0), Fraction(1, 2), Fraction(1), Fraction(3, 2),
            Fraction(2), Fraction(3), Fraction(4), Fraction(6)]


def e2m1_decode(code):
    """code 4 bit -> (am: bool, do_lon: Fraction). Giu dau cua 0 (1000 = -0)."""
    return bool((code >> 3) & 1), E2M1_MAG[code & 7]


def round_to_e2m1(mag):
    """mag >= 0 (Fraction) -> code do lon 3 bit. RNE tren luoi, hoa chon mantissa chan, saturate o 6."""
    if mag >= E2M1_MAG[7]:
        return 7
    best = 0
    for code in range(1, 8):
        d_new = abs(mag - E2M1_MAG[code])
        d_best = abs(mag - E2M1_MAG[best])
        # hoa: chon code chan (bit mantissa = 0)
        if d_new < d_best or (d_new == d_best and code % 2 == 0):
            best = code
    return best


# ---------------------------------------------------------------- UE8M0 (scale)
def scale_value(s):
    """Gia tri cua scale 8 bit: 2^(s-127). s == 0xFF la NaN -> None."""
    if s == SCALE_NAN:
        return None
    return Fraction(2) ** (s - 127)


# ---------------------------------------------------------------- FP32
def f32_fields(bits):
    return (bits >> 31) & 1, (bits >> 23) & 0xFF, bits & 0x7FFFFF


def f32_is_nan(bits):
    _, e, m = f32_fields(bits)
    return e == 255 and m != 0


def f32_is_inf(bits):
    _, e, m = f32_fields(bits)
    return e == 255 and m == 0


def f32_to_fraction(bits):
    """Gia tri chinh xac (co dau) cua FP32 huu han, ke ca subnormal. -0 va +0 deu cho 0."""
    s, e, m = f32_fields(bits)
    assert e != 255, "Inf/NaN khong co gia tri huu han"
    if e == 0:
        val = Fraction(m) * Fraction(2) ** -149
    else:
        val = Fraction((1 << 23) | m) * Fraction(2) ** (e - 127 - 23)
    return -val if s else val


def fraction_to_f32(x, zero_sign=0):
    """Fraction -> bit pattern FP32, lam tron RNE, ho tro subnormal, tran -> Inf.
    x == 0 thi tra ve 0 voi dau zero_sign. Tong khac 0 lam tron ve 0 thi mang dau cua x."""
    if x == 0:
        return zero_sign << 31
    neg = x < 0
    a = -x if neg else x
    # e = floor(log2(a))
    e = a.numerator.bit_length() - a.denominator.bit_length()
    while Fraction(2) ** e > a:
        e -= 1
    while Fraction(2) ** (e + 1) <= a:
        e += 1
    e_eff = max(e, -126)                         # duoi -126 la subnormal: luoi co dinh 2^-149
    quantum = Fraction(2) ** (e_eff - 23)
    q = a / quantum
    n = q.numerator // q.denominator
    rem = q - n
    if rem > Fraction(1, 2) or (rem == Fraction(1, 2) and n % 2 == 1):
        n += 1
    sign = 1 if neg else 0
    if n < (1 << 23):                            # subnormal (hoac lam tron ve 0)
        return (sign << 31) | n
    if n == (1 << 24):                           # lam tron tran sang binade tren
        n = 1 << 23
        e_eff += 1
    exp_field = e_eff + 127
    if exp_field >= 255:
        return (sign << 31) | POS_INF
    return (sign << 31) | (exp_field << 23) | (n - (1 << 23))


def exp_fp32(bits):
    """Truong exponent 8 bit (co bias), bo dau. Zero/subnormal cho 0, Inf/NaN cho 255."""
    return (bits >> 23) & 0xFF


# ---------------------------------------------------------------- Lenh
def amax(rd, rs1, rs2):
    """mx.amax: rd = {24'b0, max(rd[7:0], exp(rs1), exp(rs2))}. rd[31:8] dau vao bi bo qua."""
    return max(rd & 0xFF, exp_fp32(rs1), exp_fp32(rs2))


def sscale(rs1):
    """mx.sscale: E = rs1[7:0]. E == 255 -> 0xFF. Nguoc lai S = (E <= 2) ? 0 : E - 2."""
    e = rs1 & 0xFF
    if e == 255:
        return SCALE_NAN
    return 0 if e <= 2 else e - 2


def quantize_elem(x_bits, s):
    """FP32 -> nibble E2M1 voi scale s. Khong DAZ: subnormal duoc dung dung gia tri."""
    if s == SCALE_NAN:
        return 0b0000                            # block NaN
    sign, e, m = f32_fields(x_bits)
    if f32_is_nan(x_bits):
        return 0b0000                            # NaN -> 0000
    if f32_is_inf(x_bits):
        return (sign << 3) | 0b111               # Inf -> saturate +-6
    v = abs(f32_to_fraction(x_bits)) * Fraction(2) ** (127 - s)   # chinh xac
    return (sign << 3) | round_to_e2m1(v)        # 0 / lam tron ve 0 giu dau


def cvt_mx(rd, rs1, rs2, s, p):
    """mx.cvt.mx: rs1 -> nibble 2p, rs2 -> nibble 2p+1 cua rd, cac nibble khac giu nguyen."""
    n0 = quantize_elem(rs1, s)
    n1 = quantize_elem(rs2, s)
    shift = 8 * p                                # nibble 2p bat dau o bit 4*(2p)
    mask = 0xFF << shift
    return (rd & ~mask & 0xFFFFFFFF) | (((n1 << 4) | n0) << shift)


def cvt_f32(word, e, s):
    """mx.cvt.f32: FP32( phan tu e cua word * 2^(s-127) ). s == 0xFF -> NaN canonical."""
    if s == SCALE_NAN:
        return NAN_CANON
    neg, mag = e2m1_decode((word >> (4 * e)) & 0xF)
    val = mag * scale_value(s)
    return fraction_to_f32(-val if neg else val, zero_sign=1 if neg else 0)


def dot_T(a, b):
    """T = sum A[i]*B[i], so nguyen theo don vi 0.25, |T| <= 1152."""
    t = 0
    for i in range(8):
        na, ma = e2m1_decode((a >> (4 * i)) & 0xF)
        nb, mb = e2m1_decode((b >> (4 * i)) & 0xF)
        prod = int(ma * mb * 4)                  # ma, mb la boi cua 0.5 nen ma*mb*4 la so nguyen
        t += -prod if (na != nb) else prod
    return t


def dot(acc, a, b, sa, sb):
    """mx.dot: RNE_FP32(acc + T * 2^(sa+sb-254) / 4), mot lan lam tron."""
    if sa == SCALE_NAN or sb == SCALE_NAN:
        return NAN_CANON
    if f32_is_nan(acc):
        return NAN_CANON
    if f32_is_inf(acc):
        return acc
    t = dot_T(a, b)
    addend = Fraction(t, 4) * Fraction(2) ** (sa + sb - 254)     # t == 0 -> +0
    total = f32_to_fraction(acc) + addend
    return fraction_to_f32(total, zero_sign=0)   # tong chinh xac = 0 -> +0


def fadd(acc, y):
    """mx.fadd (MXFP4): rd = RNE_FP32(acc + y). NaN -> NaN chuan; Inf + (-Inf) -> NaN chuan; Inf + huu han = Inf;
    tong chinh xac = 0 -> +0 (cung quy uoc voi mx.dot, KHONG theo IEEE khi (-0) + (-0))."""
    if f32_is_nan(acc) or f32_is_nan(y):
        return NAN_CANON
    ai, yi = f32_is_inf(acc), f32_is_inf(y)
    if ai and yi:
        return NAN_CANON if (acc >> 31) != (y >> 31) else acc
    if ai:
        return acc
    if yi:
        return y
    return fraction_to_f32(f32_to_fraction(acc) + f32_to_fraction(y), zero_sign=0)
