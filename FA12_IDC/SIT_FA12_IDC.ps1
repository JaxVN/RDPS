# Cai FAST SIT FA12 tro ve IDC 2027 (Action1: "Deloy SIT_FA12 IDC 2027")
# Goi cai lay tu FA12/SIT_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "SIT"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQCP9Hr40hVgRLVSN3KlTBGtAWG1E3NxIUkdL10ZT2Cl-7g?e=xh8Bac&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
