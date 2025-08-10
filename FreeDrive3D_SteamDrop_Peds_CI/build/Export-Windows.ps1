param(
  [string]$GodotExe = "$env:ProgramFiles\Godot\Godot_v4.4.1-stable_win64.exe"
)

$ErrorActionPreference = "Stop"
$ProjectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
cd $ProjectRoot

function Get-GodotVersion {
  param([string]$exe)
  & $exe --version 2>$null | Select-String -Pattern '([0-9\.]+)\.stable' | % { $_.Matches[0].Groups[1].Value }
}

if (-not (Test-Path $GodotExe)) {
  Write-Host "Godot exe not found at $GodotExe. Edit -GodotExe to point at your Godot 4 exe." -ForegroundColor Yellow
  exit 1
}

$ver = Get-GodotVersion -exe $GodotExe
if (-not $ver) { $ver = "4.4.1" }

$templatesDir = "$env:APPDATA\Godot\export_templates\$ver.stable"
if (-not (Test-Path $templatesDir)) {
  New-Item -ItemType Directory -Force -Path $templatesDir | Out-Null
  $zipUrl = "https://downloads.tuxfamily.org/godotengine/$ver/Godot_v${ver}-stable_export_templates.tpz"
  $tpz = "$env:TEMP\godot_templates.tpz"
  Write-Host "Downloading export templates $zipUrl"
  Invoke-WebRequest -Uri $zipUrl -OutFile $tpz
  Expand-Archive -Force $tpz -DestinationPath $env:TEMP\godot_templates
  Copy-Item "$env:TEMP\godot_templates\templates\*" $templatesDir -Recurse -Force
  Remove-Item $tpz
}

# Export with Embed PCK true -> single exe drop for Steam
& $GodotExe --headless --path $ProjectRoot --export-release "Windows Desktop" "build/windows/FreeDrive3D.exe"
Write-Host "Export complete: build\windows\FreeDrive3D.exe"
