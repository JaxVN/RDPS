# Cai FAST KAB FA12 tro ve IDC 2027 (Action1: "Deloy KAB_FA12 IDC 2027")
# Goi cai lay tu FA12/KAB_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "KAB"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQD0NQJ_MgsDSbD_Dyvw4LbGASeDjKsZG4b8yVrlf3CFkQQ?e=cF2SyU&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
