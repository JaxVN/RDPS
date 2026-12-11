# Cai FAST ATL FA12 tro ve IDC 2027 (Action1: "Deloy ATL_FA12 IDC 2027")
# Goi cai lay tu FA12/ATL_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "ATL"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQD8ety442U3TrWEM8AoI0FKATatHfiGp_DYUTtKaz4PpNU?e=mh1Nfl&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
