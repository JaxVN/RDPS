# Cai FAST HAN FA12 tro ve IDC 2027 (Action1: "Deloy HAN_FA12 IDC 2027")
# Goi cai lay tu FA12/HAN_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "HAN"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQBWpwOItZEyS5QFwtUI498YAVSUw4QgavNuCxxlBvozBtY?e=eLPUwj&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
