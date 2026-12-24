# Cai FAST VPH FA11 tro ve IDC (Action1: "Deloy FA11_VPH")
# Goi cai: VPH_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "VPH"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQAKS5L2WcbLQaqNOuHbkKMOAWP9vQ1u8CMYVxc0iyW7Ma8?e=alGCWc&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
