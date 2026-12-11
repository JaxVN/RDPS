# Cai FAST TTP FA12 tro ve IDC 2027 (Action1: "Deloy TTP_FA12 IDC 2027")
# Goi cai lay tu FA12/TTP_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "TTP"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/IT/IQBeC0iz50gwQ4xYPco6GzpvAay2VRHawE-KvlSG74Baj8s?e=wZ0E4q&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
