"""Sinh du lieu cho kernel mau Phase 5: mx_data.h (dau vao FP32 + ket qua mong doi tu golden model)
va mx_data.json (de check_p5.py so voi tham chieu FP32).
Dung: python3 -I gen_p5_data.py <thu_muc_ra>   (can PYTHONPATH tro toi mx/golden)"""
import json, math, random, struct, sys
import mxfp4 as g

SEED = 20261214
NB = 32                      # so block moi vector (1024 phan tu)


def f32(x):
    return struct.unpack('<I', struct.pack('<f', x))[0]


def f32v(bits):
    return struct.unpack('<f', struct.pack('<I', bits))[0]


def make_vec(rng, kind):
    """Moi block mot kieu phan bo khac nhau de phu cac gia tri scale."""
    out = []
    for b in range(NB):
        mode = (b + kind) % 9
        blk = []
        for _ in range(32):
            if mode == 0:   v = rng.gauss(0, 1)
            elif mode == 1: v = rng.gauss(0, 1) * 2.0 ** (b % 11 - 5)
            elif mode == 2: v = 0.0                                   # block toan 0 -> scale 0
            elif mode == 3: v = -abs(rng.gauss(0, 3))                 # toan am
            elif mode == 4: v = rng.uniform(-1, 1) * 1e-3
            elif mode == 5: v = rng.gauss(0, 1) * (40.0 if _ == 7 else 1.0)   # co outlier
            elif mode == 6: v = rng.choice([0.5, 1, 1.5, 2, 3, 4, 6, -0.5, -6]) * 2.0 ** (b % 5 - 2)  # dung luoi
            elif mode == 7: v = rng.gauss(0, 1) * 1e4
            else:           # hoa dung diem giua luoi E2M1 (RNE chon mantissa chan) + 1 phan tu bao hoa; max = 7.9 -> scale 1
                v = 7.9 if _ == 0 else rng.choice([0.25, 0.75, 1.25, 1.75, 2.5, 3.5, 5.0]) * rng.choice([1, -1])
            blk.append(f32(v))
        out.append(blk)
    return out


def quantize(blk):
    """Dung dung chuoi lenh phan cung: amax x16 -> sscale -> cvt.mx x16."""
    m = 0
    for i in range(0, 32, 2):
        m = g.amax(m, blk[i], blk[i + 1])
    s = g.sscale(m)
    words = []
    for k in range(4):
        w = 0
        for p in range(4):
            w = g.cvt_mx(w, blk[8 * k + 2 * p], blk[8 * k + 2 * p + 1], s, p)
        words.append(w)
    return s, words


def main(outdir):
    rng = random.Random(SEED)
    A = make_vec(rng, 0)
    B = make_vec(rng, 3)
    qa = [quantize(x) for x in A]
    qb = [quantize(x) for x in B]
    acc = 0
    for b in range(NB):
        for k in range(4):
            acc = g.dot(acc, qa[b][1][k], qb[b][1][k], qa[b][0], qb[b][0])
    # tham chieu FP32 tren du lieu goc (chua luong tu hoa), tinh bang double
    ref = sum(f32v(a) * f32v(b) for x, y in zip(A, B) for a, b in zip(x, y))
    sabs = sum(abs(f32v(a) * f32v(b)) for x, y in zip(A, B) for a, b in zip(x, y))
    def hl(name, vals, fmt):
        return 'static const %s %s[%d] = {\n%s};\n' % (fmt[0], name, len(vals),
               ''.join('  ' + ', '.join(fmt[1] % v for v in vals[i:i + 8]) + ',\n' for i in range(0, len(vals), 8)))
    h = ['/* Sinh boi gen_p5_data.py (seed %d). Khong sua tay. */' % SEED,
         '#include <stdint.h>', '#define MX_NB %d' % NB]
    h.append(hl('in_a', [v for blk in A for v in blk], ('uint32_t', '0x%08xu')))
    h.append(hl('in_b', [v for blk in B for v in blk], ('uint32_t', '0x%08xu')))
    h.append(hl('exp_scale_a', [q[0] for q in qa], ('uint8_t', '0x%02x')))
    h.append(hl('exp_scale_b', [q[0] for q in qb], ('uint8_t', '0x%02x')))
    h.append(hl('exp_pay_a', [w for q in qa for w in q[1]], ('uint32_t', '0x%08xu')))
    h.append(hl('exp_pay_b', [w for q in qb for w in q[1]], ('uint32_t', '0x%08xu')))
    h.append('#define EXP_DOT ((uint32_t)0x%08xu)\n' % acc)
    open(outdir + '/mx_data.h', 'w').write('\n'.join(h))
    json.dump({'nb': NB, 'seed': SEED, 'exp_dot': acc, 'exp_dot_value': f32v(acc), 'ref_fp32_double': ref,
               'sum_abs': sabs}, open(outdir + '/mx_data.json', 'w'), indent=1)
    print('seed %d, NB=%d, EXP_DOT=0x%08x (%.9g), ref=%.9g, sum|ab|=%.9g' % (SEED, NB, acc, f32v(acc), ref, sabs))


if __name__ == '__main__':
    main(sys.argv[1])
