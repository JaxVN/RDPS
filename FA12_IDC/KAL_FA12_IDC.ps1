# Cai FAST KAL FA12 tro ve IDC 2027 (Action1: "Deloy KAL_FA12 IDC 2027")
# Goi cai lay tu FA12/KAL_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "KAL"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQAXBL5iotiGT70Sn4pRSqooATn7AhtLLU5LT3W3EerxFas?e=qbyyaq&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
