# Cai FAST DHP FA11 tro ve IDC (Action1: "Deloy FA11_DHP")
# Goi cai: DHP_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "DHP"
$PkgUrl = "DIEN_LINK_TAI_DHP_FA11_ZIP"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
