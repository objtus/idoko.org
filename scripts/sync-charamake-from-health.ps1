# 100%health 本体から idoko.org の charamake を同期する。
# 用法: .\scripts\sync-charamake-from-health.ps1
#
# index.html は idoko 用を維持するため上書きしない。
# サイト枠アセットは 18/site/ に置く（このスクリプトでも更新）。

$ErrorActionPreference = "Stop"
$HealthRoot = "D:\web\100percent-health"
$IdokoRoot = "D:\web\idoko.org"
$CharaSrc = Join-Path $HealthRoot "game\charamake"
$CharaDst = Join-Path $IdokoRoot "18\charamake"
$SiteDst = Join-Path $IdokoRoot "18\site"

if (-not (Test-Path $HealthRoot)) {
  throw "Not found: $HealthRoot"
}

New-Item -ItemType Directory -Force -Path $SiteDst, (Join-Path $SiteDst "fonts") | Out-Null

# ゲーム本体（index.html 以外をミラー）
robocopy $CharaSrc $CharaDst /MIR /XF index.html 1column.css /XD .git | Out-Null
if ($LASTEXITCODE -ge 8) { throw "robocopy charamake failed: $LASTEXITCODE" }

# charamake 内に残っていた移設用の重複を掃除
foreach ($f in @(
  "1column.css", "favicon.svg", "external_link-icon1x2.png", "heart_3.webp",
  "saitamaar.woff2", "saitamaar.woff", "saitamaar.ttf"
)) {
  $p = Join-Path $CharaDst $f
  if (Test-Path $p) { Remove-Item $p -Force }
}
$fontsInChara = Join-Path $CharaDst "fonts"
if (Test-Path $fontsInChara) { Remove-Item $fontsInChara -Recurse -Force }

# サイト枠（1column・フォント・アイコン）
foreach ($f in @(
  "1column.css", "favicon.svg", "mallow.svg", "saitamaar.woff2", "saitamaar.woff",
  "saitamaar.ttf", "external_link-icon1x2.png", "heart_3.webp"
)) {
  Copy-Item (Join-Path $HealthRoot $f) (Join-Path $SiteDst $f) -Force
}
Copy-Item (Join-Path $HealthRoot "txt\UDEVGothicHSNFLG-Regular.woff2") (Join-Path $SiteDst "fonts\") -Force
Copy-Item (Join-Path $HealthRoot "txt\UDEVGothicHSNFLG-Bold.woff2") (Join-Path $SiteDst "fonts\") -Force
Copy-Item (Join-Path $HealthRoot "js\jquery-3.6.0.min.js") $SiteDst -Force
Copy-Item (Join-Path $HealthRoot "js\mouse.js") $SiteDst -Force

Write-Host "Synced charamake + 18/site. idoko index.html is unchanged — edit 18/charamake/index.html manually if needed."
Write-Host "After sync, patch 18/site/1column.css font paths if you replaced it from health (UDEV /favicon paths)."