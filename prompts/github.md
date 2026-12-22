# Làm việc với GitHub qua Claude

## Tạo Issue và nhánh mới

- **Mục đích:** bắt đầu một việc mới, có Issue để theo dõi và nhánh riêng để làm.
- **Prompt:**

  ```text
  Dùng gh tạo Issue tiêu đề "[tiêu đề]", mô tả "[mô tả ngắn]".
  Sau đó chuyển về main, pull bản mới nhất, và tạo nhánh issue-[số Issue vừa tạo]-[tên ngắn không dấu].
  Chỉ làm đúng các việc trên, không sửa file, không commit.
  Làm xong, báo lại số Issue, link Issue và tên nhánh.
  ```

- **Ghi chú:**
  - Đã dùng ở Ngày 12, 13: chạy đúng. Cần `gh` đã đăng nhập; số Issue và số PR dùng chung một dãy số, nên đoán trước được.

## Tóm tắt thay đổi trước khi commit

- **Mục đích:** xem lại đã sửa những gì, phát hiện file lạ hoặc lỗi trước khi commit.
- **Prompt:**

  ```text
  Xem git status và git diff. Hãy:
  1. Tóm tắt thay đổi theo từng file, mỗi file 1 dòng.
  2. Chỉ ra điểm bất thường: file lạ, tên thật, lỗi định dạng.
  3. Đề xuất lời nhắn commit theo quy ước trong CLAUDE.md, có số Issue [số Issue].
  Chỉ đọc và báo lại kết quả. Không sửa file, không commit khi tôi chưa yêu cầu.
  ```

- **Ghi chú:**
  - Đã dùng ở Ngày 12: Claude chỉ ra bước bị bỏ qua và quét tên thật trước khi commit.

## Commit, push và tạo PR

- **Mục đích:** đưa thay đổi đã duyệt lên GitHub và mở Pull Request để xem lại lần cuối.
- **Prompt:**

  ```text
  Tôi đã duyệt các thay đổi. Hãy commit với lời nhắn "[lời nhắn commit]", push nhánh hiện tại lên GitHub, rồi dùng gh tạo Pull Request vào main:
  - Tiêu đề giống lời nhắn commit.
  - Mô tả: tóm tắt thay đổi dạng gạch đầu dòng, dòng cuối ghi "Closes #[số Issue]".
  Chỉ làm đúng các việc trên, không merge khi tôi chưa yêu cầu.
  Làm xong, báo lại danh sách file đã commit và link PR.
  ```

- **Ghi chú:**
  - Đã dùng ở Ngày 12: lời nhắn tự đặt lệch quy ước nên Claude hỏi lại trước khi commit. Nên dán đúng lời nhắn đã đề xuất ở bước tóm tắt.

## Dọn dẹp sau khi merge

- **Mục đích:** đưa máy về trạng thái mới nhất sau khi PR đã merge trên GitHub.
- **Prompt:**

  ```text
  Tôi đã merge PR #[số PR] trên GitHub. Hãy kiểm tra PR đã merge thật chưa, rồi:
  1. Chuyển về main và pull bản mới nhất.
  2. Xóa nhánh cục bộ [tên nhánh] bằng git branch -d, và chạy git fetch --prune.
  3. Kiểm tra Issue #[số Issue] đã đóng chưa.
  Chỉ làm đúng các việc trên. Nếu có lệnh báo lỗi, dừng lại và hỏi tôi, không dùng lệnh ép buộc.
  Làm xong, báo lại kết quả từng bước.
  ```

- **Ghi chú:**
  - Đã dùng ở Ngày 12 sau PR #20: chạy đủ 3 bước, Issue tự đóng nhờ dòng "Closes". Sau đó tự kéo thẻ trên bảng Project sang Done.
