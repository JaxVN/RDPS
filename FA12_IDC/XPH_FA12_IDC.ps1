# Cai FAST XPH FA12 tro ve IDC 2027 (Action1: "Deloy XPH_FA12 IDC 2027")
# Goi cai lay tu FA12/XPH_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "XPH"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQC0j6YDLyj0R64wRsQHAcX1AaBk6T0mp84lbi5cFTBHGlM?e=Ubg3cy&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
