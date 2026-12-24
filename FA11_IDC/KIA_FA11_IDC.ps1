# Cai FAST KIA FA11 tro ve IDC (Action1: "Deloy FA11_KIA")
# Goi cai: KIA_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "KIA"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQDmiFlR-5gMQoKTlIflIkN1ATZhi0eTeQVNZDoLfrv9SM0?e=x0DZ68&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
