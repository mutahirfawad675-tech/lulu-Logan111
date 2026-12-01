Add-Type -AssemblyName System.Drawing
$imgPath = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795715156346_1d288a58.png'
$bmp = New-Object System.Drawing.Bitmap($imgPath)
Write-Output "Full screenshot: $($bmp.Width) x $($bmp.Height)"

# Find horizontal lines in full screenshot
for ($y = 0; $y -lt $bmp.Height; $y++) {
    $minX = $bmp.Width
    $maxX = -1
    $darkCount = 0
    for ($x = 0; $x -lt $bmp.Width; $x++) {
        $c = $bmp.GetPixel($x, $y)
        if ($c.R -lt 50 -and $c.G -lt 50 -and $c.B -lt 50) {
            $darkCount++
            if ($x -lt $minX) { $minX = $x }
            if ($x -gt $maxX) { $maxX = $x }
        }
    }
    if ($darkCount -gt 300) {
        Write-Output "y=$y darkCount=$darkCount minX=$minX maxX=$maxX width=$(($maxX - $minX) + 1)"
    }
}
$bmp.Dispose()
