# Cai FAST DHP FA12 tro ve IDC 2027 (Action1: "Deloy DHP_FA12 IDC 2027")
# Goi cai lay tu FA12/DHP_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "DHP"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQB7atgIFzxNRpK_wH61fkb-AbaPOFUPR4cawzxsFkO5KfM?download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
