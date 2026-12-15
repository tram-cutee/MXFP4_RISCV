#!/usr/bin/env python3
"""Mutation test cho logic hazard/kenh ghi MX cua kien truc B (Phase 6). Moi mutant sua mot cho trong RTL (ban sao trong thu muc tam),
chay tat ca chuong trinh p6 (da build san bang run_p6.sh trong $W, mac dinh /tmp/mx_p6) + p3_func/p4_func; mutant 'bi bat' neu co chuong trinh FAIL/TIMEOUT.
Dung: python3 mutate_p6.py [W]"""
import os, sys, shutil, subprocess, glob
R = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..'))
W = sys.argv[1] if len(sys.argv) > 1 else '/tmp/mx_p6'
T = '/tmp/mut_p6'
FILES = ['ALU.sv', 'Control_Unit.sv', 'Datapath.sv', 'Hazard_Unit.sv', 'regfile.sv', 'riscv_32i.sv', 'imem.sv', 'dmem.sv', 'top.sv']
MX = ['mx/rtl/mxfp4_unit.sv', 'mx/rtl/scale_regfile.sv']
H, C, D = 'Hazard_Unit.sv', 'Control_Unit.sv', 'Datapath.sv'
MUT = [
 ('H: bo rawE',                 H, 'wire rawE  = MXWriteE  &', 'wire rawE  = 1\'b0 &'),
 ('H: bo rawM',                 H, 'wire rawM  = MXWriteM  &', 'wire rawM  = 1\'b0 &'),
 ('H: bo rawX1',                H, 'wire rawX1 = MXWriteX1 &', 'wire rawX1 = 1\'b0 &'),
 ('H: bo rawX2',                H, 'wire rawX2 = MXWriteX2 &', 'wire rawX2 = 1\'b0 &'),
 ('H: rawE khong so rs2',       H, '((RdE  == Rs1D) | (RdE  == Rs2D) |', '((RdE  == Rs1D) |'),
 ('H: rawM khong so rs1',       H, '((RdM  == Rs1D) | (RdM  == Rs2D) |', '((RdM  == Rs2D) |'),
 ('H: rawX1 khong so rd (acc)', H, '(RdX1 == Rs2D) | (useRdD & (RdX1 == RdD)))', '(RdX1 == Rs2D))'),
 ('H: rawX2 khong so rd (acc)', H, '(RdX2 == Rs2D) | (useRdD & (RdX2 == RdD)))', '(RdX2 == Rs2D))'),
 ('H: rawE khong so rd (acc)',  H, '(RdE  == Rs2D) | (useRdD & (RdE  == RdD)))', '(RdE  == Rs2D))'),
 ('H: rawX2 so sanh voi RdX1',  H, '(RdX2 == Rs1D) | (RdX2 == Rs2D)', '(RdX1 == Rs1D) | (RdX2 == Rs2D)'),
 ('H: bo wawD',                 H, '| wawD | wbConflict', '| wbConflict'),
 ('H: wawD bo tang E',          H, '((MXWriteE & (RdE == RdD)) | (MXWriteM', '((MXWriteM'),
 ('H: wawD bo tang M',          H, '| (MXWriteM & (RdM == RdD)));', ');'),
 ('H: wawD them X2 (thua)',     H, '(MXWriteM & (RdM == RdD)));', '(MXWriteM & (RdM == RdD)) | (MXWriteX2 & (RdX2 == RdD)));'),
 ('H: wawD khong can RegWriteD', H, 'wire wawD  = RegWriteD & (', 'wire wawD  = 1\'b1 & ('),
 ('H: bo wbConflict',           H, '| wawD | wbConflict)', '| wawD)'),
 ('H: wbConflict khong loai rd=x0 (thua)', H, 'wire wbConflict = RegWriteD & (RdD != 5\'b0) & MXWriteX1;', 'wire wbConflict = RegWriteD & MXWriteX1;'),
 ('H: wbConflict o X2 (sai tang)', H, '(RdD != 5\'b0) & MXWriteX1;', '(RdD != 5\'b0) & MXWriteX2;'),
 ('H: wbConflict o M (sai tang)',  H, '(RdD != 5\'b0) & MXWriteX1;', '(RdD != 5\'b0) & MXWriteM;'),
 ('H: mxStall khong mask ~PCSrcE', H, '| wbConflict) & ~PCSrcE;', '| wbConflict);'),
 ('H: mxStall khong vao FlushE',  H, 'assign FlushE = lwStall | scaleStall | mxStall | PCSrcE;', 'assign FlushE = lwStall | scaleStall | PCSrcE;'),
 ('H: mxStall khong vao StallF',  H, 'assign StallF = lwStall | scaleStall | mxStall;', 'assign StallF = lwStall | scaleStall;'),
 ('H: mxStall khong vao StallD',  H, 'assign StallD = lwStall | scaleStall | mxStall;', 'assign StallD = lwStall | scaleStall;'),
 ('C: tag MX cho ca rd = x0',    C, 'wire   MXWriteD      = MXLegalD & MXWritesGprD & (Rdfield != 5\'b0);', 'wire   MXWriteD      = MXLegalD & MXWritesGprD;'),
 ('C: RegWriteW khong gom MX',   C, 'RegWriteW  <= RegWriteM | MXWriteX3;', 'RegWriteW  <= RegWriteM;'),
 ('C: ResultSrcW khong chon MX', C, 'ResultSrcW <= MXWriteX3 ? 2\'b11 : ResultSrcM;', 'ResultSrcW <= ResultSrcM;'),
 ('C: tag X1 lay tu E (rut ngan)', C, 'MXWriteX1 <= MXWriteM;', 'MXWriteX1 <= MXWriteE;'),
 ('C: tag X3 lay tu X1 (rut ngan)', C, 'MXWriteX3 <= MXWriteX2;', 'MXWriteX3 <= MXWriteX1;'),
 ('C: tag X2 khong reset khi reset', C, 'MXWriteM <= 1\'b0; MXWriteX1 <= 1\'b0; MXWriteX2 <= 1\'b0; MXWriteX3 <= 1\'b0;', 'MXWriteM <= 1\'b0; MXWriteX1 <= 1\'b0; MXWriteX3 <= 1\'b0;'),
 ('C: MXWriteE khong flush',     C, 'ScaleLoadE <= 1\'b0; MXWriteE <= 1\'b0;\n        end else begin', 'ScaleLoadE <= 1\'b0;\n        end else begin'),
 ('C: MX van RegWrite=1 o chinh', C, "assign MXCtrlD       = 14'b0_000_0_00_0_00_0_00_0;", "assign MXCtrlD       = (MXLegalD & MXWritesGprD) ? 14'b1_000_0_00_0_11_0_00_0 : 14'b0_000_0_00_0_00_0_00_0;"),
 ('D: RdW khong dung RdX3',      D, 'RdW <= MXWriteX3 ? RdX3 : RdM;', 'RdW <= RdM;'),
 ('D: RdX1 lay RdE',             D, 'RdX1 <= RdM;', 'RdX1 <= RdE;'),
 ('D: RdX2 lay RdM',             D, 'RdX2 <= RdX1;', 'RdX2 <= RdM;'),
 ('D: RdX3 lay RdX1',            D, 'RdX3 <= RdX2;', 'RdX3 <= RdX1;'),
 ('D: MXResultW lay gia tri tre', D, 'MXResultW <= MXResultX3;', 'MXResultW <= MXResultW;'),
]

def sh(cmd, cwd=None, timeout=900):
    return subprocess.run(cmd, shell=True, cwd=cwd, capture_output=True, text=True, timeout=timeout)

def progs():
    d = sorted(glob.glob(W + '/p6_*'))
    d += [x for x in (W + '_p4_p3/func', W + '_p4/func', '/tmp/mx_p6_p4/func', '/tmp/mx_p6_p4_p3/func') if os.path.isdir(x)]
    return [x for x in d if os.path.exists(x + '/imem.hex')]

def run_mut(name, f, old, new):
    shutil.rmtree(T, ignore_errors=True); os.makedirs(T + '/mx/rtl')
    for x in FILES: shutil.copy(os.path.join(R, x), T)
    for x in MX: shutil.copy(os.path.join(R, x), os.path.join(T, x))
    if f is not None:
        raw = open(os.path.join(T, f), 'rb').read().decode()
        s = raw.replace('\r\n', '\n')
        if s.count(old) != 1: return 'LOI-MAU(%d lan)' % s.count(old)
        s = s.replace(old, new)
        open(os.path.join(T, f), 'wb').write(s.replace('\n', '\r\n').encode())
    srcs = ' '.join('%s/%s' % (T, x) for x in ['ALU.sv', 'Control_Unit.sv', 'Datapath.sv', 'Hazard_Unit.sv', 'regfile.sv', 'riscv_32i.sv', 'imem.sv', 'dmem.sv', 'top.sv'] + MX)
    r = sh('iverilog -g2012 -o %s/x.vvp -P tb_mx_cpu.MAX_CYCLES=3000000 %s %s/mx/tb/tb_mx_cpu.sv' % (T, srcs, R))
    if r.returncode: return 'LOI-BIEN-DICH ' + r.stderr[:200]
    for d in progs():
        try:
            o = sh('vvp -n %s/x.vvp +expect_illegal=0' % T, cwd=d, timeout=300).stdout
        except subprocess.TimeoutExpired:
            return 'BAT (timeout) %s' % os.path.basename(d)
        if 'PASS' not in o: return 'BAT (%s)' % os.path.basename(d)
    return 'SONG'

if __name__ == '__main__':
    only = sys.argv[2] if len(sys.argv) > 2 else None
    base = run_mut('goc', None, '', '')
    print('goc (khong dot bien):', base); assert base == 'SONG'
    caught = 0; surv = []
    for i, (name, f, old, new) in enumerate(MUT):
        res = run_mut(name, f, old, new)
        print('%2d %-48s %s' % (i + 1, name, res), flush=True)
        if res.startswith('BAT'): caught += 1
        else: surv.append((name, res))
    print('Bat duoc %d / %d mutant' % (caught, len(MUT)))
    for s in surv: print('  song sot:', s)
