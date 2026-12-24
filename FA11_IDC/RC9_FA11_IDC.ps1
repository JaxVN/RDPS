# Cai FAST RC9 FA11 tro ve IDC (Action1: "Deloy FA11_RC9")
# Goi cai: RC9_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "RC9"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQA_DxaazscoT4qlX6KzJ2HfAdSc3o-UwOHs5BJXXwblolk?e=RcT0MX&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
