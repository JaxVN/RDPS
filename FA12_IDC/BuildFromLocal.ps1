# =====================================================================
# FA12_IDC/BuildFromLocal.ps1
# Kiem tra bo FAST co san trong C:\FAST va dung bo IDC 2027 vao
# C:\Soft\FAST tu chinh cac thu muc do (khong tai goi tu SharePoint).
# Chay tren laptop bang PowerShell "Run as administrator":
#
#   Chi kiem tra (khong sua gi):
#     iex (irm "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/BuildFromLocal.ps1")
#
#   Dung bo 2027 cho cac ma chon:
#     $Codes = "HAN","VCN","SIC","SIT"
#     iex (irm "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/BuildFromLocal.ps1")
#
#   Them $MakeZip = $true de nen moi bo vua dung (thu muc + shortcut) thanh
#   C:\Soft\FAST\_zip\<MA>_FA12.zip (de upload len SharePoint).
#
# Bo cu trong C:\FAST giu nguyen. Moi ma chay rieng _Install.ps1 voi $SrcDir.
# =====================================================================

$OldRoot = "C:\FAST"
$NewRoot = "C:\Soft\FAST"
$InstallUrl = "https://raw.githubusercontent.com/JaxVN/RDPS/refs/heads/main/FA12_IDC/_Install.ps1"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

function Get-FastInfo([string]$Dir) {
    $f = Join-Path $Dir "fastdb.xml"
    $r = [ordered]@{ ThuMuc = $Dir; DataSource = ""; Port = ""; FastLoader = ""; Exe = 0; SoFile = 0; MB = 0; TrangThai = "" }
    if (-not (Test-Path -LiteralPath $Dir)) { $r.TrangThai = "CHUA CO"; return [pscustomobject]$r }
    $files = Get-ChildItem -LiteralPath $Dir -Recurse -File -ErrorAction SilentlyContinue
    $r.SoFile = @($files).Count
    $r.MB = [math]::Round((($files | Measure-Object Length -Sum).Sum) / 1MB)
    $r.Exe = @($files | Where-Object Name -eq "SmStartup.exe").Count
    if (-not (Test-Path -LiteralPath $f)) { $r.TrangThai = "KHONG CO fastdb.xml"; return [pscustomobject]$r }
    try {
        $x = New-Object System.Xml.XmlDocument; $x.Load($f)
        $ds = $x.SelectSingleNode("//Setting[@name='SqlServerConnectString']/Value/DataSource")
        $p  = $x.SelectSingleNode("//Setting[@name='Port']")
        $fl = $x.SelectSingleNode("//Setting[@name='FastLoader']")
        if ($ds) { $r.DataSource = $ds.InnerText }
        if ($p)  { $r.Port = $p.GetAttribute("value") }
        if ($fl) { $r.FastLoader = $fl.GetAttribute("value") }
        $bad = @()
        if (-not $ds) { $bad += "thieu DataSource" }
        if (-not $p)  { $bad += "thieu Port" }
        if ($r.Exe -eq 0) { $bad += "thieu SmStartup.exe" }
        if ($fl -and $p -and $r.FastLoader -ne $r.Port) { $bad += "Port khac FastLoader" }
        $r.TrangThai = if ($bad) { $bad -join ", " } else { "OK" }
    } catch { $r.TrangThai = "fastdb.xml loi: $($_.Exception.Message)" }
    [pscustomobject]$r
}

# 1. Kiem tra bo cu trong C:\FAST
$dirs = Get-ChildItem -LiteralPath $OldRoot -Directory -Filter "*_FA12" -ErrorAction SilentlyContinue | Sort-Object Name
if ($Codes) { $dirs = $dirs | Where-Object { $Codes -contains ($_.Name -replace '_FA12$', '') } }
Write-Output "== Bo cu trong $OldRoot =="
$dirs | ForEach-Object { Get-FastInfo $_.FullName } |
    Format-Table ThuMuc, DataSource, Port, FastLoader, Exe, SoFile, MB, TrangThai -AutoSize | Out-String -Width 220

# 2. Dung bo 2027 cho tung ma
function Invoke-Build {
    $tmp = Join-Path $env:TEMP "FA12_IDC_Install.ps1"
    Invoke-WebRequest $InstallUrl -UseBasicParsing -OutFile $tmp
    $ket = @()
    foreach ($c in $Codes) {
        $c = $c.Trim().ToUpper()
        $src = Join-Path $OldRoot "${c}_FA12"
        Write-Output ""
        if (-not (Test-Path -LiteralPath $src)) { Write-Output "LOI: khong co $src"; $ket += "$c : khong co thu muc"; continue }
        # Chay o tien trinh rieng vi _Install.ps1 ket thuc bang exit
        $cmd = "`$Code='$c'; `$SrcDir='$src'; . '$tmp'"
        & powershell.exe -NoProfile -ExecutionPolicy Bypass -Command $cmd
        $rc = $LASTEXITCODE
        if ($rc -ne 0) { $ket += "$c : LOI (ma $rc)"; continue }
        if ($MakeZip) {
            $zdir = Join-Path $NewRoot "_zip"
            New-Item $zdir -ItemType Directory -Force | Out-Null
            $zip = Join-Path $zdir "${c}_FA12.zip"
            Remove-Item $zip -Force -ErrorAction SilentlyContinue
            Write-Output "[${c}_FA12] Nen $zip ..."
            # Goi gom thu muc bo cai va shortcut, giong cac goi tren SharePoint
            $items = @(Join-Path $NewRoot "${c}_FA12")
            $lnk = Join-Path $NewRoot "${c}_FA12 - IDC 2027.lnk"
            if (Test-Path -LiteralPath $lnk) { $items += $lnk } else { Write-Output "[${c}_FA12] Canh bao: khong thay $lnk, zip khong co shortcut" }
            Compress-Archive -LiteralPath $items -DestinationPath $zip
            $ket += "$c : OK, zip $([math]::Round((Get-Item $zip).Length / 1MB)) MB"
        } else { $ket += "$c : OK" }
    }

    # 3. Kiem tra ket qua trong C:\Soft\FAST
    Write-Output ""
    Write-Output "== Bo 2027 trong $NewRoot =="
    $Codes | ForEach-Object { Get-FastInfo (Join-Path $NewRoot ("{0}_FA12" -f $_.Trim().ToUpper())) } |
        Format-Table ThuMuc, DataSource, Port, FastLoader, Exe, SoFile, MB, TrangThai -AutoSize | Out-String -Width 220
    Write-Output "== Tom tat =="
    $ket | ForEach-Object { Write-Output $_ }
    Remove-Item $tmp -Force -ErrorAction SilentlyContinue
}

$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole(
    [Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $Codes) {
    Write-Output "Chi kiem tra. Dat `$Codes = `"HAN`",`"VCN`" ... roi chay lai de dung bo 2027."
} elseif (-not $isAdmin) {
    Write-Output "LOI: can mo PowerShell bang Run as administrator (de tao firewall va shortcut chung)."
} else {
    Invoke-Build
}
