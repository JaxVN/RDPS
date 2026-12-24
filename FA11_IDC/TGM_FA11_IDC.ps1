# Cai FAST TGM FA11 tro ve IDC (Action1: "Deloy FA11_TGM")
# Goi cai: TGM_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "TGM"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQCAC0PlskYgQ6qLYSZTVapbAV0LTGW7Py2n78dgUMWKOk8?e=eDT9xv&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
