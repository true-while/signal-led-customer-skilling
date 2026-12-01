<#
.SYNOPSIS
    Zips the plugin into dist/signal-led-customer-skilling.zip, ready to upload in Cowork.

.DESCRIPTION
    Packages manifest.json, color.png, outline.png and the skills folder (your edited SKILL.md and
    references/*.md files) into dist/signal-led-customer-skilling.zip - the same file layout the release
    workflow publishes. Nothing in the repository is changed.

    To self-test a change: edit the files under skills/signal-led-customer-skilling/, run this script,
    remove the installed plugin in Cowork, then add the new ZIP (Cowork > Customize > Plugins > Add plugin).

.EXAMPLE
    ./scripts/package.ps1

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File scripts\package.ps1
    Use this form if Windows blocks running scripts.
#>
$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$root = Split-Path -Parent $PSScriptRoot
$dist = Join-Path $root "dist"
$zipPath = Join-Path $dist "signal-led-customer-skilling.zip"

$itemsToPackage = @("manifest.json", "color.png", "outline.png", "skills")
foreach ($item in $itemsToPackage) {
    if (-not (Test-Path (Join-Path $root $item))) {
        throw "Required item not found: $item (run this script from the unzipped repository, inside its scripts folder)"
    }
}
if (-not (Test-Path (Join-Path (Join-Path (Join-Path $root "skills") "signal-led-customer-skilling") "SKILL.md"))) {
    throw "skills/signal-led-customer-skilling/SKILL.md not found"
}

New-Item -ItemType Directory -Path $dist -Force | Out-Null
if (Test-Path $zipPath) { Remove-Item -Force $zipPath }

# Entries are written with forward slashes (ZIP standard), which Windows PowerShell's Compress-Archive does not do.
$zip = [System.IO.Compression.ZipFile]::Open($zipPath, [System.IO.Compression.ZipArchiveMode]::Create)
try {
    foreach ($item in $itemsToPackage) {
        $sourcePath = Join-Path $root $item
        $files = if ((Get-Item $sourcePath).PSIsContainer) { Get-ChildItem -Path $sourcePath -Recurse -File } else { Get-Item $sourcePath }
        foreach ($file in $files) {
            $entryName = $file.FullName.Substring($root.Length).TrimStart('\', '/').Replace('\', '/')
            [void][System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $file.FullName, $entryName, [System.IO.Compression.CompressionLevel]::Optimal)
        }
    }
}
finally {
    $zip.Dispose()
}

Write-Host "Packaged $zipPath"
