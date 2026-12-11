# Cai FAST VTL FA12 tro ve IDC 2027 (Action1: "Deloy VTL_FA12 IDC 2027")
# Goi cai lay tu FA12/VTL_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "VTL"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/IT/IQC1bBbhhjRIQqiaLIGrLceLAcg5JHZw32VM9_OOKNjfju8?e=2P26F8&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
