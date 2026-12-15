/* Nhan ma tran MXFP4: C[MxN] = A[MxK] * B[KxN], weight va activation deu MXFP4 (block 32 doc theo K).
 * (1) lenh MX: luong tu hoa A (theo hang) va Bt (theo cot) roi mx.dot; (2) C thuan RV32I so nguyen tren cung payload.
 * Ket qua mong doi lay tu golden model Python (mx_matmul_data.h). Do cycle bang bo dem o 0x10000008. */
#include "mxfp4.h"
#include "mx_matmul_data.h"

#define OUT (*(volatile uint32_t *)0x10000000)
#define CYCLE (*(volatile uint32_t *)0x10000008)

static void pc(char c) { OUT = (uint32_t)c; }
static void ps(const char *s) { while (*s) pc(*s++); }
static void pu(uint32_t v) { char b[11]; int n = 0; do { b[n++] = '0' + v % 10; v /= 10; } while (v); while (n) pc(b[--n]); }
static void ph(uint32_t v) { ps("0x"); for (int i = 28; i >= 0; i -= 4) pc("0123456789abcdef"[(v >> i) & 15]); }
static void line(const char *tag, uint32_t v) { ps(tag); pc(' '); pu(v); pc('\n'); }

MX_PAYLOAD_ARRAY(pay_a, MM_M * MM_KB);
MX_PAYLOAD_ARRAY(pay_bt, MM_N * MM_KB);
static uint8_t sc_a[MM_M * MM_KB], sc_bt[MM_N * MM_KB];
static uint32_t c_mx[MM_M * MM_N], c_sw[MM_M * MM_N];

/* Gia tri nibble theo don vi 0.5 (co dau) */
static const int8_t val2[16] = { 0, 1, 2, 3, 4, 6, 8, 12, 0, -1, -2, -3, -4, -6, -8, -12 };

static float bits2f(uint32_t b) { union { uint32_t u; float f; } c; c.u = b; return c.f; }
static uint32_t f2bits(float f) { union { uint32_t u; float f; } c; c.f = f; return c.u; }

/* Baseline C thuan so nguyen: cung cau truc lam tron voi mx.dot (1 lan lam tron / word) nen KHOP BIT. */
static uint32_t sw_dot(const mx_payload_t *a, const uint8_t *sa, const mx_payload_t *b, const uint8_t *sb, int nb)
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

int main(void)
{
    uint32_t t0, t1, t2, t3;
    int fails = 0;

    if (((uint32_t)pay_a | (uint32_t)pay_bt) & 15) { fails++; ps("FAIL align\n"); }

    t0 = CYCLE;
    mx_quantize(in_a, pay_a, sc_a, MM_M * MM_KB);            /* A: M hang, moi hang KB block */
    mx_quantize(in_bt, pay_bt, sc_bt, MM_N * MM_KB);         /* B chuyen vi: N cot, moi cot KB block */
    t1 = CYCLE;
    for (int i = 0; i < MM_M; i++)
        for (int j = 0; j < MM_N; j++)
            c_mx[i * MM_N + j] = mx_dot_vec(pay_a + i * MM_KB, sc_a + i * MM_KB, pay_bt + j * MM_KB, sc_bt + j * MM_KB, MM_KB);
    t2 = CYCLE;
    for (int i = 0; i < MM_M; i++)
        for (int j = 0; j < MM_N; j++)
            c_sw[i * MM_N + j] = sw_dot(pay_a + i * MM_KB, sc_a + i * MM_KB, pay_bt + j * MM_KB, sc_bt + j * MM_KB, MM_KB);
    t3 = CYCLE;

    int bad_mx = 0, bad_sw = 0;
    for (int n = 0; n < MM_M * MM_N; n++) {
        if (c_mx[n] != exp_c[n]) { if (!bad_mx) { ps("FAIL C(MX)["); pu(n); ps("] got "); ph(c_mx[n]); ps(" exp "); ph(exp_c[n]); pc('\n'); } bad_mx++; }
        if (c_sw[n] != exp_c[n]) { if (!bad_sw) { ps("FAIL C(SW)["); pu(n); ps("] got "); ph(c_sw[n]); ps(" exp "); ph(exp_c[n]); pc('\n'); } bad_sw++; }
    }
    fails += (bad_mx != 0) + (bad_sw != 0);

    line("MATMUL_QUANT_MX_CYCLES", t1 - t0);
    line("MATMUL_MX_CYCLES", t2 - t1);
    line("MATMUL_SW_CYCLES", t3 - t2);
    line("MATMUL_BAD_MX", (uint32_t)bad_mx);
    line("MATMUL_BAD_SW", (uint32_t)bad_sw);
    ps(fails ? "FAIL\n" : "PASS\n");
    return fails;
}
