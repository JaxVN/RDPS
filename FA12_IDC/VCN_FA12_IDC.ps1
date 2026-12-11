# Cai FAST VCN FA12 tro ve IDC 2027 (Action1: "Deloy VCN_FA12 IDC 2027")
# Goi cai lay tu FA12/VCN_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "VCN"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/IT/IQBKLJZK3SBnRKIrtUwUScmOAct8g1qI6EIGk2O6aQv3zf8?e=AHv8pL&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
