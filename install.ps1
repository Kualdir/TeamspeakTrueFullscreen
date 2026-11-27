# Installs (or with -Uninstall removes) the extension for the current user.
#   .\install.ps1               install from this clone
#   .\install.ps1 -FromRelease  download latest release zip and install
#   .\install.ps1 -Uninstall
param([switch]$Uninstall, [switch]$FromRelease)
$id = 'io.github.truefullscreen'
$dest = Join-Path $env:APPDATA "TeamSpeak\Default\extensions\$id"
if ($Uninstall) {
    if (Test-Path $dest) { Remove-Item $dest -Recurse -Force; "Removed $dest" } else { "Not installed." }
    return
}
if ($FromRelease) {
    $tmp = Join-Path $env:TEMP "$id-install"
    Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue
    New-Item -ItemType Directory $tmp | Out-Null
    Invoke-WebRequest "https://github.com/Kualdir/TeamspeakTrueFullscreen/releases/latest/download/$id.zip" -OutFile "$tmp\ext.zip"
    Expand-Archive "$tmp\ext.zip" "$tmp\x"
    $src = "$tmp\x\$id"
} else {
    $src = Join-Path $PSScriptRoot $id
}
New-Item -ItemType Directory -Force $dest | Out-Null
Copy-Item "$src\*" $dest -Recurse -Force
"Installed to $dest. Restart TeamSpeak (or Reload themes), then pick the theme in Settings > Appearance."
