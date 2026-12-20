/* mxfp4.h - macro .insn cho lenh MXFP4 (custom-0 = 0x0B, custom-1 = 0x2B). Khong can sua GCC/binutils.
 * Ma hoa: xem docs/MXFP4_ISA.md muc 3 va 12.
 *
 * Quy uoc:
 *  - FP32 la bit pattern uint32_t trong thanh ghi x (khong dung kieu float).
 *  - Chi so scale s la hang so 0..7 (toan hang "i"), vi nam trong ma lenh.
 *  - Moi lenh co tac dung phu len scale file (mx.sscale, mx.sset, mx.lds) deu la asm volatile + "memory",
 *    de compiler khong dao thu tu so voi lenh doc scale (mx.dot, mx.cvt.f32, mx.sget, mx.sts).
 *  - "+r" cho rd khi rd la accumulator / gia tri merge (mx.dot, mx.amax, mx.cvt.mx).
 */
#ifndef MXFP4_H
#define MXFP4_H

#include <stdint.h>

/* ---- Bo nho: payload va scale ------------------------------------------------------------------
 * Mot block 32 phan tu = 16 byte = 4 word; word k chua phan tu 8k..8k+7, phan tu i o bit [4i+3:4i].
 * dmem bo qua addr[1:0] cua lw/sw nen payload lech can le se doc SAI ma khong bao loi.
 * Vi vay dung mx_payload_t (aligned 16) va _Static_assert ben duoi. */
typedef struct { uint32_t w[4]; } __attribute__((aligned(16))) mx_payload_t;
_Static_assert(sizeof(mx_payload_t) == 16, "mx_payload_t phai dung 16 byte");
_Static_assert(_Alignof(mx_payload_t) == 16, "mx_payload_t phai can le 16 byte");

/* Mang payload/scale co can le dung, kem kiem tra luc bien dich. */
#define MX_PAYLOAD_ARRAY(name, nblocks)                                                         \
    static mx_payload_t name[(nblocks)];                                                        \
    _Static_assert(_Alignof(mx_payload_t) >= 16, #name ": payload phai can le >= 16 byte");     \
    _Static_assert(sizeof(name) == 16u * (nblocks), #name ": moi block phai dung 16 byte")


/* ---- custom-0: R-type  funct7 | rs2 | rs1 | funct3 | rd | 0x0B ------------------------------------*/

/* mx.dot rd, rs1, rs2 : rd = RNE_FP32(rd + sum_{i<8} A[i]*B[i] * 2^(S[sa]+S[sb]-256)). funct7 = sa | sb<<3 */
#define MX_DOT(acc, a, b, sa, sb) \
    __asm__ volatile(".insn r 0x0b, 0, %3, %0, %1, %2" \
                     : "+r"(acc) : "r"(a), "r"(b), "i"((sa) | ((sb) << 3)) : "memory")

/* mx.cvt.mx rd, rs1, rs2 : nibble 2p <- FP32 rs1, nibble 2p+1 <- FP32 rs2, chia scale S[s]; cac nibble khac cua rd giu nguyen.
 * funct7 = p | s<<2. Mot word payload day du = 4 lenh p = 0..3 tren cung rd. */
#define MX_CVT_MX(rd, x0, x1, s, p) \
    __asm__ volatile(".insn r 0x0b, 1, %3, %0, %1, %2" \
                     : "+r"(rd) : "r"(x0), "r"(x1), "i"((p) | ((s) << 2)) : "memory")

/* mx.cvt.f32 rd, rs1 : rd = FP32 cua phan tu e (0..7) trong word rs1, nhan 2^(S[s]-127). funct7 = e | s<<3 */
#define MX_CVT_F32(rd, word, s, e) \
    __asm__ volatile(".insn r 0x0b, 2, %2, %0, %1, x0" \
                     : "=r"(rd) : "r"(word), "i"((e) | ((s) << 3)) : "memory")

/* mx.amax rd, rs1, rs2 : rd = {24'b0, max(rd[7:0], exp(rs1), exp(rs2))}. Phai khoi tao rd = 0 truoc chuoi. */
#define MX_AMAX(acc, x0, x1) \
    __asm__ volatile(".insn r 0x0b, 3, 0, %0, %1, %2" : "+r"(acc) : "r"(x0), "r"(x1) : "memory")

/* mx.sscale rs1 : S[s] = scale tu max exponent rs1[7:0] (0xFF neu Inf/NaN). funct7 = s */
#define MX_SSCALE(s, max_exp) \
    __asm__ volatile(".insn r 0x0b, 4, %1, x0, %0, x0" : : "r"(max_exp), "i"(s) : "memory")

/* mx.sget rd : rd = S[s] */
#define MX_SGET(rd, s) \
    __asm__ volatile(".insn r 0x0b, 5, %1, %0, x0, x0" : "=r"(rd) : "i"(s) : "memory")

/* mx.sset rs1 : S[s] = rs1[7:0] */
#define MX_SSET(s, val) \
    __asm__ volatile(".insn r 0x0b, 6, %1, x0, %0, x0" : : "r"(val), "i"(s) : "memory")

/* mx.fadd rd, rs1 : rd = RNE_FP32(rd + rs1), phep cong FP32 chinh xac tren bo cong X1-X3 cua khoi MX (funct3 = 111, funct7 = 0, rs2 = x0).
 * Tong chinh xac bang 0 cho +0; NaN -> NaN chuan 0x7FC00000. Dung de gop cac accumulator ma khong can soft-float. */
#define MX_FADD(acc, y) \
    __asm__ volatile(".insn r 0x0b, 7, 0, %0, %1, x0" : "+r"(acc) : "r"(y) : "memory")

/* ---- custom-1 ------------------------------------------------------------------------------------*/

/* mx.lds s, imm(rs1) : S[s] = mem8[rs1 + imm] (zero-extend), khong ghi GPR. Chi so s nam o truong rd (x<s>). */
#define MX_LDS(s, ptr, imm) \
    __asm__ volatile(".insn i 0x2b, 4, x%0, %1, %2" : : "i"(s), "r"(ptr), "i"(imm) : "memory")

/* mx.sts s, imm(rs1) : mem8[rs1 + imm] = S[s]. Chi so s nam o truong rs2 (x<s>). */
#define MX_STS(s, ptr, imm) \
    __asm__ volatile(".insn s 0x2b, 0, x%0, %2(%1)" : : "i"(s), "r"(ptr), "i"(imm) : "memory")

/* ================================ Kernel dung phan cung ==========================================*/

#ifndef MX_QOPT
#define MX_QOPT 0
#endif

#if MX_QOPT == 0
/* Luong tu hoa 1 block 32 FP32 -> 4 word payload + 1 byte scale. Dung scale index 0 lam cho scratch.
 * Chuoi lenh: amax x16 -> sscale -> cvt.mx x16 -> sts. */
static inline void mx_quantize_block(const uint32_t *x /* 32 FP32 */, mx_payload_t *dst, uint8_t *scale_dst)
{
    uint32_t m = 0;
    for (int i = 0; i < 32; i += 2) MX_AMAX(m, x[i], x[i + 1]);
    MX_SSCALE(0, m);
    for (int k = 0; k < 4; k++) {
        const uint32_t *p = x + 8 * k;
        uint32_t w = 0;
        MX_CVT_MX(w, p[0], p[1], 0, 0);
        MX_CVT_MX(w, p[2], p[3], 0, 1);
        MX_CVT_MX(w, p[4], p[5], 0, 2);
        MX_CVT_MX(w, p[6], p[7], 0, 3);
        dst->w[k] = w;
    }
    MX_STS(0, scale_dst, 0);
}

#else
/* ---- Luong tu hoa da xep lich (MX_QOPT = 1) -------------------------------------------------------
 * Cung ket qua bit-exact voi ban tren; chi doi thu tu lenh de tranh stall cua pipeline:
 *  - tai (lw) truoc lenh dung no 1-2 buoc: tranh load-use stall;
 *  - amax dung 2 accumulator xen ke (m0, m1): hai amax phu thuoc nhau cach nhau >= 6 slot, khong dinh RAW;
 *  - cvt.mx xen ke 4 word dich (w0..w3): cung ly do; khong khoi tao w (4 lenh p = 0..3 ghi de du 8 nibble);
 *  - mx.amax / mx.cvt.mx cach nhau 3 slot (lw, lw, MX) nen lenh GPR o slot +3 la mot lenh MX, khong roi vao xung dot cong ghi.
 * Thu tu lenh trong ma nguon = thu tu phat (lenh asm volatile co "memory" khong bi doi cho).
 * Da thu them: tai truoc cac cap cua pass 2 truoc sscale, hoac giu 12 thanh ghi tu pass 1 sang pass 2 - deu cham hon
 * (compiler doi lai thu tu / tang xung dot cong ghi), nen khong dung. */
#define MXQ_LD(k)       uint32_t r##k##a = x[2 * (k)], r##k##b = x[2 * (k) + 1]   /* khai bao + tai cap k (phan tu 2k, 2k+1) */
#define MXQ_AM(m, k)    MX_AMAX(m, r##k##a, r##k##b)
#define MXQ_CV(w, k, p) MX_CVT_MX(w, r##k##a, r##k##b, 0, p)
#define MXQ_ST(v, k)   (dst->w[k] = (v))

static inline void mx_quantize_block(const uint32_t *x /* 32 FP32 */, mx_payload_t *dst, uint8_t *scale_dst)
{
    uint32_t m0 = 0, m1 = 0;
    /* pass 1: max exponent cua 32 phan tu = 16 lenh amax (cap k = phan tu 2k, 2k+1) */
    {
    MXQ_LD(0);  MXQ_LD(1);  MXQ_AM(m0, 0);
    MXQ_LD(2);  MXQ_AM(m1, 1);   MXQ_LD(3);  MXQ_AM(m0, 2);
    MXQ_LD(4);  MXQ_AM(m1, 3);   MXQ_LD(5);  MXQ_AM(m0, 4);
    MXQ_LD(6);  MXQ_AM(m1, 5);   MXQ_LD(7);  MXQ_AM(m0, 6);
    MXQ_LD(8);  MXQ_AM(m1, 7);   MXQ_LD(9);  MXQ_AM(m0, 8);
    MXQ_LD(10); MXQ_AM(m1, 9);   MXQ_LD(11); MXQ_AM(m0, 10);
    MXQ_LD(12); MXQ_AM(m1, 11);  MXQ_LD(13); MXQ_AM(m0, 12);
    MXQ_LD(14); MXQ_AM(m1, 13);  MXQ_LD(15); MXQ_AM(m0, 14);
    MXQ_AM(m1, 15);
    }
    /* gop 2 accumulator: m0 = max(m0, m1). exp cua rs la bit [30:23] nen dich m1 len 23. */
    uint32_t t = m1 << 23;
    __asm__ volatile(".insn r 0x0b, 3, 0, %0, %1, x0" : "+r"(m0) : "r"(t) : "memory");
    MX_SSCALE(0, m0);
    /* pass 2: 32 FP32 -> 4 word payload. Thu tu cvt: p = 0..3, moi p lan luot word 0..3 (cap 4k+p). */
    uint32_t w0, w1, w2, w3;
    __asm__ volatile("" : "=r"(w0), "=r"(w1), "=r"(w2), "=r"(w3));   /* khong can gia tri ban dau */
    {
    MXQ_LD(0);  MXQ_LD(4);  MXQ_CV(w0, 0, 0);
    MXQ_LD(8);  MXQ_CV(w1, 4, 0);   MXQ_LD(12); MXQ_CV(w2, 8, 0);
    MXQ_LD(1);  MXQ_CV(w3, 12, 0);  MXQ_LD(5);  MXQ_CV(w0, 1, 1);
    MXQ_LD(9);  MXQ_CV(w1, 5, 1);   MXQ_LD(13); MXQ_CV(w2, 9, 1);
    MXQ_LD(2);  MXQ_CV(w3, 13, 1);  MXQ_LD(6);  MXQ_CV(w0, 2, 2);
    MXQ_LD(10); MXQ_CV(w1, 6, 2);   MXQ_LD(14); MXQ_CV(w2, 10, 2);
    MXQ_LD(3);  MXQ_CV(w3, 14, 2);  MXQ_LD(7);  MXQ_CV(w0, 3, 3);
    MXQ_LD(11); MXQ_CV(w1, 7, 3);   MXQ_LD(15); MXQ_CV(w2, 11, 3);
    MXQ_CV(w3, 15, 3);
    }
    MXQ_ST(w0, 0); MXQ_ST(w1, 1); MXQ_ST(w2, 2); MXQ_ST(w3, 3);
    MX_STS(0, scale_dst, 0);
}
#endif

static inline void mx_quantize(const uint32_t *x, mx_payload_t *dst, uint8_t *scales, int nblocks)
{
    for (int b = 0; b < nblocks; b++) mx_quantize_block(x + 32 * b, dst + b, scales + b);
}

/* Tich vo huong cua hai vector da luong tu hoa. Tra ve FP32 (bit pattern). acc khoi tao 0.
 * Scale cua A nap vao S0, cua B nap vao S1 bang mx.lds (khong qua GPR). */
static inline uint32_t mx_dot_vec(const mx_payload_t *a, const uint8_t *sa,
                                  const mx_payload_t *b, const uint8_t *sb, int nblocks)
{
    uint32_t acc = 0;
    for (int i = 0; i < nblocks; i++) {
        MX_LDS(0, sa + i, 0);
        MX_LDS(1, sb + i, 0);
        uint32_t a0 = a[i].w[0], a1 = a[i].w[1], a2 = a[i].w[2], a3 = a[i].w[3];
        uint32_t b0 = b[i].w[0], b1 = b[i].w[1], b2 = b[i].w[2], b3 = b[i].w[3];
        MX_DOT(acc, a0, b0, 0, 1);
        MX_DOT(acc, a1, b1, 0, 1);
        MX_DOT(acc, a2, b2, 0, 1);
        MX_DOT(acc, a3, b3, 0, 1);
    }
    return acc;
}

#endif /* MXFP4_H */
