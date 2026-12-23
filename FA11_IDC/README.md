# FA11_IDC – bộ FAST FA11 trỏ về IDC

Cài song song với bộ cũ `C:\FAST` và bộ FA12, không đụng tới các bộ đó. Giữ tên DB cũ, chỉ đổi thư mục và shortcut.

| | Bộ cũ (HQ) | Bộ mới (IDC) |
|---|---|---|
| Thư mục | `C:\FAST\FA11\FA11Rx_<MÃ>` | `C:\Soft\FAST\FA11\FA11Rx_<MÃ>` |
| SQL server | như cũ | `172.16.16.200` |
| Port | 12xx | 15xx (VD VPH 1232 → 1532) |
| Shortcut | `C:\FAST\FA11\<MÃ>_FA11 - HQ.lnk` | `Public\Desktop\FAST_2027\<MÃ>_FA11 - IDC.lnk`, bản lưu `C:\Soft\FAST\FA11\<MÃ>_FA11 - IDC.lnk` |

`Rx` là R7 hoặc R8 theo bản DB của từng công ty (bảng `$Bo` trong `_Install.ps1`).

## Các file

- `_Install.ps1`: cách cài chung, bảng thư mục và port IDC của 43 công ty. Sửa IP IDC ở đầu file này, 43 script công ty không phải sửa.
- `<MÃ>_FA11_IDC.ps1`: mỗi công ty một file, chỉ đặt `$Code` và `$PkgUrl` (link tải `<MÃ>_FA11.zip`, kiểu "Anyone with the link"), rồi gọi `_Install.ps1`.

Gói `<MÃ>_FA11.zip` dựng sẵn trên máy chuẩn, `fastdb.xml` đã trỏ về IDC đúng port. Trong zip có thư mục `FA11Rx_<MÃ>` và shortcut `<MÃ>_FA11 - IDC.lnk` có đường dẫn tuyệt đối, nên phải giải nén đúng vào `C:\Soft\FAST\FA11`.

`_Install.ps1` làm 6 bước: tải gói → kiểm tra `fastdb.xml` trỏ về IDC đúng port (chỉ đọc, không đụng Password) → chép vào `C:\Soft\FAST\FA11` → chép shortcut ra `FAST_2027` → mở firewall cho exe của bộ mới (rule tên `FA11_IDC <MÃ> …`) → dọn file tạm.

## Action1

Mỗi công ty một script, đặt tên **`Deloy FA11_<MÃ>`**. Nội dung script (đổi `VPH` thành mã công ty):

```powershell
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/VPH_FA11_IDC.ps1" -UseBasicParsing).Content
```

Script trả mã 0 khi xong, 1 khi lỗi (dòng `LOI:` trong output cho biết lỗi gì). Chạy lại được, file trong bộ mới sẽ được ghi đè. Công ty nào chưa điền `$PkgUrl` sẽ báo lỗi, không cài gì.
