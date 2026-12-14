# FA12_IDC – bộ FAST trỏ về IDC (tuần kiểm thử 2027)

Cài song song với bộ cũ `C:\FAST`, không đụng tới bộ cũ.

| | Bộ cũ (HQ) | Bộ mới (IDC) |
|---|---|---|
| Thư mục | `C:\FAST\<MÃ>_FA12` | `C:\Soft\FAST\<MÃ>_FA12` |
| SQL server | như cũ | `172.16.16.200` |
| Port | port FA12 | port FA12 + 100 (VD HAN 1311 → 1411) |
| Shortcut | Public Desktop, bản lưu `C:\FAST\<MÃ>_FA12.lnk` | `Public\Desktop\FAST_2027\<MÃ>_FA12 - IDC 2027.lnk`, bản lưu `C:\Soft\FAST\<MÃ>_FA12 - IDC 2027.lnk` |

## Các file

- `_Install.ps1`: cách cài chung. Sửa IP IDC, port, tên thư mục… ở đầu file này, 35 script công ty không phải sửa.
- `<MÃ>_FA12_IDC.ps1`: mỗi công ty một file, chỉ đặt `$Code` và `$PkgUrl` (lấy đúng link gói cài trong `FA12/<MÃ>_FA12.ps1`), rồi gọi `_Install.ps1`.

`_Install.ps1` làm 6 bước: tải gói cài của công ty → chép vào `C:\Soft\FAST\<MÃ>_FA12` → sửa `fastdb.xml` (DataSource, Port, và FastLoader nếu đang bằng Port; không đụng Password) → tạo shortcut trong `FAST_2027` → mở firewall cho exe của bộ mới (rule tên `FA12_IDC <MÃ> …`) → dọn file tạm.

## Action1

Mỗi công ty một script, đặt tên **`Deloy <MÃ>_FA12 IDC 2027`** để Help desk không chọn nhầm với bộ cũ. Nội dung script (đổi `HAN` thành mã công ty):

```powershell
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/HAN_FA12_IDC.ps1" -UseBasicParsing).Content
```

Script trả mã 0 khi xong, 1 khi lỗi (dòng `LOI:` trong output cho biết lỗi gì). Chạy lại được, file trong bộ mới sẽ được ghi đè và `fastdb.xml` sửa lại từ đầu.

Ngày cutover: đổi IP thành tên DNS ở dòng `$IdcServer` trong `_Install.ps1` nếu cần.

## Dựng bộ 2027 từ thư mục có sẵn trong C:\FAST

Dùng khi gói zip trên SharePoint hỏng, hoặc khi có bộ FAST chép tay về máy. `BuildFromLocal.ps1` kiểm tra các thư mục `C:\FAST\<MÃ>_FA12` (fastdb.xml, DataSource, Port/FastLoader, SmStartup.exe, số file, dung lượng), rồi chạy `_Install.ps1` với `$SrcDir` để dựng `C:\Soft\FAST\<MÃ>_FA12` y như khi cài từ gói. Bộ cũ giữ nguyên. Mở PowerShell bằng **Run as administrator**:

```powershell
# Chỉ kiểm tra, không sửa gì
iex (irm "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/BuildFromLocal.ps1")

# Dựng bộ 2027 cho các mã chọn; $MakeZip nén thêm vào C:\Soft\FAST\_zip để upload lên SharePoint
$Codes = "HAN","VCN","SIC","SIT"; $MakeZip = $true
iex (irm "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/BuildFromLocal.ps1")
```
