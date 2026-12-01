Add-Type -AssemblyName System.Drawing

$p1 = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795807843280_8ef0a229.png'
$p2 = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795809086861_547e169b.png'

$b1 = New-Object System.Drawing.Bitmap($p1)
$b2 = New-Object System.Drawing.Bitmap($p2)

# Check which Y rows have differences:
for ($y = 0; $y -lt ($b1.Height - 38) -and $y -lt $b2.Height; $y++) {
    $rowDiff = 0
    for ($x = 0; $x -lt $b2.Width; $x++) {
        $c1 = $b1.GetPixel($x, $y + 38)
        $c2 = $b2.GetPixel($x, $y)
        if ($c1.ToArgb() -ne $c2.ToArgb()) {
            $rowDiff++
        }
    }
    if ($rowDiff -gt 50) {
        Write-Output "Y=$y (b1 Y=$($y+38)) diff count: $rowDiff"
    }
}

$b1.Dispose()
$b2.Dispose()
