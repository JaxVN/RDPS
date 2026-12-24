# Cai FAST DNA FA11 tro ve IDC (Action1: "Deloy FA11_DNA")
# Goi cai: DNA_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "DNA"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQDsTw_gW5k6SZOYwSBl1Z7QAZKrWmiADm-CGLQnC3o_lwA?e=MWxDnc&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
