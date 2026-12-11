# Cai FAST HAN FA12 tro ve IDC 2027 (Action1: "Deloy HAN_FA12 IDC 2027")
# Goi cai lay tu FA12/HAN_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "HAN"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/IT/IQBcVTwuOmavTKMAmSLi0oMnAc61HQL1rcCae8_Az3wOsS8?e=KYD9VC&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
