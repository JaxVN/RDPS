# Cai FAST MCR FA11 tro ve IDC (Action1: "Deloy FA11_MCR")
# Goi cai: MCR_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "MCR"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQCIdpGWPr9LSICnlgr7P4U3AW2M7ye38lp_KwZRNXHHutA?e=jopi2N&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
