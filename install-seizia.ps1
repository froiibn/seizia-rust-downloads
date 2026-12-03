[CmdletBinding()]
param(
    [ValidatePattern('^(?:latest|v[0-9]+\.[0-9]+\.[0-9]+(?:-[0-9A-Za-z.]+)?)$')]
    [string]$Version = 'latest',
    [string]$InstallDir = (Join-Path $env:LOCALAPPDATA 'Seizia\bin'),
    [switch]$NoPath
)

$ErrorActionPreference = 'Stop'
$architecture = $env:PROCESSOR_ARCHITEW6432
if (-not $architecture) { $architecture = $env:PROCESSOR_ARCHITECTURE }
if ($architecture -ne 'AMD64') { throw 'This installer supports Windows x64.' }

$asset = 'seizia-windows-x64.exe'
if ($Version -eq 'latest') {
    try {
        $release = Invoke-RestMethod -Uri 'https://api.github.com/repos/froiibn/seizia-rust-downloads/releases/latest' -Headers @{ 'User-Agent' = 'Seizia installer' } -TimeoutSec 30
    } catch {
        throw 'Could not check the latest Seizia release. Check your network connection and try again.'
    }
    if ($release.draft -ne $false -or $release.prerelease -ne $false -or $release.tag_name -cnotmatch '^v[0-9]+\.[0-9]+\.[0-9]+$') {
        throw 'The latest Seizia release information is invalid. Seizia was not installed.'
    }
    $available = @($release.assets | ForEach-Object { $_.name })
    if ($available -notcontains $asset -or $available -notcontains "$asset.sha256") {
        throw 'The latest release does not yet include Windows files. Please try again later.'
    }
    $Version = $release.tag_name
}

# Resolve latest once, then pin both downloads to the same release.
$baseUrl = "https://github.com/froiibn/seizia-rust-downloads/releases/download/$Version"
$ProgressPreference = 'SilentlyContinue'
$destination = Join-Path $InstallDir 'seizia.exe'
$nonce = [Guid]::NewGuid().ToString('N')
$staged = Join-Path $InstallDir ".seizia-$nonce.exe"
$checksum = Join-Path $InstallDir ".seizia-$nonce.sha256"
$backup = Join-Path $InstallDir ".seizia-$nonce.bak"

New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null
try {
    Invoke-WebRequest -UseBasicParsing -Uri "$baseUrl/$asset" -OutFile $staged
    Invoke-WebRequest -UseBasicParsing -Uri "$baseUrl/$asset.sha256" -OutFile $checksum

    $expected = (Get-Content -Raw -LiteralPath $checksum).Trim()
    $actual = (Get-FileHash -LiteralPath $staged -Algorithm SHA256).Hash
    if ($expected -notmatch '^[0-9a-fA-F]{64}$' -or $expected -ine $actual) {
        throw 'Checksum verification failed. Seizia was not installed.'
    }

    if ([IO.File]::Exists($destination)) {
        [IO.File]::Replace($staged, $destination, $backup)
    } else {
        [IO.File]::Move($staged, $destination)
    }
    [IO.File]::WriteAllText((Join-Path $InstallDir '.seizia-public-install'), 'seizia-public-v1')
} finally {
    foreach ($file in @($staged, $checksum, $backup)) {
        if ([IO.File]::Exists($file)) { [IO.File]::Delete($file) }
    }
}

if (-not $NoPath) {
    $directory = [IO.Path]::GetFullPath($InstallDir).TrimEnd('\')
    $existing = [Environment]::GetEnvironmentVariable('Path', 'User')
    $remaining = @($existing -split ';' | Where-Object {
        $_ -and [Environment]::ExpandEnvironmentVariables($_.Trim('"')).TrimEnd('\') -ine $directory
    })
    [Environment]::SetEnvironmentVariable('Path', (@($directory) + $remaining) -join ';', 'User')
    Write-Output 'Open a new terminal and run: seizia'
}
Write-Output "Installed $Version at $destination"
