# Cai FAST PTL FA12 tro ve IDC 2027 (Action1: "Deloy PTL_FA12 IDC 2027")
# Goi cai lay tu FA12/PTL_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "PTL"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQC0TOBwfHaTSZj2GPxMrcKyAdVF8Kivuchw9ICCSWwo9eY?e=S9PIf2&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
