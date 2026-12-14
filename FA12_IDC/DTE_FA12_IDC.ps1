# Cai FAST DTE FA12 tro ve IDC 2027 (Action1: "Deloy DTE_FA12 IDC 2027")
# Goi cai lay tu FA12/DTE_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "DTE"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQCVlFaXi74NTroBdHEJ0E5BAT4oYMKibhhs8dvsT9xBWo4?e=5qTQQG&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
