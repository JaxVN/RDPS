# Cai FAST KTC FA12 tro ve IDC 2027 (Action1: "Deloy KTC_FA12 IDC 2027")
# Goi cai lay tu FA12/KTC_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "KTC"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/IT/IQBrzI6JFpKOSLKiyoAU7p_WAeHtQk83_DI3_MAlU7LO-Pk?e=UUxLp0&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
