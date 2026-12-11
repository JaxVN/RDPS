# Cai FAST ATL FA12 tro ve IDC 2027 (Action1: "Deloy ATL_FA12 IDC 2027")
# Goi cai lay tu FA12/ATL_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "ATL"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/IT/IQDLrihKcOmLT6YW1p7TlYeJAc-EYdkCIkahX9x2sapzZP0?e=4XxZQf&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
