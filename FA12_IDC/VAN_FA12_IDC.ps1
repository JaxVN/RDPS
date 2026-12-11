# Cai FAST VAN FA12 tro ve IDC 2027 (Action1: "Deloy VAN_FA12 IDC 2027")
# Goi cai lay tu FA12/VAN_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "VAN"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/IT/IQCt9gbNp_4xQIOUyTOuB0zKATzZedtcSDUBXQPr4eCIM48?e=E67asN&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
