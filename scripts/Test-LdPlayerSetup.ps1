#requires -Version 5.1
[CmdletBinding()]
param(
    [string]$ConfigPath
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Invoke-GuestQuery {
    param([string[]]$Command)

    # All arguments after the instance index are fixed by this script.
    $startInfo = [System.Diagnostics.ProcessStartInfo]::new()
    $startInfo.FileName = $guestTool
    $startInfo.Arguments = (@('-s', $instanceIndex) + $Command) -join ' '
    $startInfo.UseShellExecute = $false
    $startInfo.CreateNoWindow = $true
    $startInfo.RedirectStandardOutput = $true
    $startInfo.RedirectStandardError = $true

    $process = [System.Diagnostics.Process]::Start($startInfo)
    try {
        $output = $process.StandardOutput.ReadToEndAsync()
        $errorOutput = $process.StandardError.ReadToEndAsync()
        if (-not $process.WaitForExit(8000)) {
            if (-not $process.HasExited) {
                $process.Kill()
            }
            return ''
        }
        [void]$errorOutput.GetAwaiter().GetResult()
        if ($process.ExitCode -eq 0) {
            return $output.GetAwaiter().GetResult().Trim()
        }
        return ''
    }
    finally {
        $process.Dispose()
    }
}

if (-not $ConfigPath) {
    $ConfigPath = Join-Path $PSScriptRoot '..\.local\settings.json'
}
if (-not (Test-Path -LiteralPath $ConfigPath -PathType Leaf)) {
    throw 'Copy settings.example.json to .local/settings.json and enter the local LDPlayer settings.'
}

$config = Get-Content -LiteralPath $ConfigPath -Raw -Encoding UTF8 | ConvertFrom-Json
foreach ($property in @('ldPlayerDirectory', 'instanceIndex', 'sharedPicturesDirectory')) {
    if ($null -eq $config.PSObject.Properties[$property]) {
        throw "Missing setting '$property'."
    }
}

$instanceIndex = 0
if (-not [int]::TryParse([string]$config.instanceIndex, [ref]$instanceIndex) -or $instanceIndex -lt 0) {
    throw 'instanceIndex must be a nonnegative integer.'
}
foreach ($directory in @($config.ldPlayerDirectory, $config.sharedPicturesDirectory)) {
    if ($directory -isnot [string] -or $directory -notmatch '^(?:[a-zA-Z]:[\\/]|\\\\[^\\]+\\[^\\]+)') {
        throw 'The LDPlayer and shared pictures directories must be absolute Windows paths.'
    }
}

$guestTool = Join-Path $config.ldPlayerDirectory 'ld.exe'
$instanceConfig = Join-Path $config.ldPlayerDirectory "vms\config\leidian$instanceIndex.config"
if (-not (Test-Path -LiteralPath $guestTool -PathType Leaf)) {
    throw 'ld.exe was not found in the configured LDPlayer directory.'
}
if (-not (Test-Path -LiteralPath $instanceConfig -PathType Leaf)) {
    throw 'No LDPlayer configuration found for the specified instance. Check the instance index.'
}

$ldSettings = Get-Content -LiteralPath $instanceConfig -Raw -Encoding UTF8 | ConvertFrom-Json
$picturesSetting = $ldSettings.PSObject.Properties['statusSettings.sharedPictures']
$pcFolderExists = Test-Path -LiteralPath $config.sharedPicturesDirectory -PathType Container
$sharedPathMatches = $false
if ($picturesSetting -and $picturesSetting.Value) {
    $configuredPath = [IO.Path]::GetFullPath($config.sharedPicturesDirectory).TrimEnd('\')
    $ldPath = [IO.Path]::GetFullPath($picturesSetting.Value).TrimEnd('\')
    $sharedPathMatches = [string]::Equals($configuredPath, $ldPath, [StringComparison]::OrdinalIgnoreCase)
}

$androidBooted = (Invoke-GuestQuery -Command @('getprop', 'sys.boot_completed')) -eq '1'
$androidPicturesAvailable = $false
$googlePhotosInstalled = $false
if ($androidBooted) {
    $androidPicturesAvailable = (Invoke-GuestQuery -Command @('ls', '-d', '/sdcard/Pictures/')) -eq '/sdcard/Pictures/'
    $googlePhotosInstalled = (Invoke-GuestQuery -Command @('pm', 'path', 'com.google.android.apps.photos')) -match '(?m)^package:'
}

[pscustomobject]@{
    InstanceIndex            = $instanceIndex
    PcSharedFolderExists     = $pcFolderExists
    SharedFolderMatches      = $sharedPathMatches
    AndroidBootCompleted     = $androidBooted
    AndroidPicturesAvailable = $androidPicturesAvailable
    GooglePhotosInstalled    = $googlePhotosInstalled
}

if (-not ($pcFolderExists -and $sharedPathMatches -and $androidBooted -and $androidPicturesAvailable -and $googlePhotosInstalled)) {
    exit 1
}
