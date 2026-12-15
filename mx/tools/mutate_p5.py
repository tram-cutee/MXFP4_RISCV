"""Mutation test cho kernel mau Phase 5: moi mutant sua mot cho trong mxfp4.h / mx_kernels.c / du lieu mong doi,
roi bien dich + chay tren CPU. Mutant 'song' (chuong trinh van PASS) la lo hong test. Du lieu: sinh san boi gen_p5_data.py (W/mx_data.h)
Dung: python3 mutate_p5.py [W=/tmp/mx_p5]   (da chay run_p5.sh truoc)"""
import os, re, shutil, subprocess, sys, tempfile

REPO = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..'))
W = sys.argv[1] if len(sys.argv) > 1 else '/tmp/mx_p5'
SW = REPO + '/mx/sw'


def flip_first_word(txt, arr):
    i = txt.index(arr + '[') ; i = txt.index('= {', i); j = txt.index('0x', i)
    n = int(txt[j:j + 10], 16) ^ 0x10
    return txt[:j] + '0x%08x' % n + txt[j + 10:]


# (ten, file, old, new)   file 'data' = mx_data.h
MUT = [
 ('payload A mong doi sai 1 bit', 'data', lambda t: flip_first_word(t, 'exp_pay_a')),
 ('scale B mong doi sai', 'data', lambda t: re.sub(r'(exp_scale_b\[32\] = \{\n  0x)([0-9a-f])', lambda m: m.group(1) + ('0' if m.group(2) != '0' else '1'), t, 1)),
 ('EXP_DOT sai 1 bit', 'data', lambda t: re.sub(r'(#define EXP_DOT \(\(uint32_t\)0x)([0-9a-f]{8})', lambda m: m.group(1) + '%08x' % (int(m.group(2), 16) ^ 1), t)),
 ('MX_DOT dung scale index sai', 'mxfp4.h', lambda t: t.replace('MX_DOT(acc, a0, b0, 0, 1)', 'MX_DOT(acc, a0, b0, 1, 1)')),
 ('MX_DOT doi cho Sa/Sb trong ma hoa', 'mxfp4.h', lambda t: t.replace('"i"((sa) | ((sb) << 3))', '"i"((sb) | ((sa) << 3))')),
 ('MX_CVT_MX sai p', 'mxfp4.h', lambda t: t.replace('MX_CVT_MX(w, p[2], p[3], 0, 1)', 'MX_CVT_MX(w, p[2], p[3], 0, 0)')),
 ('MX_CVT_MX p/s dao vi tri trong funct7', 'mxfp4.h', lambda t: t.replace('"i"((p) | ((s) << 2))', '"i"((s) | ((p) << 3))')),
 ('MX_LDS nap sai mang', 'mxfp4.h', lambda t: t.replace('MX_LDS(1, sb + i, 0)', 'MX_LDS(1, sa + i, 0)')),
 ('MX_LDS sai imm', 'mxfp4.h', lambda t: t.replace('MX_LDS(0, sa + i, 0)', 'MX_LDS(0, sa + i, 1)')),
 ('MX_STS luu sai chi so', 'mxfp4.h', lambda t: t.replace('MX_STS(0, scale_dst, 0)', 'MX_STS(1, scale_dst, 0)')),
 ('MX_SSCALE sai chi so', 'mxfp4.h', lambda t: t.replace('MX_SSCALE(0, m)', 'MX_SSCALE(1, m)')),
 ('amax chi lay mot nua', 'mxfp4.h', lambda t: t.replace('for (int i = 0; i < 32; i += 2) MX_AMAX(m, x[i], x[i + 1]);', 'for (int i = 0; i < 16; i += 2) MX_AMAX(m, x[i], x[i + 1]);')),
 ('khong khoi tao amax = 0', 'mxfp4.h', lambda t: t.replace('uint32_t m = 0;\n    for', 'uint32_t m = 0xFF;\n    for')),
 ('bo can le 16 -> 4 (phai loi bien dich)', 'mxfp4.h', lambda t: t.replace('aligned(16)))', 'aligned(4)))')),
 ('C thuan: bo luat hoa RNE', 'mx_kernels.c', lambda t: t.replace('(frac || (j & 1))', 'frac')),
 ('C thuan: scale sai', 'mx_kernels.c', lambda t: t.replace('(m <= 2) ? 0 : m - 2', '(m <= 3) ? 0 : m - 3')),
 ('C thuan: bao hoa sai', 'mx_kernels.c', lambda t: t.replace('10, 14, 20 }', '10, 14, 24 }')),
 ('C thuan: bo dau', 'mx_kernels.c', lambda t: t.replace('((v >> 31) << 3 | code)', '(code)')),
 ('C thuan dot: sai bang gia tri', 'mx_kernels.c', lambda t: t.replace('0, 1, 2, 3, 4, 6, 8, 12, 0, -1', '0, 1, 2, 3, 4, 6, 8, 11, 0, -1')),
]


def sh(cmd, **kw):
    return subprocess.run(cmd, shell=True, capture_output=True, text=True, **kw)


def main():
    surv = []
    for name, which, fn in MUT:
        tmp = tempfile.mkdtemp(prefix='mp5_')
        sw = tmp + '/sw'; shutil.copytree(SW, sw, ignore=shutil.ignore_patterns('__pycache__'))
        dat = tmp + '/d'; os.mkdir(dat); shutil.copy(W + '/mx_data.h', dat)
        path = dat + '/mx_data.h' if which == 'data' else sw + '/' + which
        t = open(path).read(); t2 = fn(t)
        if t2 == t:
            print('KHONG KHOP MAU:', name); surv.append(name + ' (mau)'); continue
        open(path, 'w').write(t2)
        out = tmp + '/out'; os.mkdir(out)
        r = sh('cd %s/sim && EXTRA="-I%s -I%s" OUT=%s bash build.sh %s/mx_kernels.c' % (REPO, sw, dat, out, sw))
        if r.returncode != 0:
            print('bat (loi bien dich): ', name); continue
        r = sh('cd %s/mx/sim && VVP_ARGS="+expect_illegal=0" ./run_iverilog.sh %s %s/mx/tb/tb_mx_cpu.sv 3000000' % (REPO, out, REPO))
        ok = bool(re.search(r'^FAILS 0$', r.stdout, re.M)) and r.stdout.count('PASS') >= 2
        print(('SONG   ' if ok else 'bat    (chay)  ') + name)
        if ok: surv.append(name)
        shutil.rmtree(tmp)
    print('\nMutant song:', surv if surv else 'khong co')
    return 1 if surv else 0


if __name__ == '__main__':
    sys.exit(main())
