# Cai FAST VAN FA12 tro ve IDC 2027 (Action1: "Deloy VAN_FA12 IDC 2027")
# Goi cai lay tu FA12/VAN_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "VAN"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQDG7HZblMR9RbXyxxAHY9kxAZKN0f76TumEbPmB1qQ4BVA?e=qiyw7c&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
