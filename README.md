# my-first-ai-project

Kho lưu trữ học tập: làm quen với GitHub cơ bản và ứng dụng Claude AI vào công việc, học tập hằng ngày.

## 🎯 Mục tiêu

- Nắm vững quy trình GitHub cơ bản: repository, commit, branch, pull request, issue.
- Ứng dụng Claude AI để viết, tóm tắt, phân tích, lập kế hoạch và hỗ trợ lập trình.
- Lưu lại toàn bộ quá trình học dưới dạng ghi chú, prompt mẫu và sản phẩm thực hành.
- Hình thành thói quen làm việc có hệ thống: ghi chép, kiểm soát phiên bản, cải tiến liên tục.

## 📁 Cấu trúc repo

- [`notes/`](notes/): ghi chú mỗi ngày học (`ngay-01.md` … `ngay-14.md`), theo mẫu `_mau.md`.
- [`prompts/`](prompts/): thư viện prompt mẫu dùng lại được; mục lục ở [`prompts/README.md`](prompts/README.md).
- [`data/`](data/): dữ liệu mẫu (CSV) để thực hành, không chứa dữ liệu thật.
- [`scripts/`](scripts/): script PowerShell đọc dữ liệu mẫu và in kết quả.
- [`CHANGELOG.md`](CHANGELOG.md): lịch sử các phiên bản.
- [`CLAUDE.md`](CLAUDE.md): hướng dẫn cho Claude khi làm việc trong repo.

## 🗓️ Lộ trình 14 ngày

### Giai đoạn 1 – Nền tảng GitHub (Ngày 1–5)

- [x] **Ngày 1:** Tạo tài khoản, repository đầu tiên, viết `README.md`.
- [x] **Ngày 2:** Cài đặt Git; thực hành `clone`, `add`, `commit`, `push`.
- [x] **Ngày 3:** Làm việc với nhánh (`branch`, `merge`).
- [x] **Ngày 4:** Pull Request và quy trình review.
- [x] **Ngày 5:** Quản lý công việc bằng Issues và Projects.

### Giai đoạn 2 – Ứng dụng Claude AI (Ngày 6–10)

- [x] **Ngày 6:** Nguyên tắc viết prompt hiệu quả.
- [x] **Ngày 7:** Dùng Claude để viết và chỉnh sửa tài liệu.
- [x] **Ngày 8:** Tóm tắt, phân tích tài liệu và số liệu.
- [x] **Ngày 9:** Hỗ trợ lập trình: giải thích code, sửa lỗi, tạo script.
- [x] **Ngày 10:** Xây dựng thư viện prompt mẫu trong repo.

### Giai đoạn 3 – Tổng hợp và hoàn thiện (Ngày 11–14)

- [x] **Ngày 11:** Kết hợp GitHub và Claude thành một quy trình làm việc hoàn chỉnh.
- [x] **Ngày 12:** Thực hành một dự án nhỏ từ đầu đến cuối.
- [x] **Ngày 13:** Rà soát, chuẩn hóa tài liệu và cấu trúc thư mục.
- [x] **Ngày 14:** Tổng kết, đánh giá kết quả và đặt mục tiêu tiếp theo.

## ✅ Kết quả sau 14 ngày

Tự đánh giá: 1 = chưa đạt, 3 = làm được khi có hướng dẫn, 5 = tự làm được.

| Mục tiêu | Điểm | Bằng chứng trong repo |
|---|:---:|---|
| Quy trình GitHub cơ bản: repository, commit, branch, pull request, issue | 3/5 | 12 Pull Request đã merge, mỗi ngày một Issue; quy trình lưu trong [prompts/github.md](prompts/github.md) |
| Ứng dụng Claude: viết, tóm tắt, phân tích, lập kế hoạch, hỗ trợ lập trình | 2/5 | 19 prompt mẫu trong [prompts/](prompts/README.md); 2 script, ví dụ [scripts/so-sanh-bao-gia.ps1](scripts/so-sanh-bao-gia.ps1) |
| Lưu lại quá trình học: ghi chú, prompt mẫu, sản phẩm thực hành | 4/5 | Ghi chú đủ các ngày học trong [notes/](notes/) |
| Thói quen làm việc có hệ thống: ghi chép, kiểm soát phiên bản, cải tiến | 4/5 | 13 phiên bản (v0.1.0 đến v1.0.0) ghi trong [CHANGELOG.md](CHANGELOG.md); rà soát và chuẩn hóa ở [ngày 13](notes/ngay-13.md) |

Đã áp dụng vào công việc thật: thư xin nghỉ việc và mẫu thư từ chối nhà cung cấp.

## 🔭 Mục tiêu tiếp theo

- **Quản lý tồn kho bằng dữ liệu và script (hạn 2027-01-21):** tạo 3 file CSV mẫu (danh mục hàng, phiếu nhập, phiếu xuất), nhờ Claude viết script tính tồn kho và cảnh báo hàng dưới mức tối thiểu, tự tính tay đối chiếu 2 mặt hàng; dữ liệu kinh doanh thật để ở repo riêng chế độ Private.

## 📝 Quy ước ghi chú cập nhật phiên bản

### Đánh số phiên bản

- Định dạng: `vMAJOR.MINOR.PATCH` (ví dụ: `v0.3.1`).
- `MAJOR`: thay đổi lớn về cấu trúc hoặc nội dung repo.
- `MINOR`: bổ sung nội dung hoặc tính năng mới.
- `PATCH`: sửa lỗi nhỏ, chỉnh câu chữ, định dạng.

### Thông điệp commit

- Cú pháp: `loại: mô tả ngắn gọn`.
- Các loại thường dùng:
  - `feat`: thêm nội dung hoặc tính năng mới.
  - `docs`: cập nhật tài liệu, ghi chú.
  - `fix`: sửa lỗi.
  - `refactor`: tái cấu trúc, không đổi nội dung.
  - `chore`: việc phụ trợ, cấu hình.
- Ví dụ: `docs: hoàn thành ghi chú ngày 3 về branch`.

### Ghi chú cập nhật (`CHANGELOG.md`)

- Mỗi phiên bản ghi: số phiên bản, ngày phát hành (`YYYY-MM-DD`) và danh sách thay đổi.
- Nhóm thay đổi theo mục: **Thêm mới**, **Thay đổi**, **Sửa lỗi**.
- Phiên bản mới nhất đặt ở đầu tệp.
- Mỗi ngày hoàn thành trong lộ trình ứng với ít nhất một commit.

Ví dụ:

```markdown
## [v0.2.0] - 2026-12-03
### Thêm mới
- Ghi chú ngày 2: các lệnh Git cơ bản.
### Sửa lỗi
- Sửa lỗi chính tả trong README.
```
