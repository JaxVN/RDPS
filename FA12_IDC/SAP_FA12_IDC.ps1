# Cai FAST SAP FA12 tro ve IDC 2027 (Action1: "Deloy SAP_FA12 IDC 2027")
# Goi cai lay tu FA12/SAP_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "SAP"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQC8XyJbLyCTSLXvGuZLuZaqAUCQyw_XXuydF0ZnjXEdM3w?e=X9zhzB&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
