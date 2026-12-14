# Cai FAST KAY FA12 tro ve IDC 2027 (Action1: "Deloy KAY_FA12 IDC 2027")
# Goi cai lay tu FA12/KAY_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "KAY"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQAbjIfIBVIuTKkGW7DG-GASASMQAdl34Pn0reEOuP2MA6Q?e=idXdbI&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
