# Cai FAST KAK FA12 tro ve IDC 2027 (Action1: "Deloy KAK_FA12 IDC 2027")
# Goi cai lay tu FA12/KAK_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "KAK"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/IT/IQAN0ik76dI-SqYBsqIPMm8iAd93bFHRaCtwzvgPnF6AIH4?e=Z6UHDa&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
