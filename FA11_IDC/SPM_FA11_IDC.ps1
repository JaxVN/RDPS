# Cai FAST SPM FA11 tro ve IDC (Action1: "Deloy FA11_SPM")
# Goi cai: SPM_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "SPM"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQCzRTF7TsDqTYp0MaQ1lT2_AVksyEi7Moc-MfC4qP1uWUY?e=pjaLfp&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
