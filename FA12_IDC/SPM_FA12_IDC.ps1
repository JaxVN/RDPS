# Cai FAST SPM FA12 tro ve IDC 2027 (Action1: "Deloy SPM_FA12 IDC 2027")
# Goi cai lay tu FA12/SPM_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "SPM"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQDdqYbqrnNLQ7oigjfKHCGxAY-ip5jR0MhEtOCtTF-O_OU?e=Y8oEya&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
