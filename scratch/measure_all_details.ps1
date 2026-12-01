Add-Type -AssemblyName System.Drawing

$img1 = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795810742292_bd90d760.png')
$img2 = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795810747509_c8b85896.png')

$scale = 1440.0 / 1024.0

Write-Output "=== IMAGE 1 (UPPER FOOTER) ==="
# Find left margin
$minX = 1000
for ($y = 20; $y -lt 100; $y++) {
    for ($x = 20; $x -lt 100; $x++) {
        if ($img1.GetPixel($x, $y).R -lt 100) {
            if ($x -lt $minX) { $minX = $x }
        }
    }
}
Write-Output ("Left margin in 1024 scale: " + $minX + " -> in 1440: " + [math]::Round($minX * $scale, 1) + "px")

# Email Line in Image 1:
# Find exact line properties
for ($y = 120; $y -lt 150; $y++) {
    $count = 0
    $startX = 1000; $endX = 0
    for ($x = 400; $x -lt $img1.Width; $x++) {
        $c = $img1.GetPixel($x, $y)
        if ($c.R -lt 120 -and $c.G -lt 120 -and $c.B -lt 120) {
            $count++
            if ($x -lt $startX) { $startX = $x }
            if ($x -gt $endX) { $endX = $x }
        }
    }
    if ($count -gt 200) {
        $c = $img1.GetPixel($startX + 20, $y)
        Write-Output ("Email Input Line: Y=" + $y + ", X=" + $startX + " to " + $endX + ", W=" + ($endX - $startX) + ", Color=#" + $c.R.ToString("X2") + $c.G.ToString("X2") + $c.B.ToString("X2"))
        Write-Output ("Scaled to 1440: X=" + [math]::Round($startX * $scale, 1) + ", W=" + [math]::Round(($endX - $startX) * $scale, 1) + "px")
    }
}

Write-Output "=== IMAGE 2 (LOWER FOOTER) ==="
# Find elements in Image 2:
# 1. Realtor logo:
$logoMinX = 1000; $logoMaxX = 0; $logoMinY = 1000; $logoMaxY = 0
for ($y = 0; $y -lt 100; $y++) {
    for ($x = 20; $x -lt 200; $x++) {
        $c = $img2.GetPixel($x, $y)
        if ($c.R -lt 100 -and $c.G -lt 100 -and $c.B -lt 100) {
            if ($x -lt $logoMinX) { $logoMinX = $x }
            if ($x -gt $logoMaxX) { $logoMaxX = $x }
            if ($y -lt $logoMinY) { $logoMinY = $y }
            if ($y -gt $logoMaxY) { $logoMaxY = $y }
        }
    }
}
Write-Output ("Realtor Logo: X=" + $logoMinX + " to " + $logoMaxX + " (W=" + ($logoMaxX - $logoMinX) + "), Y=" + $logoMinY + " to " + $logoMaxY + " (H=" + ($logoMaxY - $logoMinY) + ")")
Write-Output ("Scaled to 1440: X=" + [math]::Round($logoMinX * $scale, 1) + ", W=" + [math]::Round(($logoMaxX - $logoMinX) * $scale, 1) + ", H=" + [math]::Round(($logoMaxY - $logoMinY) * $scale, 1))

# 2. Broker text (lines between Y=70 and 150):
for ($y = 60; $y -lt 140; $y++) {
    $count = 0
    for ($x = 20; $x -lt 300; $x++) {
        if ($img2.GetPixel($x, $y).R -lt 100) { $count++ }
    }
    if ($count -gt 15) {
        # text row
    }
}

# 3. Horizontal Divider Line:
for ($y = 120; $y -lt 200; $y++) {
    $count = 0
    $startX = 1000; $endX = 0
    for ($x = 20; $x -lt $img2.Width; $x++) {
        $c = $img2.GetPixel($x, $y)
        if ($c.R -lt 120 -and $c.G -lt 120 -and $c.B -lt 120) {
            $count++
            if ($x -lt $startX) { $startX = $x }
            if ($x -gt $endX) { $endX = $x }
        }
    }
    if ($count -gt 800) {
        $c = $img2.GetPixel($startX + 20, $y)
        Write-Output ("Lower Divider Line: Y=" + $y + ", X=" + $startX + " to " + $endX + ", W=" + ($endX - $startX) + ", Color=#" + $c.R.ToString("X2") + $c.G.ToString("X2") + $c.B.ToString("X2"))
        Write-Output ("Scaled to 1440: X=" + [math]::Round($startX * $scale, 1) + ", W=" + [math]::Round(($endX - $startX) * $scale, 1) + "px")
    }
}

# 4. Social Icons:
# Find teal circles between Y=180 and 260, X=700 to 1000:
$socialCount = 0
$icons = @()
for ($x = 700; $x -lt 1000; $x += 5) {
    for ($y = 200; $y -lt 250; $y += 5) {
        $c = $img2.GetPixel($x, $y)
        if ($c.G -gt 150 -and $c.B -gt 160 -and $c.R -lt 120) {
            # Find bounds of this circle
            $minCx = $x; $maxCx = $x; $minCy = $y; $maxCy = $y
            # Check if we already found an icon near here
            $already = $false
            foreach ($ic in $icons) {
                if ([math]::Abs($ic.x - $x) -lt 20) { $already = $true; break }
            }
            if (-not $already) {
                $icons += @{ x = $x; y = $y }
            }
        }
    }
}
Write-Output ("Found Social Icons count: " + $icons.Count)
foreach ($ic in $icons) {
    Write-Output ("  Social Icon at X=" + $ic.x + ", Y=" + $ic.y + " (Scaled 1440: X=" + [math]::Round($ic.x * $scale, 1) + ")")
}

# 5. Centered "Your Privacy Choices" at bottom:
$pcMinX = 1000; $pcMaxX = 0; $pcMinY = 1000; $pcMaxY = 0
for ($y = 280; $y -lt $img2.Height; $y++) {
    for ($x = 400; $x -lt 650; $x++) {
        $c = $img2.GetPixel($x, $y)
        if ($c.R -lt 150 -and $c.G -lt 150 -and $c.B -lt 150) {
            if ($x -lt $pcMinX) { $pcMinX = $x }
            if ($x -gt $pcMaxX) { $pcMaxX = $x }
            if ($y -lt $pcMinY) { $pcMinY = $y }
            if ($y -gt $pcMaxY) { $pcMaxY = $y }
        }
    }
}
Write-Output ("Your Privacy Choices: X=" + $pcMinX + " to " + $pcMaxX + " (Center=" + [math]::Round(($pcMinX + $pcMaxX)/2.0, 1) + ", W=" + ($pcMaxX - $pcMinX) + "), Y=" + $pcMinY + " to " + $pcMaxY)
Write-Output ("Scaled to 1440: Center=" + [math]::Round((($pcMinX + $pcMaxX)/2.0) * $scale, 1) + "px (Canvas midpoint is 720px)")

$img1.Dispose()
$img2.Dispose()
