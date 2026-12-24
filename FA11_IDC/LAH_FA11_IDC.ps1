# Cai FAST LAH FA11 tro ve IDC (Action1: "Deloy FA11_LAH")
# Goi cai: LAH_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "LAH"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQDkLZ8PH3KLQ5Ar1m01acHAAdqnDw5Bg-rz9le-SneqL60?e=MsHPQM&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
