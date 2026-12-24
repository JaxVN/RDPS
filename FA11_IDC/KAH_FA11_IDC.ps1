# Cai FAST KAH FA11 tro ve IDC (Action1: "Deloy FA11_KAH")
# Goi cai: KAH_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "KAH"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQA0w6XxYbe0Tpy6BroEU2YkATF5rqMIQ-LQ9z0Q96sBUqk?e=yillF3&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
