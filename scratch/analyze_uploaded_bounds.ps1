Add-Type -AssemblyName System.Drawing

$img = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795809086861_547e169b.png')

# Find non-white pixels bounds:
$minX = $img.Width; $maxX = 0; $minY = $img.Height; $maxY = 0
for ($y = 0; $y -lt $img.Height; $y++) {
    for ($x = 0; $x -lt $img.Width; $x++) {
        $c = $img.GetPixel($x, $y)
        if ($c.R -lt 250 -or $c.G -lt 250 -or $c.B -lt 250) {
            if ($x -lt $minX) { $minX = $x }
            if ($x -gt $maxX) { $maxX = $x }
            if ($y -lt $minY) { $minY = $y }
            if ($y -gt $maxY) { $maxY = $y }
        }
    }
}
Write-Output "Overall content bounds in 1024x427: X: $minX to $maxX (width: $($maxX - $minX)), Y: $minY to $maxY (height: $($maxY - $minY))"

# Find teal button bounds:
# Teal color is around #38B2C4 (R: 56, G: 178, B: 196)
$btnMinX = $img.Width; $btnMaxX = 0; $btnMinY = $img.Height; $btnMaxY = 0
for ($y = 0; $y -lt $img.Height; $y++) {
    for ($x = 0; $x -lt $img.Width; $x++) {
        $c = $img.GetPixel($x, $y)
        if ($c.G -gt 140 -and $c.B -gt 160 -and $c.R -lt 100) {
            if ($x -lt $btnMinX) { $btnMinX = $x }
            if ($x -gt $btnMaxX) { $btnMaxX = $x }
            if ($y -lt $btnMinY) { $btnMinY = $y }
            if ($y -gt $btnMaxY) { $btnMaxY = $y }
        }
    }
}
Write-Output "Teal button bounds: X: $btnMinX to $btnMaxX (width: $($btnMaxX - $btnMinX)), Y: $btnMinY to $btnMaxY (height: $($btnMaxY - $btnMinY))"

# Find bottom disclaimer line bounds:
# It's near the bottom (y > 380)
$discMinX = $img.Width; $discMaxX = 0; $discMinY = $img.Height; $discMaxY = 0
for ($y = [Math]::Max(0, $btnMaxY + 10); $y -lt $img.Height; $y++) {
    for ($x = 0; $x -lt $img.Width; $x++) {
        $c = $img.GetPixel($x, $y)
        if ($c.R -lt 200 -and $c.G -lt 200 -and $c.B -lt 200) {
            if ($x -lt $discMinX) { $discMinX = $x }
            if ($x -gt $discMaxX) { $discMaxX = $x }
            if ($y -lt $discMinY) { $discMinY = $y }
            if ($y -gt $discMaxY) { $discMaxY = $y }
        }
    }
}
Write-Output "Disclaimer text bounds: X: $discMinX to $discMaxX (width: $($discMaxX - $discMinX)), Y: $discMinY to $discMaxY (height: $($discMaxY - $discMinY))"

# Check right column horizontal start (e.g., "SIGN UP FOR EXCLUSIVE NEWS" or the line)
# Line bounds:
$lineMinX = $img.Width; $lineMaxX = 0; $lineY = 0
for ($y = 0; $y -lt $btnMinY; $y++) {
    $blackCount = 0
    for ($x = 400; $x -lt $img.Width; $x++) {
        $c = $img.GetPixel($x, $y)
        if ($c.R -lt 100 -and $c.G -lt 100 -and $c.B -lt 100) {
            $blackCount++
            if ($x -lt $lineMinX) { $lineMinX = $x }
            if ($x -gt $lineMaxX) { $lineMaxX = $x }
        }
    }
    if ($blackCount -gt 200) {
        $lineY = $y
        Write-Output "Horizontal email input line found at Y=$y, X: $lineMinX to $lineMaxX (width: $($lineMaxX - $lineMinX))"
        break
    }
}

$img.Dispose()
