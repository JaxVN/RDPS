# Cai FAST KAL FA11 tro ve IDC (Action1: "Deloy FA11_KAL")
# Goi cai: KAL_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "KAL"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQAfM2dy2D9BSZfRxhsX4TTVAYYSGQ175CWuzHIR6BT8Smg?e=qb9DvN&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
