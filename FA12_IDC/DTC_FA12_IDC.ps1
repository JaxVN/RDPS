# Cai FAST DTC FA12 tro ve IDC 2027 (Action1: "Deloy DTC_FA12 IDC 2027")
# Goi cai lay tu FA12/DTC_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "DTC"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/IT/IQDm6DraBrtWR4CYkotpMvbbAVhc73bAF9l5UQJmbYLxDx8?e=fYQzUW&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
