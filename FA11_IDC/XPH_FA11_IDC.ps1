# Cai FAST XPH FA11 tro ve IDC (Action1: "Deloy FA11_XPH")
# Goi cai: XPH_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "XPH"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQAHYC8G9CtXRaeUqe79-Nt2AS5c2NP2pqSTxMsNR2pXVfs?e=3pS7XR&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
