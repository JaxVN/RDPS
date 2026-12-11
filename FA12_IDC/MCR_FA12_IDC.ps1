# Cai FAST MCR FA12 tro ve IDC 2027 (Action1: "Deloy MCR_FA12 IDC 2027")
# Goi cai lay tu FA12/MCR_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "MCR"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/IT/IQCXCEPESw4aQLQ1bO4bIWySAcdiYxh2Pyodhtjgj8yDX90?e=yv23Q6&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
