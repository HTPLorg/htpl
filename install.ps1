# HTPL is licensed under MITNC-1.0 (MIT + NO CLAUDE License).
# Copyright (c) 2026 Harshvardhan Chopra (@hvcrealm)
# Maintainer: Harshvardhan Chopra (@hvcrealm)
#
# install.ps1 - native Windows PowerShell installer for HTPL.
#
# Windows PowerShell 5.1 or PowerShell 7:
#   irm https://htpl.hvcrealm.com/install.ps1 | iex
#
# Direct GitHub release fallback:
#   irm https://github.com/HTPLorg/htpl/releases/download/v1.2.0/install.ps1 | iex
#
# No administrator rights are required. HTPL installs to
# %USERPROFILE%\.local\bin by default and that folder is added to the
# current user's PATH when missing. Open a new terminal after install,
# then run: htpl --version
#
# Optional environment variables:
#   HTPL_VERSION       Release version to install (default: 1.2.0).
#   HTPL_INSTALL_BASE  Release base URL or local directory.
#   INSTALL_DIR        Install directory.
#
# When saved to a file, parameters are also supported:
#   .\install.ps1 -Version 1.2.0 -InstallDir "$env:USERPROFILE\.local\bin"
#
# The Windows x86_64 zip is verified with SHA-256 before extraction.
# The published SHA256SUMS file is preferred, with the known v1.2.0
# checksum embedded as a fallback. A checksum mismatch installs nothing.

[CmdletBinding()]
param(
    [string]$Version = $(if ($env:HTPL_VERSION) { $env:HTPL_VERSION } else { '1.2.0' }),
    [string]$InstallDir = $(if ($env:INSTALL_DIR) { $env:INSTALL_DIR } else { Join-Path $env:USERPROFILE '.local\bin' }),
    [string]$BaseUrl = $env:HTPL_INSTALL_BASE
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$script:AssetName = 'htpl-windows-x86_64.zip'
$script:EmbeddedSha256 = @{
    '1.2.0' = '0a13e66de16b57c8050af8e4857e194d5f88e36362074ac3048553b0692a1bc0'
}

function Write-InstallMessage {
    param([Parameter(Mandatory = $true)][string]$Message)
    Write-Host "install.ps1: $Message"
}

function Get-ReleaseFile {
    param(
        [Parameter(Mandatory = $true)][string]$Source,
        [Parameter(Mandatory = $true)][string]$Destination
    )

    if ($Source -match '^https?://') {
        Invoke-WebRequest -Uri $Source -OutFile $Destination -UseBasicParsing
        return
    }

    $localPath = $Source
    if ($localPath -match '^file://') {
        $localPath = ([Uri]$localPath).LocalPath
    }
    if (-not (Test-Path -LiteralPath $localPath -PathType Leaf)) {
        throw "Release file not found: $localPath"
    }
    Copy-Item -LiteralPath $localPath -Destination $Destination -Force
}

function Join-ReleasePath {
    param(
        [Parameter(Mandatory = $true)][string]$Base,
        [Parameter(Mandatory = $true)][string]$Name
    )

    if ($Base -match '^https?://') {
        return $Base.TrimEnd('/') + '/' + $Name
    }
    if ($Base -match '^file://') {
        return $Base.TrimEnd('/') + '/' + $Name
    }
    return Join-Path $Base $Name
}

function Get-ExpectedSha256 {
    param(
        [Parameter(Mandatory = $true)][string]$Base,
        [Parameter(Mandatory = $true)][string]$TempDir
    )

    $sumsPath = Join-Path $TempDir 'SHA256SUMS'
    try {
        Get-ReleaseFile -Source (Join-ReleasePath -Base $Base -Name 'SHA256SUMS') -Destination $sumsPath
        foreach ($line in Get-Content -LiteralPath $sumsPath) {
            if ($line -match '^\s*([0-9a-fA-F]{64})\s+\*?htpl-windows-x86_64\.zip\s*$') {
                return $Matches[1].ToLowerInvariant()
            }
        }
        Write-InstallMessage 'SHA256SUMS did not contain the Windows asset; using the embedded checksum when available.'
    }
    catch {
        Write-InstallMessage 'SHA256SUMS could not be downloaded; using the embedded checksum when available.'
    }

    if ($script:EmbeddedSha256.ContainsKey($Version)) {
        return $script:EmbeddedSha256[$Version]
    }
    throw "No SHA-256 checksum is available for HTPL $Version. Refusing to install an unverified download."
}

function Add-UserPathEntry {
    param([Parameter(Mandatory = $true)][string]$Directory)

    $userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
    $entries = @()
    if (-not [string]::IsNullOrWhiteSpace($userPath)) {
        $entries = @($userPath -split ';' | Where-Object { -not [string]::IsNullOrWhiteSpace($_) })
    }

    $alreadyPresent = $false
    foreach ($entry in $entries) {
        if ($entry.Trim().TrimEnd('\') -ieq $Directory.TrimEnd('\')) {
            $alreadyPresent = $true
            break
        }
    }

    if (-not $alreadyPresent) {
        $newUserPath = (@($entries) + $Directory) -join ';'
        [Environment]::SetEnvironmentVariable('Path', $newUserPath, 'User')
        Write-InstallMessage "Added $Directory to your user PATH."
    }
    else {
        Write-InstallMessage "$Directory is already on your user PATH."
    }

    $sessionEntries = @($env:Path -split ';' | Where-Object { -not [string]::IsNullOrWhiteSpace($_) })
    $inSession = $false
    foreach ($entry in $sessionEntries) {
        if ($entry.Trim().TrimEnd('\') -ieq $Directory.TrimEnd('\')) {
            $inSession = $true
            break
        }
    }
    if (-not $inSession) {
        $env:Path = $Directory + ';' + $env:Path
    }
}

$tempDir = Join-Path ([IO.Path]::GetTempPath()) ('htpl-install-' + [Guid]::NewGuid().ToString('N'))

try {
    if ([string]::IsNullOrWhiteSpace($env:USERPROFILE) -and [string]::IsNullOrWhiteSpace($InstallDir)) {
        throw 'USERPROFILE is not set and no install directory was supplied.'
    }
    if ([string]::IsNullOrWhiteSpace($Version)) {
        throw 'Version must not be empty.'
    }
    if ([string]::IsNullOrWhiteSpace($InstallDir)) {
        throw 'Install directory must not be empty.'
    }

    $architecture = $env:PROCESSOR_ARCHITECTURE
    if ($env:PROCESSOR_ARCHITEW6432) {
        $architecture = $env:PROCESSOR_ARCHITEW6432
    }
    if ($architecture -and $architecture -notin @('AMD64', 'x86_64')) {
        throw "No HTPL release asset exists for Windows architecture $architecture. The published Windows build is x86_64 only."
    }

    if ([string]::IsNullOrWhiteSpace($BaseUrl)) {
        $BaseUrl = "https://github.com/HTPLorg/htpl/releases/download/v$Version"
    }

    # Windows PowerShell 5.1 may default to older TLS settings.
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

    New-Item -ItemType Directory -Path $tempDir -Force | Out-Null
    $zipPath = Join-Path $tempDir $script:AssetName
    $extractDir = Join-Path $tempDir 'extracted'

    Write-InstallMessage "Downloading HTPL $Version for Windows x86_64..."
    Get-ReleaseFile -Source (Join-ReleasePath -Base $BaseUrl -Name $script:AssetName) -Destination $zipPath

    $expectedHash = Get-ExpectedSha256 -Base $BaseUrl -TempDir $tempDir
    $actualHash = (Get-FileHash -LiteralPath $zipPath -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($actualHash -ne $expectedHash) {
        throw "SHA-256 checksum mismatch for $($script:AssetName). Expected $expectedHash but downloaded $actualHash. Nothing was installed."
    }
    Write-InstallMessage 'SHA-256 checksum verified.'

    Expand-Archive -LiteralPath $zipPath -DestinationPath $extractDir -Force
    $sourceExe = Join-Path $extractDir 'htpl.exe'
    if (-not (Test-Path -LiteralPath $sourceExe -PathType Leaf)) {
        throw 'The downloaded zip did not contain htpl.exe. Nothing was installed.'
    }

    New-Item -ItemType Directory -Path $InstallDir -Force | Out-Null
    $destinationExe = Join-Path $InstallDir 'htpl.exe'
    try {
        Copy-Item -LiteralPath $sourceExe -Destination $destinationExe -Force
    }
    catch {
        throw "Could not write $destinationExe. Close any running htpl.exe process and try again. $($_.Exception.Message)"
    }

    Add-UserPathEntry -Directory $InstallDir

    $versionOutput = (& $destinationExe --version 2>&1 | Out-String).Trim()
    if ($LASTEXITCODE -ne 0) {
        throw "Installed htpl.exe failed its version check with exit code $LASTEXITCODE. Output: $versionOutput"
    }
    if ($versionOutput -ne "htpl $Version") {
        throw "Installed htpl.exe reported '$versionOutput', expected 'htpl $Version'."
    }

    Write-Host ''
    Write-Host "HTPL $Version installed successfully."
    Write-Host "Location: $destinationExe"
    Write-Host "Verified: $versionOutput"
    Write-Host 'Open a new PowerShell or Command Prompt window, then run: htpl --version'
}
catch {
    Write-Host "install.ps1: error: $($_.Exception.Message)" -ForegroundColor Red
    throw
}
finally {
    if (Test-Path -LiteralPath $tempDir) {
        Remove-Item -LiteralPath $tempDir -Recurse -Force -ErrorAction SilentlyContinue
    }
}
