"""So ket qua mo phong cua mx_kernels.c voi tham chieu FP32 (tinh bang double tren du lieu goc, chua luong tu hoa).
Dung: python3 -I check_p5.py <log_mo_phong> <mx_data.json>
Hai kiem tra:
  1. Chuong trinh tu bao PASS (khop bit voi golden model: payload, scale, dot).
  2. Sai so cua dot MXFP4 so voi tham chieu FP32 nam trong 5% cua tong |a_i*b_i| (sai so luong tu hoa 4 bit, khong phai loi phan cung)."""
import json, re, struct, sys

TOL = 0.05


def f(bits):
    return struct.unpack('<f', struct.pack('<I', bits))[0]


log = open(sys.argv[1]).read()
meta = json.load(open(sys.argv[2]))
v = {k: int(x, 0) for k, x in re.findall(r'^(DOT_\w+|FAILS) (0x[0-9a-f]+|\d+)$', log, re.M)}
cyc = {k: int(x) for k, x in re.findall(r'^(\w+_CYCLES) (\d+)$', log, re.M)}
ok = True
if 'PASS' not in log.split('FAILS')[-1] or v.get('FAILS', 1) != 0:
    print('FAIL: chuong trinh khong tu bao PASS'); ok = False
ref, sabs = meta['ref_fp32_double'], meta['sum_abs']
print('tham chieu FP32 (double) = %.9g, sum|ab| = %.9g' % (ref, sabs))
for name in ('DOT_MX', 'DOT_SWOPT', 'DOT_SWNAIVE'):
    val = f(v[name]); err = abs(val - ref)
    good = err <= TOL * sabs
    ok &= good
    print('%-12s = %.9g  sai so %.6g = %.3f%% sum|ab| (%.3f%% |ref|)  %s' % (name, val, err, 100 * err / sabs, 100 * err / abs(ref), 'OK' if good else 'VUOT NGUONG'))
print('MX khop bit voi golden: %s; SW toi uu khop bit: %s' % (v['DOT_MX'] == v['DOT_EXPECTED'], v['DOT_SWOPT'] == v['DOT_EXPECTED']))
nb = meta['nb']
print('\nHieu nang (chu ky, %d block = %d phan tu):' % (nb, nb * 32))
for tag, a, b in (('luong tu hoa 1 vector', 'QUANT_MX_CYCLES', 'QUANT_SW_CYCLES'),
                  ('dot vs C toi uu     ', 'DOT_MX_CYCLES', 'DOT_SWOPT_CYCLES'),
                  ('dot vs C ngay tho   ', 'DOT_MX_CYCLES', 'DOT_SWNAIVE_CYCLES')):
    print('  %s: MX %7d | C thuan %8d | x%.1f   (MX %.2f chu ky/phan tu)' % (tag, cyc[a], cyc[b], cyc[b] / cyc[a], cyc[a] / (nb * 32)))
print('\nKET QUA:', 'PASS' if ok else 'FAIL')
sys.exit(0 if ok else 1)
