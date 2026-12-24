# Cai FAST SNP FA11 tro ve IDC (Action1: "Deloy FA11_SNP")
# Goi cai: SNP_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "SNP"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQCiQNvUCl_2SrnMtz4AZmgWAZKx83muwgC9jfVgdDF3nH4?e=qjQ2cA&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
