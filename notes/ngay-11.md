# Ngày 11 – Kết hợp GitHub và Claude

**Ngày học:** 2026-12-13

## Mục tiêu

- Dùng Claude và `gh` để chạy quy trình GitHub, còn tôi đọc và duyệt từng bước.

## Nội dung đã học

- `git` làm việc với file; `gh` (GitHub CLI) làm việc với Issue và Pull Request trên GitHub.
- Khóa SSH dùng cho `git`; `gh` cần đăng nhập riêng bằng `gh auth login`.
- Duyệt lệnh của Claude: lệnh chỉ đọc thì yên tâm, lệnh thay đổi thì đọc kỹ, lệnh ép buộc (`--force`, `reset --hard`) thì từ chối.

## Thực hành

- Lệnh / prompt đã dùng:
  - Cài `gh`, đăng nhập bằng trình duyệt.
  - Nhờ Claude tạo Issue #17 bằng `gh` và tạo nhánh `issue-17-ngay-11`.
  - Nhờ Claude sửa các chỗ còn lại của ngày 10: ô tích trong README, ô ngày bị trùng trong `thu-email.md`, mục Thực hành trong ghi chú.
  - Nhờ Claude tạo `prompts/github.md` gồm 4 prompt và thêm vào mục lục thư viện.
- Kết quả: Issue và nhánh được tạo đúng. Lần đầu Claude chưa tạo được Issue vì `gh` chưa cài và chưa đăng nhập.

## Khó khăn và cách giải quyết

- Tôi vẫn chưa biết giao việc rõ ràng như ví dụ

## Ghi nhớ chính

- Giao việc rõ ràng, kiểm tra kỹ trước khi commit

## Việc tiếp theo

- Luyện tập
