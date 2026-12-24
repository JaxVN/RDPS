# Cai FAST PTL FA11 tro ve IDC (Action1: "Deloy FA11_PTL")
# Goi cai: PTL_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "PTL"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQBuFR_dC7yQS5GsWK2YJgidAS4Y8IIlbXeOLpAyaCwG6Ns?e=q41NrG&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
