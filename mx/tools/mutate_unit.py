"""Mutation test cho mxfp4_unit (5 tang): moi mutant sua mot cho trong RTL, bien dich lai voi tb_mxfp4_unit.sv va
chay tren vector golden. Mutant 'song' (TB van PASS) la lo hong test hoac mutant tuong duong.
Dung: python3 mutate_unit.py"""
import os, subprocess, sys, tempfile
REPO = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..'))
SRC = REPO + '/mx/rtl/mxfp4_unit.sv'
TB = REPO + '/mx/tb/tb_mxfp4_unit.sv'
VEC = REPO + '/mx/vectors/'
src = open(SRC).read()
muts = [
 # ---- so hoc dot (cac tang M, X1, X2, X3)
 ("tie round-up (dot)",   "x3_ru = x3_f[2] & (x3_f[1] | x3_f[0] | x3_f[3]);", "x3_ru = x3_f[2];"),
 ("no sticky in align",   "x1_yop = {x1_ysh[26:1], x1_ysh[0] | x1_st};", "x1_yop = x1_ysh;"),
 ("no subnormal path",    "x2_ltot = (x2_eunc >= -12'sd126) ? (12'sd26 - $signed({7'b0, x2_p})) : (s3_ex + 12'sd126);", "x2_ltot = (12'sd26 - $signed({7'b0, x2_p}));"),
 ("no overflow->Inf",     "else if (x3_expf >= 12'sd255) dot_res = {s4_sr, 8'hFF, 23'b0};", "else if (1'b0) dot_res = 32'b0;"),
 ("zero sum -> -0 possible", "dot_res = 32'b0;                                    // trien tieu chinh xac -> +0", "dot_res = {s4_sr,31'b0};"),
 ("T==0 acc -0 not +0",   "m_sp_res = s1_a_zero ? 32'b0 : s1_acc;", "m_sp_res = s1_acc;"),
 ("carry no exp inc",     "x3_ef = x3_ef + 12'sd1;", "x3_ef = x3_ef;"),
 ("X2 doi dau sai (dung -s29 sai)", "x2_mag = x2_neg ? x2_s29r[27:0] : x2_s29[27:0];", "x2_mag = x2_s29[27:0];"),
 ("X2 s29r sai thu tu",   "x2_s29r = {2'b0, s3_yop} - {2'b0, s3_xf};", "x2_s29r = {2'b0, s3_xf} - {2'b0, s3_yop};"),
 ("X1 swap bo a_zero",    "x1_swap = s2_a_zero || (s2_eb > x1_ea);", "x1_swap = (s2_eb > x1_ea);"),
 ("X1 swap so sanh >=",   "x1_swap = s2_a_zero || (s2_eb > x1_ea);", "x1_swap = s2_a_zero || (s2_eb >= x1_ea);"),
 ("X1 diff nguong 27",    "if (x1_diff >= 12'sd27) begin", "if (x1_diff >= 12'sd26) begin"),
 ("X1 sub bo a_zero",     "x1_sub = s2_a_zero ? 1'b0 : (x1_sx ^ x1_sy);", "x1_sub = (x1_sx ^ x1_sy);"),
 ("M tong T thieu t_hi",  "wire signed [11:0] m_t_sum = s1_t_lo + s1_t_hi;", "wire signed [11:0] m_t_sum = s1_t_lo;"),
 ("E t_hi lay 4 tich dau","if (i < 4) begin", "if (i < 3) begin"),
 ("M exp thieu -256",     "- 12'sd256 + $signed({8'b0, m_t_tl});", "- 12'sd255 + $signed({8'b0, m_t_tl});"),
 ("M scale NaN thieu scale_b", "if (scale_a == 8'hFF || scale_b == 8'hFF || s1_a_nan)", "if (scale_a == 8'hFF || s1_a_nan)"),
 ("acc Inf giu acc",      "else if (s1_a_inf)                                    m_sp_res = s1_acc;", "else if (s1_a_inf)                                    m_sp_res = NAN_CANON;"),
 ("acc NaN not canonical", "if (scale_a == 8'hFF || scale_b == 8'hFF || s1_a_nan) m_sp_res = NAN_CANON;", "if (scale_a == 8'hFF || scale_b == 8'hFF) m_sp_res = NAN_CANON;"),
 # ---- cvt / cac lenh khac
 ("nibble order swap",    "({24'b0, nib1, nib0} << {s1_p, 3'b000})", "({24'b0, nib0, nib1} << {s1_p, 3'b000})"),
 ("cvt thr 5 ->gt5 as ge", "gt5  = (q > 6'd5)  | ((q == 6'd5)  & st);", "gt5  = (q >= 6'd5);"),
 ("cvt no saturate q",    "q = 6'd63;\n            end else if (j >= 12'sd0)", "q = 6'd20;\n            end else if (j >= 12'sd0)"),
 ("cvt sticky dropped",   "st = |(m & ((24'd1 << sh[4:0]) - 24'd1));", "st = 1'b0;"),
 ("S==FF cvt not zero",   "if (s == 8'hFF || nan) cvt_elem", "if (nan) cvt_elem"),
 ("inf -> 0000",          "else if (inf)          cvt_elem = {sign, 3'b111};", "else if (inf)          cvt_elem = 4'b0;"),
 ("cvt_f32 subnormal wrong", "else if (expf == 12'sd0)   cvt_f32_bits = {sign, 8'h00, 1'b1, half, 21'b0};", "else if (expf == 12'sd0)   cvt_f32_bits = {sign, 8'h00, 1'b0, half, 22'b0};"),
 ("amax no acc",          "wire [7:0] amax_01 = (acc[7:0] > ex1) ? acc[7:0] : ex1;", "wire [7:0] amax_01 = ex1;"),
 ("sscale E<=2 wrong",    "(rs1[7:0] <= 8'd2) ? 8'd0", "(rs1[7:0] <= 8'd1) ? 8'd0"),
 ("sget result",          "OP_SGET:    m_res = {24'b0, scale_a};", "OP_SGET:    m_res = {24'b0, scale_b};"),
 ("cvt_f32 e wrong",      "wire [3:0] n_nib = rs1[4*n_e +: 4];", "wire [3:0] n_nib = rs1[4*(n_e^3'd1) +: 4];"),
 # ---- scale va chi so
 ("scale_we on bubble",   "assign scale_we     = s1_valid &&", "assign scale_we     = "),
 ("scale_widx wrong",     "assign scale_widx   = s1_idx_a;", "assign scale_widx   = s1_idx_b;"),
 ("dot idx_b swapped",    "OP_DOT:     begin n_idx_a = funct7[2:0]; n_idx_b = funct7[5:3]; end", "OP_DOT:     begin n_idx_a = funct7[2:0]; n_idx_b = funct7[4:2]; end"),
 ("cvt_mx idx wrong",     "OP_CVT_MX:  begin n_idx_a = funct7[4:2];", "OP_CVT_MX:  begin n_idx_a = funct7[5:3];"),
 # ---- cac thanh ghi tang va valid (dac thu cua pipeline 5 tang)
 ("result khong gate valid", "if (s4_valid) result = s4_early ? s4_res : dot_res;", "result = s4_early ? s4_res : dot_res;"),
 ("s2_valid tre/sai",     "s2_valid <= s1_valid;  s2_early <= m_early;", "s2_valid <= valid;  s2_early <= m_early;"),
 ("s3_valid sai",         "s3_valid <= s2_valid;  s3_early <= s2_early;", "s3_valid <= s2_valid;  s3_early <= s1_op == OP_DOT ? s2_early : 1'b1;"),
 ("s3_res khong mang qua","s3_res <= s2_res;", "s3_res <= m_res;"),
 ("s4_res khong mang qua","s4_res <= s3_res;", "s4_res <= s2_res;"),
 ("s4 early sai",         "s4_valid <= s3_valid;  s4_early <= s3_early;", "s4_valid <= s3_valid;  s4_early <= s2_early;"),
 ("s3_ex sai",            "s3_ex <= x1_ex;", "s3_ex <= s2_eb;"),
 ("s3_sx sai",            "s3_sx <= x1_sx;", "s3_sx <= x1_sy;"),
 ("s4_sr sai",            "s4_sr <= x2_sr;", "s4_sr <= s3_sx;"),
 ("s4_eunc sai",          "s4_eunc <= x2_eunc;", "s4_eunc <= x2_ltot;"),
]
alive = []
tmp = tempfile.mkdtemp(prefix='mut_unit_')
for name, a, b in muts:
    if a not in src:
        print("KHONG TIM THAY:", name); alive.append(name + " (pattern)"); continue
    open(tmp + "/m.sv", "w").write(src.replace(a, b, 1))
    r = subprocess.run(["iverilog", "-g2012", "-o", tmp + "/m.vvp", tmp + "/m.sv", TB], capture_output=True, text=True)
    if r.returncode:
        print("COMPILE ERR", name, r.stderr[:200]); alive.append(name + " (compile)"); continue
    r = subprocess.run(["vvp", "-n", tmp + "/m.vvp", "+vecdir=" + VEC], capture_output=True, text=True)
    ok = "PASS:" in r.stdout
    print(("SONG (TB khong bat)" if ok else "bi bat"), "-", name)
    if ok: alive.append(name)
print("\nSo mutant: %d, song: %s" % (len(muts), alive if alive else "khong co"))
