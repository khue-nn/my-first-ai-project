# Viết và chỉnh sửa tài liệu

## Câu nên có khi nhờ sửa

- "Giữ nguyên số liệu và tên riêng."
- "Không thêm thông tin không có trong bản gốc."
- "Sửa xong, liệt kê những chỗ đã thay đổi."

## Sửa chính tả, giữ nguyên nội dung

- **Mục đích:** làm sạch bản nháp (chính tả, dấu câu, câu quá dài) mà không đổi ý của người viết.
- **Prompt:**

  ```text
  Sửa lỗi chính tả, dấu câu và câu quá dài trong đoạn văn dưới đây. Không đổi ý, giữ nguyên số liệu và tên riêng. Trả về bản đã sửa, sau đó liệt kê những chỗ đã sửa.
  <tai_lieu> [dán nội dung] </tai_lieu>
  ```

- **Ghi chú:**
  - Chưa dùng thử.

## Rút gọn

- **Mục đích:** biến đoạn văn dài thành vài gạch đầu dòng dễ đọc, không mất số liệu.
- **Prompt:**

  ```text
  Rút gọn đoạn văn dưới đây thành [số] gạch đầu dòng, mỗi ý dưới 20 từ, giữ đủ các số liệu.
  <tai_lieu> [dán nội dung] </tai_lieu>
  ```

- **Ghi chú:**
  - Đã dùng ở Ngày 7 để rút gọn ghi chú ngày 6, kèm yêu cầu thay tên thật bằng tên giả.

## Đổi giọng văn cho người đọc khác

- **Mục đích:** viết lại cùng một nội dung cho người đọc khác (cấp trên, đối tác, công nhân).
- **Prompt:**

  ```text
  Viết lại đoạn văn dưới đây để gửi [người đọc]. Giọng [trang trọng / thân thiện / dễ hiểu], dưới [số] từ. Giữ nguyên số liệu và tên riêng.
  <tai_lieu> [dán nội dung] </tai_lieu>
  ```

- **Ghi chú:**
  - Chưa dùng thử.

## Soạn từ dàn ý

- **Mục đích:** có sẵn các ý chính, cần Claude viết thành văn bản hoàn chỉnh.
- **Prompt:**

  ```text
  Từ các ý dưới đây, viết [loại văn bản] gửi [người đọc] để [mục đích]. Giọng [giọng văn], dưới [số] từ. Không thêm ý mới. Nếu thiếu thông tin, hãy hỏi tôi trước.
  <dan_y> [các ý] </dan_y>
  ```

- **Ghi chú:**
  - **Đã thử:** viết email xin nghỉ việc, sau đó góp ý một lượt để rút gọn dưới 200 chữ và bổ sung họ tên, ngày nghỉ, người nhận bàn giao.
  - **Kết quả:** bản đầu thiếu thông tin nên Claude để trống các ô; sau một lượt góp ý thì email dùng được.
  - **Lần sau sẽ:** viết prompt kỹ hơn, nêu đủ thông tin và độ dài ngay từ đầu. Mẫu đầy đủ: xem [thu-email.md](thu-email.md).
