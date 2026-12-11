# Cai FAST DTE FA12 tro ve IDC 2027 (Action1: "Deloy DTE_FA12 IDC 2027")
# Goi cai lay tu FA12/DTE_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "DTE"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/IT/IQARZ1WfL4uOR7yG5Y3NffUJAXOh8EgJp_kJ5j05Tsr_wZU?e=UDiZIZ&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
