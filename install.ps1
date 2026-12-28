# HiCAD Consulting-Installer installieren oder auf die neueste Fassung bringen.
# Aufruf (PowerShell): siehe README.md dieses Repositorys.
# Laedt die neueste Release-ZIP, entpackt sie nach %LOCALAPPDATA%\Programs\ISD Dock und legt Verknuepfungen an.
# Braucht keine Administratorrechte. Es wird nichts ausser ISD Dock selbst gestartet.
$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
$repo = 'sabitzerm-isd/isd-dock-releases'
$ziel = Join-Path $env:LOCALAPPDATA 'Programs\ISD Dock'

Write-Host 'HiCAD Consulting-Installer: suche die neueste Fassung ...'
$rel = Invoke-RestMethod "https://api.github.com/repos/$repo/releases/latest" -Headers @{ 'User-Agent' = 'ISD-Dock-Install' }
$asset = $rel.assets | Where-Object { $_.name -like '*.zip' } | Select-Object -First 1
if (-not $asset) { throw 'Im neuesten Release liegt keine ZIP.' }

if (Get-Process IsdDock -ErrorAction SilentlyContinue) { throw 'HiCAD Consulting-Installer laeuft noch. Bitte schliessen und die Zeile erneut ausfuehren.' }

$tmp = Join-Path $env:TEMP ("isddock-" + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $tmp | Out-Null
try {
    $zip = Join-Path $tmp $asset.name
    Write-Host "Lade $($asset.name) ($([math]::Round($asset.size / 1MB, 1)) MB) ..."
    Invoke-WebRequest $asset.browser_download_url -OutFile $zip -UseBasicParsing -Headers @{ 'User-Agent' = 'ISD-Dock-Install' }
    if ($asset.digest -like 'sha256:*') {
        $soll = $asset.digest.Substring(7)
        $ist = (Get-FileHash $zip -Algorithm SHA256).Hash
        if ($ist -ne $soll) { throw 'Die Pruefsumme der geladenen Datei stimmt nicht. Abgebrochen.' }
    }
    New-Item -ItemType Directory -Path $ziel -Force | Out-Null
    Expand-Archive -Path $zip -DestinationPath $ziel -Force
    Get-ChildItem $ziel -Recurse -File | Unblock-File
} finally {
    Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue
}

$exe = Join-Path $ziel 'IsdDock.exe'
$shell = New-Object -ComObject WScript.Shell
foreach ($ort in @([Environment]::GetFolderPath('Programs'), [Environment]::GetFolderPath('Desktop'))) {
    # Verknuepfung mit dem frueheren Namen ersetzen
    Remove-Item (Join-Path $ort 'ISD Dock.lnk') -ErrorAction SilentlyContinue
    $lnk = $shell.CreateShortcut((Join-Path $ort 'HiCAD Consulting-Installer.lnk'))
    $lnk.TargetPath = $exe; $lnk.WorkingDirectory = $ziel; $lnk.Description = 'HiCAD-Plugins und Consulting-Loesungen verwalten'
    $lnk.Save()
}
Write-Host "HiCAD Consulting-Installer $($rel.tag_name) liegt in $ziel. Verknuepfungen im Startmenue und auf dem Desktop."
Start-Process $exe -WorkingDirectory $ziel
