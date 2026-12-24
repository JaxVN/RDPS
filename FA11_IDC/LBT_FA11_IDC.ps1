# Cai FAST LBT FA11 tro ve IDC (Action1: "Deloy FA11_LBT")
# Goi cai: LBT_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "LBT"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQCWWD3-7racSa3VXjLiHEDyATPZmjTXu9O1llAmPTIjdEo?e=1VBaEL&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
