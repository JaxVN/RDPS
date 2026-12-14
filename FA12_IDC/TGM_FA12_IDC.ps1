# Cai FAST TGM FA12 tro ve IDC 2027 (Action1: "Deloy TGM_FA12 IDC 2027")
# Goi cai lay tu FA12/TGM_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "TGM"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQAGGpOrr9c5Q5g18DYR7GNlAUZSC88dTDtLiRdQBMwsQTQ?e=02GEhc&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
