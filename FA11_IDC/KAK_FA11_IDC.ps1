# Cai FAST KAK FA11 tro ve IDC (Action1: "Deloy FA11_KAK")
# Goi cai: KAK_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "KAK"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQClWXu-StIqRrqAZllP7WtJAYtFecTmoFrKvwD1Qr5tHaI?e=DapvVF&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
