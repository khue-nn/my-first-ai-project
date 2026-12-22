# CLAUDE.md

Hướng dẫn cho Claude khi làm việc trong repository này.

## Bối cảnh

- Repo học tập cá nhân: học GitHub cơ bản và ứng dụng Claude AI theo lộ trình 14 ngày (xem `README.md`).
- Người học là người mới: giải thích ngắn gọn, từng bước, bằng tiếng Việt.

## Cấu trúc thư mục

- `README.md`: mục tiêu, lộ trình 14 ngày (checklist), quy ước phiên bản.
- `CHANGELOG.md`: ghi chú cập nhật phiên bản, mới nhất ở trên cùng.
- `notes/`: ghi chú mỗi ngày, đặt tên `ngay-XX.md` (ví dụ `ngay-03.md`), theo mẫu `notes/_mau.md`.
- `prompts/`: thư viện prompt mẫu, mỗi file một chủ đề.
- `data/`: dữ liệu mẫu để thực hành (CSV), không chứa dữ liệu thật.
- `scripts/`: script PowerShell; lưu UTF-8 with BOM, chạy bằng `powershell -ExecutionPolicy Bypass -File scripts/tên-file.ps1`.

## Quy ước

- Toàn bộ nội dung viết bằng tiếng Việt, định dạng Markdown, súc tích, dùng heading và bullet points.
- Commit theo cú pháp `loại: mô tả ngắn gọn` với `loại` là `feat`, `docs`, `fix`, `refactor` hoặc `chore`.
- Phiên bản theo `vMAJOR.MINOR.PATCH`. Khi thêm nội dung đáng kể, cập nhật `CHANGELOG.md` (mục **Thêm mới**, **Thay đổi**, **Sửa lỗi**; ngày `YYYY-MM-DD`).
- Khi hoàn thành một ngày trong lộ trình: tạo/cập nhật `notes/ngay-XX.md`, đánh dấu `[x]` trong `README.md`, cập nhật `CHANGELOG.md`.

## Git

- Nhánh chính: `main`; remote `origin` dùng SSH.
- Chỉ commit/push khi người dùng yêu cầu.
