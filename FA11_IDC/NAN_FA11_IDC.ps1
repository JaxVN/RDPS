# Cai FAST NAN FA11 tro ve IDC (Action1: "Deloy FA11_NAN")
# Goi cai: NAN_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "NAN"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQAc4Uxl0n3QRZxr5ZTOytTlAZzAp7Hgo8Wf3KJwqbhxB9Y?e=NKnuAE&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
