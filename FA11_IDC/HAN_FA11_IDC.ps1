# Cai FAST HAN FA11 tro ve IDC (Action1: "Deloy FA11_HAN")
# Goi cai: HAN_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "HAN"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQC5W8FuWVFvT47axjqIN8oCAQcs4AtDBteBlgNvrThy_gc?e=Neays2&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
