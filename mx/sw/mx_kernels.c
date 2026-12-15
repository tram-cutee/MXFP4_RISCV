/* Kernel mau Phase 5: luong tu hoa 1 vector FP32 -> MXFP4, tich vo huong hai vector MXFP4.
 * So sanh: (1) lenh MX (mxfp4.h), (2) C thuan RV32I toi uu (so nguyen), (3) C thuan viet "ngay thang" bang float (soft-float).
 * Ket qua mong doi lay tu golden model Python (mx_data.h). Do cycle bang bo dem o 0x10000008. */
#include "mxfp4.h"
#include "mx_data.h"

#define OUT (*(volatile uint32_t *)0x10000000)
#define CYCLE (*(volatile uint32_t *)0x10000008)

static void pc(char c) { OUT = (uint32_t)c; }
static void ps(const char *s) { while (*s) pc(*s++); }
static void pu(uint32_t v) { char b[11]; int n = 0; do { b[n++] = '0' + v % 10; v /= 10; } while (v); while (n) pc(b[--n]); }
static void ph(uint32_t v) { ps("0x"); for (int i = 28; i >= 0; i -= 4) pc("0123456789abcdef"[(v >> i) & 15]); }
static void line(const char *tag, uint32_t v, int hex) { ps(tag); pc(' '); if (hex) ph(v); else pu(v); pc('\n'); }

MX_PAYLOAD_ARRAY(pay_a_hw, MX_NB);
MX_PAYLOAD_ARRAY(pay_b_hw, MX_NB);
MX_PAYLOAD_ARRAY(pay_a_sw, MX_NB);
static uint8_t sc_a_hw[MX_NB], sc_b_hw[MX_NB], sc_a_sw[MX_NB];

/* ----------------------------------------------------------------------------------------------
 * Baseline C thuan, so nguyen: luong tu hoa 1 block. Chi dung cho FP32 huu han (khong Inf/NaN).
 * w = |x| * 2^(127-S) * 4 (don vi 0.25), lam tron RNE len luoi E2M1 bang so sanh voi 7 diem giua. */
static void sw_quantize_block(const uint32_t *x, mx_payload_t *dst, uint8_t *scale_dst)
{
    static const uint8_t mid[7] = { 1, 3, 5, 7, 10, 14, 20 };
    uint32_t m = 0;
    for (int i = 0; i < 32; i++) { uint32_t e = (x[i] >> 23) & 0xFF; if (e > m) m = e; }
    uint32_t s = (m <= 2) ? 0 : m - 2;
    *scale_dst = (uint8_t)s;
    for (int k = 0; k < 4; k++) {
        uint32_t word = 0;
        for (int i = 0; i < 8; i++) {
            uint32_t v = x[8 * k + i];
            uint32_t e = (v >> 23) & 0xFF, man = v & 0x7FFFFF;
            if (e) man |= 0x800000; else e = 1;           /* subnormal: khong co hidden bit, exponent hieu dung = 1 */
            int r = 21 + (int)s - (int)e;                  /* w = man >> r */
            uint32_t wint = (r >= 32) ? 0 : (man >> r);
            uint32_t frac = (r >= 32) ? (man != 0) : ((man & ((1u << r) - 1)) != 0);
            uint32_t code = 0;
            for (int j = 0; j < 7; j++)
                code += (wint > mid[j]) || (wint == mid[j] && (frac || (j & 1)));
            word |= ((v >> 31) << 3 | code) << (4 * i);
        }
        dst->w[k] = word;
    }
}

/* Gia tri nibble theo don vi 0.5 (co dau) */
static const int8_t val2[16] = { 0, 1, 2, 3, 4, 6, 8, 12, 0, -1, -2, -3, -4, -6, -8, -12 };

static float bits2f(uint32_t b) { union { uint32_t u; float f; } c; c.u = b; return c.f; }
static uint32_t f2bits(float f) { union { uint32_t u; float f; } c; c.f = f; return c.u; }

/* Baseline toi uu: T nguyen cho moi word (8 phan tu), doi sang float mot lan, dich exponent, cong vao acc.
 * Cung cau truc lam tron voi lenh mx.dot (1 lan lam tron / word) nen mong doi KHOP BIT. */
static uint32_t sw_dot_opt(const mx_payload_t *a, const uint8_t *sa, const mx_payload_t *b, const uint8_t *sb, int nb)
{
    float acc = 0.0f;
    for (int i = 0; i < nb; i++) {
        int sh = (int)sa[i] + (int)sb[i] - 256;
        for (int k = 0; k < 4; k++) {
            uint32_t x = a[i].w[k], y = b[i].w[k];
            int t = 0;
            for (int j = 0; j < 8; j++) { t += val2[x & 15] * val2[y & 15]; x >>= 4; y >>= 4; }
            if (t) {
                uint32_t bt = f2bits((float)t);
                bt += (uint32_t)sh << 23;
                acc += bits2f(bt);
            }
        }
    }
    return f2bits(acc);
}

/* Baseline "ngay tho": giai ma tung phan tu ra float, nhan scale, nhan A*B, cong. Nhieu phep soft-float. Khong khop bit voi MX. */
static uint32_t sw_dot_naive(const mx_payload_t *a, const uint8_t *sa, const mx_payload_t *b, const uint8_t *sb, int nb)
{
    static const float lut[16] = { 0.0f, 0.5f, 1.0f, 1.5f, 2.0f, 3.0f, 4.0f, 6.0f,
                                   -0.0f, -0.5f, -1.0f, -1.5f, -2.0f, -3.0f, -4.0f, -6.0f };
    float acc = 0.0f;
    for (int i = 0; i < nb; i++) {
        float fa = bits2f(sa[i] ? ((uint32_t)sa[i] << 23) : 0x00400000u);
        float fb = bits2f(sb[i] ? ((uint32_t)sb[i] << 23) : 0x00400000u);
        for (int k = 0; k < 4; k++) {
            uint32_t x = a[i].w[k], y = b[i].w[k];
            for (int j = 0; j < 8; j++) {
                acc += (lut[x & 15] * fa) * (lut[y & 15] * fb);
                x >>= 4; y >>= 4;
            }
        }
    }
    return f2bits(acc);
}

static int fails;
static void check_eq(const char *name, uint32_t got, uint32_t exp)
{
    if (got != exp) { fails++; ps("FAIL "); ps(name); ps(" got "); ph(got); ps(" exp "); ph(exp); pc('\n'); }
}

static void check_quant(const char *name, const mx_payload_t *pay, const uint8_t *sc, const uint32_t *epay, const uint8_t *esc)
{
    int bad = 0;
    for (int b = 0; b < MX_NB; b++) {
        if (sc[b] != esc[b]) bad++;
        for (int k = 0; k < 4; k++) if (pay[b].w[k] != epay[4 * b + k]) bad++;
    }
    if (bad) { fails++; ps("FAIL "); ps(name); ps(" so o sai "); pu(bad); pc('\n'); }
}

int main(void)
{
    uint32_t t0, t1, t2, t3, t4, t5, t6, t7, t8;
    uint32_t d_hw, d_opt, d_naive;

    /* can le 16 byte luc chay (bo sung cho _Static_assert) */
    if (((uint32_t)pay_a_hw | (uint32_t)pay_b_hw | (uint32_t)pay_a_sw) & 15) { fails++; ps("FAIL align\n"); }

    t0 = CYCLE;
    mx_quantize(in_a, pay_a_hw, sc_a_hw, MX_NB);
    t1 = CYCLE;
    for (int b = 0; b < MX_NB; b++) sw_quantize_block(in_a + 32 * b, pay_a_sw + b, sc_a_sw + b);
    t2 = CYCLE;
    mx_quantize(in_b, pay_b_hw, sc_b_hw, MX_NB);

    t3 = CYCLE;
    d_hw = mx_dot_vec(pay_a_hw, sc_a_hw, pay_b_hw, sc_b_hw, MX_NB);
    t4 = CYCLE;
    d_opt = sw_dot_opt(pay_a_hw, sc_a_hw, pay_b_hw, sc_b_hw, MX_NB);
    t5 = CYCLE;
    d_naive = sw_dot_naive(pay_a_hw, sc_a_hw, pay_b_hw, sc_b_hw, MX_NB);
    t6 = CYCLE;
    (void)t7; (void)t8;

    check_quant("quantize A (MX)", pay_a_hw, sc_a_hw, exp_pay_a, exp_scale_a);
    check_quant("quantize B (MX)", pay_b_hw, sc_b_hw, exp_pay_b, exp_scale_b);
    check_quant("quantize A (C thuan)", pay_a_sw, sc_a_sw, exp_pay_a, exp_scale_a);
    check_eq("dot (MX)", d_hw, EXP_DOT);
    check_eq("dot (C thuan toi uu)", d_opt, EXP_DOT);

    line("QUANT_MX_CYCLES", t1 - t0, 0);
    line("QUANT_SW_CYCLES", t2 - t1, 0);
    line("DOT_MX_CYCLES", t4 - t3, 0);
    line("DOT_SWOPT_CYCLES", t5 - t4, 0);
    line("DOT_SWNAIVE_CYCLES", t6 - t5, 0);
    line("DOT_MX", d_hw, 1);
    line("DOT_SWOPT", d_opt, 1);
    line("DOT_SWNAIVE", d_naive, 1);
    line("DOT_EXPECTED", EXP_DOT, 1);
    line("FAILS", (uint32_t)fails, 0);
    ps(fails ? "FAIL\n" : "PASS\n");
    return fails;
}
