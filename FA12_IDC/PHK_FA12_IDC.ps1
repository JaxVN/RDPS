# Cai FAST PHK FA12 tro ve IDC 2027 (Action1: "Deloy PHK_FA12 IDC 2027")
# Goi cai lay tu FA12/PHK_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "PHK"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/IT/IQD15yqVeKz1SI8nrah5hGIFAZ9CDmUA1b7D71AtD2K6vLU?e=iSVsW8&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
