#requires -Version 5.1
[CmdletBinding()]
param(
    [Parameter(Position = 0)]
    [string]$PortPath,
    [ValidateSet('Full', 'SubtitlesOnly')]
    [string]$Mode = 'Full',
    [ValidateSet('Cairo', 'Tajawal')]
    [string]$Font = 'Cairo',
    [ValidateSet('Auto', 'Male', 'Female')]
    [string]$Gender = 'Auto',
    [switch]$NativeModPort
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 3.0
$Version = '2.4.0 Preview 26'
$Config = 'mods\gta6_arabic_fr.ini'
$Dll = 'mods\gta6_arabic_fr.dll'
$PackageFiles = @(
    'mods\arabic_data\ar_strings_packed.bin'
    'mods\arabic_data\ar_subtitles_only.bin'
    'mods\arabic_data\ar_strings_packed.speakers.tsv'
    'mods\arabic_data\ar_subtitles_only.speakers.tsv'
    'mods\arabic_data\fonts\ar_font_cairo_comfort.bin'
    'mods\arabic_data\fonts\ar_font_tajawal_comfort.bin'
    'scripts\arabic_gender_sync.luau'
    $Dll
    $Config
)

function Test-LocalFile([string]$Path) {
    return [System.IO.File]::Exists($Path)
}

function Get-PortFolder([string]$InputPath) {
    $pathValue = $InputPath.Trim().Trim('"')
    if (-not $pathValue) { throw 'Choose a GTA VI port folder.' }
    $selected = Get-Item -LiteralPath $pathValue -Force
    if (-not $selected.PSIsContainer) { $selected = $selected.Directory }
    if ($selected.Name -ieq 'mods') { $selected = $selected.Parent }
    if ($selected.Name -ieq 'bin' -and (Test-LocalFile (Join-Path $selected.Parent.FullName 'larp-launcher.exe'))) {
        $selected = $selected.Parent
    }
    return $selected.FullName
}

function Get-PortLayout([string]$Root) {
    if (Test-LocalFile (Join-Path $Root 'vodka.exe')) { return 'VODKA' }
    if ((Test-LocalFile (Join-Path $Root 'larp.exe')) -or (Test-LocalFile (Join-Path $Root 'larpcity.exe'))) { return 'LARP' }
    if ((Test-LocalFile (Join-Path $Root 'larp-launcher.exe')) -and (Test-LocalFile (Join-Path $Root 'bin\larp.exe'))) {
        return 'LARP (bin)'
    }
    return $null
}

function Test-CustomPortFolder([string]$Root) {
    if (-not [System.IO.Directory]::Exists((Join-Path $Root 'mods'))) { return $false }
    foreach ($where in @($Root, (Join-Path $Root 'bin'))) {
        if ([System.IO.Directory]::Exists($where) -and
            @(Get-ChildItem -LiteralPath $where -Filter '*.exe' -File).Count -gt 0) { return $true }
    }
    return $false
}

function Select-PortFolder {
    $detected = [System.Collections.Generic.List[string]]::new()
    $parentPaths = @((Get-Location).Path, (Split-Path -Parent $PSScriptRoot))
    foreach ($drive in [System.IO.DriveInfo]::GetDrives()) {
        if ($drive.DriveType -eq [System.IO.DriveType]::Fixed -and $drive.IsReady) {
            $parentPaths += Join-Path $drive.RootDirectory.FullName 'Games\ports'
            $parentPaths += Join-Path $drive.RootDirectory.FullName 'Games'
        }
    }
    foreach ($parentPath in ($parentPaths | Select-Object -Unique)) {
        if (Get-PortLayout $parentPath) { $detected.Add($parentPath) }
        foreach ($dir in (Get-ChildItem -LiteralPath $parentPath -Directory -ErrorAction SilentlyContinue)) {
            if (Get-PortLayout $dir.FullName) { $detected.Add($dir.FullName) }
        }
    }
    $listed = @($detected | Select-Object -Unique)
    if ($listed.Count -gt 0) {
        Write-Host 'Detected native mod port folders:'
        for ($i = 0; $i -lt $listed.Count; $i++) {
            Write-Host ('  [{0}] {1}' -f ($i + 1), $listed[$i])
        }
        $choice = Read-Host 'Enter a number, paste a different folder, or press Enter to browse'
        if ($choice -match '^\d{1,5}$') {
            $index = [int]$choice - 1
            if ($index -ge 0 -and $index -lt $listed.Count) { return $listed[$index] }
            throw 'That port number is not listed.'
        }
        if ($choice) { return $choice }
    }
    try {
        Add-Type -AssemblyName System.Windows.Forms
        $dialog = New-Object System.Windows.Forms.FolderBrowserDialog
        try {
            $dialog.Description = 'Select the GTA VI port folder that loads native DLL mods'
            $dialog.ShowNewFolderButton = $false
            if ($dialog.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) { return $dialog.SelectedPath }
            return $null
        } finally {
            $dialog.Dispose()
        }
    } catch {
        return Read-Host 'Paste the GTA VI port folder'
    }
}

function Assert-PlainPath([string]$Root, [string]$Path) {
    $prefix = $Root.TrimEnd('\') + '\'
    if (-not $Path.StartsWith($prefix, [System.StringComparison]::OrdinalIgnoreCase)) {
        throw "Installer path is outside the target folder: $Path"
    }
    $probe = $Path
    while ($probe.Length -ge $Root.Length) {
        $item = Get-Item -LiteralPath $probe -Force -ErrorAction SilentlyContinue
        if ($item -and ($item.Attributes -band [System.IO.FileAttributes]::ReparsePoint)) {
            throw "Select a real folder and remove redirected mod paths before retrying: $probe"
        }
        if ($probe -ieq $Root) { break }
        $probe = [System.IO.Path]::GetDirectoryName($probe)
    }
}

function Get-InstallerHash([string]$Path) {
    $algorithm = [System.Security.Cryptography.SHA256]::Create()
    $stream = $null
    try {
        $stream = [System.IO.File]::OpenRead($Path)
        return [System.BitConverter]::ToString($algorithm.ComputeHash($stream)).Replace('-', '')
    } finally {
        if ($stream) { $stream.Dispose() }
        $algorithm.Dispose()
    }
}

function Assert-PackagePayload([string]$RelativePath) {
    $source = Join-Path $PSScriptRoot $RelativePath
    Assert-PlainPath $PSScriptRoot $source
    if (-not (Test-LocalFile $source)) { throw "Missing $RelativePath. Extract the entire ZIP before running the installer." }
    $reader = [System.IO.BinaryReader]::new([System.IO.File]::OpenRead($source))
    try {
        $length = $reader.BaseStream.Length
        if ($length -eq 0) { throw "Empty package file: $RelativePath" }
        if ($RelativePath -eq $Dll) {
            if ($length -lt 70 -or $reader.ReadUInt16() -ne 0x5a4d) { throw "Invalid DLL: $RelativePath" }
            $reader.BaseStream.Position = 60
            $pe = $reader.ReadInt32()
            if ($pe -lt 64 -or $pe -gt ($length - 6)) { throw "Invalid DLL: $RelativePath" }
            $reader.BaseStream.Position = $pe
            if ($reader.ReadUInt32() -ne 0x4550 -or $reader.ReadUInt16() -ne 0x8664) { throw "Expected a Windows x64 DLL: $RelativePath" }
        } elseif ($RelativePath.EndsWith('.speakers.tsv')) {
            if ($length -le 5 -or [System.Text.Encoding]::ASCII.GetString($reader.ReadBytes(5)) -ne "ARS1`n") {
                throw "Invalid subtitle variants in $RelativePath. Extract the ZIP again."
            }
        } elseif ($RelativePath.EndsWith('.bin')) {
            $fontPack = $RelativePath.StartsWith('mods\arabic_data\fonts\')
            $expectedMagic = if ($fontPack) { 'LAF1' } else { 'LAR2' }
            $expectedVersion = if ($fontPack) { 1 } else { 2 }
            $rowSize = if ($fontPack) { 16 } else { 20 }
            if ($length -lt 16 -or [System.Text.Encoding]::ASCII.GetString($reader.ReadBytes(4)) -ne $expectedMagic -or
                $reader.ReadUInt32() -ne $expectedVersion) { throw "Invalid package format in $RelativePath. Extract the ZIP again." }
            $count = [long]$reader.ReadUInt32()
            $flags = $reader.ReadUInt32()
            if ($count -eq 0 -or $length -le (16 + $rowSize * $count) -or (-not $fontPack -and ($flags -band 1) -ne 1)) {
                throw "Invalid or truncated package file: $RelativePath"
            }
        }
    } finally {
        $reader.Dispose()
    }
}

function Assert-PreviewManifest {
    $path = Join-Path $PSScriptRoot 'Preview_Audit.json'
    if (-not (Test-LocalFile $path)) {
        throw 'Missing Preview_Audit.json. Extract the entire release ZIP before running the installer.'
    }
    Assert-PlainPath $PSScriptRoot $path
    $manifest = Get-Content -LiteralPath $path -Encoding UTF8 -Raw | ConvertFrom-Json
    if ($null -eq $manifest -or 'sha256' -notin $manifest.PSObject.Properties.Name -or
        $manifest.sha256 -isnot [pscustomobject]) {
        throw 'Invalid Preview_Audit.json. Extract the entire ZIP again.'
    }
    $expectedHashes = @{}
    foreach ($member in $PackageFiles) {
        $entry = $manifest.sha256.PSObject.Properties[$member.Replace('\', '/')]
        if ($null -eq $entry -or $entry.Value -isnot [string] -or $entry.Value -notmatch '\A[0-9a-f]{64}\z' -or
            (Get-InstallerHash (Join-Path $PSScriptRoot $member)) -ine $entry.Value) {
            throw "Package checksum mismatch for $member. Extract the entire ZIP again."
        }
        $expectedHashes[$member] = $entry.Value
    }
    return $expectedHashes
}

function Assert-PortClosed([string]$Root) {
    $prefix = $Root.TrimEnd('\') + '\'
    foreach ($process in (Get-Process)) {
        if ($process.Name -match '^(?:larp-image-.*|game_scarlett.*)$') { throw "Close the game first ($($process.Name))." }
        $exePath = $null
        try { $exePath = $process.Path } catch { }
        if ($exePath -and $exePath.StartsWith($prefix, [System.StringComparison]::OrdinalIgnoreCase)) {
            $relative = $exePath.Substring($prefix.Length)
            if ($relative -in @('tools\F12Screenshot\F12Screenshot.exe', 'F12Screenshot.exe')) {
                continue
            }
            throw "Close this port and its launcher first ($($process.Name))."
        }
    }
}

function Copy-InstallerFile([string]$Source, [string]$Destination) {
    [System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($Destination)) | Out-Null
    [System.IO.File]::Copy($Source, $Destination, $false)
}

function Set-VerifiedInstallerFile([string]$Staged, [string]$Destination, [string]$Previous) {
    if (Test-LocalFile $Destination) {
        [System.IO.File]::Replace($Staged, $Destination, $Previous)
    } else {
        [System.IO.File]::Move($Staged, $Destination)
    }
}

try {
    Write-Host "GTA VI Egyptian Arabic v$Version | By ERROR404"
    Write-Host 'For GTA VI Xbox Series build 1.0.2.1 and a compatible Windows x64 native DLL loader.'
    if (-not [System.Environment]::Is64BitOperatingSystem) { throw 'This mod requires 64-bit Windows.' }
    if ($NativeModPort -and -not $PortPath) { throw 'Use -NativeModPort with an explicit -PortPath.' }

    foreach ($member in $PackageFiles) { Assert-PackagePayload $member }
    $expectedHashes = Assert-PreviewManifest
    $interactive = -not $PortPath
    if ($interactive) { $PortPath = Select-PortFolder }
    if (-not $PortPath) { Write-Host 'Installation cancelled.'; exit 0 }
    $root = Get-PortFolder $PortPath
    if ($root.TrimEnd('\') -ieq ([System.IO.Path]::GetPathRoot($root)).TrimEnd('\')) {
        throw 'Select a port folder inside the drive.'
    }
    $layout = Get-PortLayout $root
    if (-not $layout) {
        if (-not (Test-CustomPortFolder $root)) { throw 'A compatible port executable and native mods folder could not be found here.' }
        if ($interactive) {
            $confirmed = Read-Host 'Unrecognized port. Type YES if this port loads Windows x64 DLLs from its root mods folder'
            if ($confirmed -ine 'yes') { Write-Host 'Installation cancelled.'; exit 0 }
        } elseif (-not $NativeModPort) {
            throw 'Unrecognized port. Use -NativeModPort only if its loader supports native DLLs from the root mods folder.'
        }
        $layout = 'custom native mod port'
    }
    if ($root -ieq $PSScriptRoot) { throw 'Extract the mod into a separate folder and choose the game port folder.' }
    if ($layout -eq 'LARP (bin)' -and (Test-LocalFile (Join-Path $root "bin\$Dll"))) {
        throw 'LARP already has this DLL under bin\mods. Move or disable that duplicate before installing in root mods.'
    }
    if ($env:LARP_NO_MODS -eq '1') { Write-Warning 'This shell has LARP_NO_MODS=1. Enable native mods in the launcher before playing.' }
    Write-Host "Target: $root ($layout)"
    Assert-PortClosed $root

    $id = '{0}-{1}' -f (Get-Date -Format 'yyyyMMdd-HHmmss'), [Guid]::NewGuid().ToString('N').Substring(0, 12)
    $lockPath = Join-Path $root '.gta6-egyptian-arabic-install.lock'
    $portLockPath = Join-Path $root '.vodka-install.lock'
    $backup = Join-Path $root ".gta6-egyptian-arabic-backups\$id"
    $configTarget = Join-Path $root $Config
    foreach ($member in $PackageFiles) {
        $target = Join-Path $root $member
        Assert-PlainPath $root $target
        if ([System.IO.Directory]::Exists($target)) { throw "A directory is blocking a mod file: $target" }
    }
    foreach ($path in @($lockPath, $portLockPath, $backup)) { Assert-PlainPath $root $path }

    $installerLock = $null
    $portLock = $null
    $work = [System.Collections.Generic.List[object]]::new()
    $applied = [System.Collections.Generic.List[object]]::new()
    $changed = @()
    $keptConfig = $false
    try {
        if (Test-LocalFile $portLockPath) {
            $portLock = [System.IO.File]::Open($portLockPath, 'Open', 'Read', 'None')
        }
        $installerLock = [System.IO.File]::Open($lockPath, 'OpenOrCreate', 'ReadWrite', 'None')
        $keptConfig = Test-LocalFile $configTarget
        foreach ($member in $PackageFiles) {
            if ($member -eq $Config -and $keptConfig) { continue }
            $source = Join-Path $PSScriptRoot $member
            $target = Join-Path $root $member
            $oldHash = if (Test-LocalFile $target) { Get-InstallerHash $target } else { $null }
            $sourceHash = $expectedHashes[$member]
            if ($oldHash -and $oldHash -eq $sourceHash) { continue }
            $part = "$target.$id.stage"
            $previous = "$target.$id.previous"
            $oldCopy = Join-Path $backup $member
            $item = [PSCustomObject]@{
                RelativePath = $member; Target = $target; Stage = $part; Previous = $previous
                Backup = $oldCopy; Before = $oldHash; After = $null
            }
            $work.Add($item)
            Copy-InstallerFile $source $part
            if ((Get-InstallerHash $part) -ne $sourceHash) { throw "Source copy verification failed: $member" }
            if ($member -eq $Config) {
                $original = [System.IO.File]::ReadAllText($part)
                $subs = ($Mode -eq 'SubtitlesOnly').ToString().ToLowerInvariant()
                $fontName = $Font.ToLowerInvariant() + '_comfort'
                $genderName = $Gender.ToLowerInvariant()
                $ini = $original.Replace('subtitles_only = false', "subtitles_only = $subs").
                    Replace('font = cairo_comfort', "font = $fontName").
                    Replace('gender_engine = auto', "gender_engine = $genderName")
                [System.IO.File]::WriteAllText($part, $ini, [System.Text.UTF8Encoding]::new($false))
            }
            $item.After = Get-InstallerHash $part
            if ($oldHash) {
                Copy-InstallerFile $target $oldCopy
                if ((Get-InstallerHash $oldCopy) -ne $oldHash) { throw "Backup verification failed: $member" }
            }
        }
        Assert-PortClosed $root
        foreach ($item in $work) {
            $now = if (Test-LocalFile $item.Target) { Get-InstallerHash $item.Target } else { $null }
            if ($now -ne $item.Before) { throw "File changed during installation: $($item.RelativePath)" }
            Set-VerifiedInstallerFile $item.Stage $item.Target $item.Previous
            $applied.Add($item)
            if ((Get-InstallerHash $item.Target) -ne $item.After) { throw "Installed file verification failed: $($item.RelativePath)" }
        }
        $changed = @($work | ForEach-Object { $_.RelativePath })
        if ([System.IO.Directory]::Exists($backup)) {
            $manifest = @{ Version = $Version; Files = @($work | Select-Object RelativePath, Before, After) } | ConvertTo-Json -Depth 4
            [System.IO.File]::WriteAllText((Join-Path $backup 'backup.json'), $manifest)
        }
    } catch {
        $failure = $_.Exception.Message
        $rollbackFailures = [System.Collections.Generic.List[string]]::new()
        for ($i = $applied.Count - 1; $i -ge 0; $i--) {
            $item = $applied[$i]
            try {
                if ($item.Before) {
                    # File.Replace made an exact atomic snapshot of the old destination.
                    if ((Get-InstallerHash $item.Previous) -ne $item.Before) { throw 'Backup checksum mismatch.' }
                    Set-VerifiedInstallerFile $item.Previous $item.Target $item.Stage
                    if ((Get-InstallerHash $item.Target) -ne $item.Before) { throw 'Restore checksum mismatch.' }
                } else {
                    [System.IO.File]::Delete($item.Target)
                }
            } catch {
                $rollbackFailures.Add($item.RelativePath)
            }
        }
        if ($rollbackFailures.Count) {
            throw "$failure Automatic rollback failed for $($rollbackFailures -join ', '). Original files are backed up in $backup."
        }
        throw "$failure No committed changes remain."
    } finally {
        foreach ($item in $work) {
            foreach ($file in @($item.Stage, $item.Previous)) {
                if (Test-LocalFile $file) {
                    try { [System.IO.File]::Delete($file) } catch { Write-Warning "Could not remove installer scratch file: $file" }
                }
            }
        }
        if ($installerLock) { $installerLock.Dispose() }
        if ($portLock) { $portLock.Dispose() }
    }
    if ($changed.Count) { Write-Host "Installed and verified $($changed.Count) files." } else { Write-Host 'Already up to date. No mod files changed.' }
    if ($keptConfig) {
        Write-Host 'Existing mod settings kept byte for byte.'
        if ($PSBoundParameters.ContainsKey('Mode') -or $PSBoundParameters.ContainsKey('Font') -or $PSBoundParameters.ContainsKey('Gender')) {
            Write-Warning "Mode, font and gender options apply to new installations. Existing configuration: $configTarget"
        }
    } else {
        Write-Host "New settings: $Mode, $Font font, gender $Gender."
    }
    if ([System.IO.Directory]::Exists($backup)) { Write-Host "Backup of replaced files: $backup" }
    Write-Host 'Launch the port with native mods enabled. Enable arabic_gender_sync.luau if your port uses VISE Luau.'
    exit 0
} catch {
    Write-Host "[ERROR] $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
