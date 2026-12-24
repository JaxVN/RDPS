# Cai FAST HTH FA11 tro ve IDC (Action1: "Deloy FA11_HTH")
# Goi cai: HTH_FA11.zip tren SharePoint HIT, thu muc FA11. Cach cai nam trong FA11_IDC/_Install.ps1.
$Code   = "HTH"
$PkgUrl = "https://kaglav.sharepoint.com/:u:/s/HIT/IQDrZdp52_0LSpbf-9moqWXWAZkl26QlWek2j5Uv8Bjc2Wc?e=UmsUJV&download=1"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA11_IDC/_Install.ps1" -UseBasicParsing).Content
