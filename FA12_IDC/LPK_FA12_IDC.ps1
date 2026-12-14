# Cai FAST LPK FA12 tro ve IDC 2027 (Action1: "Deloy LPK_FA12 IDC 2027")
# Goi cai lay tu FA12/LPK_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "LPK"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQB4X0auJkyxS5b0g_DyUPL5Ac-5aYekPNnWWXqP8iBcO2c?e=GMSfYo&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
