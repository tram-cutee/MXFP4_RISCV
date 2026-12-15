# MXFP4 extension cho RV32I 5-stage pipeline

Tài liệu giao việc cho AI agent. Đọc hết trước khi sửa bất kỳ file nào.

## 1. Mục tiêu

Mở rộng CPU RV32I 5-stage (IF/ID/EX/MEM/WB, Harris & Harris style) để hỗ trợ **MXFP4** (OCP Microscaling): lệnh custom cho chuyển đổi FP32 <-> MXFP4, dot-product/MAC MXFP4, và load/store scale. Có xử lý hazard đầy đủ. Không phá hành vi RV32I hiện có.

Ngoài phạm vi: F extension thật, CSR, interrupt, sửa GCC/binutils, các định dạng MX khác (MXFP6/8, MXINT8).

## 2. Hiện trạng CPU (rút ra từ code, agent phải tự kiểm lại)

| Hạng mục | Hiện trạng | Hệ quả cho extension |
|---|---|---|
| Regfile (`regfile.sv`) | 2 cổng đọc (`a1,a2`), 1 cổng ghi (`a3`). Ghi ở `posedge`, đọc đăng ký ở `negedge`, có bypass WB->ID | Lệnh dùng `rd` làm accumulator cần **cổng đọc thứ 3** (cùng kiểu bypass) |
| Forwarding (`Hazard_Unit.sv`) | `ForwardAE/BE`: 00 = regfile, 01 = `ResultW`, 10 = `ALUResultM` | Cần thêm `ForwardCE` cho toán hạng thứ 3 (`rd`) |
| Load-use | `lwStall = ResultSrcE[0] & (RdE == Rs1D \| RdE == Rs2D)`; stall F, D và flush E | `ResultSrc = 2'b11` đang **chưa dùng**, và có bit 0 = 1 nên tự kích hoạt stall kiểu load-use |
| Branch/jump | Quyết định ở EX, `FlushD`/`FlushE` khi `PCSrcE` | Lệnh MX ở D/E bị flush đúng cách; lệnh ở M/W luôn được commit |
| Thanh ghi pipeline E->M, M->W | **Không có stall/flush** (luôn tiến) | Không thể stall giữa chừng ở M/W, nên dùng khối MX **độ trễ cố định** |
| Control (`Control_Unit.sv`) | Chỉ nhận `Op, funct3, funct7b5`; opcode lạ -> NOP an toàn | Cần đưa thêm `funct7` đầy đủ (hoặc các field) cho lệnh MX |
| dmem (`dmem.sv`) | Đọc kết hợp (async), 32-bit, byte-enable; ghi ở `posedge` | `sb`/`lb` có sẵn đường byte |
| Địa chỉ (`top.sv`) | imem 0x0, dmem 0x10000, bộ đếm cycle 0x10000008 | Giữ nguyên |
| Phong cách code | Verilog-2001 xen `logic`, hậu tố tín hiệu `D/E/M/W`, file CRLF | Giữ đúng style và line ending, không reformat file cũ |

Lưu ý môi trường: README nói Vivado xsim + riscv gcc với thư mục `sim/` (`build.sh`, `run_sim.sh`, `test_isa.c`, CoreMark port, `tb_coremark.sv`), nhưng repo cũng có `Pipeline_FINAL.qpf/.qsf` (Quartus) và thư mục `sim/` có thể không có mặt. **Việc đầu tiên**: kiểm tra `sim/` có tồn tại không và chạy được baseline không. Nếu thiếu, dừng và hỏi người dùng, không tự bịa.

## 3. Quyết định thiết kế đã chốt

| # | Quyết định |
|---|---|
| 1 | Chuẩn **OCP MX**: phần tử **E2M1**, scale **UE8M0** (E8M0), block = **32** phần tử |
| 2 | Thêm **scale register file** riêng (xem 5.2). Dữ liệu FP4 nằm trong x-register |
| 3 | FP32 chỉ là bit pattern trong x-register (kiểu Zfinx). Không thêm FP32 add/mul tổng quát, chỉ phần FP32 cần cho convert và accumulate |
| 4 | Phép toán chính: **dot-product/MAC 8 phần tử**, accumulator FP32 |
| 5 | **Phần cứng tự tìm scale** từ max exponent của block |
| 6 | Rounding và đặc biệt theo spec: **RNE**, saturate, subnormal |
| 7 | Opcode **custom-0 (0x0B)** cho tính toán; `rd` vừa là accumulator vừa là đích |
| 8 | Dùng `.insn` + macro/inline asm, **không sửa GCC/binutils** |
| 9 | **Pipeline** khối MX (ưu tiên), độ trễ cố định |
| 10 | Mỗi lệnh ghi tối đa **một** kết quả (1 cổng ghi regfile) |
| 11 | Có custom load/store (giải thích ở 5.4) |
| 12 | Verify bằng Python golden model + testbench SV + regression RV32I |
| 13 | Được sửa module hiện có, nhưng **thay đổi tối thiểu, có kiểm soát** |

## 4. Đặc tả định dạng

### 4.1 E2M1 (FP4), 4 bit: `s eeM`

Bit 3 = sign, bit 2:1 = exponent (bias 1), bit 0 = mantissa. Không có Inf/NaN.

| code (không dấu) | 000 | 001 | 010 | 011 | 100 | 101 | 110 | 111 |
|---|---|---|---|---|---|---|---|---|
| giá trị | 0 | 0.5 | 1 | 1.5 | 2 | 3 | 4 | 6 |

`emax_elem = 2`, giá trị lớn nhất = 6. Có +0 và -0.

### 4.2 UE8M0 (scale), 8 bit

Giá trị = `2^(E - 127)`, `E` trong 0..254. `0xFF` = NaN. Không có zero, không có dấu.

### 4.3 Đóng gói

- Một x-register = 8 phần tử FP4. **Phần tử i nằm ở bit `[4i+3 : 4i]`** (phần tử 0 ở LSB), khớp little-endian của `lw/sw`.
- Một block 32 phần tử = 4 thanh ghi (hoặc 4 word liên tiếp trong bộ nhớ).
- Giá trị thật của phần tử = `FP4_value * 2^(scale_E - 127)`.

### 4.4 Quy tắc ngữ nghĩa (theo spec, agent đối chiếu với OCP MX v1.0)

- Chọn scale: `shared_exp = floor(log2(max|x|)) - emax_elem`, tức `E8M0 = E_fp32_max - 2` (cả hai cùng bias 127), kẹp về [0, 254]. Nếu max có exponent 255 (Inf/NaN) thì scale = `0xFF`.
- FP32 -> FP4: `q = x / 2^shared_exp`, làm tròn **RNE** về E2M1, **saturate** ở ±6.
- Scale `0xFF` làm kết quả dot = NaN FP32 (canonical).
- Những chỗ spec để implementation-defined (FP32 denormal, Inf/NaN khi convert): chọn một cách, **ghi rõ vào `docs/MXFP4_ISA.md`** và làm golden model đúng như vậy.

### 4.5 Semantics phải chốt TRƯỚC khi viết RTL

Agent ghi toàn bộ bảng này vào `docs/MXFP4_ISA.md` (kèm lựa chọn cuối cùng), rồi mới viết golden model và RTL. Cột "đề xuất" là mặc định nếu spec OCP để ngỏ.

| Khái niệm | Định nghĩa / đề xuất |
|---|---|
| `exp_fp32(x)` | Trường exponent có bias `x[30:23]`, 8 bit không dấu, **bỏ dấu**. Zero và denormal cho 0. Inf và NaN cho 255 |
| Accumulator của `mx.amax` | Chỉ dùng `rd[7:0]` làm max hiện tại. Kết quả = `{24'b0, max(rd[7:0], exp(rs1), exp(rs2))}`. Bit `rd[31:8]` đầu vào bị bỏ qua nên rác không ảnh hưởng. Phần mềm vẫn phải khởi tạo `rd = 0` trước chuỗi |
| Scale từ max exponent (`mx.sscale`) | `E = rs1[7:0]`. Nếu `E == 255` thì `S = 0xFF`. Ngược lại `S = (E <= 2) ? 0 : E - 2`. Suy ra từ `shared_exp = floor(log2(max)) - emax_elem` với cả hai bias 127. Block toàn 0 hoặc denormal cho `S = 0` |
| Giá trị trước khi lượng tử | `v = x * 2^-(S-127)`, tính **chính xác** bằng trừ exponent, không làm tròn ở bước này |
| Làm tròn FP32 -> E2M1 | RNE trên lưới {0, .5, 1, 1.5, 2, 3, 4, 6}. Hòa chọn mantissa chẵn: 0.25 -> 0, 0.75 -> 1, 1.25 -> 1, 1.75 -> 2, 2.5 -> 2, 3.5 -> 4, 5 -> 4. Mọi `|v| >= 6` **saturate** ở 6 (kể cả khi max của block nằm trong [6, 8)) |
| Dấu của 0 | Đề xuất giữ dấu: -0 hoặc giá trị âm làm tròn về 0 cho code `1000` |
| Input Inf/NaN, hoặc `S == 0xFF`, khi `mx.cvt.mx` | **Phải chọn** một hành vi (đề xuất: nibble = 0) và ghi rõ. Test cả hai |
| `mx.cvt.f32` | Chính xác (mọi giá trị E2M1 nhân lũy thừa 2 đều biểu diễn được trong FP32), trừ khi vượt miền exponent FP32 (xem underflow/overflow bên dưới). `S == 0xFF` cho NaN canonical `0x7FC00000` |
| `mx.dot` | `T = sum_i A[i]*B[i]` là số nguyên chính xác theo đơn vị 0.25 (|T| <= 1152). Nhân `2^(Sa+Sb-254)` chính xác. `T` luôn biểu diễn chính xác trong FP32 nên kết quả = `RNE_FP32(acc + T*2^(Sa+Sb-254))` chỉ **một lần làm tròn**. `Sa` hoặc `Sb == 0xFF` cho NaN canonical |
| Cần chốt | (a) acc là FP32 denormal: đề xuất xử lý IEEE đầy đủ hoặc FTZ, chọn một; (b) kết quả underflow (scale rất nhỏ): cùng quy tắc với (a); (c) overflow cho ±Inf; (d) acc là Inf/NaN lan truyền như IEEE, NaN canonical |

## 5. ISA đề xuất

Đây là **đề xuất khởi đầu**. Agent có thể điều chỉnh nếu phát hiện vấn đề, nhưng phải ghi lý do và chờ duyệt ở Checkpoint 0.

### 5.1 Quy ước

- Mã hóa R-type trên custom-0 `0001011`: `funct7 | rs2 | rs1 | funct3 | rd | 0001011`.
- `acc` = giá trị cũ của `rd` (đọc qua cổng đọc thứ 3).
- Chỉ số scale `s` là 3 bit (8 scale register).

### 5.2 Scale register file

8 thanh ghi x 8 bit (UE8M0), `S0..S7`, reset về `127` (2^0 = 1.0). 2 cổng đọc, 1 cổng ghi.

**Chọn scale register**: chỉ số tường minh 3 bit nằm trong `funct7`, **không có scale "hiện hành" ngầm**. `funct7` có bit dự trữ khác 0 thì lệnh decode thành NOP. `Sa == Sb` hợp lệ. Cho phép `mx.dot` lấy hai scale khác nhau.

**Ai ghi, ghi khi nào**: `mx.sscale`, `mx.sset`, `mx.lds`. Ghi ở **W** (posedge), cùng lúc commit. Lệnh ở E/M/W không bao giờ bị squash (nhánh quyết định ở EX), nên ghi ở W không bao giờ là ghi suy đoán. Đường dữ liệu: `mx.sscale`/`mx.sset` có giá trị từ EX, `mx.lds` có giá trị từ dmem ở M. Chỉ số scale đích đi theo một trường pipeline **riêng** (`ScaleIdx`), **không tái dùng `Rd`** (vì `Rd` bị so sánh trong forwarding và hazard).

**Ai đọc, đọc ở đâu**: để scoreboard đơn giản, **mọi lệnh đọc scale đều đọc ở stage 2 (M)**: `mx.dot`, `mx.cvt.mx`, `mx.cvt.f32`, `mx.sget`, `mx.sts`. Vì vậy stage 1 của `mx.cvt.mx` chỉ tách sign/exponent/mantissa, còn căn theo scale, làm tròn, saturate làm ở stage 2. Nếu timing buộc phải đọc sớm hơn, agent ghi lại thành ngoại lệ và nâng quy tắc bên dưới.

**Hazard RAW trên scale (writer cũ, reader mới)**, tính theo khoảng cách lệnh khi reader ở D:

| Khoảng cách writer -> reader | Diễn biến | Xử lý |
|---|---|---|
| 1 | Writer ở W đúng chu kỳ reader ở M | Scale file có **write-through**: nếu `wen && widx == ridx` thì đọc `wdata`, không stall |
| >= 2 | Writer đã ghi xong | Đọc bình thường |

Nghĩa là baseline **không cần stall cho scale** nếu có write-through trên cả 2 cổng đọc. Các lệnh có stall do hazard khác (load-use, `rs1/rs2/rd`) chỉ làm khoảng cách tăng lên, vẫn an toàn. Bản dự phòng nếu không thể đọc ở M: scoreboard stall ở D khi có writer ở E hoặc M và reader ở D cùng chỉ số.

**Hazard WAR và WAW**: lệnh vào theo thứ tự, ghi ở W, đọc ở M nên không có WAR (reader luôn đọc trước writer trẻ hơn ghi). WAW giữa hai writer cũng theo thứ tự. Agent phải viết test chứng minh.

**Hazard RAW trên GPR đi kèm**: `mx.sscale`, `mx.sset` đọc `rs1` như bình thường, nên chuỗi `mx.amax -> mx.sscale` (producer MX độ trễ 2) bị stall 1 cycle kiểu load-use. Trường `rd` của các lệnh này **không phải thanh ghi** (xem 6.5 mục 5).

### 5.3 Lệnh tính toán (custom-0)

| funct3 | Lệnh | Ngữ nghĩa | funct7 | dùng `rd` làm nguồn | ghi `rd` |
|---|---|---|---|---|---|
| 000 | `mx.dot rd, rs1, rs2` | `rd(FP32) = acc + sum_i A[i]*B[i]` với A=rs1, B=rs2 (8 phần tử FP4 mỗi bên), nhân thêm `2^(Sa-127) * 2^(Sb-127)` | `[2:0]=Sa, [5:3]=Sb` | có | có |
| 001 | `mx.cvt.mx rd, rs1, rs2` | Chuyển 2 FP32 (rs1, rs2) thành 2 nibble FP4 dùng scale `S[s]`, chèn vào `rd` tại nibble `2p` và `2p+1`, giữ nguyên các nibble khác | `[1:0]=p, [4:2]=s` | có (merge) | có |
| 010 | `mx.cvt.f32 rd, rs1` | `rd = FP32( FP4 element e của rs1 * 2^(S[s]-127) )` | `[2:0]=e, [5:3]=s` | không | có |
| 011 | `mx.amax rd, rs1, rs2` | `rd = max(rd, exp_fp32(rs1), exp_fp32(rs2))` (exponent 8 bit có bias, bỏ dấu) | không dùng | có | có |
| 100 | `mx.sscale rs1` | `S[s] = clamp(rs1[7:0] - 2, 0, 254)`, hoặc `0xFF` nếu `rs1[7:0]==255` | `[2:0]=s` | không | **không** (ghi scale file) |
| 101 | `mx.sget rd` | `rd = zext(S[s])` | `[2:0]=s` | không | có |
| 110 | `mx.sset rs1` | `S[s] = rs1[7:0]` (ghi thô) | `[2:0]=s` | không | **không** (ghi scale file) |
| 111 | dự trữ | decode thành NOP an toàn | | | |

Quy trình quantize một block 32 phần tử (tham khảo, dùng làm test):

```
mv   t0, x0                    # khởi tạo max exponent
mx.amax t0, f0, f1             # x16 lần, cho 32 giá trị FP32
...
mx.sscale t0, s=0              # phần cứng suy ra scale, ghi S0
mx.cvt.mx w0, f0, f1 (p=0,s=0) # x4 lần cho mỗi word 8 phần tử, w0 đã được xóa trước
...
```

Lưu ý: `mx.sscale` và `mx.sset` là hai lệnh duy nhất không ghi `rd`; chúng ghi scale file. Vẫn đúng ràng buộc "tối đa một kết quả mỗi lệnh".

### 5.4 Custom load/store (custom-1, `0x2B` = `0101011`)

`lw/sw` không chạm được scale file, nên có cặp lệnh riêng. Payload FP4 dùng `lw/sw` thường.

| funct3 | Lệnh | Mã hóa | Ngữ nghĩa |
|---|---|---|---|
| 100 | `mx.lds s, imm(rs1)` | I-type, trường `rd[2:0]` = s | `S[s] = mem8[rs1+imm]`. Không ghi GPR |
| 000 | `mx.sts s, imm(rs1)` | S-type, trường `rs2[2:0]` = s | `mem8[rs1+imm] = S[s]` |

Chọn funct3 như trên **có chủ đích**: đường byte-lane của Datapath hiện tại suy ra kích thước truy cập từ `funct3M`. `funct3 = 000` đi vào nhánh `sb` (`ByteEnM = 0001 << addr[1:0]`, `WriteDataM = {4{byte}}`) và `funct3 = 100` đi vào nhánh `lbu` (lấy `ReadShiftM[7:0]`). Nếu chọn `001` cho `mx.sts` thì nó bị xử lý như `sh`, sai.

Điều khiển cần có: `mx.sts`: `MemWrite = 1`, `ImmSrc = S`, `RegWrite = 0`, dữ liệu ghi là `S[s]` đọc ở M (mux trước `WriteDataRawM` hoặc ngay sau, **không dùng** giá trị `rs2` vì đó chỉ là chỉ số scale). `mx.lds`: `MemWrite = 0`, `RegWrite = 0`, `ResultSrc = 00` (không phải `01`, nếu không sẽ bị tính là load-use và W chọn nhầm dữ liệu), `ScaleWrite = 1`.

**Memory layout** (little-endian, tất cả nằm trong vùng dmem `0x00010000..0x0001FFFF`, tức `dsel`):

- Payload của block `b` nằm tại `P + 16*b`, 16 byte = 4 word. Word `k` chứa phần tử `8k..8k+7`. Phần tử `i` của word chiếm `[4i+3:4i]`. Phần tử 0 ở byte thấp nhất.
- Scale của block `b` nằm tại `S + b`, **mảng riêng**, 1 byte mỗi block. Không xen kẽ với payload (tránh stride 17 byte).
- Căn lề: `P` căn **16 byte** (tối thiểu 4 byte). `S` không yêu cầu (truy cập byte).
- Số phần tử không chia hết 32: phần mềm pad thêm 0 cho đủ block.

**Căn lề không bị bắt lỗi**: `dmem` dùng `a[AW+1:2]`, tức **bỏ qua `a[1:0]` cho `lw/sw`**, không trap. Payload lệch căn lề sẽ đọc sai mà không báo. Vì vậy: (1) header C dùng `__attribute__((aligned(16)))` và `_Static_assert`, (2) testbench có assertion `$error` khi `lw/sw` trong chương trình MX có `addr[1:0] != 0`.

Load/store cả block 16 byte trong một lệnh **chưa làm**: regfile 1 cổng ghi, dmem 1 word mỗi cycle, cần multi-beat; để ngỏ cho pha sau.

## 6. Vi kiến trúc đề xuất

### 6.1 Khối MX pipeline, độ trễ cố định = 2

Dùng giai đoạn **MEM làm EX2** cho lệnh MX (lệnh MX không truy cập bộ nhớ nên không tranh chấp MEM):

- **EX (stage 1)**: tách nibble, 8 phép nhân E2M1 và cây cộng. Vì các tích đều là bội của 0.25 và nhỏ (tối đa 36), cây cộng làm bằng **số nguyên cố định ~12 bit có dấu**, chính xác tuyệt đối. Với convert: tách exponent/mantissa FP32.
- **MEM (stage 2)**: đọc scale file, cộng exponent hai scale, chuẩn hóa, cộng FP32 với `acc` (một lần RNE). Với convert FP32 -> FP4: căn theo scale, RNE, saturate về E2M1.
- **WB**: `ResultSrc = 2'b11` chọn kết quả từ khối MX (mux `ResultW` mở rộng).

Ý định baseline là lệnh MX có hành vi **như load-use**: consumer ngay sau bị stall 1 cycle rồi forward từ W. **Đây chỉ là giả thuyết cần kiểm chứng, không phải điều mặc định đúng** (xem 6.5: logic hiện tại chỉ phủ `rs1/rs2`). Số stage có thể đổi nếu timing không đạt (xem mục 9).

### 6.2 Regfile và forwarding

- Thêm cổng đọc thứ 3 (`a4 = RdD`, `rd4`) cho regfile, giữ kiểu đọc đăng ký ở negedge và bypass WB như hiện tại. Không động vào hành vi cổng 1, 2, 3 cũ.
- Thêm `RD3D/RD3E`, `Rs3E` vào ID/EX và mux `ForwardCE` (00 regfile, 01 `ResultW`, 10 `ALUResultM`).
- Chỉ xét hazard cho toán hạng thứ 3 khi lệnh thật sự dùng `rd` làm nguồn (cờ `UsesRdSrc` từ Control_Unit), để tránh stall giả.

**Quy tắc `ForwardCE` (toán hạng thứ 3, tức accumulator `rd`)**, bổ sung theo yêu cầu:

- Chọn: `10` nếu `RdM == RdD_E` (chỉ số `rd` của lệnh ở E) và `RegWriteM` và `RdM != 0`; `01` nếu tương tự với W; còn lại `00`. Ưu tiên M trước W, giống `ForwardAE/BE`.
- Giá trị từ M là `ALUResultM`, chỉ đúng khi producer ở M là lệnh ALU (`ResultSrcM == 00`). Producer là load hoặc MX thì **dữ liệu chưa có ở M**, nên baseline phải đã stall trước đó (điều kiện bên dưới). Phải có assertion trong testbench: `ForwardCE == 10` hoặc `ForwardAE/BE == 10` thì `ResultSrcM == 00`.
- Stall: `UsesRdSrcD & (RdE == RdD) & ResultSrcE[0] & (RdE != 0)`. `lwStall` hiện tại **không** phủ trường hợp này.
- `UsesRdSrc` chỉ bật cho `mx.dot`, `mx.cvt.mx`, `mx.amax`. Các lệnh MX khác có trường `rd`/`rs2` mang chỉ số scale không được so sánh như thanh ghi nguồn.

### 6.3 Hazard cần xử lý (checklist)

1. **RAW trên rs1/rs2**: giữ cơ chế hiện có; lệnh MX ở E có `ResultSrcE[0]=1` nên stall kiểu load-use.
2. **RAW trên `rd` (accumulator)**: nếu `rd` được ghi bởi lệnh MX hoặc load ở EX, phải stall trước khi vào EX (baseline). Dùng `(RdE == RdD) & UsesRdSrcD & ResultSrcE[0]`.
3. **Forward cho toán hạng thứ 3** từ M và W, ưu tiên M trước.
4. **RAW trên scale file**: scoreboard đơn giản. Stall ở D nếu lệnh ở E/M/W ghi scale file (`mx.sscale`, `mx.sset`, `mx.lds`) và lệnh ở D đọc scale file (`mx.dot`, `mx.cvt.*`, `mx.sget`, `mx.sts`). Đúng trước, nhanh sau.
5. **Flush**: `FlushE` phải xóa cả control và dữ liệu MX stage 1. Lệnh ở M/W không bao giờ bị flush.
6. **`x0`**: không forward và không ghi khi `rd == 0` (như hiện tại).
7. **Không có xung đột cổng ghi**: mọi lệnh có độ trễ cố định nên không ghi regfile sai thứ tự.

### 6.4 Tối ưu (chỉ làm ở pha cuối, sau khi baseline xanh)

`acc` chỉ cần ở stage 2 của `mx.dot`. Có thể đọc nó **trễ** và forward từ W vào stage 2, nên chuỗi `mx.dot` phụ thuộc nhau theo accumulator chạy back-to-back **không stall**. RAW trên rs1/rs2 vẫn phải stall. Phải có test riêng chứng minh đúng.

### 6.5 Kiểm tra pipeline hiện có (bắt buộc ở Pha 0, trước khi viết RTL)

Không được mặc định `ResultSrc = 2'b11` tự giải quyết hazard. Phân tích ban đầu từ code (agent tự xác minh bằng waveform và assertion, rồi ghi kết quả vào `docs/MXFP4_ISA.md`):

1. **Phạm vi của `lwStall`**: chỉ so `RdE` với `Rs1D/Rs2D` và cần `ResultSrcE[0]`. Với producer độ trễ 2 và consumer ở `rs1/rs2`, 1 bubble là đủ (producer ở W lúc consumer ở E, forward `ResultW`). Nhưng **không phủ `Rd` accumulator** và **không phủ lệnh dùng trường rs2/rd làm chỉ số scale**.
2. **Forward từ M luôn là `ALUResultM`**: không đúng khi producer ở M là load hoặc MX. Hiện tại không xảy ra chỉ vì stall chặn trước. Mọi thay đổi làm giảm stall (ví dụ tối ưu 6.4) phải kèm điều kiện chặn forward từ M cho producer trễ.
3. **Thanh ghi E->M và M->W không có stall/flush**: chấp nhận được cho độ trễ cố định. Stage-1 của khối MX nằm trong E->M phải mang `MXValid, op, scaleIdx, rd, acc (RD3), kết quả riêng phần`. Bubble do `FlushE` có control = 0 nên `MXValid` phải = 0 và `ScaleWrite`, `RegWrite` phải = 0.
4. **Mọi cờ điều khiển mới** (`UsesRdSrc`, `MXValid`, `ScaleWrite`, `ScaleRead`) phải được **xóa trong nhánh `FlushE`** và reset của `Control_Unit`, giống `RegWriteE`.
5. **Lệnh có trường `rd`/`rs2` không phải thanh ghi** (`mx.sscale`, `mx.sset`, `mx.lds`, `mx.sts`): `RegWrite = 0` làm tắt forward và ghi, nhưng `lwStall` và `ForwardBE` vẫn so sánh các trường này. Cần chứng minh chỉ gây stall giả vô hại, không gây forward sai. Đặc biệt `mx.sts`: `WriteDataE` có thể bị forward giả, nên dữ liệu ghi phải lấy từ scale file, không từ `WriteDataE`.
6. **Đường byte-lane `funct3M`** (xem 5.4): `mx.sts` phải đi qua nhánh `sb`, `mx.lds` qua nhánh `lbu`.
7. **Regfile bypass**: bypass chỉ phủ khoảng cách W->D. Cổng đọc thứ 3 phải có bypass tương tự. Khoảng cách E và M dùng `ForwardCE`.
8. **Số liệu**: xuất waveform hoặc log cho ít nhất: MX -> consumer (rs1, rs2, rd), `lw -> MX(rd)`, MX trong bóng branch taken, `amax -> sscale`.

## 7. Ràng buộc thay đổi code

- Tạo module mới cho phần lớn logic: `mxfp4_unit.sv` (datapath MX), `mx_scale_regfile.sv`, `mxfp4_pkg.sv` nếu cần.
- File cũ chỉ sửa **tối thiểu và có chú thích** (`// MXFP4:`): `Control_Unit.sv` (decode), `Datapath.sv` (nối khối, cổng đọc thứ 3, mux), `Hazard_Unit.sv`, `regfile.sv` (thêm cổng đọc), `riscv_32i.sv` (nối cổng nếu cần). **Không đổi** `ALU.sv`, `imem.sv`, `dmem.sv` trừ khi chứng minh bắt buộc.
- Mọi file sửa phải giữ nguyên hành vi khi không có lệnh MX. Mỗi thay đổi nằm trong commit riêng, mô tả rõ.
- Không reformat, không đổi tên tín hiệu hiện có, giữ CRLF.

## 8. Kiểm chứng

### 8.1 Golden model (Python)

`mx/golden/mxfp4.py`: mô phỏng **bit-exact** E2M1, UE8M0, chọn scale, quantize FP32->FP4 (RNE, saturate), dequantize, dot-product với accumulate FP32 (RNE), amax/sscale. Có unit test riêng cho chính model (các giá trị trong bảng 4.1, ranh giới làm tròn, subnormal, saturate, scale 0 và 254, NaN `0xFF`).

### 8.2 Test vector và testbench SV

- Python sinh `*.hex` input + expected. Gồm: toàn bộ 256 cặp phần tử FP4 cho phép nhân, các tổ hợp scale biên, ngẫu nhiên có seed cố định (ghi seed vào log), các FP32 đặc biệt (0, -0, denormal, Inf, NaN, giá trị sát điểm làm tròn).
- `tb_mxfp4_unit.sv`: test khối MX độc lập, so khớp bit-exact.
- `tb_mxfp4_top.sv`: chương trình máy chạy trên toàn CPU (nhúng bằng `.insn`), so kết quả trong dmem với expected.
- Test hazard có chủ đích: back-to-back phụ thuộc `rs1`, `rs2`, `rd`; MX ngay sau `lw`; MX trong bóng của branch taken (đảm bảo bị flush); `mx.sscale` ngay trước `mx.dot`/`mx.cvt`; `mx.lds` rồi dùng scale; `rd = x0`.

### 8.3 Regression (bắt buộc xanh sau mỗi pha)

- `sim/test_isa.c`: **27/27 pass**.
- CoreMark (10 iterations): CRC khớp, CoreMark/MHz không tệ đi (baseline 0.925).
- Các testbench có sẵn: `tb_ALU.sv`, `tb_regfile.sv` (cập nhật nếu đổi port, giữ test cũ), `tb_instruction.sv`, `tb_top*.sv`.
- Tổng hợp (Vivado hoặc Quartus, theo môi trường xác định ở mục 2): ghi lại LUT/FF/WNS trước và sau.

### 8.4 Toolchain

Header `mxfp4.h` với macro `.insn`, ví dụ:

```c
#define MX_DOT(acc, a, b, sa, sb) \
  asm volatile(".insn r 0x0b, 0, %3, %0, %1, %2" \
    : "+r"(acc) : "r"(a), "r"(b), "i"((sa) | ((sb) << 3)))
```

(`"+r"` vì `rd` vừa đọc vừa ghi.) Có kernel mẫu C+inline asm: quantize một vector FP32, dot hai vector MXFP4, so với kết quả tham chiếu FP32.

## 9. Các pha và checkpoint

Dừng và chờ người dùng duyệt ở mỗi checkpoint. Không sang pha sau khi pha trước chưa xanh.

| Pha | Việc | Điều kiện hoàn thành |
|---|---|---|
| 0 | Chạy baseline (regression + synth). Audit pipeline theo 6.5. Chốt semantics theo 4.5. Viết `docs/MXFP4_ISA.md` (mã hóa, semantics, hazard, layout) | **Checkpoint 0**: người dùng duyệt ISA, báo cáo audit và bảng semantics. Chưa viết RTL trước mốc này |
| 1 | Python golden model + test vector + unit test model | model tự kiểm xanh |
| 2 | `mxfp4_unit.sv` + `tb_mxfp4_unit.sv`, chưa nối vào CPU | bit-exact với golden trên toàn bộ vector |
| 3 | Nối vào CPU: decode, cổng đọc thứ 3, scale file, hazard baseline (stall) | regression RV32I xanh + test chương trình MX xanh |
| 4 | Custom load/store, test hazard scale | test mục 8.2 xanh |
| 5 | Toolchain header, kernel mẫu, đo hiệu năng | kernel khớp tham chiếu |
| 6 | Tối ưu (6.4), đo lại timing/area | không hồi quy, có số liệu so sánh |

Tiêu chí timing: giữ mục tiêu **20 ns (50 MHz)** với WNS >= 0. Nếu stage MX vượt, tách thêm stage (tăng độ trễ cố định lên 3) thay vì làm chậm clock, và cập nhật quy tắc stall tương ứng.

## 10. Trạng thái xác nhận

Đã được người dùng chốt: cổng đọc thứ 3 cho `rd`, khối MX 2 stage (nhưng phải audit hazard), scale file 8 x 8 bit, chuỗi `mx.amax -> mx.sscale -> mx.cvt.mx`, custom-1 cho scale, `lw/sw` cho payload.

Còn mở, agent nêu ở Checkpoint 0:

1. Môi trường: Vivado xsim (README) hay Quartus (`.qpf/.qsf`)? Thư mục `sim/` có mặt không?
2. Mã hóa chi tiết trong 5.3 (đặc biệt `mx.cvt.mx` nhận 2 FP32 mỗi lệnh) và 5.4 (funct3 đã đổi sang `000`/`100` để khớp byte-lane) là đề xuất.
3. Các lựa chọn "Cần chốt" trong 4.5 (denormal, underflow, Inf/NaN khi convert, dấu của 0).
4. Phép cộng/nhân từng phần tử (element-wise SIMD) chưa nằm trong phạm vi, chỉ có dot/MAC. Không có accumulate số nguyên.

## 11. Quy tắc làm việc cho agent

- Không đoán. Gặp điểm mơ hồ trong spec OCP hoặc trong tài liệu này thì ghi vào `docs/MXFP4_ISA.md` mục "Open questions" và hỏi.
- Không báo "pass" nếu chưa chạy. Dán lệnh và kết quả thật vào log/PR.
- Không sửa test cũ để cho xanh. Nếu test cũ cần đổi (ví dụ port regfile), giải thích rõ lý do.
- Mỗi pha kết thúc bằng một báo cáo ngắn: đã đổi file nào, test nào chạy, kết quả, rủi ro còn lại.
