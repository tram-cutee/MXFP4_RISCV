# Kiến trúc B: lịch pipeline theo từng chu kỳ (trước khi sửa RTL)

Quy ước: lệnh MX ghi GPR đi qua F D E **M X1 X2 X3** W (ghi regfile ở chu kỳ W). Lệnh khác đi F D E M W.
`D*` = lệnh đang bị giữ ở D (StallF = StallD = 1 trong chu kỳ đó); `-` = bubble ở E (FlushE). Regfile ghi ở cạnh lên cuối chu kỳ W,
đọc ở cạnh xuống, bypass W→D; forward ForwardAE/BE/CE = 01 lấy `ResultW` ngay trong chu kỳ W.
Lệnh MX ghi GPR: `mx.dot`, `mx.cvt.mx`, `mx.cvt.f32`, `mx.amax`, `mx.sget`. Giữ nguyên timing 3 tầng cho `sscale`, `sset`, `lds`, `sts`.

## 1. Tích lũy tiêu chí (tag scoreboard)

Mỗi tầng E, M, X1, X2, X3 của MX có tag `{v, rd}` với `v = MXValid & GPRWrite & (rd != 0)` (x0 không bao giờ tạo tag, nên không bao giờ gây stall).
Mọi số hạng stall dưới đây đều bị chặn bởi `~PCSrcE`, vì nếu stall thắng flush thì branch taken bị mất (bài học của Phase 3).

| Stall | Điều kiện (tại D) |
|---|---|
| RAW | `OR_{s in E,M,X1,X2} v_s & (rd_s==Rs1D \| rd_s==Rs2D \| (UsesRdSrcD & rd_s==RdD))` |
| WAW | `RegWriteD & OR_{s in E,M} v_s & rd_s==RdD`; tầng X1 được số hạng xung đột cổng ghi bao (mọi lệnh ghi GPR ở D khi MX ở X1 đều bị giữ) |
| Xung đột cổng ghi | `RegWriteD & ~MXWriteD & v_X1` (lệnh ALU/load ở D sẽ ghi W cùng chu kỳ MX) |

## 2. RAW: `mx.cvt.f32 x5, x6` rồi `add x7, x5, x1`

```
chu kỳ        1   2   3   4   5   6   7   8   9   10
I0 MX x5      F   D   E   M   X1  X2  X3  W
I1 add x7,x5      F   D   D*  D*  D*  D   E   M   W
tầng E               I0  -   -   -   -   I1  .   .
StallD                1   1   1   1   0
```
- Chu kỳ 3..6: MX lần lượt ở E, M, X1, X2 và `rd == Rs1D` nên stall. Chu kỳ 7: MX ở X3, không stall.
- Chu kỳ 8: I1 ở E, MX ở W, `ForwardAE = 01`, I1 dùng `ResultW` của kênh MX.
- Số stall = `max(0, 5 - d)` với d là khoảng cách (1 → 4 stall, 4 → 1 stall, ≥ 5 → 0).

## 3. WAW: `mx.cvt.f32 x5, x6` rồi `addi x5, x0, 1`

Nếu không stall, I1 ghi ở chu kỳ 6 và MX ghi đè ở chu kỳ 8 bằng giá trị cũ, làm sai kết quả kiến trúc.
```
chu kỳ        1   2   3   4   5   6   7   8   9   10
I0 MX x5      F   D   E   M   X1  X2  X3  W
I1 addi x5        F   D   D*  D*  D   E   M   W
tầng E               I0  -   -   -   I1  .   .
StallD                1   1   1   0
ghi regfile                                  I0  I1
```
- Chu kỳ 3..5: MX ở E, M, X1 trùng `RdD` nên stall. Từ chu kỳ 6 (MX ở X2) I1 đi tiếp.
- I1 ghi ở chu kỳ 9, sau MX (chu kỳ 8), nên x5 cuối cùng là giá trị của I1 (đúng thứ tự chương trình).
- Số stall = `max(0, 4 - d)`. Với d = 3 stall này cũng chính là stall xung đột ở mục 4.

## 4. Xung đột cổng ghi: `mx.cvt.f32 x5, x6`, hai lệnh độc lập, rồi `addi x8, x0, 3` (hoặc `lw x8`)

Không có stall, I3 sẽ có W = 8, trùng với MX.
```
chu kỳ        1   2   3   4   5   6   7   8   9   10
I0 MX x5      F   D   E   M   X1  X2  X3  W
I1 addi x6        F   D   E   M   W
I2 addi x7            F   D   E   M   W
I3 addi x8                F   D   D*  E   M   W
tầng E               I0  I1  I2  -   I3
StallD (I3)                   1   0
```
Thứ tự ghi regfile theo chu kỳ: 6 = I1, 7 = I2, 8 = I0 (MX), 9 = I3. Mỗi chu kỳ đúng một nguồn.
- Chu kỳ 5: I3 ở D còn MX ở X1 nên bị giữ 1 chu kỳ (bubble ở E chu kỳ 6). I3 ghi ở chu kỳ 9, MX ở chu kỳ 8.
- Không cần pending buffer: xung đột được tránh từ trước bằng arbitration ở D, mỗi chu kỳ regfile chỉ nhận một nguồn.
- Mux W: `MXW_valid ? kênh MX : thanh ghi M→W chính`. Hai nguồn không bao giờ hợp lệ cùng lúc (bất biến kiểm bằng testbench).
- Lệnh MX liên tiếp có cùng độ trễ nên không bao giờ xung đột với nhau và ghi đúng thứ tự.

## 5. Flush và stall

- MX ở D bị flush (branch taken ở E): không vào E, không tạo tag, không ghi.
- MX ở E: bị FlushE thì `valid = 0`, không có tag, không ghi.
- MX ở M/X1/X2/X3 luôn là lệnh cũ hơn branch đang ở E, nên không bị flush và vẫn hoàn thành.
- Stall chỉ giữ F/D; các tầng E→M→X1→X2→X3→W luôn tiến, nên MX đã vào E không bao giờ bị giữ lại hay mất.

## 6. Test bắt buộc ↔ test sẽ viết

| Yêu cầu | Test |
|---|---|
| MX → ALU đọc kết quả | RAW d = 1..5 (rs1, rs2, store data); kiểm số stall = 5-d và giá trị |
| MX → MX qua accumulator | chuỗi `dot`, `cvt.mx` cùng `rd`; kết quả vs golden |
| MX → lệnh ghi cùng GPR | WAW d = 1..4 với ALU, `lw`, MX; x5 cuối cùng là của lệnh sau |
| MX và ALU/load cùng WB | khoảng cách 3 với `addi`, `lw`, `lui`, `jal`; không mất kết quả |
| MX bị stall/flush | MX trong bóng branch taken, MX bị load-use stall, MX ngay trước branch taken |
| x0 | MX có `rd = x0` không stall, không ghi |
| Lệnh scale | `p3_func`, `p4_func` giữ nguyên, số chu kỳ đo scoreboard không đổi |
| RV32I | `test_isa` 27/27 (2213 chu kỳ), CoreMark (10,846,150 chu kỳ) không đổi |
| Bất biến mỗi chu kỳ | không hai nguồn cùng ghi W; mỗi kết quả MX được ghi đúng một lần; không `StallF & PCSrcE` |
