"""Do do sau logic (so muc LUT4, uoc luong bang Yosys) giua cac thanh ghi cua mxfp4_unit, theo tung tang.
Hieu chuan voi Quartus (Cyclone IV): baseline riscv_32i sau 32 muc <-> duong toi han 18.5 ns (~0.58 ns/muc).
Day la uoc luong tuong doi; ket qua cuoi cung lay tu Timing Analyzer cua Quartus.
Dung: python3 lut_depth.py <file.sv[,file2.sv,...]> [top=mxfp4_unit]"""
import json, subprocess, sys, tempfile, os, re, collections

src = sys.argv[1]
top = sys.argv[2] if len(sys.argv) > 2 else 'mxfp4_unit'
tmp = tempfile.mkdtemp()
js = os.path.join(tmp, 'n.json')
ys = ('read_verilog -sv %s\nhierarchy -top %s\nproc; flatten; opt; techmap; opt\nabc -lut 4\nopt_clean\nwrite_json %s\n'
      % (src.replace(',', ' '), top, js))
open(tmp + '/s.ys', 'w').write(ys)
subprocess.run(['yosys', '-q', tmp + '/s.ys'], check=True, capture_output=True)
m = json.load(open(js))['modules'][top]

names = {}
for n, d in sorted(m['netnames'].items(), key=lambda kv: (not re.match(r's\d_', kv[0]), kv[0])):   # uu tien ten thanh ghi s<N>_
    if n.startswith('$'):
        continue
    for i, b in enumerate(d['bits']):
        if isinstance(b, int):
            names.setdefault(b, '%s[%d]' % (n, i))

drv = {}
ends = []                      # (ten, bit)
for cn, c in m['cells'].items():
    t = c['type']
    if t == '$lut':
        drv[c['connections']['Y'][0]] = c['connections']['A']
    elif t.startswith('$_DFF') or t.startswith('$_SDFF') or t.startswith('$_ALDFF'):
        for port in ('D', 'E', 'R', 'S'):
            if port in c['connections']:
                for b in c['connections'][port]:
                    ends.append((names.get(c['connections']['Q'][0], cn), b))
for pn, p in m['ports'].items():
    if p['direction'] == 'output':
        for i, b in enumerate(p['bits']):
            ends.append(('%s[%d]' % (pn, i), b))

sys.setrecursionlimit(100000)
memo = {}
def depth(b):
    if not isinstance(b, int) or b not in drv:
        return 0
    if b in memo:
        return memo[b]
    memo[b] = 0
    d = 1 + max([depth(x) for x in drv[b]] + [0])
    memo[b] = d
    return d

grp = collections.defaultdict(lambda: (0, ''))
for n, b in ends:
    d = depth(b)
    g = re.match(r'(s\d_|result|scale_\w+|\w+?_)', n)
    key = g.group(1) if g else n
    if d > grp[key][0]:
        grp[key] = (d, n)
print('%-14s %6s   %s' % ('nhom dich', 'muc', 'diem cuoi sau nhat'))
for k, (d, n) in sorted(grp.items()):
    print('%-14s %6d   %s' % (k, d, n))
print('tong LUT4:', sum(1 for c in m['cells'].values() if c['type'] == '$lut'))
