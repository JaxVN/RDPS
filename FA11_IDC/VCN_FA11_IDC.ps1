# Cai FAST VCN FA11 tro ve IDC (Action1: "Deloy FA11_VCN")
# Goi cai: VCN_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "VCN"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQD23klt5ThzS6tHekc8X9HdAfe8wrikqX87M4ETT2f6zI0?e=sunfOl&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
