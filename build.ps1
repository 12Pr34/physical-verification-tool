# Builds the tool into .\docs (served by GitHub Pages) and a standalone single file.
# Usage:  powershell -ExecutionPolicy Bypass -File build.ps1
$ErrorActionPreference = 'Stop'
$base = $PSScriptRoot
$out = Join-Path $base 'docs'
New-Item -ItemType Directory -Force $out | Out-Null
$utf8 = New-Object Text.UTF8Encoding($false)

$html = [IO.File]::ReadAllText("$base\src\app.html")
$html = $html.Replace('/*__HTML5QRCODE__*/', [IO.File]::ReadAllText("$base\lib\html5-qrcode.min.js"))
$html = $html.Replace('/*__XLSX__*/', [IO.File]::ReadAllText("$base\lib\xlsx.full.min.js"))
[IO.File]::WriteAllText("$out\index.html", $html, $utf8)
[IO.File]::WriteAllText("$base\PhysicalVerification.html", $html, $utf8)

$ver = Get-Date -Format 'yyyyMMddHHmm'
[IO.File]::WriteAllText("$out\sw.js", ([IO.File]::ReadAllText("$base\src\sw.js")).Replace('__VERSION__', $ver), $utf8)
Copy-Item "$base\src\manifest.webmanifest" $out -Force
[IO.File]::WriteAllText("$out\.nojekyll", '', $utf8)

# App icons (drawn here so no image files need to be downloaded)
Add-Type -AssemblyName System.Drawing
foreach ($size in 192, 512) {
  $bmp = New-Object Drawing.Bitmap $size, $size
  $g = [Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = 'AntiAlias'
  $g.Clear([Drawing.Color]::FromArgb(31, 58, 95))
  $white = [Drawing.Brushes]::White
  $u = $size / 16
  $x = 3 * $u
  foreach ($w in 1, 0.5, 1.5, 0.5, 1, 0.5, 0.5, 1.5, 0.5, 1, 0.5, 1.5) {
    $g.FillRectangle($white, [float]$x, [float](3.5 * $u), [float]($w * $u * 0.55), [float](6 * $u)); $x += $w * $u * 0.85
  }
  $font = New-Object Drawing.Font 'Segoe UI', ([float](2.6 * $u)), ([Drawing.FontStyle]::Bold), ([Drawing.GraphicsUnit]::Pixel)
  $sf = New-Object Drawing.StringFormat; $sf.Alignment = 'Center'
  $g.DrawString('STOCK PV', $font, $white, [Drawing.RectangleF]::new(0, [float](10.4 * $u), $size, [float](4 * $u)), $sf)
  $bmp.Save("$out\icon-$size.png", [Drawing.Imaging.ImageFormat]::Png)
  $g.Dispose(); $bmp.Dispose()
}
Get-ChildItem $out | Select-Object Name, Length | Format-Table -AutoSize | Out-String
