# Cai FAST KSL FA11 tro ve IDC (Action1: "Deloy FA11_KSL")
# Goi cai: KSL_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "KSL"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQBdYs0fT7_wSIL92kqO6szPAdB3NVflO047y2SdWxz8abM?e=KU9vef&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
