# Cai FAST MTX FA12 tro ve IDC 2027 (Action1: "Deloy MTX_FA12 IDC 2027")
# Goi cai lay tu FA12/MTX_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "MTX"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/IT/IQDdkPqGR5YRQ6CpMuRFPRx_Aad0Fri1FEjw-hLrtWcUh2c?e=L43S6T&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
