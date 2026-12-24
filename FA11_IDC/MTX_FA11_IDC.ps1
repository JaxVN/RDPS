# Cai FAST MTX FA11 tro ve IDC (Action1: "Deloy FA11_MTX")
# Goi cai: MTX_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "MTX"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQDtUwY4xReAS4-_ItKz71j7AfigvZ6SDH5qkPqb3i6-Z1Y?e=7uhOxG&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
