Add-Type -AssemblyName System.Drawing
$bmp = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\selling_vercel_footer_1440.png')
Write-Output "Vercel footer image: $($bmp.Width) x $($bmp.Height)"

# Find the horizontal line in the right half of the image
for ($y = 0; $y -lt $bmp.Height; $y++) {
    $darkCount = 0
    $minX = $bmp.Width
    $maxX = -1
    for ($x = 400; $x -lt $bmp.Width; $x++) {
        $c = $bmp.GetPixel($x, $y)
        if ($c.R -lt 50 -and $c.G -lt 50 -and $c.B -lt 50) {
            $darkCount++
            if ($x -lt $minX) { $minX = $x }
            if ($x -gt $maxX) { $maxX = $x }
        }
    }
    if ($darkCount -gt 200) {
        Write-Output "y=$y darkCount=$darkCount minX=$minX maxX=$maxX width=$(($maxX - $minX) + 1)"
    }
}
$bmp.Dispose()
