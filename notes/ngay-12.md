# Ngày 12 – Dự án nhỏ: so sánh báo giá nhà cung cấp

**Ngày học:** 2026-12-17

## Mục tiêu

- Làm trọn một dự án nhỏ từ đầu đến cuối: so sánh báo giá vật liệu của 3 nhà cung cấp, chọn 1 bên và soạn thư trả lời cả 3.

## Nội dung đã học

- Dự án nhiều bước thì xin Claude đề xuất kế hoạch trước, đọc và duyệt rồi mới cho tạo file.
- Không tin ngay con số của script: tính tay một tổng để đối chiếu.
- Báo giá có bẫy: bên thiếu hạng mục trông rẻ nhất; bên rẻ nhất có thể giao chậm nhất.
- Script chỉ tính và xếp hạng; chọn nhà cung cấp tùy điều kiện công trình. Đổi hạn giao từ 20 lên 30 ngày thì đề xuất đổi từ B sang A.
- Thư từ chối không nêu giá của bên khác.

## Thực hành

- Lệnh / prompt đã dùng:
  - Nhờ Claude tạo Issue #19 và nhánh `issue-19-ngay-12`.
  - Nhờ Claude đề xuất kế hoạch dự án, chưa tạo file.
  - Nhờ Claude tạo `data/bao-gia-mau.csv` (dữ liệu giả, cài 2 bẫy) và `scripts/so-sanh-bao-gia.ps1`.
  - Tự chạy script, nhờ Claude tính tay tổng tiền Nhà cung cấp A để đối chiếu.
  - Nhờ Claude viết đề xuất gửi giám đốc và thư trả lời 3 bên, dùng mẫu thư từ chối trong `prompts/thu-email.md`.
- Kết quả: script xếp đúng, bên thiếu Gạch nằm cuối; tính tay khớp (1.423 triệu). Sửa dòng Lưu ý trong script cho dễ đọc. Chọn Nhà cung cấp A khi hạn giao là 30 ngày.

## Khó khăn và cách giải quyết

- Cần nắm đủ thông tin, kiểm tra kỹ trước khi nhờ Claude làm

## Ghi nhớ chính

- Kiểm tra lại, trước khi quyết định

## Việc tiếp theo

- Học bài 13
