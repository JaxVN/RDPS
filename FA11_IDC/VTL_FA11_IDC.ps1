# Cai FAST VTL FA11 tro ve IDC (Action1: "Deloy FA11_VTL")
# Goi cai: VTL_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "VTL"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQBv9N9Tai7GR5DaPDaIDNbiASGl6PrG4cCvQNajF0tEtds?e=EEX9fG&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
