# Thư viện prompt mẫu

Các prompt đã dùng thử và chuẩn hóa thành mẫu, chỉ cần thay các [ô] là dùng lại được.

## Mục lục

| Chủ đề | File | Các prompt bên trong | Dùng khi |
|---|---|---|---|
| Nguyên tắc | [nguyen-tac-viet-prompt.md](nguyen-tac-viet-prompt.md) | Khung 6 phần · Học GitHub và Claude AI trong 14 ngày | Viết bất kỳ prompt mới nào |
| Thư, email | [thu-email.md](thu-email.md) | Thư từ chối hợp tác · Email xin nghỉ việc | Cần gửi thư, email công việc |
| Viết và sửa | [viet-va-sua-tai-lieu.md](viet-va-sua-tai-lieu.md) | Sửa chính tả, giữ nguyên nội dung · Rút gọn · Đổi giọng văn cho người đọc khác · Soạn từ dàn ý | Đã có bản nháp hoặc dàn ý |
| Tóm tắt, số liệu | [tom-tat-phan-tich.md](tom-tat-phan-tich.md) | Tóm tắt cho người ra quyết định · Phân tích bảng số liệu | Tài liệu dài, bảng số liệu |
| Lập trình | [lap-trinh.md](lap-trinh.md) | Giải thích code · Sửa lỗi · Tạo script mới | Cần máy làm việc lặp đi lặp lại |
| GitHub | [github.md](github.md) | Tạo Issue và nhánh mới · Tóm tắt thay đổi trước khi commit · Commit, push và tạo PR · Dọn dẹp sau khi merge | Nhờ Claude chạy quy trình GitHub |
| So sánh báo giá | [so-sanh-bao-gia.md](so-sanh-bao-gia.md) | Kiểm tra kết quả script bằng tính tay · Đề xuất chọn nhà cung cấp · Thư báo nhà cung cấp được chọn | Có nhiều báo giá, cần chọn 1 bên |

## Cách dùng

1. Tìm chủ đề phù hợp trong bảng, bấm vào tên file.
2. Copy prompt trong khối `text`.
3. Thay các [ô] bằng thông tin thật, rồi gửi cho Claude.

## Quy ước

- Ô cần thay viết [trong ngoặc vuông].
- Mỗi prompt có 3 phần: **Mục đích**, **Prompt** (trong khối `text`), **Ghi chú**.
- Ghi chú ngắn: đã thử gì, kết quả, lần sau sẽ sửa gì. Không dán nguyên câu trả lời của Claude.
- Không ghi tên thật (người, công ty, công trình). Prompt đã điền thông tin thật chỉ dùng trong khung chat, không lưu vào repo.
