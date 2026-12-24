# Cai FAST ZDT FA11 tro ve IDC (Action1: "Deloy FA11_ZDT")
# Goi cai: ZDT_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "ZDT"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQDishrgSsRCSrYax_R896PSAZI_SUj93qAqbbdR3Y6Bde8?e=U4uk5p&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
