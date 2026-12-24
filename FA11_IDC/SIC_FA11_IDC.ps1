# Cai FAST SIC FA11 tro ve IDC (Action1: "Deloy FA11_SIC")
# Goi cai: SIC_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "SIC"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQB-X1HE2kmOT5GTWEQGoHVyASyRKU6lBqaeecaOL4w4jvA?e=kvNSck&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
