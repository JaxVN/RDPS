# Cai FAST RC9 FA12 tro ve IDC 2027 (Action1: "Deloy RC9_FA12 IDC 2027")
# Goi cai lay tu FA12/RC9_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "RC9"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQDodHisu-aZTK8V4Yq94C2RAaa1yTpOqOUr5ZBPKKUNNVI?e=9fhsbw&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
