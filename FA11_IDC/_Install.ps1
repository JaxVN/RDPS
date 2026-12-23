# =====================================================================
# FA11_IDC/_Install.ps1
# Cai bo FAST FA11 tro ve SQL IDC, chay song song voi bo cu C:\FAST.
# Khong chay truc tiep file nay: no duoc goi tu <MA>_FA11_IDC.ps1,
# file do dat san $Code (ma cong ty) va $PkgUrl (link tai <MA>_FA11.zip).
#
# Goi <MA>_FA11.zip (nen san, fastdb.xml da tro ve IDC dung port) gom:
#   FA11Rx_<MA>\...                 bo cai
#   <MA>_FA11 - IDC.lnk             shortcut, duong dan tuyet doi C:\Soft\FAST\FA11\...
# nen phai giai nen dung vao C:\Soft\FAST\FA11.
#
# Ket qua tren may:
#   C:\Soft\FAST\FA11\FA11Rx_<MA>                      bo cai
#   C:\Soft\FAST\FA11\<MA>_FA11 - IDC.lnk              ban luu cua shortcut
#   %PUBLIC%\Desktop\FAST_2027\<MA>_FA11 - IDC.lnk
# Bo cu C:\FAST va bo FA12 giu nguyen. Script chi doc fastdb.xml de kiem tra,
# khong sua, khong doc Password.
# =====================================================================

$IdcServer   = "172.16.16.200"
$Root        = "C:\Soft\FAST\FA11"
$Desk        = Join-Path $env:PUBLIC "Desktop\FAST_2027"
$AddFirewall = $true

# Ma = @(thu muc bo cai, port IDC)
$Bo = @{
    KSL=@("FA11R7_KSL",1501)
    TTP=@("FA11R7_TTP",1502)
    PHK=@("FA11R7_PHK",1503)
    VAN=@("FA11R7_VAN",1504)
    VVP=@("FA11R8_VVP",1505)
    ATL=@("FA11R7_ATL",1506)
    DHP=@("FA11R7_DHP",1507)
    DTC=@("FA11R7_DTC",1508)
    DTE=@("FA11R7_DTE",1509)
    HAN=@("FA11R8_HAN",1511)
    KAB=@("FA11R8_KAB",1512)
    KAK=@("FA11R7_KAK",1513)
    KAL=@("FA11R7_KAL",1514)
    KAY=@("FA11R8_KAY",1515)
    KIA=@("FA11R7_KIA",1516)
    LPK=@("FA11R7_LPK",1518)
    MCR=@("FA11R8_MCR",1519)
    MTX=@("FA11R8_MTX",1520)
    NTO=@("FA11R8_NTO",1521)
    PTL=@("FA11R7_PTL",1522)
    RC9=@("FA11R7_RC9",1523)
    SAP=@("FA11R7_SAP",1524)
    SIC=@("FA11R8_SIC",1525)
    SIT=@("FA11R8_SIT",1526)
    SNP=@("FA11R7_SNP",1527)
    SPM=@("FA11R7_SPM",1528)
    STL=@("FA11R7_STL",1529)
    TGM=@("FA11R7_TGM",1530)
    VCN=@("FA11R8_VCN",1531)
    VPH=@("FA11R7_VPH",1532)
    VTL=@("FA11R7_VTL",1533)
    XDA=@("FA11R8_XDA",1534)
    XPH=@("FA11R7_XPH",1535)
    LAH=@("FA11R8_LAH",1536)
    NAN=@("FA11R7_NAN",1537)
    HTH=@("FA11R7_HTH",1538)
    DNA=@("FA11R7_DNA",1539)
    ATC=@("FA11R7_ATC",1540)
    KAH=@("FA11R7_KAH",1541)
    UMT=@("FA11R7_UMT",1542)
    ZDT=@("FA11R8_ZDT",1543)
    DTL=@("FA11R8_DTL",1544)
    LBT=@("FA11R8_LBT",1545)
}

$ErrorActionPreference = "Stop"
$ProgressPreference    = "SilentlyContinue"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

function Fail([string]$Msg) {
    Write-Output "LOI: $Msg"
    exit 1
}

if (-not $Code) { Fail "Chua dat `$Code" }
$Code = $Code.Trim().ToUpper()
if (-not $Bo.ContainsKey($Code)) { Fail "Ma $Code khong co trong bang FA11" }
if ("$PkgUrl" -notlike "https://*") { Fail "Chua dien link tai ${Code}_FA11.zip vao `$PkgUrl trong FA11_IDC/${Code}_FA11_IDC.ps1" }

$Name    = "${Code}_FA11"
$Folder  = $Bo[$Code][0]
$Port    = [string]$Bo[$Code][1]
$LnkName = "$Name - IDC.lnk"
$Dest    = Join-Path $Root $Folder
$Stage   = Join-Path $env:TEMP "FA11_IDC_$Name"
$Zip     = "$Stage.zip"

try {
    if (Test-Path $Stage) { Remove-Item $Stage -Recurse -Force }
    New-Item $Stage, $Root, $Desk -ItemType Directory -Force | Out-Null

    # 1. Tai goi, kiem tra dung file zip (bat dau bang "PK"), giai nen tam
    Write-Output "[$Name] Tai goi cai..."
    Invoke-WebRequest -Uri $PkgUrl -OutFile $Zip -UseBasicParsing
    $fs = [IO.File]::OpenRead($Zip)
    try { $b = New-Object byte[] 2; [void]$fs.Read($b, 0, 2) } finally { $fs.Close() }
    if ($b[0] -ne 0x50 -or $b[1] -ne 0x4B) {
        $kb = [math]::Round((Get-Item $Zip).Length / 1KB)
        throw "Link khong tra ve file zip (nhan $kb KB, co the la trang dang nhap). Kiem tra link chia se SharePoint: can kieu 'Anyone with the link'."
    }
    try { Expand-Archive -Path $Zip -DestinationPath $Stage -Force }
    catch {
        $kb = [math]::Round((Get-Item $Zip).Length / 1KB)
        throw "File zip tai ve bi hong ($kb KB): $($_.Exception.Message). Kiem tra lai file zip tren SharePoint."
    }
    $Src = Join-Path $Stage $Folder
    if (-not (Test-Path (Join-Path $Src "fastdb.xml"))) { throw "Goi khong co $Folder\fastdb.xml" }
    $LnkSrc = Join-Path $Stage $LnkName
    if (-not (Test-Path $LnkSrc)) { throw "Goi khong co shortcut $LnkName" }

    # 2. Kiem tra fastdb.xml tro ve IDC dung port (chi doc)
    $x = New-Object System.Xml.XmlDocument
    $x.Load((Join-Path $Src "fastdb.xml"))
    $ds = $x.SelectSingleNode("//Setting[@name='SqlServerConnectString']/Value/DataSource")
    $p  = $x.SelectSingleNode("//Setting[@name='Port']")
    if (-not $ds -or $ds.InnerText -notmatch ("^" + [regex]::Escape($IdcServer) + '($|[,\\])')) { throw "fastdb.xml khong tro ve $IdcServer" }
    if (-not $p -or $p.GetAttribute("value") -ne $Port) { throw "fastdb.xml port khong phai $Port" }

    # 3. Chep bo cai va shortcut vao C:\Soft\FAST\FA11
    Write-Output "[$Name] Chep vao $Dest..."
    robocopy $Src $Dest /E /R:1 /W:1 /NFL /NDL /NJH /NJS /NP | Out-Null
    if ($LASTEXITCODE -ge 8) { throw "robocopy loi (ma $LASTEXITCODE)" }
    $keep = Join-Path $Root $LnkName
    Copy-Item -LiteralPath $LnkSrc -Destination $keep -Force

    # 4. Shortcut ra %PUBLIC%\Desktop\FAST_2027 (cung cho voi FA12)
    $sh  = New-Object -ComObject WScript.Shell
    $tgt = $sh.CreateShortcut($keep).TargetPath
    if (-not (Test-Path $tgt)) { throw "Shortcut tro toi $tgt nhung khong co file nay" }
    $lnkPath = Join-Path $Desk $LnkName
    Copy-Item -LiteralPath $keep -Destination $lnkPath -Force
    Write-Output "[$Name] Shortcut: $lnkPath (ban luu: $keep)"

    # 5. Firewall cho exe cua bo FA11 (rule ten FA11_IDC <MA> ...)
    if ($AddFirewall) {
        Get-NetFirewallRule -DisplayName "FA11_IDC $Code *" -ErrorAction SilentlyContinue |
            Remove-NetFirewallRule -ErrorAction SilentlyContinue
        $n = 0
        foreach ($exe in Get-ChildItem $Dest -Recurse -Filter "*.exe") {
            New-NetFirewallRule -DisplayName "FA11_IDC $Code In - $($exe.Name)" -Direction Inbound `
                -Program $exe.FullName -Action Allow -Profile Any | Out-Null
            New-NetFirewallRule -DisplayName "FA11_IDC $Code Out - $($exe.Name)" -Direction Outbound `
                -Program $exe.FullName -Action Allow -Profile Any | Out-Null
            $n++
        }
        Write-Output "[$Name] Firewall: $n exe"
    }
}
catch {
    Fail "[$Name] $($_.Exception.Message)"
}
finally {
    Remove-Item $Zip   -Force -ErrorAction SilentlyContinue
    Remove-Item $Stage -Recurse -Force -ErrorAction SilentlyContinue
}

Write-Output "[$Name] OK - IDC $IdcServer, port $Port"
exit 0
