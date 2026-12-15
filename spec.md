Tên đề tài: Thiết kế, đánh giá vi xử lý RISC-V RV32I pipeline 5 tầng trên FPGA, mở rộng phép toán MXFP4 cho nhân ma trận.
 
  1. Lõi RV32I làm nền tảng
 
  Lõi hỗ trợ tập lệnh RV32I (37 lệnh cơ bản), pipeline 5 tầng, có hazard unit với forwarding, stall khi load-use và flush khi rẽ nhánh.
 
  Chỉ tiêu đề xuất với mục tiêu 50 MHz trên kit DE2-115:
  - Tài nguyên: khoảng 1.500 LUT và 1.600 thanh ghi, không dùng DSP (chưa tính bộ nhớ).
  - Hiệu năng: khoảng 0,9 CoreMark/MHz (xấp xỉ 46 CoreMark ở 50 MHz), CPI khoảng 1,4. Phép nhân và chia thực hiện bằng phần mềm vì lõi chưa có lệnh M.
  - Công suất: khoảng 0,1 W (ước tính, chỉ phần lõi).
    Các chỉ tiêu này dựa trên đánh giá sơ bộ và sẽ được kiểm chứng chính thức trong quá trình thực hiện.
 
  2. Mở rộng phép toán MXFP4
 
  MXFP4 là định dạng vi mô theo chuẩn OCP Microscaling (MX) v1.0, trong đó mỗi khối 32 phần tử FP4 (dạng E2M1) dùng chung một hệ số tỉ lệ 8 bit (E8M0), tương đương khoảng 4,25 bit mỗi phần tử. Một số nghiên cứu gần đây (ETH Zurich và Đại học Bologna: MXDOTP, VMXDOTP) đã mở rộng lõi RISC-V cho MXFP8 và MXFP4; theo các bài báo này, các triển khai được báo cáo trên ASIC 12 nm. Nhóm chưa tìm thấy triển khai MXFP4 trên FPGA trong các tài liệu đã khảo sát, nên đây là hướng có thể đóng góp.

  Nhóm sẽ mở rộng các phép toán cho dữ liệu MXFP4, đo tài nguyên và hiệu năng, sau đó triển khai phép nhân ma trận với weight và activation đều ở định dạng MXFP4 và so sánh với bản chạy bằng RV32I thuần.
 
  3. Phương pháp kiểm chứng:
 
  Mô phỏng với chương trình kiểm tra từng lệnh và CoreMark; tổng hợp trên Quartus và Vivado để lấy tài nguyên, tần số tối đa và công suất; so sánh kết quả nhân ma trận MXFP4 với kết quả tham chiếu.

  Tài liệu tham khảo:
  [1] Microscaling Data Formats for Deep Learning (chuẩn OCP MX)
  [2] MXDOTP: A RISC-V ISA Extension for MXFP8 (ASAP 2025)
  [3] VMXDOTP: RISC-V Vector extension for MX dot products (DATE 2026)
