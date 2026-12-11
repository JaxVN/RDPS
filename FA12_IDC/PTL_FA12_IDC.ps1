# Cai FAST PTL FA12 tro ve IDC 2027 (Action1: "Deloy PTL_FA12 IDC 2027")
# Goi cai lay tu FA12/PTL_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "PTL"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/IT/IQCap8zkvT3UQYmYyzNNJsRDASAywFnbYpf0UjjUhY6fmGI?e=BGSLkc&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
