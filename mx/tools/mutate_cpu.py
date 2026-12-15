#!/usr/bin/env python3
# Mutation test cho CPU+MX: sua RTL (ban sao trong thu muc tam), chay lai p3_func / p3_illegal, phai thay it nhat 1 chuong trinh FAIL.
import subprocess, shutil, os, sys, tempfile
REPO = '/home/claude/work/repo'
P3 = '/home/claude/scratch/p3'
P4 = '/home/claude/scratch/p4'
TB = REPO + '/mx/tb/tb_mx_cpu.sv'
FILES = ['ALU.sv','Control_Unit.sv','Datapath.sv','Hazard_Unit.sv','regfile.sv','riscv_32i.sv','imem.sv','dmem.sv','top.sv',
         'mx/rtl/mxfp4_unit.sv','mx/rtl/scale_regfile.sv']
MUT = [
 ('bo ~PCSrcE trong scaleStall', 'Hazard_Unit.sv', "(hitE | hitM | hitW) & ~PCSrcE", "(hitE | hitM | hitW)"),
 ('bo hitW', 'Hazard_Unit.sv', "(hitE | hitM | hitW)", "(hitE | hitM)"),
 ('bo hitM', 'Hazard_Unit.sv', "(hitE | hitM | hitW)", "(hitE | hitW)"),
 ('bo hitE', 'Hazard_Unit.sv', "(hitE | hitM | hitW)", "(hitM | hitW)"),
 ('hit khong xet chi so Sb', 'Hazard_Unit.sv', "wire hitW = ScaleWriteW & ((ScaleIdxW == ScaleIdxAD) | (ScaleReadBD & (ScaleIdxW == ScaleIdxBD)));", "wire hitW = ScaleWriteW & (ScaleIdxW == ScaleIdxAD);"),
 ('hit khong so chi so (stall moi writer)', 'Hazard_Unit.sv', "wire hitE = ScaleWriteE & ((ScaleIdxE == ScaleIdxAD) | (ScaleReadBD & (ScaleIdxE == ScaleIdxBD)));", "wire hitE = ScaleWriteE;"),
 ('hit xet Sb ca khi ScaleReadBD = 0', 'Hazard_Unit.sv', "wire hitM = ScaleWriteM & ((ScaleIdxM == ScaleIdxAD) | (ScaleReadBD & (ScaleIdxM == ScaleIdxBD)));", "wire hitM = ScaleWriteM & ((ScaleIdxM == ScaleIdxAD) | (ScaleIdxM == ScaleIdxBD));"),
 ('lwStall thieu rd lam nguon', 'Hazard_Unit.sv', "| (UsesRdSrcD & (RdE == RdD) & (RdE != 0))", ""),
 ('ForwardCE: W truoc M', 'Hazard_Unit.sv', "if ((RdE == RdM) & RegWriteM & (RdE != 0))      ForwardCE = 2'b10;\n        else if ((RdE == RdW) & RegWriteW & (RdE != 0)) ForwardCE = 2'b01;", "if ((RdE == RdW) & RegWriteW & (RdE != 0))      ForwardCE = 2'b01;\n        else if ((RdE == RdM) & RegWriteM & (RdE != 0)) ForwardCE = 2'b10;"),
 ('ForwardCE luon 00', 'Hazard_Unit.sv', "if ((RdE == RdM) & RegWriteM & (RdE != 0))      ForwardCE = 2'b10;", "if (1'b0)      ForwardCE = 2'b10;"),
 ('ForwardCE bo nhanh W', 'Hazard_Unit.sv', "else if ((RdE == RdW) & RegWriteW & (RdE != 0)) ForwardCE = 2'b01;", ""),
 ('FlushE thieu scaleStall', 'Hazard_Unit.sv', "assign FlushE = lwStall | scaleStall | PCSrcE;", "assign FlushE = lwStall | PCSrcE;"),
 ('StallD thieu scaleStall', 'Hazard_Unit.sv', "assign StallD = lwStall | scaleStall;", "assign StallD = lwStall;"),
 ('regfile cong 4 khong bypass', 'regfile.sv', "rd4 <= (a4 != 0) ? ((we3 && a3 == a4) ? wd3 : rf[a4]) : 0;", "rd4 <= (a4 != 0) ? rf[a4] : 0;"),
 ('illegal sset khong xet f7[6:3]', 'Control_Unit.sv', "3'b110: begin MXLegalD = (funct7[6:3] == 4'b0);", "3'b110: begin MXLegalD = 1'b1;"),
 ('illegal amax khong xet f7', 'Control_Unit.sv', "MXLegalD = (funct7 == 7'b0);", "MXLegalD = 1'b1;"),
 ('illegal cvt.mx chi xet f7[6]', 'Control_Unit.sv', "MXLegalD = (funct7[6:5] == 2'b0);", "MXLegalD = ~funct7[6];"),
 ('f3=111 hop le', 'Control_Unit.sv', "default: MXLegalD = 1'b0;", "default: MXLegalD = 1'b1;"),
 ('illegal_seen bat o tang D', 'Control_Unit.sv', "else if (IllegalE) illegal_seen <= 1'b1;", "else if (IllegalD) illegal_seen <= 1'b1;"),
 ('MXValidE khong flush', 'Control_Unit.sv', "end else if (FlushE) begin\n            MXValidE <= 1'b0; ScaleWriteE <= 1'b0; ScaleIdxE <= 3'b0; IllegalE <= 1'b0;", "end else if (FlushE) begin\n            ScaleWriteE <= 1'b0; ScaleIdxE <= 3'b0; IllegalE <= 1'b0;"),
 ('ScaleWriteE khong flush', 'Control_Unit.sv', "end else if (FlushE) begin\n            MXValidE <= 1'b0; ScaleWriteE <= 1'b0;", "end else if (FlushE) begin\n            MXValidE <= 1'b0;"),
 ('IllegalE khong flush', 'Control_Unit.sv', "ScaleIdxE <= 3'b0; IllegalE <= 1'b0; ScaleStoreE <= 1'b0; ScaleLoadE <= 1'b0;\n        end else begin", "ScaleIdxE <= 3'b0; ScaleStoreE <= 1'b0; ScaleLoadE <= 1'b0;\n        end else begin"),
 ('scale reset = 0', 'scale_regfile.sv', "sr[i] <= 8'd127;", "sr[i] <= 8'd0;"),
 ('sget ResultSrc sai (10)', 'Control_Unit.sv', "14'b1_000_0_00_0_11_0_00_0", "14'b1_000_0_00_0_10_0_00_0"),
 ('ScaleIdxW tre mot chu ky', 'Control_Unit.sv', "ScaleWriteW <= ScaleWriteM; ScaleIdxW <= ScaleIdxM;", "ScaleWriteW <= ScaleWriteM; ScaleIdxW <= ScaleIdxE;"),
 ('ScaleDataW lay sai (rs1 thay vi byte unit)', 'Datapath.sv', "ScaleDataW <= mx_scale_wdata;", "ScaleDataW <= SrcAE[7:0];"),
 ('acc lay RD2 thay RD3', 'Datapath.sv', "RD3E <= RD3D;", "RD3E <= RD2D;"),
 ('MX ket qua khong vao ResultW', 'Datapath.sv', "(ResultSrcW == 2'b11) ? MXResultW : 2'bxx;", "(ResultSrcW == 2'b11) ? ALUResultW : 2'bxx;"),
 ('sscale idx lay tu rs2', 'Control_Unit.sv', ": C1Sts ? Rs2field[2:0] : funct7[2:0];", ": C1Sts ? Rs2field[2:0] : funct7[5:3];"),
 ('lds chi so lay sai bit', 'Control_Unit.sv', "assign ScaleIdxD     = C1Lds ? Rdfield[2:0]", "assign ScaleIdxD     = C1Lds ? Rdfield[3:1]"),
 ('sts chi so doc sai (funct7)', 'Control_Unit.sv', ": C1Sts ? Rs2field[2:0] : funct7[2:0];", ": C1Sts ? funct7[2:0] : funct7[2:0];"),
 ('sts ScaleIdxAD sai', 'Control_Unit.sv', "assign ScaleIdxAD    = C1Sts ? Rs2field[2:0] : ScaleIdxARaw;", "assign ScaleIdxAD    = ScaleIdxARaw;"),
 ('sts khong la reader (khong stall)', 'Control_Unit.sv', "assign ScaleReadAD   = (ScaleReadARaw & MXLegalD) | C1Sts;", "assign ScaleReadAD   = (ScaleReadARaw & MXLegalD);"),
 ('lds khong la writer', 'Control_Unit.sv', "wire   ScaleWriteD   = (ScaleWriteRaw & MXLegalD) | C1Lds;", "wire   ScaleWriteD   = (ScaleWriteRaw & MXLegalD);"),
 ('lds ResultSrc = 01', 'Control_Unit.sv', "C1Lds ? 14'b0_000_0_01_0_00_0_00_0 :", "C1Lds ? 14'b0_000_0_01_0_01_0_00_0 :"),
 ('lds RegWrite = 1', 'Control_Unit.sv', "C1Lds ? 14'b0_000_0_01_0_00_0_00_0 :", "C1Lds ? 14'b1_000_0_01_0_00_0_00_0 :"),
 ('lds MemWrite = 1', 'Control_Unit.sv', "C1Lds ? 14'b0_000_0_01_0_00_0_00_0 :", "C1Lds ? 14'b0_000_0_01_1_00_0_00_0 :"),
 ('sts MemWrite = 0', 'Control_Unit.sv', "C1Sts ? 14'b0_001_0_01_1_00_0_00_0 :", "C1Sts ? 14'b0_001_0_01_0_00_0_00_0 :"),
 ('sts ImmSrc = I', 'Control_Unit.sv', "C1Sts ? 14'b0_001_0_01_1_00_0_00_0 :", "C1Sts ? 14'b0_000_0_01_1_00_0_00_0 :"),
 ('lds ImmSrc = S', 'Control_Unit.sv', "C1Lds ? 14'b0_000_0_01_0_00_0_00_0 :", "C1Lds ? 14'b0_001_0_01_0_00_0_00_0 :"),
 ('sts RegWrite = 1', 'Control_Unit.sv', "C1Sts ? 14'b0_001_0_01_1_00_0_00_0 :", "C1Sts ? 14'b1_001_0_01_1_00_0_00_0 :"),
 ('0x2B khong bao illegal', 'Control_Unit.sv', "| C1Illegal;", ";"),
 ('sts bo kiem tra bit du tru', 'Control_Unit.sv', "(funct3 == 3'b000) & (Rs2field[4:3] == 2'b00);", "(funct3 == 3'b000);"),
 ('lds bo kiem tra bit du tru', 'Control_Unit.sv', "(funct3 == 3'b100) & (Rdfield[4:3]  == 2'b00);", "(funct3 == 3'b100);"),
 ('lds chap nhan funct3 = 101', 'Control_Unit.sv', "wire C1Lds  = C1 & (funct3 == 3'b100)", "wire C1Lds  = C1 & (funct3[2] & ~funct3[1])"),
 ('ScaleStoreE khong flush', 'Control_Unit.sv', "IllegalE <= 1'b0; ScaleStoreE <= 1'b0; ScaleLoadE <= 1'b0;\n        end else begin", "IllegalE <= 1'b0; ScaleLoadE <= 1'b0;\n        end else begin"),
 ('ScaleLoadE khong flush', 'Control_Unit.sv', "IllegalE <= 1'b0; ScaleStoreE <= 1'b0; ScaleLoadE <= 1'b0;\n        end else begin", "IllegalE <= 1'b0; ScaleStoreE <= 1'b0;\n        end else begin"),
 ('ScaleLoadW tre/sai', 'Control_Unit.sv', "ScaleLoadW <= ScaleLoadM;", "ScaleLoadW <= ScaleLoadE;"),
 ('lds ghi byte tu unit thay vi bo nho', 'Datapath.sv', ".wdata(ScaleLoadW ? ReadDataW[7:0] : ScaleDataW)", ".wdata(ScaleDataW)"),
 ('lds lay sai byte', 'Datapath.sv', "ScaleLoadW ? ReadDataW[7:0]", "ScaleLoadW ? ReadDataW[15:8]"),
 ('sts du lieu = rs2 thay vi scale', 'Datapath.sv', "assign WriteDataSelM = ScaleStoreM ? {24'b0, scale_s} : WriteDataRawM;", "assign WriteDataSelM = WriteDataRawM;"),
 ('sts doc scale theo W', 'Datapath.sv', ".ridx_s(ScaleIdxM)", ".ridx_s(ScaleIdxW)"),
 ('scale_s doc cong a', 'mx/rtl/scale_regfile.sv', "assign rdata_s = sr[ridx_s];", "assign rdata_s = sr[ridx_a];"),
]
def run(prog, args, tbmax):
    r = subprocess.run(['vvp','-n','tbsim.vvp'] + args, cwd=prog, capture_output=True, text=True, timeout=300)
    o = r.stdout
    return 'PASS' in o.split('\n')[-6:].__str__() or ('\nPASS' in o), o
def build(tmp, prog, tbmax):
    srcs = [os.path.join(tmp, f) for f in FILES]
    r = subprocess.run(['iverilog','-g2012','-o',os.path.join(prog,'mut.vvp'),'-P','tb_mx_cpu.MAX_CYCLES=%d' % tbmax] + srcs + [TB], capture_output=True, text=True)
    return r.returncode == 0, r.stderr
NILL = int(open(REPO + '/mx/tests/p3_illegal.count').read())
NILL4 = int(open(REPO + '/mx/tests/p4_illegal.count').read())
alive = []
for name, f, old, new in MUT:
    tmp = tempfile.mkdtemp()
    for x in FILES:
        os.makedirs(os.path.dirname(os.path.join(tmp, x)), exist_ok=True); shutil.copy(os.path.join(REPO, x), os.path.join(tmp, x))
    s = open(os.path.join(tmp, [x for x in FILES if x.endswith(f)][0]), 'rb').read().decode().replace('\r\n', '\n')
    if s.count(old) != 1:
        print('KHONG KHOP MAU (%d lan):' % s.count(old), name); alive.append(name + ' (mau)'); continue
    open(os.path.join(tmp, [x for x in FILES if x.endswith(f)][0]), 'w').write(s.replace(old, new))
    res = []
    for prog, args, tbmax in ((P3 + '/func', ['+expect_illegal=0'], 60000), (P3 + '/ill', ['+expect_illegal=1', '+illegal_count=%d' % NILL], 6000),
                              (P4 + '/func', ['+expect_illegal=0'], 20000), (P4 + '/ill', ['+expect_illegal=1', '+illegal_count=%d' % NILL4], 6000)):
        ok, err = build(tmp, prog, tbmax)
        if not ok: res.append('COMPILE-ERR'); print(err[:300]); continue
        r = subprocess.run(['vvp','-n','mut.vvp'] + args, cwd=prog, capture_output=True, text=True, timeout=300)
        res.append('pass' if '\nPASS' in r.stdout else 'FAIL')
    caught = 'FAIL' in res or 'COMPILE-ERR' in res
    print(('bi bat  ' if caught else 'SONG    '), res, '-', name)
    if not caught: alive.append(name)
    shutil.rmtree(tmp)
print('\nMutant song:', alive)
