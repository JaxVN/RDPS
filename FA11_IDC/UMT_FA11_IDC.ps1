# Cai FAST UMT FA11 tro ve IDC (Action1: "Deloy FA11_UMT")
# Goi cai: UMT_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "UMT"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQDxV6y9sU7yT6yMUEEACB8lAQ6pon46MYT46unGAsBdt_4?e=OxL59i&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
