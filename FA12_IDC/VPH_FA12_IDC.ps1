# Cai FAST VPH FA12 tro ve IDC 2027 (Action1: "Deloy VPH_FA12 IDC 2027")
# Goi cai lay tu FA12/VPH_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "VPH"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/IT/IQAqlSvn1Oz8RLb16wst7h5fAQcxeSQ0a79-UMxedCIYVoU?e=zcUJyM&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
