# Cai FAST DTC FA12 tro ve IDC 2027 (Action1: "Deloy DTC_FA12 IDC 2027")
# Goi cai lay tu FA12/DTC_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "DTC"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQA2zJJq3iQ9RLI7_cnG8pHwAcvH0N1M_bGZAqfe3_FvzgI?e=M8b6AF&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
