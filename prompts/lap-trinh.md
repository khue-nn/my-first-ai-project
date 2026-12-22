# Hỗ trợ lập trình

## Luôn nói rõ

- Môi trường: Windows, PowerShell 5.1.
- "Tôi không phải lập trình viên. Giải thích ngắn gọn cách chạy."
- Script chỉ được đọc hay được sửa/xóa file nào.

## Giải thích code

- **Mục đích:** hiểu một file code làm gì trước khi chạy hoặc sửa.
- **Prompt:**

  ```text
  @[tên-file]
  Giải thích code này cho người chưa biết lập trình. Chia từng phần, mỗi phần 1–2 câu, có ví dụ đời thường. Cuối cùng cho tôi 2 câu hỏi tự kiểm tra.
  ```

- **Ghi chú:**
  - Đã dùng ở Ngày 9 với `scripts/phan-tich-chi-phi.ps1`.

## Sửa lỗi

- **Mục đích:** chạy script bị lỗi, cần biết nguyên nhân và cách sửa.
- **Prompt:**

  ```text
  @[tên-file]
  Tôi chạy code này và gặp lỗi bên dưới. Tôi mong nó [kết quả mong muốn].
  Giải thích nguyên nhân bằng lời đơn giản, rồi sửa.
  <loi> [dán nguyên văn thông báo lỗi] </loi>
  ```

- **Ghi chú:**
  - **Lỗi đã gặp và cách sửa:** Lỗi chữ và sai tên thư mục
  - **Lần sau sẽ:** kiểm tra lại

## Tạo script mới

- **Mục đích:** nhờ Claude viết script cho một việc lặp đi lặp lại (đọc CSV, tính tổng, xếp hạng).
- **Prompt:**

  ```text
  Tạo file scripts/[tên].ps1. Môi trường: Windows, PowerShell 5.1.
  Đầu vào: [file nào, dạng gì]. Đầu ra: [muốn thấy gì].
  Chú thích tiếng Việt. Chỉ đọc file, không sửa/xóa.
  Cho tôi lệnh chạy, không tự chạy.
  ```

- **Ghi chú:**
  - Đã dùng ở Ngày 9 (`phan-tich-chi-phi.ps1`) và Ngày 12 (`so-sanh-bao-gia.ps1`). Thêm câu "theo cách viết của @scripts/[script cũ].ps1" thì script mới cùng kiểu với script cũ.
