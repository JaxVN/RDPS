# Cai FAST KSL FA12 tro ve IDC 2027 (Action1: "Deloy KSL_FA12 IDC 2027")
# Goi cai lay tu FA12/KSL_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "KSL"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQBTP0bBp1z_S4Two4xZBbo-AaujUNF03o9KSjcKGOgNHIQ?e=q1IgDR&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
