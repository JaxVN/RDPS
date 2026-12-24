# Cai FAST ATL FA11 tro ve IDC (Action1: "Deloy FA11_ATL")
# Goi cai: ATL_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "ATL"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQA7Dj4FH7K9TZIkBnlFTvv5AYH_fvBFqEBQoJi81l5Wyag?e=WjbUBU&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
