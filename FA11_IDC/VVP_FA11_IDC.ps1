# Cai FAST VVP FA11 tro ve IDC (Action1: "Deloy FA11_VVP")
# Goi cai: VVP_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "VVP"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQBsdo-OmEqKTazlM5Lx1WVSAU38jAaI0hlpBKZ1tvumxQ4?e=af1HPJ&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
