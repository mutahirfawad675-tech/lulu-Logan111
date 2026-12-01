Add-Type -AssemblyName System.Drawing

$our = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\homepage_footer_upper_vercel_1440.png')

function Find-Box($bmp, $startX, $endX, $startY, $endY, $threshold) {
    $minX = $endX; $maxX = $startX; $minY = $endY; $maxY = $startY
    $found = $false
    for ($y = $startY; $y -lt $endY; $y++) {
        for ($x = $startX; $x -lt $endX; $x++) {
            $c = $bmp.GetPixel($x, $y)
            if ($c.R -lt $threshold -and $c.G -lt $threshold -and $c.B -lt $threshold) {
                $found = $true
                if ($x -lt $minX) { $minX = $x }
                if ($x -gt $maxX) { $maxX = $x }
                if ($y -lt $minY) { $minY = $y }
                if ($y -gt $maxY) { $maxY = $y }
            }
        }
    }
    if ($found) {
        return @{ minX = $minX; maxX = $maxX; minY = $minY; maxY = $maxY; width = ($maxX - $minX); height = ($maxY - $minY) }
    }
    return $null
}

Write-Output "=== OUR VERCEL (1440x900) ==="
$ourTitle = Find-Box $our 40 350 80 160 150
Write-Output "Our Lulu Title: X=$($ourTitle.minX) Y=$($ourTitle.minY) W=$($ourTitle.width) H=$($ourTitle.height)"

$ourSignUp = Find-Box $our 650 950 140 220 150
Write-Output "Our Sign Up: X=$($ourSignUp.minX) Y=$($ourSignUp.minY) W=$($ourSignUp.width) H=$($ourSignUp.height)"

$ourEmailAddr = Find-Box $our 650 950 200 250 150
Write-Output "Our Email Addr: X=$($ourEmailAddr.minX) Y=$($ourEmailAddr.minY) W=$($ourEmailAddr.width) H=$($ourEmailAddr.height)"

# Button:
$btnMinX = $our.Width; $btnMaxX = 0; $btnMinY = $our.Height; $btnMaxY = 0
for ($y = 0; $y -lt $our.Height; $y++) {
    for ($x = 0; $x -lt $our.Width; $x++) {
        $c = $our.GetPixel($x, $y)
        if ($c.G -gt 140 -and $c.B -gt 160 -and $c.R -lt 100) {
            if ($x -lt $btnMinX) { $btnMinX = $x }
            if ($x -gt $btnMaxX) { $btnMaxX = $x }
            if ($y -lt $btnMinY) { $btnMinY = $y }
            if ($y -gt $btnMaxY) { $btnMaxY = $y }
        }
    }
}
Write-Output "Our Teal button: X=$btnMinX to $btnMaxX (W=$($btnMaxX-$btnMinX)), Y=$btnMinY to $btnMaxY (H=$($btnMaxY-$btnMinY))"

$ourDisc = Find-Box $our 40 700 620 700 150
Write-Output "Our Disclaimer: X=$($ourDisc.minX) Y=$($ourDisc.minY) W=$($ourDisc.width) H=$($ourDisc.height)"

# Also check Lower footer elements on our shot if present:
$ourLogos = Find-Box $our 40 200 700 780 150
Write-Output "Our Logos: X=$($ourLogos.minX) Y=$($ourLogos.minY) W=$($ourLogos.width) H=$($ourLogos.height)"

$our.Dispose()
