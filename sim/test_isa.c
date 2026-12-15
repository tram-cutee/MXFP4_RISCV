/* Chuong trinh kiem tra core: ALU, shift, so sanh, branch, load/store byte/half, jalr, nhan/chia mem */
#define OUT (*(volatile unsigned int *)0x10000000)
static void pc(char c) { OUT = c; }
static void ps(const char *s) { while (*s) pc(*s++); }
static void pd(int v) { char b[12]; int n = 0; if (v < 0) { pc('-'); v = -v; } do { b[n++] = '0' + v % 10; v /= 10; } while (v); while (n) pc(b[--n]); }
static int fails;
#define CHECK(id, got, exp) do { if ((got) != (exp)) { fails++; ps("FAIL test "); pd(id); ps("\n"); } } while (0)

static int inc(int x) { return x + 1; }
static int fib(int n) { return n < 2 ? n : fib(n - 1) + fib(n - 2); }

int main(void) {
    volatile int a = -5, b = 3;
    volatile unsigned ua = 0xFFFFFFFBu, ub = 3;
    CHECK(1, a + b, -2);
    CHECK(2, a - b, -8);
    CHECK(3, a < b, 1);
    CHECK(4, ua < ub, 0);
    CHECK(5, a >> 1, -3);
    CHECK(6, ua >> 1, 0x7FFFFFFD);
    CHECK(7, a << 2, -20);
    CHECK(8, a & b, 3);
    CHECK(9, a | b, -5);
    CHECK(10, a ^ b, -8);
    /* branch co dau / khong dau */
    int r = 0;
    if (a < b) r |= 1;
    if (ua < ub) r |= 2;       /* khong duoc vao */
    if (a >= b) r |= 4;        /* khong duoc vao */
    if (ua >= ub) r |= 8;
    if (a != b) r |= 16;
    if (a == a) r |= 32;
    CHECK(11, r, 1 | 8 | 16 | 32);
    /* load/store byte, half */
    volatile unsigned int w = 0x11223344u;
    volatile unsigned char *p = (volatile unsigned char *)&w;
    volatile unsigned short *h = (volatile unsigned short *)&w;
    CHECK(12, p[0], 0x44);
    CHECK(13, p[1], 0x33);
    CHECK(14, p[3], 0x11);
    CHECK(15, h[0], 0x3344);
    CHECK(16, h[1], 0x1122);
    p[1] = 0xAA;
    CHECK(17, w, 0x1122AA44u);
    h[1] = 0xBEEF;
    CHECK(18, w, 0xBEEFAA44u);
    volatile signed char sc = -1; volatile unsigned char uc = 0xFF;
    volatile short ss = -2;       volatile unsigned short us = 0xFFFE;
    CHECK(19, (int)sc, -1);
    CHECK(20, (int)uc, 255);
    CHECK(21, (int)ss, -2);
    CHECK(22, (int)us, 65534);
    /* jalr qua con tro ham, de quy */
    int (*volatile f)(int) = inc;
    CHECK(23, f(5), 6);
    CHECK(24, fib(10), 55);
    /* nhan/chia phan mem (libgcc) */
    volatile int m = 1234, n = 7;
    CHECK(25, m * n, 8638);
    CHECK(26, m / n, 176);
    CHECK(27, m % n, 2);
    if (fails == 0) ps("PASS: tat ca test dat\n");
    else { ps("TONG SO LOI: "); pd(fails); pc('\n'); }
    return fails;
}
