# Cai FAST MTX FA12 tro ve IDC 2027 (Action1: "Deloy MTX_FA12 IDC 2027")
# Goi cai lay tu FA12/MTX_FA12.ps1. Cach cai nam trong FA12_IDC/_Install.ps1.
$Code   = "MTX"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQBO70PkAXqaQawkjlRlu4zGARANnOqL3nNLk4oRe-BtI9c?e=JOoA6b&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1" -UseBasicParsing).Content
