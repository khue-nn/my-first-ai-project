# So sánh báo giá nhà cung cấp

## Chuẩn bị

- Nhập báo giá vào file CSV cùng cột với `data/bao-gia-mau.csv`: `nha_cung_cap,hang_muc,don_vi,so_luong,don_gia_nghin,giao_hang_ngay`.
- Sửa đường dẫn file trong `scripts/so-sanh-bao-gia.ps1` nếu dùng file khác, rồi tự chạy: `powershell -ExecutionPolicy Bypass -File scripts/so-sanh-bao-gia.ps1`.
- Báo giá thật chỉ dùng trên máy, không commit vào repo.

## Kiểm tra kết quả script bằng tính tay

- **Mục đích:** chắc chắn script tính đúng trước khi dùng số liệu để đề xuất.
- **Prompt:**

  ```text
  Đây là kết quả tôi vừa chạy script:
  <ket_qua> [dán kết quả từ Terminal] </ket_qua>
  Hãy tính tay tổng tiền của [tên nhà cung cấp] từ @[file dữ liệu].csv, ghi từng dòng phép tính, rồi so với kết quả script. Khớp hay lệch? Nếu lệch, chỉ ra lỗi nằm ở đâu, chưa sửa.
  ```

- **Ghi chú:**
  - Đã dùng ở Ngày 12: tính tay khớp với script (1.423 triệu). Đọc kỹ cả các dòng chữ, lần đó phát hiện dòng Lưu ý khó đọc và đã sửa.

## Đề xuất chọn nhà cung cấp

- **Mục đích:** viết đề xuất ngắn để cấp trên quyết định, có lý do và rủi ro.
- **Prompt:**

  ```text
  Dựa trên kết quả script vừa chạy, viết đề xuất chọn nhà cung cấp gửi [người đọc, chức vụ]:
  - Bối cảnh: công trình cần đủ vật liệu trong vòng [số] ngày; [ưu tiên, ví dụ: giá là ưu tiên thứ hai].
  - Bảng ngắn: tổng tiền, thời gian giao, đủ hay thiếu hạng mục.
  - Đề xuất 1 nhà cung cấp kèm 3 lý do, và 1 rủi ro của lựa chọn này.
  Dưới [số] chữ. Chỉ dùng số liệu có trong kết quả script, không tự thêm số.
  ```

- **Ghi chú:**
  - Đã dùng ở Ngày 12: hạn 20 ngày thì chọn bên giao nhanh; đổi thành 30 ngày thì chọn bên rẻ hơn. Điền đúng hạn giao vì nó quyết định kết quả.

## Thư báo nhà cung cấp được chọn

- **Mục đích:** báo kết quả cho tất cả nhà cung cấp: mời bên được chọn trao đổi hợp đồng, từ chối lịch sự các bên còn lại.
- **Prompt:**

  ```text
  Tôi chọn [tên nhà cung cấp được chọn] cho [tên công trình].
  1. Viết thư báo nhà cung cấp được chọn, gửi [người nhận, chức vụ], mời đến trao đổi hợp đồng vào [ngày giờ hẹn] tại [địa điểm]. Nội dung trao đổi: tiến độ giao hàng, thanh toán, điều khoản khi giao trễ.
  2. Dùng mẫu "Thư từ chối hợp tác" trong @prompts/thu-email.md, viết thư từ chối cho từng nhà cung cấp không được chọn: cảm ơn, lý do ngắn gọn, không nêu giá của bên khác.
  Người ký: [họ tên, chức vụ], [công ty tôi]. Ngày gửi: [ngày].
  Chỉ hiện trong khung chat, không lưu file. Nếu thiếu thông tin, hãy hỏi tôi trước.
  ```

- **Ghi chú:**
  - Đã dùng ở Ngày 12: lần đầu quên thay ô ngày hẹn, thiếu tên công trình và người nhận; mẫu này đã thêm sẵn các ô đó.
