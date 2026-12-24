# Cai FAST KAY FA11 tro ve IDC (Action1: "Deloy FA11_KAY")
# Goi cai: KAY_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "KAY"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQBubgLEJPM9S7Tl8eHdlbFxAQr4i2B6Myf5g-j0uOhq4a4?e=7lJx6E&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
