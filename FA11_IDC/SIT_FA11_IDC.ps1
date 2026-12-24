# Cai FAST SIT FA11 tro ve IDC (Action1: "Deloy FA11_SIT")
# Goi cai: SIT_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "SIT"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQCK4Ag0sXfsTZWbc9oHmj0BAVxHtWV5GjIGNGFwNMtgB1s?e=WvtJBl&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
