# Tóm tắt và phân tích

## Câu nên có

- "Tóm tắt cho [người đọc] để [mục đích]."
- "Chỉ dùng thông tin trong tài liệu. Không có thì ghi 'không đề cập'."
- "Cuối mỗi ý ghi số đoạn nguồn."
- Với số liệu: "Ghi rõ phép tính."

## Prompt mẫu

### Tóm tắt cho người ra quyết định

```text
Tóm tắt tài liệu dưới đây cho [người đọc] đọc trong 1 phút.
Gồm 3 mục: Kết quả, Rủi ro, Cần quyết định. Mỗi mục tối đa 2 gạch đầu dòng.
Chỉ dùng thông tin trong tài liệu. Cuối mỗi ý ghi số đoạn nguồn trong ngoặc.
<tai_lieu> [dán nội dung, đánh số từng đoạn] </tai_lieu>
```

### Phân tích bảng số liệu

```text
@[tên-file].csv
Đây là [mô tả bảng], đơn vị [đơn vị].
Hãy:
1. Lập bảng có thêm cột chênh lệch và %.
2. Xếp hạng theo số tiền và theo %.
3. Tính tổng, ghi rõ phép tính.
4. Viết 3 nhận xét ngắn cho [người đọc].
Chỉ dùng số liệu trong file.
```

## Ghi chú

- Đã thử:
  ```text
  Viết giúp tôi một email xin nghỉ việc đến công ty A (sếp của tôi là anh Phong), tôi là nhân viên bộ phận thu mua. Tôi xin nghỉ việc vì muốn có một thời gian nghỉ ngơi và chọn một hướng đi mới cho bản thân. Giọng văn nhẹ nhàng, biết ơn và lịch sự 
  ```
- Claude làm đúng / sai ở đâu: Claude làm đúng
- Lần sau sẽ: Luyện tập nhiều hơn