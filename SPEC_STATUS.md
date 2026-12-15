# Đối chiếu với spec.md

Cập nhật: 2026-12-15. Mô phỏng chạy bằng iverilog (không phải Questa/xsim). Số Quartus/Vivado là số do người dùng chạy, ghi lại trong `MXFP4_ISA.md`.

## 1. Lõi RV32I

| Yêu cầu spec | Hiện trạng | Đánh giá |
|---|---|---|
| RV32I, pipeline 5 tầng, forwarding, stall load-use, flush branch | Có (`Datapath.sv`, `Hazard_Unit.sv`, `Control_Unit.sv`) | Đạt |
| Chạy từng lệnh | `sim/test_isa.c` 27 test PASS. Chưa có bảng chứng minh phủ đủ 37 lệnh; FENCE/ECALL/EBREAK/CSR không có | Đạt một phần |
| 50 MHz trên DE2-115 (Cyclone IV EP4CE115) | Quartus, ràng buộc 20 ns: baseline slack +1,546 ns, Arch B +1,069 ns (góc Slow 85C), Fmax ước lượng ~54,2 / ~52,8 MHz. Chưa nạp lên kit thật, chưa kiểm góc Slow 0C/Fast cho Arch B | Đạt (theo STA) |
| ~1.500 LUT, ~1.600 FF, 0 DSP | Vivado (README, chỉ lõi): 1.529 LUT, 1.595 FF, 0 DSP. Quartus: baseline ~3.000 LE / 1.499 FF | Đạt trên Vivado; Quartus báo LE nên không so trực tiếp với LUT |
| ~0,9 CoreMark/MHz, CPI ~1,4 | 0,9255 CoreMark/MHz, CPI ước tính 1,426, CRC khớp (mô phỏng 10 vòng, không phải điểm chính thức) | Đạt |
| Công suất ~0,1 W | Vivado vectorless 0,10 W (chỉ lõi, ước tính). Chưa đo công suất bản có MX | Đạt cho lõi, thiếu cho MX |

## 2. Mở rộng MXFP4

| Yêu cầu spec | Hiện trạng | Đánh giá |
|---|---|---|
| Chuẩn OCP MX v1.0: E2M1, scale E8M0, block 32 | Đúng (xem `MXFP4_ISA.md` mục 4, 10) | Đạt |
| Các phép toán MXFP4 | FP32→MXFP4, MXFP4→FP32, dot 8 phần tử, amax, thanh ghi scale, load/store scale; khối MX 5 tầng; hazard đầy đủ | Đạt |
| Kiểm chứng từng lệnh | Khối MX khớp golden từng bit (34.664 kết quả); test hazard, illegal, ngẫu nhiên; mutation testing | Đạt |
| Đo tài nguyên và hiệu năng bản MX | Quartus: Arch B 6.813 LE, 2.049 FF, slack +1,069 ns. Hiệu năng quantize/dot: xem `MXFP4_ISA.md` mục 13.3 | Đạt trên Quartus |
| Vivado cho bản MX (tài nguyên, Fmax, công suất) | Chưa có | **Thiếu** |
| Công suất bản MX | Chưa có | **Thiếu** |
| Nhân ma trận, weight và activation đều MXFP4, so với RV32I thuần | Trước đây **chưa có**. Nay đã thêm `mx/sw/mx_matmul.c`, `mx/sw/gen_matmul_data.py`, `mx/sim/run_matmul.sh` (C 8x8 = 8x64 · 64x8). Golden model chạy được; phần C thuần đã kiểm trên máy host, khớp golden 64/64 ô. Kernel MX chưa chạy trên CPU vì máy này thiếu `riscv-gcc` và `iverilog`; chưa có số chu kỳ MX so với RV32I thuần cho matmul | **Đạt một phần** |
| So sánh kết quả matmul với tham chiếu FP32 | Sai số lượng tử hóa 4 bit trên bộ dữ liệu mẫu: trung bình 2,58%, tối đa 7,65% của Σ\|a·b\| | Đạt |

## 3. Việc còn lại để đạt đủ spec

1. Chạy `W=/tmp/mx_mm ./mx/sim/run_matmul.sh` trên máy có `riscv-gcc` và `iverilog`, ghi lại 3 số chu kỳ (quantize MX, matmul MX, matmul RV32I thuần) vào `MXFP4_ISA.md`. Nếu có lỗi biên dịch hoặc lệch kết quả, sửa tại đây.
2. Tổng hợp bản MX bằng Vivado: LUT/FF/Fmax/công suất.
3. Đo công suất bản MX (Quartus PowerPlay hoặc Vivado) nếu spec yêu cầu số liệu này cho phần mở rộng.
4. Nạp thử lên DE2-115 nếu muốn xác nhận 50 MHz trên phần cứng thật.
