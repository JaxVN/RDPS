# Cai FAST KIA FA12 tro ve IDC 2027 (Action1: "Deloy KIA_FA12 IDC 2027")
# Goi cai lay tu FA12/KIA_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "KIA"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/IT/IQBHE_P5KsvdRLDh8T_jhcyvAXd59pjnsG1BDfnEsRazsoc?e=lbbG0o&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
