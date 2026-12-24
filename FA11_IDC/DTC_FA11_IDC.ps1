# Cai FAST DTC FA11 tro ve IDC (Action1: "Deloy FA11_DTC")
# Goi cai: DTC_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "DTC"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQBtrM6tziU1QoI0SarhLzmLATxjer3eb_im5JHml25ck-I?e=VevHLW&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
