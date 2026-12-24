# Cai FAST STL FA11 tro ve IDC (Action1: "Deloy FA11_STL")
# Goi cai: STL_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "STL"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQBJA8m20r9iRoJqONA1XMVoAZGNfYDdNLvYzwNJpQqd_Tg?e=yt7dT4&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
