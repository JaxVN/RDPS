# Cai FAST FNB FA12 tro ve IDC 2027 (Action1: "Deloy FNB_FA12 IDC 2027")
# Goi cai lay tu FA12/FNB_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "FNB"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/IT/IQCRmYhSgJSSRKewVd1A8LWnAfUTed0T45p1tfY6wH6GjSA?e=n79iOD&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
