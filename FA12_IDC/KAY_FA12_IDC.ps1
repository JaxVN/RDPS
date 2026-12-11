# Cai FAST KAY FA12 tro ve IDC 2027 (Action1: "Deloy KAY_FA12 IDC 2027")
# Goi cai lay tu FA12/KAY_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "KAY"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/IT/IQDQ0ws_CBGUQbcRxZduGsW9AYLct7GNQVQXyZr56nO35tA?e=hL4Cgq&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
