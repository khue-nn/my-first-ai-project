# Phân tích chi phí: so sánh dự toán và thực tế
# Cách chạy (từ thư mục gốc của repo):
#   powershell -ExecutionPolicy Bypass -File scripts/phan-tich-chi-phi.ps1
# Script chỉ đọc file CSV và in kết quả ra màn hình, không sửa hay xóa file nào.

# 1. Đọc file CSV (UTF8 để đọc đúng chữ tiếng Việt)
$duLieu = Import-Csv -Path "data/chi-phi-mau.csv" -Encoding UTF8

# 2. Với mỗi hạng mục: tính chênh lệch và phần trăm chênh lệch
$ketQua = foreach ($dong in $duLieu) {
    $duToan = [double]$dong.du_toan_trieu
    $thucTe = [double]$dong.thuc_te_trieu
    [pscustomobject]@{
        "Hạng mục"     = $dong.hang_muc
        "Dự toán"      = $duToan
        "Thực tế"      = $thucTe
        "Chênh lệch"   = $thucTe - $duToan
        "% chênh lệch" = [math]::Round(($thucTe - $duToan) / $duToan * 100, 1)
    }
}

# 3. In bảng, xếp theo chênh lệch giảm dần (vượt nhiều nhất lên đầu)
Write-Host "BẢNG CHI PHÍ (đơn vị: triệu đồng)"
$ketQua | Sort-Object "Chênh lệch" -Descending | Format-Table -AutoSize | Out-String | Write-Host

# 4. Tính và in tổng
$tongDuToan = ($ketQua | Measure-Object "Dự toán" -Sum).Sum
$tongThucTe = ($ketQua | Measure-Object "Thực tế" -Sum).Sum
$tongChenhLech = $tongThucTe - $tongDuToan

Write-Host "Tổng dự toán:    $tongDuToan triệu"
Write-Host "Tổng thực tế:    $tongThucTe triệu"
Write-Host "Tổng chênh lệch: $tongChenhLech triệu"
