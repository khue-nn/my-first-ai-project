# Ngày 13 – Rà soát và chuẩn hóa repo

**Ngày học:** 2026-12-22

## Mục tiêu

- Rà soát toàn bộ repo, đưa các file cũ về đúng quy ước đã đặt ra.

## Nội dung đã học

- Rà soát theo thứ tự: đọc và lập danh sách lỗi trước, quyết định sửa gì, rồi mới sửa.
- Sửa theo nhóm việc (thư viện prompt, ghi chú, tài liệu chung) để dễ kiểm tra và dễ chia commit.
- Claude được điền phần tra được từ lịch sử Git; phần cảm nhận của tôi thì tôi quyết định.
- CHANGELOG là lịch sử: không sửa các phiên bản đã ghi.

## Thực hành

- Lệnh / prompt đã dùng:
  - Nhờ Claude tạo Issue #21 và nhánh `issue-21-ngay-13`.
  - Nhờ Claude rà soát toàn repo, chỉ báo cáo; trả lời 4 câu hỏi về các chỗ cần tôi quyết định.
  - Chuẩn hóa thư mục `prompts/`: 3 file sang dạng Mục đích/Prompt/Ghi chú, điền ghi chú `github.md`, tạo `so-sanh-bao-gia.md`, sửa "Github" thành "GitHub".
  - Bổ sung ghi chú: tạo ngày 1, 2 từ lịch sử Git; điền ngày 3, 4, 5, 8; sửa chính tả ngày 4, 6–10.
  - Thêm mục "Cấu trúc repo" trong README, sửa định dạng CLAUDE.md.
- Kết quả: thư viện có 7 file cùng một dạng; `notes/` đủ ngày 1 đến 13 với tiêu đề thống nhất; câu tự viết được giữ lại.

## Khó khăn và cách giải quyết

- Biết cách viết prompt để kiểm tra

## Ghi nhớ chính

- Viết prompt từng yêu cầu, báo cho Claude là chỉ đọc và báo cáo
- Bản thân phải kiểm tra

## Việc tiếp theo

- Học ngày 14
