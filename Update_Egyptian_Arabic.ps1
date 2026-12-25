#requires -Version 5.1
# Only the nine mod payloads and their manifest are consumed. Never run code
# from an update package as part of the installer.
function ConvertTo-ArabicVersion([string]$Value) {
    if ($Value -notmatch '\Av?(\d{1,5})\.(\d{1,5})\.(\d{1,5})(?:(?:-preview\.| Preview )(\d{1,6}))?\z') {
        throw "Unexpected release version: $Value"
    }
    $revision = if ($Matches[4]) { [int]$Matches[4] } else { [int]::MaxValue }
    return [Version]::new([int]$Matches[1], [int]$Matches[2], [int]$Matches[3], $revision)
}

function Get-ArabicRelease {
    $uri = 'https://api.github.com/repos/ERROR404-OG/GTA6-Egyptian-Arabic/releases/latest'
    Invoke-RestMethod -Uri $uri -UseBasicParsing -Headers @{ 'User-Agent' = 'ERROR404-Arabic-Installer' } -TimeoutSec 8
}

function Save-ArabicRelease([string]$Uri, [string]$OutputPath) {
    $ProgressPreference = 'SilentlyContinue'
    Invoke-WebRequest -UseBasicParsing -Uri $Uri -OutFile $OutputPath -TimeoutSec 180
}

function Expand-ArabicPayload([string]$Zip, [string]$Folder, [string[]]$Members) {
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $archive = [IO.Compression.ZipFile]::OpenRead($Zip)
    try {
        $total = 0L
        foreach ($member in @('Preview_Audit.json') + $Members) {
            $name = $member.Replace('\','/')
            $matchesInZip = @($archive.Entries | Where-Object { $_.FullName -ieq $name })
            if ($matchesInZip.Count -ne 1 -or $matchesInZip[0].FullName -cne $name) {
                throw "Missing or ambiguous update file: $name"
            }
            $entry = $matchesInZip[0]
            $total += $entry.Length
            if ($entry.Length -le 0 -or $total -gt 320MB -or ($name -eq 'Preview_Audit.json' -and $entry.Length -gt 1MB)) {
                throw "Invalid update size: $name"
            }
            # The path is taken exclusively from the local installer allowlist.
            $dest = Join-Path $Folder $member
            Assert-PlainPath $Folder $dest
            [IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($dest)) | Out-Null
            [IO.Compression.ZipFileExtensions]::ExtractToFile($entry, $dest, $false)
        }
    } finally { $archive.Dispose() }
}

function Invoke-ArabicUpdate([string]$CurrentVersion, [string[]]$Members) {
    $prior = [Net.ServicePointManager]::SecurityProtocol
    try {
        [Net.ServicePointManager]::SecurityProtocol = $prior -bor [Net.SecurityProtocolType]::Tls12
        try { $release = Get-ArabicRelease } catch {
            Write-Warning 'Could not contact GitHub. Using local files. No newer installation will be downgraded.'
            return
        }
        $tag = [string]$release.tag_name
        if ($release.draft -or $release.prerelease -or $tag -cnotmatch '\Av(\d+\.\d+\.\d+)(?:-preview\.(\d+))?\z') {
            throw 'Unexpected GitHub release. No update installed.'
        }
        $baseVersion = $Matches[1]
        $preview = $Matches[2]
        $next = ConvertTo-ArabicVersion $tag
        if ($next -le (ConvertTo-ArabicVersion $CurrentVersion)) {
            Write-Host 'No newer release on GitHub.'
            return
        }
        $displayVersion = $baseVersion
        if ($preview) { $displayVersion += " Preview $preview" }
        $name = 'GTA6-Egyptian-Arabic-v' + $displayVersion.Replace(' ', '-') + '.zip'
        $asset = @($release.assets | Where-Object { $_.name -ceq $name })
        $uri = "https://github.com/ERROR404-OG/GTA6-Egyptian-Arabic/releases/download/$tag/$name"
        if ($asset.Count -ne 1 -or $asset[0].browser_download_url -cne $uri -or
            $asset[0].size -lt 1 -or $asset[0].size -gt 128MB -or
            $asset[0].digest -notmatch '\Asha256:([a-f0-9]{64})\z') {
            throw 'Missing verified GitHub release asset. Use /offline for local installation.'
        }
        $digest = $Matches[1]
        Write-Host "New release available: $displayVersion. Preparing automatic update..."
        $cache = Join-Path $env:LOCALAPPDATA 'ERROR404\GTA6-Egyptian-Arabic\Updates'
        $zip = Join-Path $cache "$digest.zip"
        Assert-PlainPath $env:LOCALAPPDATA $zip
        [IO.Directory]::CreateDirectory($cache) | Out-Null
        if (-not (Test-LocalFile $zip) -or (Get-InstallerHash $zip) -ine $digest) {
            $part = Join-Path $cache ([Guid]::NewGuid().ToString('N') + '.part')
            try {
                Write-Host 'Downloading the new package from GitHub...'
                try { Save-ArabicRelease $uri $part } catch {
                    throw 'Download failed. Retry, or use Install_Egyptian_Arabic.bat /offline for local installation.'
                }
                if ((Get-Item -LiteralPath $part).Length -ne $asset[0].size -or (Get-InstallerHash $part) -ine $digest) {
                    throw 'Update checksum mismatch. The installed files have not been touched.'
                }
                if (Test-LocalFile $zip) { [IO.File]::Replace($part, $zip, "$part.bad") }
                else { [IO.File]::Move($part, $zip) }
            } finally {
                foreach ($file in @($part, "$part.bad")) {
                    if (Test-LocalFile $file) { [IO.File]::Delete($file) }
                }
            }
        } else { Write-Host 'Reusing the verified download.' }
        $folder = Join-Path $cache ('payload-' + [Guid]::NewGuid().ToString('N'))
        $lock = [IO.File]::Open($zip, 'Open', 'Read', 'Read')
        try {
            if ($lock.Length -ne $asset[0].size -or (Get-InstallerHash $zip) -ine $digest) {
                throw 'Update cache verification failed.'
            }
            Expand-ArabicPayload $zip $folder $Members
        } catch {
            Clear-ArabicPayload $folder
            throw
        } finally { $lock.Dispose() }
        return [PSCustomObject]@{ Directory = $folder; Version = $displayVersion }
    } finally { [Net.ServicePointManager]::SecurityProtocol = $prior }
}

function Clear-ArabicPayload([string]$Directory) {
    if (-not $Directory -or -not [IO.Directory]::Exists($Directory)) { return }
    $cache = [IO.Path]::GetFullPath((Join-Path $env:LOCALAPPDATA 'ERROR404\GTA6-Egyptian-Arabic\Updates'))
    $target = Get-Item -LiteralPath $Directory -Force
    if ($target.Parent.FullName -ine $cache -or $target.Name -cnotmatch '\Apayload-[0-9a-f]{32}\z') {
        throw 'Invalid update staging folder.'
    }
    Assert-PlainPath $env:LOCALAPPDATA $target.FullName
    Remove-Item -LiteralPath $target.FullName -Recurse -Force
}
