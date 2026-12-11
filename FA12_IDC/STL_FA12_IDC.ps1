# Cai FAST STL FA12 tro ve IDC 2027 (Action1: "Deloy STL_FA12 IDC 2027")
# Goi cai lay tu FA12/STL_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "STL"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/IT/IQBGQYifSKSXQZr4ARZ51dPgAee4RgIHRCs_5lxuiPKldBU?e=cT2IPT&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
