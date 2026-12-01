Add-Type -AssemblyName System.Drawing

$img1 = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795811569482_485f2565.png')

# Lulu Logan Group is around Y: 33 to 53, X: 40 to 240
# Check pixels in this box:
$minY = 1000; $maxY = 0
for ($y = 20; $y -lt 60; $y++) {
    $dark = 0
    for ($x = 40; $x -lt 240; $x++) {
        $c = $img1.GetPixel($x, $y)
        if ($c.R -lt 150) { $dark++ }
    }
    if ($dark -gt 5) {
        if ($y -lt $minY) { $minY = $y }
        if ($y -gt $maxY) { $maxY = $y }
        Write-Output ("Y=" + $y + " dark pixels: " + $dark)
    }
}
Write-Output ("Lulu Logan Group Y: " + $minY + " to " + $maxY + " (Height = " + ($maxY - $minY + 1) + "px)")

$img1.Dispose()
