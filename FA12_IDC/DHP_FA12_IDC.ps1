# Cai FAST DHP FA12 tro ve IDC 2027 (Action1: "Deloy DHP_FA12 IDC 2027")
# Goi cai lay tu FA12/DHP_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "DHP"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/IT/IQCAB5lbeBxoQKLsPYL6Yo2aAcaNDZ1ZndRPQE4oCLLj7I8?e=GuRcdR&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
