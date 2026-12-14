# Cai FAST SNP FA12 tro ve IDC 2027 (Action1: "Deloy SNP_FA12 IDC 2027")
# Goi cai lay tu FA12/SNP_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "SNP"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQBonUipHTclT7tLOMc930q6AYbbUiH4IuksvUvlVgquPaw?e=Xfa2aP&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
