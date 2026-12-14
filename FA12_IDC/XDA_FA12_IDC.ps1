# Cai FAST XDA FA12 tro ve IDC 2027 (Action1: "Deloy XDA_FA12 IDC 2027")
# Goi cai lay tu FA12/XDA_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "XDA"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQBvBbHEzaBZS7y-6YBLdZufAQ3AMSGv064TV7M8Je6rmls?e=vfsbPf&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
