# Cai FAST VVP FA12 tro ve IDC 2027 (Action1: "Deloy VVP_FA12 IDC 2027")
# Goi cai lay tu FA12/VVP_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "VVP"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/IT/IQBwmwSFBQpITqA6FT6h_4K_AehNZiww1hQLPvQahwOBxcw?e=JcnhB4&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
