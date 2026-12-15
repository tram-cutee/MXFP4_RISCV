"""Sinh du lieu cho nhan ma tran MXFP4: C[MxN] = A[MxK] * B[KxN], weight va activation deu la MXFP4.
A luong tu hoa theo hang (doc theo K), B luong tu hoa theo cot (luu chuyen vi Bt[N][K]), block 32 phan tu doc theo K.
Ket qua mong doi C tinh bang golden model theo dung chuoi mx.dot (acc FP32, 4 word moi block, theo thu tu k tang dan).
Dung: PYTHONPATH=mx/golden python3 gen_matmul_data.py <thu_muc_ra>"""
import json, random, struct, sys
import mxfp4 as g
from gen_p5_data import f32, f32v, quantize

SEED = 20261215
M, N, K = 8, 8, 64
KB = K // 32


def make(rng, rows, scale_of_row):
    return [[f32(rng.gauss(0, 1) * scale_of_row(r, c)) for c in range(K)] for r in range(rows)]


def main(outdir):
    rng = random.Random(SEED)
    A = make(rng, M, lambda r, c: 2.0 ** (r % 5 - 2))          # activation, moi hang mot muc scale
    Bt = make(rng, N, lambda r, c: 2.0 ** ((c // 32) - 1))     # weight (da chuyen vi), moi block K mot muc scale
    qa = [[quantize(A[i][32 * b:32 * b + 32]) for b in range(KB)] for i in range(M)]
    qb = [[quantize(Bt[j][32 * b:32 * b + 32]) for b in range(KB)] for j in range(N)]
    C, ref, sabs = [], [], []
    for i in range(M):
        for j in range(N):
            acc = 0
            for b in range(KB):
                for k in range(4):
                    acc = g.dot(acc, qa[i][b][1][k], qb[j][b][1][k], qa[i][b][0], qb[j][b][0])
            C.append(acc)
            terms = [f32v(A[i][t]) * f32v(Bt[j][t]) for t in range(K)]
            ref.append(sum(terms)); sabs.append(sum(abs(t) for t in terms))

    def arr(ctype, name, vals, fmt):
        body = ''.join('  ' + ', '.join(fmt % v for v in vals[i:i + 8]) + ',\n' for i in range(0, len(vals), 8))
        return 'static const %s %s[%d] = {\n%s};\n' % (ctype, name, len(vals), body)

    h = ['/* Sinh boi gen_matmul_data.py (seed %d). Khong sua tay. */' % SEED, '#include <stdint.h>',
         '#define MM_M %d' % M, '#define MM_N %d' % N, '#define MM_K %d' % K, '#define MM_KB %d' % KB]
    h.append(arr('uint32_t', 'in_a', [v for r in A for v in r], '0x%08xu'))
    h.append(arr('uint32_t', 'in_bt', [v for r in Bt for v in r], '0x%08xu'))
    h.append(arr('uint32_t', 'exp_c', C, '0x%08xu'))
    open(outdir + '/mx_matmul_data.h', 'w').write('\n'.join(h))
    rel = [abs(f32v(c) - r) / s if s else 0.0 for c, r, s in zip(C, ref, sabs)]
    json.dump({'M': M, 'N': N, 'K': K, 'seed': SEED, 'exp_c': C, 'max_err_vs_sum_abs': max(rel),
               'mean_err_vs_sum_abs': sum(rel) / len(rel)}, open(outdir + '/mx_matmul.json', 'w'), indent=1)
    print('M=%d N=%d K=%d seed %d: max err %.4f%% mean %.4f%% cua sum|a*b|' % (M, N, K, SEED, 100 * max(rel), 100 * sum(rel) / len(rel)))


if __name__ == '__main__':
    main(sys.argv[1])
