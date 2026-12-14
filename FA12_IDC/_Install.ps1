# =====================================================================
# FA12_IDC/_Install.ps1
# Cai bo FAST FA12 tro ve SQL IDC, chay song song voi bo cu C:\FAST.
# Khong chay truc tiep file nay: no duoc goi tu <MA>_FA12_IDC.ps1,
# file do dat san $Code (ma cong ty) va $PkgUrl (goi cai cua cong ty).
# Hoac dat $SrcDir (thu muc bo cai co san tren may, vd C:\FAST\HAN_FA12)
# thay cho $PkgUrl: khi do khong tai goi, chep thang tu thu muc nay.
# BuildFromLocal.ps1 dung cach nay.
#
# Ket qua tren may:
#   C:\Soft\FAST\<MA>_FA12                       bo cai, fastdb.xml tro ve IDC
#   %PUBLIC%\Desktop\FAST_2027\<MA>_FA12 - IDC 2027.lnk
#   C:\Soft\FAST\<MA>_FA12 - IDC 2027.lnk          ban luu cua shortcut
# Bo cu C:\FAST va shortcut cu giu nguyen.
# =====================================================================

# ---- Cau hinh chung: sua o day, 35 script cong ty khong can doi ----
$IdcServer   = "172.16.16.200"   # SQL server IDC; sau nay doi thanh ten DNS
$PortOffset  = 100               # port IDC = port FA12 + 100 (tranh trung bo cu)
$Root        = "C:\Soft\FAST"
$Desk        = Join-Path $env:PUBLIC "Desktop\FAST_2027"
$Suffix      = " - IDC 2027"
$ExeName     = "SmStartup.exe"   # dung khi goi cai khong co san shortcut
$AddFirewall = $true             # mo firewall cho exe trong C:\Soft\FAST\<MA>_FA12

$PortFA12 = @{
    KSL=1301; TTP=1302; PHK=1303; VAN=1304; VVP=1305; ATL=1306; DHP=1307; DTC=1308; DTE=1309; FNB=1310
    HAN=1311; KAB=1312; KAK=1313; KAL=1314; KAY=1315; KIA=1316; KTC=1317; LPK=1318; MCR=1319; MTX=1320
    NTO=1321; PTL=1322; RC9=1323; SAP=1324; SIC=1325; SIT=1326; SNP=1327; SPM=1328; STL=1329; TGM=1330
    VCN=1331; VPH=1332; VTL=1333; XDA=1334; XPH=1335
}

$ErrorActionPreference = "Stop"
$ProgressPreference    = "SilentlyContinue"   # Invoke-WebRequest tai nhanh hon nhieu
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

function Fail([string]$Msg) {
    Write-Output "LOI: $Msg"
    exit 1
}

if (-not $Code)   { Fail "Chua dat `$Code" }
if (-not $PkgUrl -and -not $SrcDir) { Fail "Chua dat `$PkgUrl (hoac `$SrcDir) cho $Code" }
$Code = $Code.Trim().ToUpper()
if (-not $PortFA12.ContainsKey($Code)) { Fail "Ma $Code khong co trong bang port" }

$Name  = "${Code}_FA12"
$Dest  = Join-Path $Root $Name
$Stage = Join-Path $env:TEMP "FA12_IDC_$Name"
$Zip   = "$Stage.zip"
$Port  = $PortFA12[$Code] + $PortOffset
$Local = [bool]$SrcDir
$Pkg   = $Stage                  # noi chua noi dung goi cai

try {
    if (Test-Path $Stage) { Remove-Item $Stage -Recurse -Force }
    New-Item $Stage, $Root, $Desk -ItemType Directory -Force | Out-Null

    if ($Local) {
        # 1b. Lay bo cai co san tren may, khong tai
        if (-not (Test-Path -LiteralPath $SrcDir -PathType Container)) { throw "Khong co thu muc $SrcDir" }
        $Pkg = (Resolve-Path -LiteralPath $SrcDir).Path
        Write-Output "[$Name] Lay bo cai tu $Pkg"
    } else {
        # 1. Tai va giai nen goi cai (cung goi ma script FA12\<MA>_FA12.ps1 dang dung)
        Write-Output "[$Name] Tai goi cai..."
        Invoke-WebRequest -Uri $PkgUrl -OutFile $Zip -UseBasicParsing
        # File zip bat dau bang "PK". Neu khong, SharePoint da tra ve trang HTML
        # (thuong la trang dang nhap vi link chi chia se trong to chuc).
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
    }

    # 2. Tim thu muc bo cai trong goi (thu muc chua fastdb.xml)
    $Src = $Pkg
    if (-not (Test-Path (Join-Path $Src "fastdb.xml"))) { $Src = Join-Path $Pkg $Name }
    if (-not (Test-Path (Join-Path $Src "fastdb.xml"))) {
        $hit = Get-ChildItem $Pkg -Recurse -Filter "fastdb.xml" | Select-Object -First 1
        if (-not $hit) { throw "Khong tim thay fastdb.xml trong goi cai" }
        $Src = $hit.DirectoryName
    }

    # 3. Chep sang C:\Soft\FAST\<MA>_FA12
    Write-Output "[$Name] Chep vao $Dest..."
    robocopy $Src $Dest /E /R:1 /W:1 /NFL /NDL /NJH /NJS /NP | Out-Null
    if ($LASTEXITCODE -ge 8) { throw "robocopy loi (ma $LASTEXITCODE)" }

    # 4. Sua fastdb.xml: DataSource -> IDC; Port (va FastLoader neu dang bang Port) -> port IDC
    #    Khong doc, khong sua Password.
    $xmlPath = Join-Path $Dest "fastdb.xml"
    $x = New-Object System.Xml.XmlDocument
    $x.PreserveWhitespace = $true
    $x.Load($xmlPath)
    $ds = $x.SelectSingleNode("//Setting[@name='SqlServerConnectString']/Value/DataSource")
    if (-not $ds) { throw "fastdb.xml khong co DataSource" }
    $ds.InnerText = $IdcServer
    $p = $x.SelectSingleNode("//Setting[@name='Port']")
    if (-not $p) { throw "fastdb.xml khong co Setting Port" }
    $oldPort = $p.GetAttribute("value")
    $p.SetAttribute("value", [string]$Port)
    $fl = $x.SelectSingleNode("//Setting[@name='FastLoader']")
    if ($fl -and $fl.GetAttribute("value") -eq $oldPort) { $fl.SetAttribute("value", [string]$Port) }
    $x.Save($xmlPath)
    Write-Output "[$Name] fastdb.xml: DataSource=$IdcServer, Port $oldPort -> $Port"

    # 5. Shortcut trong %PUBLIC%\Desktop\FAST_2027
    $sh   = New-Object -ComObject WScript.Shell
    $args0 = ""
    $target = $null
    $tpl = Get-ChildItem $Pkg -Recurse -Filter "*.lnk" | Select-Object -First 1
    if (-not $tpl -and $Local) {   # bo cu de shortcut canh thu muc: C:\FAST\<MA>_FA12.lnk
        $tpl = Get-Item -LiteralPath (Join-Path (Split-Path $Pkg -Parent) "$Name.lnk") -ErrorAction SilentlyContinue
    }
    if ($tpl) {
        $old = $sh.CreateShortcut($tpl.FullName)
        $cand = $old.TargetPath -replace '^C:\\FAST\\', "$Root\"
        if ($cand -and (Test-Path $cand)) { $target = $cand }
        $args0 = $old.Arguments -replace 'C:\\FAST\\', "$Root\"
    }
    if (-not $target) { $target = Join-Path $Dest $ExeName }
    if (-not (Test-Path $target)) { throw "Khong tim thay file chay $target" }
    $lnkPath = Join-Path $Desk "$Name$Suffix.lnk"
    $new = $sh.CreateShortcut($lnkPath)
    $new.TargetPath       = $target
    $new.Arguments        = $args0
    $new.WorkingDirectory = Split-Path $target -Parent
    $new.IconLocation     = "$target,0"
    $new.Description      = "FAST $Name - IDC 2027"
    $new.Save()
    # Giu them 1 ban trong C:\Soft\FAST (giong bo cu de C:\FAST\<MA>_FA12.lnk),
    # de sau nay chep lai ra Desktop khi can.
    $keep = Join-Path $Root (Split-Path $lnkPath -Leaf)
    Copy-Item -Path $lnkPath -Destination $keep -Force
    Write-Output "[$Name] Shortcut: $lnkPath (ban luu: $keep)"

    # 6. Firewall cho exe cua bo moi (ten rule khong bat dau bang "FAST"
    #    nen Allow_FAST_Firewall.ps1 chay lai cung khong xoa mat)
    if ($AddFirewall) {
        Get-NetFirewallRule -DisplayName "FA12_IDC $Code *" -ErrorAction SilentlyContinue |
            Remove-NetFirewallRule -ErrorAction SilentlyContinue
        $n = 0
        foreach ($exe in Get-ChildItem $Dest -Recurse -Filter "*.exe") {
            New-NetFirewallRule -DisplayName "FA12_IDC $Code In - $($exe.Name)" -Direction Inbound `
                -Program $exe.FullName -Action Allow -Profile Any | Out-Null
            New-NetFirewallRule -DisplayName "FA12_IDC $Code Out - $($exe.Name)" -Direction Outbound `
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
