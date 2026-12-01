Add-Type -AssemblyName System.Drawing

$p1 = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795807843280_8ef0a229.png'
$p2 = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795809086861_547e169b.png'

$b1 = New-Object System.Drawing.Bitmap($p1)
$b2 = New-Object System.Drawing.Bitmap($p2)

# Create a diff bitmap
$diffBmp = New-Object System.Drawing.Bitmap($b2.Width, $b2.Height)

for ($y = 0; $y -lt $b2.Height; $y++) {
    for ($x = 0; $x -lt $b2.Width; $x++) {
        $c1 = $b1.GetPixel($x, $y)
        $c2 = $b2.GetPixel($x, $y)
        if ($c1.ToArgb() -ne $c2.ToArgb()) {
            $diffBmp.SetPixel($x, $y, [System.Drawing.Color]::Red)
        } else {
            $diffBmp.SetPixel($x, $y, [System.Drawing.Color]::White)
        }
    }
}

$diffPath = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\scratch\just1realestate\scratch\p1_p2_diff.png'
$diffBmp.Save($diffPath, [System.Drawing.Imaging.ImageFormat]::Png)

# Let's inspect where red pixels are:
$minX = 10000; $maxX = 0; $minY = 10000; $maxY = 0
for ($y = 0; $y -lt $b2.Height; $y++) {
    for ($x = 0; $x -lt $b2.Width; $x++) {
        if ($diffBmp.GetPixel($x, $y).ToArgb() -eq [System.Drawing.Color]::Red.ToArgb()) {
            if ($x -lt $minX) { $minX = $x }
            if ($x -gt $maxX) { $maxX = $x }
            if ($y -lt $minY) { $minY = $y }
            if ($y -gt $maxY) { $maxY = $y }
        }
    }
}
Write-Output "Differences bounding box: X: $minX to $maxX, Y: $minY to $maxY"

$b1.Dispose()
$b2.Dispose()
$diffBmp.Dispose()
