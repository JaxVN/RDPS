# Cai FAST MCR FA12 tro ve IDC 2027 (Action1: "Deloy MCR_FA12 IDC 2027")
# Goi cai lay tu FA12/MCR_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "MCR"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQCBPOJxL-PfQ6weU16HufN1AR5kuqyOI4Rnb-ZKCkJmvEs?e=dhIyh2&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
