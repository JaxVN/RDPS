# Cai FAST DTL FA11 tro ve IDC (Action1: "Deloy FA11_DTL")
# Goi cai: DTL_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "DTL"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQCPxzVf0jLzRY1nLL8iQHV3AXiu8Di9qbeJHHswqWOTIbk?e=U9Jl9C&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
