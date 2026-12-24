# Cai FAST PHK FA11 tro ve IDC (Action1: "Deloy FA11_PHK")
# Goi cai: PHK_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "PHK"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQC7mek4lnTQT60TswRjoQ0PAVIqtLhsHmvTag9eTIEgLT0?e=ME7wZ6&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
