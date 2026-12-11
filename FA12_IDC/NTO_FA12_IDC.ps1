# Cai FAST NTO FA12 tro ve IDC 2027 (Action1: "Deloy NTO_FA12 IDC 2027")
# Goi cai lay tu FA12/NTO_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "NTO"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/IT/IQAMnJ_OxX4zSK9RqH2yra3JATaya6hRZAXaVWopOCJJopc?e=fIfciu&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
