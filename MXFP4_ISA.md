# MXFP4 extension cho RV32I 5-stage: ISA, semantics, hazard, audit (Phase 0, bản 2)

Trạng thái: **chờ duyệt ở Checkpoint 0**. Chưa có RTL, chưa có golden model.

Nhãn dùng trong tài liệu:
- **[QUYẾT ĐỊNH]** bạn đã chốt (tin nhắn 18:55).
- **[ĐỀ XUẤT]** tôi đề xuất, cần bạn xác nhận.
- **[SIM]** đã chạy trên RTL baseline bằng iverilog (mục 6.2).
- **[SCRIPT]** đã kiểm tra bằng `phase0_checks.py`.
- **[STATIC]** kết luận từ đọc code, chưa chạy.

---

## 1. Môi trường

### 1.1 Những gì đã xác nhận

| Hạng mục | Kết quả |
|---|---|
| `sim.rar` | Có: `build.sh`, `build_coremark.sh`, `run_sim.sh`, `hex.py`, `link.ld`, `crt0.S`, `sim_lib.c`, `test_isa.c`, `tb_coremark.sv`, `cm_port/*` |
| Không có trong `sim.rar` | `testvector_*.txt` (cho `tb_instruction`, `tb_top*`, `tb_regfile`, `tb_ALU`), mã nguồn CoreMark (`../../bench/coremark`) |
| Script trong `sim/` | Viết cho **Vivado xsim** (`xvlog/xelab/xsim`), đường dẫn `/tools/Xilinx/...`. **Chưa có bản QuestaSim/ModelSim** |
| Line ending | Các `.sh` trong rar là CRLF và không có quyền `+x`. Bản copy của tôi đã đổi sang LF để chạy (file của bạn không bị sửa) |
| Simulator trong workspace của tôi | iverilog 12.0 và riscv64-unknown-elf-gcc 13.2.0 (multilib `rv32i/ilp32`), cài bằng apt. **Không có** QuestaSim hay Quartus |

### 1.2 Baseline đã tái lập (iverilog, không phải Questa)

| Phép đo | Kết quả |
|---|---|
| `test_isa.c` (27 test) | In `PASS: tat ca test dat`, exit code 0, 2213 cycle, load-use stall 33, branch/jump flush 204, CPI ước tính 1.25 |
| CoreMark 10 iteration (`-O2 -march=rv32i`, `eembc/coremark` HEAD `96a71e4`, GCC 13.2.0) | 10,846,150 cycle, 10,805,294 tick. Cả bốn CRC khớp giá trị tham chiếu của run 2K (`seedcrc 0xe9f5`, `crclist 0xe714`, `crcmatrix 0x1fd7`, `crcstate 0x8e3a`; `crcfinal 0xfcaf`). **0.9255 CoreMark/MHz**, khớp 0.925 trong README. Load-use stall 204,147, branch/jump flush 1,518,388, CPI ước tính 1.426 (README ghi 1.44). Dòng `Errors detected` trong log chỉ do luật "phải chạy ≥ 10 giây" của CoreMark (`core_main.c:391-392`), không phải lỗi CRC. Mô phỏng mất ~3 phút trên iverilog |
| Quartus Timing Analyzer, `riscv_32i` baseline (bạn chạy) | Worst-case setup slack: **1.458 ns** (Slow 1200mV 85C), 2.148 (Slow 0C), 5.976 (Fast 0C). Hold ≥ 0.183, recovery ≥ 17.647, min pulse width ≥ 9.374 ns, mọi model đều dương. Nếu chu kỳ ràng buộc là 20 ns (recovery 17.647 và pulse-width 9.633 khớp với 20 ns, nhưng báo cáo không ghi chu kỳ) thì đường tới hạn ≈ 18.5 ns, Fmax ≈ 54 MHz. Mốc sign-off dùng model Slow 85C, **biên chỉ 1.458 ns**. Chưa có trong báo cáo: chu kỳ ràng buộc, đường tới hạn, LE/FF/bộ nhớ. Có cảnh báo thiếu `derive_clock_uncertainty` và "not fully constrained" (I/O chưa ràng buộc) |
| Quartus `top` baseline | Chờ bạn gửi |

Đây là tái lập chức năng. Kết quả cuối cùng cần xác nhận lại trong QuestaSim của bạn.

### 1.3 Quyết định môi trường **[QUYẾT ĐỊNH]**

- Implement bằng Quartus (Cyclone IV E `EP4CE115F29C7`), simulation bằng QuestaSim/ModelSim.
- Phase 3 trở đi tôi sẽ chạy mô phỏng bằng iverilog để lặp nhanh, và cung cấp thêm `sim/run_sim_questa.sh` (`vlog/vsim`) để bạn chạy lại. **Tôi không thể chạy thử script Questa**, nên nó sẽ ghi rõ là chưa kiểm chứng.

### 1.4 Kế hoạch đo timing/area **[QUYẾT ĐỊNH]**

Đo **cả baseline và MXFP4**, mỗi bản đo trên hai top: `top` (CPU + imem + dmem) và `riscv_32i` (riêng CPU, để thấy overhead).

Cần bạn xác nhận hai điểm kỹ thuật:
1. `.qsf` bạn gửi **không có file `.sdc`**, nhưng báo cáo timing có clock `clk`, nên bạn đã ràng buộc ở đâu đó. Cần file `.sdc` đó (hoặc chu kỳ + `derive_clock_uncertainty` có dùng không) để bản MXFP4 đo cùng ràng buộc.
2. `imem`/`dmem` là mảng 64 KB đọc bất đồng bộ. Tôi nghi Quartus không map được vào M9K (Cyclone IV cần đọc đồng bộ) và sẽ dùng rất nhiều LE, nên số đo trên `top` có thể bị chi phối bởi bộ nhớ. Số đo `riscv_32i` mới phản ánh lõi. Đây là suy đoán, kết quả fit sẽ cho biết.

Ràng buộc từ testbench cũ (giữ nguyên khi sửa RTL):
- Truy cập phân cấp `dut.rv.datapath.regfile.rf`, `dut.dmem.RAM`, `dut.imem.RAM`, `dut.rv.hazard_unit.StallF`, `dut.rv.datapath.PCSrcE`. **Không đổi tên instance** `rv`, `datapath`, `regfile`, `hazard_unit`, `control_unit`, `dmem`, `imem`.
- `tb_coremark.sv` ước lượng số lệnh bằng `cycles - stall - 2*flush - 4`. Scoreboard stall của MX cũng làm `StallF=1`, nên công thức vẫn đúng (mỗi stall là một bubble).

### 1.5 Package **[QUYẾT ĐỊNH]**

Giữ `mxfp4_pkg.sv`. Nếu Quartus báo lỗi, chuyển sang `mxfp4_defs.svh` (`include`). Tôi **không kiểm chứng được** vì không có Quartus; lần compile đầu của bạn sẽ quyết định. Khi thêm vào `.qsf`, đặt `mxfp4_pkg.sv` **trước** các file dùng nó.

---

## 2. Semantics (mục 4.5)

### 2.1 Định dạng

- E2M1 `s eeM`, bias 1, lưới không dấu `{0, 0.5, 1, 1.5, 2, 3, 4, 6}`, có +0 và -0, không Inf/NaN.
- UE8M0: giá trị `2^(E-127)`, `E` trong 0..254, `0xFF` = NaN (block NaN).
- Phần tử `i` của một word ở `[4i+3:4i]`. Block 32 phần tử = 4 word.

### 2.2 Quy tắc

| Khái niệm | Định nghĩa |
|---|---|
| `exp_fp32(x)` | `x[30:23]`, bỏ dấu. Zero và subnormal cho 0. Inf và NaN cho 255 |
| `mx.amax` | `rd = {24'b0, max(rd[7:0], exp_fp32(rs1), exp_fp32(rs2))}`. `rd[31:8]` đầu vào bị bỏ qua. Phần mềm khởi tạo `rd = 0` |
| `mx.sscale` | `E = rs1[7:0]`. `E == 255` thì `S = 0xFF`. Ngược lại `S = (E <= 2) ? 0 : E - 2`. **[SCRIPT]** khớp `clamp(floor(log2 max) - 2 + 127, 0, 254)` với mọi `E`. Block toàn zero/subnormal cho `S = 0` (đúng vì `floor(log2)` của subnormal nhỏ hơn mức clamp) |
| `v` trước khi lượng tử | `v = x * 2^(127-S)`, chính xác |
| FP32 -> E2M1 | RNE trên lưới, hòa chọn mantissa chẵn, saturate ở ±6 khi `|v| >= 6`. **[SCRIPT]** `0.25→0`, `0.75→1`, `1.25→1`, `1.75→2`, `2.5→2`, `3.5→4`, `5→4` |
| `mx.dot` | `T = sum A[i]*B[i]`, số nguyên theo đơn vị 0.25, `|T| <= 1152`, 12 bit có dấu **[SCRIPT]**. `rd = RNE_FP32(acc + T * 2^(Sa+Sb-256))`, một lần làm tròn |

### 2.3 Các lựa chọn

| # | Chủ đề | Lựa chọn | Trạng thái |
|---|---|---|---|
| a | Subnormal | **Hỗ trợ đầy đủ, không DAZ/FTZ.** Đầu vào subnormal được dùng đúng giá trị. Kết quả được làm tròn RNE vào lưới FP32 có subnormal (bước `2^-149`) | **[QUYẾT ĐỊNH]** |
| b | `mx.cvt.f32` | Luôn chính xác trừ overflow: giá trị nhỏ nhất `2^-128` biểu diễn được dạng subnormal **[SCRIPT]**. Tràn thành ±Inf khi `(e,S) ∈ {(2,254),(3,254),(4,253),(4,254),(6,253),(6,254)}` | Hệ quả của (a) |
| c | Kết quả `mx.dot` gần 0 | Cộng chính xác rồi RNE vào lưới subnormal. Tổng khác 0 làm tròn về 0 thì mang dấu của tổng chính xác. `0 + 2^-150` (hòa) → `0` (chẵn); `3·2^-149 + 0.5·2^-149` → `4·2^-149` **[SCRIPT]**. Tổng chính xác bằng 0: `+0`. `T == 0` coi `B = +0` (B không bao giờ là `-0`, nên `acc = -0` cộng một dot có `T == 0` cho `+0`) | **[ĐỀ XUẤT]** |
| d | Inf/NaN lan truyền ở `mx.dot` | Acc NaN → NaN canonical `0x7FC00000`. Acc Inf + giá trị hữu hạn → Inf. Overflow → ±Inf (RNE). `Sa` hoặc `Sb == 0xFF` → NaN canonical bất kể acc và phần tử | Theo 4.4 |
| e | NaN trong `mx.cvt.mx` | Nibble `0000` | **[QUYẾT ĐỊNH]** |
| f | Inf trong `mx.cvt.mx` (khi `S != 0xFF`) | Saturate về ±6 (`0111` hoặc `1111`) | **[QUYẾT ĐỊNH]** |
| g | `S == 0xFF` trong `mx.cvt.mx` | Ghi toàn bộ nibble (hai nibble của lệnh) thành `0000`, bất kể giá trị phần tử. **Scale giữ nguyên `0xFF`** để biểu thị block NaN; block **không** được xem là zero. Hệ quả: payload toàn `0` đi với scale `0xFF` cho `mx.dot` = NaN và `mx.cvt.f32` = NaN. Phần mềm phải dựa vào scale, không dựa vào payload, để biết block là NaN | **[QUYẾT ĐỊNH]** |
| h | Dấu của 0 | Giữ dấu: `-0` hoặc giá trị âm làm tròn về 0 cho `1000`. `mx.cvt.f32` của `1000` cho `0x80000000` | Theo 4.5 |
| i | `mx.cvt.f32` với `S == 0xFF` | NaN canonical `0x7FC00000` | Theo 4.5 |

Lưu ý quan trọng cho (f): trong quy trình `mx.amax → mx.sscale → mx.cvt.mx`, một phần tử Inf hoặc NaN làm `exp = 255`, nên `sscale` cho `S = 0xFF` và cả block thành NaN theo (g). Nhánh "Inf saturate" chỉ đạt được khi scale được đặt tay bằng `mx.sset`/`mx.lds`.

---

## 3. Mã hóa ISA

Custom-0 (`0001011`, 0x0B), R-type `funct7 | rs2 | rs1 | funct3 | rd | 0001011`:

| funct3 | Lệnh | funct7 | Trường dùng | Ghi |
|---|---|---|---|---|
| 000 | `mx.dot rd, rs1, rs2` | `{1'b0, Sb[2:0], Sa[2:0]}` | rs1=A, rs2=B, rd=acc | rd |
| 001 | `mx.cvt.mx rd, rs1, rs2` | `{2'b00, s[2:0], p[1:0]}` | rs1→nibble `2p`, rs2→nibble `2p+1`, rd=merge | rd |
| 010 | `mx.cvt.f32 rd, rs1` | `{1'b0, s[2:0], e[2:0]}` | rs1=word FP4; rs2 bỏ qua | rd |
| 011 | `mx.amax rd, rs1, rs2` | `7'b0000000` | rs1, rs2 = FP32; rd=acc | rd |
| 100 | `mx.sscale rs1` | `{4'b0, s[2:0]}` | rs1; rd, rs2 bỏ qua | scale file |
| 101 | `mx.sget rd` | `{4'b0, s[2:0]}` | rs1, rs2 bỏ qua | rd |
| 110 | `mx.sset rs1` | `{4'b0, s[2:0]}` | rs1; rd, rs2 bỏ qua | scale file |
| 111 | **illegal** | | | |

Custom-1 (`0101011`, 0x2B):

| funct3 | Lệnh | Dạng | Chỉ số scale |
|---|---|---|---|
| 100 | `mx.lds s, imm(rs1)` | I-type | `instr[9:7]`; `instr[11:10]` phải = 0 |
| 000 | `mx.sts s, imm(rs1)` | S-type | `instr[22:20]`; `instr[24:23]` phải = 0 |
| khác | | | **illegal** |

Thứ tự nibble của `mx.cvt.mx` **[QUYẾT ĐỊNH]**. Macro mẫu đã kiểm tra: `mx.dot a0,a1,a2`, `Sa=2`, `Sb=5` → `0x54C5850B` **[SCRIPT]**.

### 3.1 Illegal instruction **[QUYẾT ĐỊNH]**

Bit dự trữ khác 0 (hoặc `funct3` không hợp lệ) trong opcode `0x0B`/`0x2B` → **illegal instruction, không phải NOP**. Lõi không có trap/CSR, nên hành vi đã chốt là:
- Phần cứng: không có tác dụng kiến trúc (không ghi GPR, scale file, bộ nhớ; không đọc scale), đồng thời bật một cờ sticky `illegal_seen` trong `Control_Unit`, bật khi lệnh illegal **đến tầng E** (lệnh ở E không bao giờ bị squash, nên không có báo giả do nhánh sai).
- Quan sát: testbench đọc `dut.rv.control_unit.illegal_seen` bằng tham chiếu phân cấp và `$error`. **Không thêm port** vào `riscv_32i`/`top`.
- Phạm vi: chỉ không gian opcode `0x0B` và `0x2B`. Mọi opcode khác giữ hành vi cũ (NOP an toàn), vì đổi hành vi đó sẽ làm khác baseline.
- **Không halt, không trap** (**[QUYẾT ĐỊNH]**). Cờ `illegal_seen` xóa bằng reset.

**Thay đổi giao diện `Control_Unit`**: thêm port `funct7[6:0]` và các trường `instrD[24:20]`, `instrD[11:7]`; giữ nguyên `funct7b5`.

---

## 4. Scale register file và hazard **[QUYẾT ĐỊNH: scoreboard stall, mục 6.3]**

8 x 8 bit, reset `127`, 2 cổng đọc, 1 cổng ghi. Lệnh đọc scale đọc ở M, lệnh ghi scale ghi ở W (posedge). Chỉ số ghi đi theo trường riêng `ScaleIdx`, không dùng `Rd`.

Đường dữ liệu ghi:
- `mx.lds`: byte từ `ReadDataW[7:0]` (nhánh `lbu` đã zero-extend, không cần thanh ghi dữ liệu mới).
- `mx.sscale`, `mx.sset`: byte tính ở EX, mang qua E→M→W bằng một trường 8 bit mới.

### 4.1 Quy tắc scoreboard

```
hitX       = ScaleWriteX & ((ScaleIdxX == ScaleIdxAD) | (ScaleReadBD & (ScaleIdxX == ScaleIdxBD)))   // X = E, M, W
scaleStall = ScaleReadAD & (hitE | hitM | hitW) & ~PCSrcE
```

- Writer: `mx.sscale`, `mx.sset`, `mx.lds`. Reader: `mx.dot`, `mx.cvt.mx`, `mx.cvt.f32`, `mx.sget`, `mx.sts`. Lệnh illegal có `ScaleRead = ScaleWrite = 0`.
- **[QUYẾT ĐỊNH]** **So chỉ số scale**: chỉ stall khi reader đọc đúng thanh ghi scale đang có ghi chưa hoàn tất; đọc thanh ghi khác chạy bình thường. `mx.dot` đọc hai chỉ số (`Sa` là `ScaleIdxAD`, `Sb` là `ScaleIdxBD`), nên phải so cả hai. Các reader còn lại chỉ có một chỉ số (`ScaleReadBD = 0`). Hazard_Unit cần thêm đầu vào `ScaleIdxE/M/W`, `ScaleWriteE/M/W`, `ScaleIdxAD/BD`, `ScaleReadAD/BD`.
- Giữ scoreboard stall ở bản đầu; write-through để Phase 6.
- `scaleStall` làm `StallF = StallD = 1` và `FlushE = 1` (chèn bubble có `ScaleWrite = 0`). Writer luôn tiến nên không deadlock.
- Chi phí khi **cùng chỉ số** **[SCRIPT]**: d=1 stall 3 chu kỳ, d=2 stall 2, d=3 stall 1, d≥4 không stall. **Khác chỉ số: 0 stall.** Chuỗi `sscale` rồi `cvt.mx` cùng chỉ số chỉ trả giá này một lần mỗi block.
- Write-through (cho phép 0 stall ở d=1..3 cả khi cùng chỉ số) để dành cho Phase 6.
- WAR và WAW không xảy ra: reader đọc ở M, writer ghi ở W theo thứ tự chương trình. Cần test chứng minh ở Phase 4.

### 4.2 Phát hiện mới: xung đột `scaleStall` với branch taken **[STATIC, cần test ở Phase 3]**

Hiện `Datapath.sv:37` chỉ cập nhật PC khi `!StallF`, và `Datapath.sv:50-51` xét `!StallD` **trước** `FlushD`. Nghĩa là **stall thắng flush**. Với `lwStall`, điều này không bao giờ xung đột vì lệnh ở E là load nên không thể đồng thời là branch. Nhưng scoreboard stall kích hoạt do writer ở **M hoặc W**, trong khi lệnh ở E có thể là branch taken. Khi đó PC không nhảy tới target và lệnh sai đường ở D không bị flush, tức **mất branch**.

Cách xử lý: mặt nạ `~PCSrcE` trong `scaleStall` (đã có ở công thức trên). Cần test riêng: branch taken ở E trong khi `mx.dot` ở D có writer scale ở M hoặc W. Mô hình bảng **[SCRIPT]** chỉ ra đúng tổ hợp `Stall=1, PCSrcE=1` là lỗi.

---

## 5. Custom load/store và layout bộ nhớ

- `mx.sts`: `MemWrite=1`, `ImmSrc=S (001)`, `RegWrite=0`, dữ liệu ghi = `S[s]` đọc ở M (không lấy `WriteDataE`). `funct3=000` vào nhánh `sb`.
- `mx.lds`: `MemWrite=0`, `RegWrite=0`, `ResultSrc=00`, `ScaleWrite=1`, `ImmSrc=I (000)`. `funct3=100` vào nhánh `lbu`.
- Layout: payload block `b` tại `P + 16*b`, word `k` chứa phần tử `8k..8k+7`. Scale block `b` tại `S + b`. `P` căn 16 byte. Mọi địa chỉ trong `0x00010000..0x0001FFFF`.
- `dmem` bỏ qua `a[1:0]` cho `lw/sw`, không trap. Giữ `aligned(16)` + `_Static_assert` trong header, và assertion testbench khi `lw/sw` trong chương trình MX có `addr[1:0] != 0`.

---

## 6. Audit pipeline (mục 6.5)

### 6.1 Kết luận

| # | Hạng mục | Kết luận | Trạng thái |
|---|---|---|---|
| 1 | `lwStall` | Chỉ so `RdE` với `Rs1D/Rs2D`, cần `ResultSrcE[0]` (`Hazard_Unit.sv:31`). Producer độ trễ 2 + consumer ở rs1/rs2 cần đúng 1 bubble. **Không phủ** `rd` accumulator | Cơ chế load-use: **[SIM]** (6.2 A, B, C). Phần `rd`: **[STATIC]** |
| 2 | Forward từ M là `ALUResultM` | Đúng (`Datapath.sv:125-131`). An toàn nhờ stall chặn trước. `jal/jalr`: sau `PCSrcE` có 2 bubble nên consumer không bao giờ ở E khi `jal` ở M | ALU forward: **[SIM]** (6.2 E). Phần còn lại **[STATIC]** |
| 3 | E→M, M→W không stall/flush | Đúng. Cờ **điều khiển** đã bị `FlushE` xóa nên bubble xuống M/W với control = 0. Phần **dữ liệu** chỉ reset, chấp nhận được vì control = 0 (`Datapath.sv:152-166, 195-207`; `Control_Unit.sv:96-116`) | **[STATIC]** |
| 4 | Cờ điều khiển mới | `UsesRdSrc`, `MXValid`, `ScaleWrite`, `ScaleRead`, `MXOp` phải xóa ở reset **và** `FlushE` (`Control_Unit.sv:59-81`) | **[STATIC]** |
| 5 | Trường `rd/rs2` không phải thanh ghi | Chỉ gây stall giả vô hại, forward giả vô hại. **Baseline đã có hiện tượng này**: lệnh I-type bị stall vì bit immediate trùng `RdE` | **[SIM]** (6.2 D). `mx.sts` cụ thể: **[STATIC]** |
| 6 | Byte-lane `funct3M` | `funct3[1:0]=00` vào `sb`, `funct3=100` vào `lbu` (`Datapath.sv:121, 170-179, 185-191`) | **[STATIC]**, test ở Phase 4 |
| 7 | Bypass regfile | Chỉ phủ W→D (khoảng cách 3), cổng 3 dùng cùng cơ chế (`regfile.sv:19-23`) | Cổng 1,2: **[SIM]** (6.2 C). Cổng 3: chưa có |
| 8 | Số liệu MX | Chưa có (chưa có RTL MX) | Phase 3 |

### 6.2 Probe trên RTL baseline **[SIM]**

Chương trình `probe.S` + `tb_probe.sv`, chạy bằng iverilog trên RTL gốc, 90 cycle, không sửa file RTL nào:

| Ca | Chuỗi | Quan sát | Kết luận |
|---|---|---|---|
| A | `lw x5` rồi `add x7,x5,x5` (d=1) | 1 chu kỳ `STALL`, sau đó `ForwardAE=ForwardBE=01` (từ W) | load-use stall 1 chu kỳ |
| B | `lw x8`, 1 nop, `add x9,x8,x8` (d=2) | không stall, `Forward=01` | forward W |
| C | `lw x11`, 2 nop, `add x12,x11,x11` (d=3) | không stall, **không forward** | bypass trong regfile |
| D | `lw x5` rồi `addi x13,x0,5` (không dùng x5) | 1 chu kỳ `STALL` vì `instr[24:20]=5` trùng `RdE=5`; `ForwardBE=01` giả; `x13=5` đúng | stall giả và forward giả **vô hại** |
| E | `addi x14` rồi `add x15,x14,x14` (ALU d=1) | không stall, `Forward=10` (từ M); `x15=6` đúng | forward M |

Thanh ghi cuối: `x7=14, x9=14, x12=14, x13=5, x15=6` đúng như dự kiến. Ghi chú: `dmem.hex` không có nên iverilog báo lỗi mở file (vô hại, dmem khởi tạo bằng 0 và `sw` ghi giá trị 7).

### 6.3 Khoảng cách producer → consumer (GPR)

| d | ALU producer | load / MX producer |
|---|---|---|
| 1 | forward `ALUResultM` | stall 1 chu kỳ, rồi forward `ResultW` |
| 2 | forward `ResultW` | forward `ResultW` |
| 3 | bypass trong regfile | bypass trong regfile |
| ≥ 4 | đọc regfile | đọc regfile |

### 6.4 Các phát hiện so với tài liệu giao việc

1. **`Rs3E` trùng `RdE`**: lệnh MX ở E có `RdE` chính là chỉ số accumulator, nên `ForwardCE` so `RdE` với `RdM/RdW`, không cần thanh ghi `Rs3E`. Vẫn cần `RD3E` (32 bit) và `RdD` cho kiểm tra stall.
2. **`ResultSrcM` không có port**: assertion dùng `dut.rv.control_unit.ResultSrcM`, không thêm port.
3. **Stall mới ở `Hazard_Unit.sv`**: `lwStall = ResultSrcE[0] & ((RdE==Rs1D) | (RdE==Rs2D) | (UsesRdSrcD & (RdE==RdD) & (RdE!=0)))`; `scaleStall` như 4.1; `StallF = StallD = lwStall | scaleStall`, `FlushE = lwStall | scaleStall | PCSrcE`.
4. **Xung đột scaleStall - branch** (4.2).
5. **Mâu thuẫn 5.2 vs 6.3** về stall scale: đã giải quyết bằng quyết định 7 (theo 6.3).
6. **Rủi ro timing stage 2**: đọc scale + cộng exponent + căn + cộng FP32 + LZC + chuẩn hóa + làm tròn trong một chu kỳ, và giờ phải tính cả subnormal (căn và chuẩn hóa vào lưới `2^-149`), nặng hơn bản FTZ. Stage 1 nhẹ hơn nhiều. README cho thấy lõi hiện ~17.5 ns trên Artix-7, Cyclone IV chậm hơn, chưa có số đo. Tôi sẽ viết stage 2 sao cho có thể tách thành 2 stage (độ trễ cố định 3), đúng mục 9 của tài liệu giao việc.
7. **`.qsf` thiếu `.sdc`** và **bộ nhớ async** (1.4).

---

## 7. Vi kiến trúc (tóm tắt)

- **EX (stage 1)**: tách nibble, 8 phép nhân E2M1, cây cộng nguyên 12 bit → `T`. `cvt.mx`: tách sign/exp/mantissa (kể cả chuẩn hóa subnormal). `sscale/sset`: tính byte scale ghi.
- **MEM (stage 2)**: đọc scale, cộng exponent, căn, cộng FP32 với `acc`, một lần RNE vào lưới có subnormal. `cvt.mx`: căn theo scale, RNE, saturate.
- **WB**: `ResultSrc=11` chọn `MXResultW`; ghi scale file khi `ScaleWriteW`.
- Pipeline thêm: E→M mang `MXValid, MXOp, ScaleIdx, acc (sau ForwardCE), T, toán hạng`; M→W mang `MXResult, ScaleWE, ScaleIdx, byte scale`.
- Regfile: thêm `a4/rd4` (đọc ở negedge, bypass W→D như cổng 1,2). `ForwardCE`: `10` nếu `RdE==RdM & RegWriteM & RdE!=0`, `01` nếu tương tự với W, còn lại `00`. Chỉ xét khi `UsesRdSrc` (`mx.dot`, `mx.cvt.mx`, `mx.amax`).
- Không đổi `ALU.sv`, `imem.sv`, `dmem.sv`.

## 8. Kế hoạch test hazard (Phase 3 và 4)

Back-to-back phụ thuộc `rs1`, `rs2`, `rd` ở d = 1, 2, 3; `lw → MX(rd)`; MX trong bóng branch taken; **branch taken ở E khi MX ở D bị scoreboard stall (writer ở M hoặc W)**; `mx.amax → mx.sscale`; `mx.sscale → mx.dot/cvt` cùng chỉ số ở d = 1, 2, 3 (đo stall 3/2/1); **khác chỉ số thì 0 stall**; `mx.dot` với `Sa` khác `Sb` khi chỉ có một trong hai đang pending (vẫn phải stall); `mx.lds → mx.dot`; `mx.sts` với `rs2` trùng `Rd` lệnh trước; `rd = x0`; mọi encoding reserved → `illegal_seen`; assertion forward-từ-M và căn lề `lw/sw`.

---

## 9. Còn mở (cần bạn trả lời)

1. ~~Hành vi illegal~~: đã chốt (3.1).
2. ~~`S == 0xFF` trong `mx.cvt.mx`~~: đã chốt (2.3 g).
3. ~~Scoreboard so chỉ số~~: đã chốt, có so chỉ số (4.1).
4. **Quartus baseline**: đã nhận timing `riscv_32i` (1.2). Còn chờ `top`. Cần thêm từ bạn: (a) chu kỳ ràng buộc có đúng 20 ns không, và file `.sdc`; (b) báo cáo đường tới hạn (đường setup tệ nhất của model Slow 85C); (c) Fitter summary (LE, thanh ghi, bit bộ nhớ, embedded multiplier) của `riscv_32i`. Biên 1.458 ns rất mỏng so với việc thêm `ForwardCE`, cổng đọc thứ 3 và stall mới vào đường hiện có, nên cần biết đường tới hạn hiện nay nằm ở đâu.
5. ~~CoreMark baseline~~: đã chạy (1.2). Con số làm mốc cho hồi quy là **0.9255 CoreMark/MHz, 10,846,150 cycle**, CRC như trên.
6. Phạm vi cũ giữ nguyên: không có SIMD element-wise, không có accumulate số nguyên.


---

## 10. Đối chiếu spec OCP MX (Phase 1)

Đối chiếu với OCP MX **v1.0** (09/2023) và **v1.1.0** (09/10/2026, đổi tên E8M0 thành UE8M0, sửa mục 5.3 và 6.3). Các điểm bên dưới giống nhau ở cả hai bản, trừ khi ghi khác.

| Điểm | Spec nói | Thiết kế của chúng ta |
|---|---|---|
| Chọn scale | `floor(log2 max|V|)` trừ `emax` của kiểu phần tử; E2M1 có max normal 6.0 = 2² × 1.5, nên `emax_elem = 2`. v1.1 ghi rõ `maxExp` là exponent lớn nhất của kiểu phần tử và có `expAdj` tùy chọn (mặc định 0) | Khớp. Không dùng `expAdj` |
| Scale quá nhỏ | v1.1: nhỏ hơn `2^-127` thì lấy `2^-127` | Khớp: `S = 0` |
| Scale quá lớn | v1.1: `implementation-defined` khi vượt `2^127` | Không xảy ra: `S` tối đa 252 |
| Block có Inf/NaN | v1.1: scale là NaN, kể cả khi Inf (chế độ SAT) | Khớp: `exp = 255` cho `S = 0xFF` |
| Block toàn 0 | v1.1: scale không phải NaN, `implementation-defined` | `S = 0` |
| Làm tròn | `roundTiesToEven` bắt buộc; vượt max thì clamp về max, giữ dấu | Khớp: RNE, saturate ±6 |
| Phần tử là NaN khi chuyển sang FP4 | `implementation-defined` | Nibble `0000` (quyết định e) |
| Subnormal FP32 đầu vào | Spec không nói (một bài báo tham chiếu flush về 0 để đơn giản) | Dùng đúng giá trị, không flush (quyết định a) |
| UE8M0 | bias 127, `0xFF` là NaN duy nhất, không có zero và không có Inf | Khớp |
| Dot | `X(A)·X(B)·Σ(Pi(A)·Pi(B))`; thứ tự và độ chính xác nội bộ `implementation-defined`; scale NaN thì mọi giá trị trong block là NaN (mục 5.1) | Khớp. Chúng ta tính tổng chính xác rồi làm tròn một lần |

Chưa tải được toàn văn v1.0 để đọc từng điều khoản; các điểm trên lấy từ trích xuất của hai trang spec nên cần coi là đối chiếu mức mục lục và công thức chính, không phải đọc nguyên văn.

---

## 11. Phase 3: nối khối MX vào CPU (lệnh custom-0, scale file, hazard)

### 11.1 Phạm vi và các thay đổi

- **Lệnh**: toàn bộ custom-0 (`mx.dot`, `mx.cvt.mx`, `mx.cvt.f32`, `mx.amax`, `mx.sscale`, `mx.sget`, `mx.sset`). Custom-1 (`mx.lds`, `mx.sts`) để Phase 4; trong Phase 3 opcode `0x2B` vẫn là NOP như baseline (chưa bật `illegal_seen` cho `0x2B`, vì lệnh hợp lệ chưa có).
- **File sửa** (giữ CRLF, không đổi tên tín hiệu/instance cũ; diff: +196 / −16 dòng, `phase3_rtl.diff`): `Control_Unit.sv`, `Datapath.sv`, `Hazard_Unit.sv`, `regfile.sv`, `riscv_32i.sv`, `tb_regfile.sv` (chỉ nối cổng `a4/rd4` mới), `Pipeline_FINAL.qsf` (thêm 2 file). `ALU.sv`, `imem.sv`, `dmem.sv`, `top.sv` không đổi.
- **File mới**: `mx/rtl/scale_regfile.sv` (8×8 bit, reset 127, đọc tổ hợp ở M, ghi ở W), nối `mx/rtl/mxfp4_unit.sv` (Phase 2).
- **Package**: không dùng package/`.svh` (khối MX dùng `localparam` cục bộ), nên quyết định "giữ `mxfp4_pkg.sv` nếu Quartus hỗ trợ" không còn áp dụng.
- **Datapath**: cổng đọc thứ 3 `RD3` (rd) → `RD3E` → `ForwardCE` → `SrcCE` là `acc` của khối MX; `funct7E`; thanh ghi M→W `MXResultW`, `ScaleDataW`; `ResultSrc = 2'b11` chọn `MXResultW`.
- **Hazard_Unit**: `lwStall` thêm `UsesRdSrcD & (RdE==RdD) & (RdE!=0)`; `scaleStall` theo 4.1 với `~PCSrcE`; `ForwardCE`.
- **Control_Unit**: giải mã custom-0, `funct7` là port mới; pipeline `MXValidE`, `ScaleWriteE/M/W`, `ScaleIdxE/M/W`, `IllegalE`; `illegal_seen` sticky.

### 11.2 Kết quả kiểm tra (iverilog 12.0, chưa chạy Questa)

| Kiểm tra | Kết quả |
|---|---|
| `test_isa.c` (27 test) | `PASS: tat ca test dat`; **2213 chu kỳ, 33 load-use stall, 204 flush: y hệt baseline** |
| CoreMark 10 vòng (`top`, iverilog, 15 phút 50 giây) | **10,846,150 chu kỳ, load-use stall 204,147, flush 1,518,388: y hệt baseline** (0.9255 CoreMark/MHz); 5 CRC khớp (0xe9f5, 0xe714, 0x1fd7, 0x8e3a, 0xfcaf); dòng "Errors detected" chỉ do luật chạy dưới 10 giây như baseline |
| `p3_func.S` (3290 dòng, 314 CHK tự kiểm, giá trị mong đợi từ golden) | PASS, 4200 chu kỳ, 635 chu kỳ `scaleStall` |
| `p3_illegal.S` (50 encoding illegal) | PASS, `illegal_seen = 1`, đúng 50 lệnh illegal đến tầng E, không ghi GPR/scale |
| Bất biến mỗi chu kỳ (trong `tb_mx_cpu.sv`) | không có `StallF & PCSrcE`; forward từ M không bao giờ lấy từ load/MX; `scale_we` khối MX == `ScaleWriteM`; PC không X: **0 vi phạm** |
| Mutation CPU (29 mutant, `mx/tools/mutate_cpu.py`) | 28 bị bắt; 1 sống là mutant tương đương (`MXValidE` không flush: bubble có `funct3E=0` nên thành `dot` không tác dụng phụ) |

Phủ trong `p3_func`: kết quả đúng từng lệnh qua CPU (mẫu từ vector golden, scale nạp bằng `mx.sset` ngay trước lệnh, không NOP); phụ thuộc `acc` d=1,2,3; kết quả MX → `rs1`/`rs2`/store/ALU; ALU → `acc` (forward M, forward W, bypass regfile, M ưu tiên hơn W); `lw` → `rs1`/`rs2`/`acc`; `amax → sscale → sget`; `rd = x0`; trường bỏ qua mang giá trị bất kỳ; số chu kỳ scoreboard (3/2/1/0 cùng chỉ số, 0 khác chỉ số, chỉ Sa hoặc chỉ Sb pending, reader không dùng chỉ số B không bị stall oan, WAW `sset→sset`); branch/jal/jalr taken khi writer scale ở M hoặc W (lỗi "mất branch" ở 4.2); branch không taken vẫn stall đúng; lệnh MX và lệnh illegal nằm trong bóng branch không có tác dụng và không bật `illegal_seen`.

Mutation đã chứng minh test thật sự phát hiện: bỏ `~PCSrcE`, bỏ `hitE/M/W`, bỏ so chỉ số, bỏ so Sb, thiếu số hạng `rd` trong `lwStall`, `ForwardCE` sai thứ tự hoặc thiếu nhánh, regfile cổng 4 không bypass, mọi kiểu giải mã illegal sai, `illegal_seen` bật ở D, không flush `ScaleWriteE`/`IllegalE`, scale reset ≠ 127, ResultSrc/ScaleIdx/ScaleData sai.

### 11.3 Phát hiện cần bạn biết (để Phase 6)

Scoreboard theo 4.1 (đã duyệt) **bảo thủ hơn mức cần thiết**: scale được đọc ở M và ghi ở cuối W, nên lệnh đọc ở D chỉ phải đợi khi writer còn ở **E** (d=1, 1 chu kỳ stall). Với writer ở M hoặc W, lệnh đọc tới M sau khi writer đã ghi xong. Chỉ giữ `hitE` thì chi phí là 1/0/0 chu kỳ ở d=1/2/3 thay vì 3/2/1; thêm bypass W→M thì còn 0/0/0. Phase 3 giữ đúng bản đã duyệt (3/2/1); test đo chu kỳ khóa cứng các giá trị này, nên khi tối ưu ở Phase 6 phải sửa kỳ vọng cùng lúc.


## 12. Phase 4: lệnh custom-1 (`mx.lds`, `mx.sts`) và illegal cho opcode 0x2B

### 12.1 Mã hóa

| Lệnh | Dạng | Opcode | funct3 | Chỉ số scale `s` | Bit phải bằng 0 | Hành vi |
|---|---|---|---|---|---|---|
| `mx.lds s, imm(rs1)` | I | 0x2B | 100 | `instr[9:7]` (= `rd[2:0]`) | `instr[11:10]` (= `rd[4:3]`) | `S[s] = mem8[rs1+imm]` (byte, zero-extend), **không** ghi GPR |
| `mx.sts s, imm(rs1)` | S | 0x2B | 000 | `instr[22:20]` (= `rs2[2:0]`) | `instr[24:23]` (= `rs2[4:3]`) | `mem8[rs1+imm] = S[s]`; dữ liệu là scale, **không** phải `rs2` |

Assembler dùng `.insn i 0x2b, 4, x<s>, base, imm` và `.insn s 0x2b, 0, x<s>, imm(base)`. Mọi funct3 khác, hoặc bit "phải bằng 0" ≠ 0, là **illegal**: không có tác dụng kiến trúc (không ghi bộ nhớ, scale, GPR), bật `illegal_seen` khi lệnh tới tầng E (cùng cơ chế custom-0).

### 12.2 Thay đổi RTL (so với Phase 3: `Control_Unit` +31, `Datapath` +20, `riscv_32i` +12 dòng khác; `Hazard_Unit` không đổi)

- `Control_Unit`: giải mã `C1Lds`, `C1Sts`, `C1Illegal`; `IllegalD` thêm `C1Illegal`; `ScaleWriteD` thêm `C1Lds`; `ScaleReadAD` thêm `C1Sts`; `ScaleIdxD`/`ScaleIdxAD` lấy từ trường `rd`/`rs2`; tín hiệu mới `ScaleStoreM`, `ScaleLoadW` (pipeline E→M→W, E bị flush theo `FlushE`). `mx.lds` dùng đường lbu (ResultSrc=00, RegWrite=0, MemWrite=0); `mx.sts` dùng đường store (MemWrite=1).
- `Datapath`: byte đọc ở W (`ReadDataW[7:0]`) ghi vào scale file khi `ScaleLoadW`; `mx.sts` lấy dữ liệu từ cổng đọc scale thứ 3 (`ridx_s = ScaleIdxM`, đọc ở M) thay cho `WriteDataRawM`, rồi đi qua đúng đường chọn byte-lane của `sb`.
- `scale_regfile`: thêm cổng đọc thứ 3 `ridx_s/rdata_s`.
- Scoreboard: `mx.lds` tính là writer, `mx.sts` là reader (so chỉ số như Phase 3), nên các số chu kỳ stall 3/2/1/0 áp dụng y hệt.

### 12.3 Kết quả kiểm tra (iverilog 12.0, chưa chạy Questa)

| Kiểm tra | Kết quả |
|---|---|
| `p4_func.S` (734 dòng, 63 CHK) | PASS, 865 chu kỳ, `scaleStall` 103, `lwStall` 17, flush 70, `illegal_seen` = 0 |
| `p4_illegal.S` (235 dòng, 16 CHK, 71 encoding 0x2B illegal) | PASS, 264 chu kỳ, `illegal_seen` = 1, đúng 71 lệnh illegal tới E, bộ nhớ/scale/GPR không đổi |
| CoreMark 10 vòng (`top`, iverilog, 15 phút 27 giây) | **10,846,150 chu kỳ, load-use stall 204,147, flush 1,518,388: y hệt baseline** (0.9255 CoreMark/MHz); 5 CRC khớp (0xe9f5, 0xe714, 0x1fd7, 0x8e3a, 0xfcaf) |
| Hồi quy `p3_func` / `p3_illegal` | PASS (4200 chu kỳ, 635 `scaleStall`; 50 illegal) — y hệt Phase 3 |
| `test_isa.c` (27 test) | PASS, **2213 chu kỳ, 33 load-use stall, 204 flush: y hệt baseline** |
| Bất biến mỗi chu kỳ (`tb_mx_cpu.sv`) | 0 vi phạm. Thêm: `lw`/`sw` word không lệch địa chỉ; `ScaleStoreM` không đi cùng `ScaleWriteM`/`RegWriteM`; `ScaleLoadM` ⇒ `ScaleWriteM` và không `RegWriteM`/`MemWriteM`; `scale_we` của khối MX == `ScaleWriteM & ~ScaleLoadM` |
| Mutation CPU (53 mutant = 29 của Phase 3 + 24 mới) | 51 bị bắt; 2 sống đều tương đương: `MXValidE` không flush (Phase 3) và `ScaleStoreE` không flush (bubble có `MemWrite=0` nên cờ này không có tác dụng) |


## 13. Phase 5: header `.insn`, kernel mẫu, đo hiệu năng

Không sửa RTL trong Phase 5 (chỉ thêm phần mềm và script). File mới: `mx/sw/mxfp4.h`, `mx/sw/mx_kernels.c`, `mx/sw/gen_p5_data.py` (sinh `mx_data.h` từ golden model), `mx/sw/check_p5.py`, `mx/sim/run_p5.sh`, `mx/tools/mutate_p5.py`.

### 13.1 `mxfp4.h`

| Macro | Lệnh | Ghi chú |
|---|---|---|
| `MX_DOT(acc, a, b, sa, sb)` | `mx.dot` | `"+r"(acc)`, funct7 = `sa \| sb<<3` |
| `MX_CVT_MX(rd, x0, x1, s, p)` | `mx.cvt.mx` | `"+r"(rd)` (merge nibble), funct7 = `p \| s<<2`; 4 lệnh `p=0..3` cho một word |
| `MX_CVT_F32(rd, word, s, e)` | `mx.cvt.f32` | funct7 = `e \| s<<3`, rs2 = x0 |
| `MX_AMAX(acc, x0, x1)` | `mx.amax` | `"+r"`; phần mềm khởi tạo `acc = 0` |
| `MX_SSCALE(s, v)`, `MX_SGET(rd, s)`, `MX_SSET(s, v)` | `mx.sscale/sget/sset` | chỉ số `s` là hằng `"i"`, nằm ở funct7 |
| `MX_LDS(s, ptr, imm)`, `MX_STS(s, ptr, imm)` | `mx.lds/sts` | `s` là hằng, in thành tên thanh ghi `x<s>` trong `.insn` |

Mọi macro là `asm volatile` kèm `"memory"` để compiler không đảo thứ tự các lệnh cùng chạm scale file. FP32 luôn là `uint32_t` (không dùng `float`).

Căn lề: `mx_payload_t` là 16 byte, `aligned(16)`, kèm `_Static_assert(sizeof == 16)` và `_Static_assert(_Alignof == 16)`; macro `MX_PAYLOAD_ARRAY(name, n)` khai báo mảng payload kèm kiểm tra kích thước. Bỏ `aligned(16)` thì **không biên dịch được** (đã kiểm chứng bằng mutant). Chương trình mẫu còn kiểm tra địa chỉ mảng lúc chạy, và `tb_mx_cpu` có bất biến `lw/sw` không lệch địa chỉ.

Kernel trong header: `mx_quantize_block` (`amax` ×16 → `sscale` → `cvt.mx` ×16 → `sw` ×4 → `sts`), `mx_quantize`, `mx_dot_vec` (nạp scale A, B bằng `mx.lds` vào S0, S1, rồi `mx.dot` ×4 mỗi block).

### 13.2 Kiểm chứng

Dữ liệu: 2 vector × 32 block (1024 phần tử FP32 mỗi vector), seed `20261214`, 9 kiểu block (Gauss, nhiều mức scale, block toàn 0, toàn âm, rất nhỏ, có outlier, đúng điểm lưới, rất lớn, các điểm hòa giữa lưới E2M1 kèm một phần tử bão hòa). Payload, scale và kết quả dot mong đợi do **golden model Python** tính theo đúng chuỗi lệnh.

| Kiểm tra | Kết quả |
|---|---|
| Payload + scale của A, B do lệnh MX tạo ra vs golden | khớp từng bit (128 word + 32 scale mỗi vector) |
| `mx_dot_vec` vs golden (`0x487c6fe2`) | khớp bit |
| C thuần số nguyên (quantize và dot) vs golden | khớp bit |
| Dot MXFP4 vs tham chiếu FP32 trên dữ liệu gốc (`check_p5.py`) | sai số 0.763% của Σ\|aᵢbᵢ\| (3.42% của \|ref\|), dưới ngưỡng 5%. Đây là sai số lượng tử hóa 4 bit, không phải lỗi phần cứng; C thuần "ngày thô" cho đúng cùng sai số |
| Bất biến `tb_mx_cpu` (căn lề, forward, scale) | 0 vi phạm, `illegal_seen = 0` |
| Mutation (18 mutant: dữ liệu mong đợi, macro, kernel C thuần) | 17 bị bắt (kể cả bỏ `aligned(16)` bị chặn lúc biên dịch). 1 sống là mutant tương đương: đổi chỗ Sa/Sb trong mã hóa funct7 của `mx.dot`, vì kết quả chỉ phụ thuộc Sa+Sb |

Lỗ hổng dữ liệu đã vá: lượt đầu mutant "C thuần bỏ luật hòa RNE" sống vì dữ liệu Gauss không bao giờ rơi đúng điểm giữa lưới; đã thêm kiểu block thứ 9 chứa các điểm hòa.

### 13.3 Hiệu năng (iverilog, chạy trên `top`, scoreboard chưa thay đổi scoreboard; số chu kỳ từ bộ đếm 0x10000008, 1024 phần tử)

| Kernel | MX | C thuần RV32I | Tăng tốc |
|---|---|---|---|
| Lượng tử hóa 1 vector (32 block) | 7,354 chu kỳ (7.18 chu kỳ/phần tử) | 112,260 | **15.3×** |
| Tích vô hướng, so với C thuần số nguyên tối ưu (bit-exact) | 875 (0.85 chu kỳ/phần tử) | 147,943 | **169×** |
| Tích vô hướng, so với C thuần "ngày thô" (float mềm, cộng từng phần tử, lệch 6 ulp so với golden) | 875 | 992,817 | **1135×** |

Ghi chú: (1) C thuần dùng `libgcc` soft-float vì RV32I không có FPU; đó là so sánh thực tế trên cùng lõi, không phải so với CPU có FPU. (2) Lượng tử hóa bị chặn bởi load và branch chứ không phải khối MX: vòng lặp 2 lần quét block (amax rồi cvt) có `lw` ngay trước lệnh MX (load-use stall) và nhánh taken (flush); chưa dùng `-funroll-loops` hay lập lịch tay. (3) `scaleStall = 0` trong chương trình này vì giữa `mx.lds`/`mx.sscale` và lệnh đọc scale luôn có ≥ 3 lệnh; tối ưu scoreboard ở Phase 6 sẽ không đổi số này. Chuỗi `mx.dot` phụ thuộc accumulator vẫn chịu 1 stall mỗi lệnh (tối ưu 6.4 ở Phase 6).

## 14. Phase 6: kiến trúc B (khối MX 5 tầng, kênh ghi riêng vào W)

### 14.1 Lý do và nguyên tắc
Quartus (Cyclone IV EP4CE115, `riscv_32i`, chu kỳ 20 ns) cho bản Phase 4 (khối MX 2 tầng): slack setup −31.167 ns, 6,775 LE. Nên khối MX được chia lại thành 5 tầng. **Chỉ đổi vi kiến trúc**: golden model, vector, RNE, subnormal, scale/saturation/NaN, ISA và encoding không đổi.

### 14.2 Pipeline
- Lệnh MX ghi GPR (`dot, cvt.mx, cvt.f32, amax, sget`, `rd ≠ x0`): F D **E M X1 X2 X3** W, độ trễ đồng nhất, ghi regfile ở chu kỳ E+5. Ở pipeline chính chúng mang `RegWrite = 0`, nên thanh ghi M→W chính chỉ nhận bong bóng.
- Lệnh không ghi GPR (`sscale, sset, mx.lds, mx.sts`) vẫn đi F D E M W, ghi scale ở M như trước (`scale_we/widx/wdata` lấy từ tầng M của khối). Scoreboard scale không đổi.
- Kênh ghi MX: `RegWriteW <= RegWriteM | MXWriteX3`, `ResultSrcW <= MXWriteX3 ? 11 : ResultSrcM`, `RdW <= MXWriteX3 ? RdX3 : RdM`; `ResultW` chọn `MXResultW` khi `ResultSrcW = 11`. Forward từ W (`ForwardAE/BE/CE = 01`) dùng chính `ResultW/RdW`, nên tự nhận ra kết quả MX. Forward từ M không bao giờ lấy MX (MX có `RegWriteM = 0`).
- Khối `mxfp4_unit`: E (tích, hai tổng riêng, decode acc, tách FP32) → M (đọc scale, cộng, bình phương, msb, xử lý đặc biệt) → X1 (căn lề, sticky) → X2 (cộng/trừ, abs, msb) → X3 (chuẩn hóa, làm tròn RNE, đóng gói). Kết quả tổ hợp ở cuối X3, thanh ghi ở `MXResultW`. Độ sâu LUT4 (Yosys, chỉ là proxy): E 18, M 23, X1 25, X2 25, X3 25; baseline CPU 32.

### 14.3 Hazard (chi tiết từng chu kỳ: `MXFP4_B_pipeline_schedule.md`)
Mỗi tầng E, M, X1, X2, X3 mang tag `MXWrite` (lệnh MX ghi GPR, `rd ≠ x0`) và `rd`. Tất cả số hạng mới đều có `& ~PCSrcE` (stall không được thắng flush của branch).

| Hazard | Điều kiện (lệnh ở D) | Stall |
|---|---|---|
| RAW | `rs1`, `rs2` hoặc (`UsesRdSrcD` & `rd`) trùng `rd` MX ở E, M, X1 hoặc X2 | `max(0, 5−d)`; ở X3 forward từ W |
| WAW | `RegWriteD` (lệnh không phải MX) ghi cùng `rd` với MX ở E hoặc M | `max(0, 4−d)`; tầng X1 do số hạng dưới đây lo |
| Xung đột cổng ghi | `RegWriteD & rd ≠ 0` khi có MX ở X1 | 1 chu kỳ (lệnh thường sẽ đến W cùng chu kỳ với MX) |

Không dùng bộ đệm kết quả chờ: tránh xung đột bằng stall, nên cổng ghi regfile vẫn là một cổng, không mất kết quả, thứ tự ghi theo chương trình được giữ, không deadlock (stall chỉ giữ F/D; E→M→X1→X2→X3→W luôn tiến). Lệnh MX sau lệnh MX (cùng latency) không bao giờ xung đột hay đảo thứ tự. Lệnh MX trong bóng branch bị flush trước khi vào E; lệnh MX đã vào E luôn hoàn thành (CPU không có trap/ngắt, nên việc lệnh MX hoàn thành sau lệnh thường đứng sau nó là không quan sát được).

**Hệ quả có chủ đích**: mọi lệnh ghi GPR (rd ≠ x0) nằm đúng khoảng cách 3 sau một lệnh MX ghi GPR bị stall 1 chu kỳ, kể cả khi độc lập. Đây là cái giá của việc giữ một cổng ghi.

### 14.4 RTL đã đổi (so với Phase 4)
`Control_Unit` (`MXWriteE/M/X1/X2/X3`, `RegWriteD` thành cổng ra, MX có `RegWrite = 0`, mux W), `Datapath` (`RdX1/X2/X3`, `MXResultX3`, `RdW` mux), `Hazard_Unit` (`mxStall`, vào `StallF/StallD/FlushE`), `riscv_32i` (nối dây). `mx/tools/apply_phase6.py` áp toàn bộ thay đổi; `phase6_rtl.diff`.

### 14.5 Kiểm tra (iverilog 12.0, chưa chạy Questa)
Bất biến mới trong `tb_mx_cpu.sv`: tag `MXWriteX3` khớp lịch E+4 và `rd` khớp; không bao giờ có hai nguồn ghi W cùng chu kỳ (MX ở X3 và lệnh thường ở M với `rd ≠ 0`); tag không bao giờ có `rd = x0`; mỗi kết quả MX được ghi ở W đúng một lần, đúng `rd`; số lệnh MX vào E bằng số lệnh đến W (còn ≤ 4 đang bay khi kết thúc); không có `mxStall & PCSrcE`.
`gen_p6_tests.py`: `p6_hazard_*` (21 chương trình, 1.335 CHK, đo chu kỳ từng ca) và `p6_rand_1..8` (chương trình ngẫu nhiên có mô hình tham chiếu Python). `mutate_p6.py`: mutant hazard/kênh ghi.

### 14.6 Kết quả Quartus (do người dùng chạy)
Cyclone IV EP4CE115F29C7, Quartus 24.1std Lite, top `riscv_32i`, SDC `create_clock -period 20.00` + `derive_clock_uncertainty`, mô hình trễ Slow 1200mV 85C. Chỉ một góc này đã được kiểm; chưa có Slow 0C và Fast.

| | Baseline | Phase 4 (2 tầng) | Arch B |
|---|---|---|---|
| Setup slack | +1,546 ns | −31,167 ns | **+1,069 ns** |
| Hold slack | — | — | +0,381 ns |
| LE | ~3.000 | 6.775 | 6.813 |
| Thanh ghi | 1.499 | 1.843 | 2.049 |
| Memory bits | 90 | 96 | 192 (chưa rõ nguyên nhân) |

Đường tới hạn của Arch B (10 đường tệ nhất cùng dạng): `mx_unit|s4_ltot[0]` → `MXResultW[3]/[4]` (chân `sclr`), 18,77 ns, 16 mức logic, nằm trong tầng X3 của khối MX (dịch chuẩn hóa, cộng làm tròn RNE 25 bit, cộng exponent, so sánh Inf, fanout 23 của `sclr`), không nằm trong logic hazard/forward của CPU. Slack kém baseline khoảng 0,48 ns (≈ −2,6% Fmax ước lượng, ~52,8 so với ~54,2 MHz). Proxy độ sâu LUT của Yosys không dự đoán đúng thứ tự đường tới hạn (X3 = 25 mức, thấp hơn CPU = 32), chỉ dùng làm tham khảo thô.
