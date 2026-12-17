# So sánh báo giá vật liệu của các nhà cung cấp
# Cách chạy (từ thư mục gốc của repo):
#   powershell -ExecutionPolicy Bypass -File scripts/so-sanh-bao-gia.ps1
# Script chỉ đọc file CSV và in kết quả ra màn hình, không sửa hay xóa file nào.

# 1. Đọc file CSV (UTF8 để đọc đúng chữ tiếng Việt)
$duLieu = Import-Csv -Path "data/bao-gia-mau.csv" -Encoding UTF8

# 2. Tính thành tiền từng dòng: số lượng x đơn giá (nghìn đồng), chia 1000 để ra triệu đồng
$chiTiet = foreach ($dong in $duLieu) {
    $soLuong = [double]$dong.so_luong
    $donGia  = [double]$dong.don_gia_nghin
    [pscustomobject]@{
        "Nhà cung cấp"       = $dong.nha_cung_cap
        "Hạng mục"           = $dong.hang_muc
        "Số lượng"           = "$soLuong $($dong.don_vi)"
        "Đơn giá (nghìn)"    = $donGia
        "Thành tiền (triệu)" = [math]::Round($soLuong * $donGia / 1000, 1)
        "Giao (ngày)"        = [int]$dong.giao_hang_ngay
    }
}

Write-Host "CHI TIẾT TỪNG DÒNG BÁO GIÁ"
$chiTiet | Format-Table -AutoSize | Out-String | Write-Host

# 3. Lấy danh sách đầy đủ các hạng mục (mọi hạng mục xuất hiện trong file)
$tatCaHangMuc = $duLieu | Select-Object -ExpandProperty hang_muc -Unique

# 4. Gom theo nhà cung cấp: cộng tổng tiền, đếm hạng mục, tìm thời gian giao lâu nhất, tìm hạng mục còn thiếu
$tongHop = foreach ($nhom in ($chiTiet | Group-Object "Nhà cung cấp")) {
    $daBaoGia = $nhom.Group | Select-Object -ExpandProperty "Hạng mục" -Unique
    $conThieu = $tatCaHangMuc | Where-Object { $_ -notin $daBaoGia }
    $ghiChu   = if ($conThieu) { "THIẾU: " + ($conThieu -join ", ") } else { "Đủ hạng mục" }
    [pscustomobject]@{
        "Nhà cung cấp"         = $nhom.Name
        "Tổng tiền (triệu)"    = [math]::Round(($nhom.Group | Measure-Object "Thành tiền (triệu)" -Sum).Sum, 1)
        "Số hạng mục"          = "$(@($daBaoGia).Count)/$(@($tatCaHangMuc).Count)"
        "Giao lâu nhất (ngày)" = ($nhom.Group | Measure-Object "Giao (ngày)" -Maximum).Maximum
        "Ghi chú"              = $ghiChu
    }
}

# 5. Xếp hạng: bên đủ hạng mục lên trước, bên thiếu để cuối; trong mỗi nhóm xếp theo tổng tiền tăng dần
$xepHang = $tongHop | Sort-Object @{ Expression = { $_."Ghi chú" -ne "Đủ hạng mục" } }, "Tổng tiền (triệu)"

Write-Host "BẢNG SO SÁNH THEO NHÀ CUNG CẤP (đơn vị: triệu đồng)"
$xepHang | Format-Table -AutoSize | Out-String | Write-Host

# 6. Nhắc nhở về các bên thiếu hạng mục
foreach ($ncc in ($xepHang | Where-Object { $_."Ghi chú" -ne "Đủ hạng mục" })) {
    Write-Host "Lưu ý: $($ncc."Nhà cung cấp") thiếu $($ncc."Ghi chú".Replace('THIẾU: ', '')), tổng tiền chưa so sánh được. Cần xin báo giá bổ sung."
}
