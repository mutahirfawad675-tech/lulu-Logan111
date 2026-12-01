Add-Type -AssemblyName System.Drawing
$imgPath = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795716259510_42e5c505.png'
$bmp = New-Object System.Drawing.Bitmap($imgPath)

function Get-RowRangeXBounds($startY, $endY) {
    $minX = $bmp.Width
    $maxX = -1
    for ($y = $startY; $y -le $endY; $y++) {
        for ($x = 0; $x -lt $bmp.Width; $x++) {
            $c = $bmp.GetPixel($x, $y)
            if ($c.R -lt 200 -or $c.G -lt 200 -or $c.B -lt 200) {
                if ($x -lt $minX) { $minX = $x }
                if ($x -gt $maxX) { $maxX = $x }
            }
        }
    }
    return "$minX to $maxX (width $(($maxX - $minX) + 1))"
}

Write-Output "Block 1 (73-82): $(Get-RowRangeXBounds 73 82)"
Write-Output "Block 2 (108-116): $(Get-RowRangeXBounds 108 116)"
Write-Output "Block 3 (156): $(Get-RowRangeXBounds 156 156)"
$bmp.Dispose()
