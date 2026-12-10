# Viết và chỉnh sửa tài liệu

## Câu nên có khi nhờ sửa

- "Giữ nguyên số liệu và tên riêng."
- "Không thêm thông tin không có trong bản gốc."
- "Sửa xong, liệt kê những chỗ đã thay đổi."

## Prompt mẫu

### Sửa chính tả, giữ nguyên nội dung

```text
Sửa lỗi chính tả, dấu câu và câu quá dài trong đoạn văn dưới đây. Không đổi ý, giữ nguyên số liệu và tên riêng. Trả về bản đã sửa, sau đó liệt kê những chỗ đã sửa.
<tai_lieu> [dán nội dung] </tai_lieu>
```

### Rút gọn

```text
Rút gọn đoạn văn dưới đây thành [số] gạch đầu dòng, mỗi ý dưới 20 từ, giữ đủ các số liệu.
<tai_lieu> [dán nội dung] </tai_lieu>
```

### Đổi giọng văn cho người đọc khác

```text
Viết lại đoạn văn dưới đây để gửi [người đọc]. Giọng [trang trọng / thân thiện / dễ hiểu], dưới [số] từ. Giữ nguyên số liệu và tên riêng.
<tai_lieu> [dán nội dung] </tai_lieu>
```

### Soạn từ dàn ý

```text
Từ các ý dưới đây, viết [loại văn bản] gửi [người đọc] để [mục đích]. Giọng [giọng văn], dưới [số] từ. Không thêm ý mới. Nếu thiếu thông tin, hãy hỏi tôi trước.
<dan_y> [các ý] </dan_y>
```

## Ghi chú

- Đã thử: 
```text
  Viết giúp tôi một email xin nghỉ việc đến công ty A (sếp của tôi là anh Phong), tôi là nhân viên bộ phận thu mua. Tôi xin nghỉ việc vì muốn có một thời gian nghỉ ngơi và chọn một hướng đi mới cho bản thân. Giọng văn nhẹ nhàng, biết ơn và lịch sự.
  ```
  
- Kết quả:
```text
  Đơn xin nghỉ việc – [Họ và tên] – Bộ phận Thu mua

  Kính gửi anh Phong,

  Em là [Họ và tên], nhân viên bộ phận Thu mua. Em xin phép gửi đến anh nguyện vọng được nghỉ việc tại Công ty A. Ngày làm việc cuối cùng em dự kiến là [ngày/tháng/năm].

  Sau một thời gian gắn bó, em mong muốn có khoảng thời gian nghỉ ngơi để suy nghĩ và chọn một hướng đi mới cho bản thân. Đây là quyết định em đã cân nhắc kỹ.

  Em xin chân thành cảm ơn anh đã luôn tin tưởng, chỉ dẫn và tạo điều kiện cho em trong suốt thời gian qua. Những kinh nghiệm học được ở bộ phận Thu mua và ở Công ty A sẽ là hành trang quý giá của em.

  Trong thời gian còn lại, em sẽ bàn giao đầy đủ công việc, hồ sơ nhà cung cấp và các đơn hàng đang theo dõi cho người được anh phân công.

  Kính chúc anh và Công ty A luôn mạnh khỏe, thành công.

  Trân trọng,
  [Họ và tên]
  Bộ phận Thu mua – Công ty A
  [Số điện thoại]
  ```
- Lần sau sẽ:
```text
  Đơn xin nghỉ việc – Nguyễn Văn S – Bộ phận Thu mua

  Kính gửi anh Phong,

  Em là Nguyễn Văn S, nhân viên bộ phận Thu mua. Em xin phép được nghỉ việc tại Công ty A từ ngày 15/12/2026.

  Em mong muốn có một khoảng thời gian nghỉ ngơi và tìm hướng đi mới cho bản thân. Đây là quyết định em đã cân nhắc kỹ.

  Em xin chân thành cảm ơn anh đã tin tưởng, chỉ dẫn và tạo điều kiện cho em trong thời gian qua. Những điều học được tại Công ty A là hành trang quý giá của em.

  Trước ngày nghỉ, em sẽ bàn giao đầy đủ công việc, hồ sơ nhà cung cấp và các đơn hàng đang theo dõi cho chị Hoàng Thị T.

  Kính chúc anh và Công ty A luôn mạnh khỏe, thành công.

  Trân trọng,
  Nguyễn Văn S
  Bộ phận Thu mua – Công ty A
  ```