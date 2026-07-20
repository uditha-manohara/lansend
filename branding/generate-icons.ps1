param(
  [string]$RepositoryRoot = (Split-Path -Parent $PSScriptRoot)
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing

function New-RoundedRectanglePath {
  param([float]$X, [float]$Y, [float]$Width, [float]$Height, [float]$Radius)
  $path = New-Object System.Drawing.Drawing2D.GraphicsPath
  $diameter = $Radius * 2
  $path.AddArc($X, $Y, $diameter, $diameter, 180, 90)
  $path.AddArc($X + $Width - $diameter, $Y, $diameter, $diameter, 270, 90)
  $path.AddArc($X + $Width - $diameter, $Y + $Height - $diameter, $diameter, $diameter, 0, 90)
  $path.AddArc($X, $Y + $Height - $diameter, $diameter, $diameter, 90, 90)
  $path.CloseFigure()
  return $path
}

function New-LANSendBitmap {
  param([int]$Size, [switch]$Transparent, [switch]$Monochrome, [switch]$WhiteMark)
  $bitmap = New-Object System.Drawing.Bitmap($Size, $Size, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
  $graphics = [System.Drawing.Graphics]::FromImage($bitmap)
  $graphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $graphics.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
  $graphics.Clear([System.Drawing.Color]::Transparent)
  $scale = $Size / 1024.0

  if (-not $Transparent) {
    $tile = New-RoundedRectanglePath (48*$scale) (48*$scale) (928*$scale) (928*$scale) (224*$scale)
    $tileBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
      [System.Drawing.PointF]::new(120*$scale, 80*$scale),
      [System.Drawing.PointF]::new(900*$scale, 940*$scale),
      [System.Drawing.ColorTranslator]::FromHtml('#21162D'),
      [System.Drawing.ColorTranslator]::FromHtml('#07040D')
    )
    $graphics.FillPath($tileBrush, $tile)
    $borderPen = New-Object System.Drawing.Pen([System.Drawing.ColorTranslator]::FromHtml('#352A42'), [Math]::Max(1, 2*$scale))
    $graphics.DrawPath($borderPen, $tile)
    $borderPen.Dispose(); $tileBrush.Dispose(); $tile.Dispose()
  }

  $primary = if ($Monochrome) { if ($WhiteMark) { [System.Drawing.Color]::White } else { [System.Drawing.Color]::Black } } else { [System.Drawing.ColorTranslator]::FromHtml('#8B4CF5') }
  $accent = if ($Monochrome) { $primary } else { [System.Drawing.ColorTranslator]::FromHtml('#C4B5FD') }
  $nodeFill = if ($Transparent) { [System.Drawing.Color]::Transparent } else { [System.Drawing.ColorTranslator]::FromHtml('#0D0914') }
  $linePen = New-Object System.Drawing.Pen($primary, [Math]::Max(2, 88*$scale))
  $linePen.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
  $linePen.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
  $linePen.LineJoin = [System.Drawing.Drawing2D.LineJoin]::Round
  $path = New-Object System.Drawing.Drawing2D.GraphicsPath
  $path.AddLine(326*$scale, 274*$scale, 326*$scale, 655*$scale)
  $path.AddBezier(326*$scale, 655*$scale, 326*$scale, 712*$scale, 372*$scale, 758*$scale, 429*$scale, 758*$scale)
  $path.AddLine(429*$scale, 758*$scale, 704*$scale, 758*$scale)
  $graphics.DrawPath($linePen, $path)
  $path.Dispose(); $linePen.Dispose()

  foreach ($node in @(@(250,198,$accent), @(630,684,$primary))) {
    $nodePath = New-RoundedRectanglePath ($node[0]*$scale) ($node[1]*$scale) (152*$scale) (152*$scale) (48*$scale)
    if (-not $Monochrome -and -not $Transparent) {
      $fill = New-Object System.Drawing.SolidBrush($nodeFill); $graphics.FillPath($fill, $nodePath); $fill.Dispose()
    }
    $nodePen = New-Object System.Drawing.Pen($node[2], [Math]::Max(2, 20*$scale)); $graphics.DrawPath($nodePen, $nodePath)
    $nodePen.Dispose(); $nodePath.Dispose()
  }
  $dotBrush = New-Object System.Drawing.SolidBrush($(if ($Monochrome) { $primary } else { [System.Drawing.Color]::White }))
  $graphics.FillEllipse($dotBrush, 300*$scale, 248*$scale, 52*$scale, 52*$scale)
  $graphics.FillEllipse($dotBrush, 680*$scale, 734*$scale, 52*$scale, 52*$scale)
  $dotBrush.Dispose()
  $graphics.Dispose()
  return $bitmap
}

function Save-LANSendPng {
  param([string]$Path, [int]$Size, [switch]$Transparent, [switch]$Monochrome, [switch]$WhiteMark)
  $directory = Split-Path -Parent $Path
  if (-not (Test-Path -LiteralPath $directory)) { New-Item -ItemType Directory -Force -Path $directory | Out-Null }
  $bitmap = New-LANSendBitmap -Size $Size -Transparent:$Transparent -Monochrome:$Monochrome -WhiteMark:$WhiteMark
  $bitmap.Save($Path, [System.Drawing.Imaging.ImageFormat]::Png)
  $bitmap.Dispose()
}

function Get-ExistingImageSize {
  param([string]$Path)
  $stream = [System.IO.File]::OpenRead($Path)
  try { $image = [System.Drawing.Image]::FromStream($stream); return $image.Width } finally { if ($image) { $image.Dispose() }; $stream.Dispose() }
}

$appImages = Join-Path $RepositoryRoot 'app/assets/img'
Save-LANSendPng (Join-Path $appImages 'logo-32.png') 32 -Transparent
Save-LANSendPng (Join-Path $appImages 'logo-32-black.png') 32 -Transparent -Monochrome
Save-LANSendPng (Join-Path $appImages 'logo-32-white.png') 32 -Transparent -Monochrome -WhiteMark
Save-LANSendPng (Join-Path $appImages 'logo-128.png') 128
Save-LANSendPng (Join-Path $appImages 'logo-256.png') 256
Save-LANSendPng (Join-Path $appImages 'logo-512.png') 512
Save-LANSendPng (Join-Path $appImages 'logo-512-white.png') 512 -Transparent -Monochrome -WhiteMark
Save-LANSendPng (Join-Path $RepositoryRoot 'app/android/app/src/main/ic_launcher-playstore.png') 512
Save-LANSendPng (Join-Path $RepositoryRoot 'fastlane/metadata/android/en-US/images/icon.png') 512

$generated = Join-Path $RepositoryRoot 'branding/generated'
Save-LANSendPng (Join-Path $generated 'lansend-1024.png') 1024
Save-LANSendPng (Join-Path $generated 'lansend-mark-white-32.png') 32 -Transparent -Monochrome -WhiteMark
Save-LANSendPng (Join-Path $generated 'lansend-mark-black-32.png') 32 -Transparent -Monochrome

$targets = @()
$targets += Get-ChildItem (Join-Path $RepositoryRoot 'app/android/app/src/main/res') -Filter '*.png' -File -Recurse | Where-Object { $_.Name -match '^ic_launcher' }
$targets += Get-ChildItem (Join-Path $RepositoryRoot 'app/ios/Runner/Assets.xcassets/AppIcon.appiconset') -Filter '*.png' -File
$targets += Get-ChildItem (Join-Path $RepositoryRoot 'app/macos/Runner/Assets.xcassets') -Filter '*.png' -File -Recurse
$targets += Get-ChildItem (Join-Path $RepositoryRoot 'app/web') -Filter '*.png' -File -Recurse | Where-Object { $_.Name -match '^(Icon|favicon)' }
foreach ($target in $targets) {
  $size = Get-ExistingImageSize $target.FullName
  $transparent = $target.Name -match '(foreground|monochrome|StatusBar)'
  $monochrome = $target.Name -match '(monochrome|StatusBar|quicktile)'
  Save-LANSendPng $target.FullName $size -Transparent:$transparent -Monochrome:$monochrome -WhiteMark:$monochrome
}

$iconPng = Join-Path $generated 'lansend-256.png'
Save-LANSendPng $iconPng 256
$pngBytes = [System.IO.File]::ReadAllBytes($iconPng)
$icoHeader = [byte[]](0,0,1,0,1,0,0,0,0,0,1,0,32,0)
$sizeBytes = [BitConverter]::GetBytes([uint32]$pngBytes.Length)
$offsetBytes = [BitConverter]::GetBytes([uint32]22)
$icoBytes = New-Object byte[] (22 + $pngBytes.Length)
[Array]::Copy($icoHeader, 0, $icoBytes, 0, 14)
[Array]::Copy($sizeBytes, 0, $icoBytes, 14, 4)
[Array]::Copy($offsetBytes, 0, $icoBytes, 18, 4)
[Array]::Copy($pngBytes, 0, $icoBytes, 22, $pngBytes.Length)
[System.IO.File]::WriteAllBytes((Join-Path $RepositoryRoot 'app/windows/runner/resources/app_icon.ico'), $icoBytes)
[System.IO.File]::WriteAllBytes((Join-Path $appImages 'logo.ico'), $icoBytes)

Write-Output 'Generated LANSend application, mobile, desktop, tray, and PWA icon assets.'
