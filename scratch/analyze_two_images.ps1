Add-Type -AssemblyName System.Drawing

$img1 = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795810742292_bd90d760.png')
$img2 = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795810747509_c8b85896.png')

Write-Output "Image 1 (Upper): $($img1.Width) x $($img1.Height)"
Write-Output "Image 2 (Lower): $($img2.Width) x $($img2.Height)"

# Let's inspect the email input line in Image 1:
for ($y = 100; $y -lt 160; $y++) {
    $dark = 0
    $minX = 1000; $maxX = 0
    for ($x = 450; $x -lt $img1.Width; $x++) {
        $c = $img1.GetPixel($x, $y)
        if ($c.R -lt 100 -and $c.G -lt 100 -and $c.B -lt 100) {
            $dark++
            if ($x -lt $minX) { $minX = $x }
            if ($x -gt $maxX) { $maxX = $x }
        }
    }
    if ($dark -gt 100) {
        $sampleC = $img1.GetPixel($minX + 50, $y)
        Write-Output ("Horizontal line in Image 1 at Y=" + $y + " : X=" + $minX + " to " + $maxX + ", width=" + ($maxX - $minX) + ", darkPixels=" + $dark)
        Write-Output ("Line Color: R=" + $sampleC.R + ", G=" + $sampleC.G + ", B=" + $sampleC.B)
    }
}

# Also let's check the email link on the left: OFFICE@JUST1REALESTATE.COM underline:
for ($y = 80; $y -lt 105; $y++) {
    $dark = 0
    $minX = 1000; $maxX = 0
    for ($x = 35; $x -lt 300; $x++) {
        $c = $img1.GetPixel($x, $y)
        if ($c.R -lt 100 -and $c.G -lt 100 -and $c.B -lt 100) {
            $dark++
            if ($x -lt $minX) { $minX = $x }
            if ($x -gt $maxX) { $maxX = $x }
        }
    }
    if ($dark -gt 50) {
        Write-Output ("Line under OFFICE@... at Y=" + $y + " : X=" + $minX + " to " + $maxX + ", width=" + ($maxX - $minX))
    }
}

$img1.Dispose()
$img2.Dispose()
