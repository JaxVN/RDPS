# Cai FAST TTP FA11 tro ve IDC (Action1: "Deloy FA11_TTP")
# Goi cai: TTP_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "TTP"
$PkgUrl = "DIEN_LINK_TAI_TTP_FA11_ZIP"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
