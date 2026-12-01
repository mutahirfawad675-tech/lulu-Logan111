Add-Type -AssemblyName System.Drawing

$ref = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795809086861_547e169b.png')
$our = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\homepage_footer_upper_vercel_1440.png')

# Scale ref by 1440/1024 = 1.40625
# In Ref:
# Find Lulu Logan Group top and left
# Find "SIGN UP FOR EXCLUSIVE NEWS" top and left
# Find "EMAIL ADDRESS" top and left
# Find "SUBSCRIBE" button top, left, width, height
# Find Disclaimer top and left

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

Write-Output "=== REF (1024x427, multiply by 1.40625 for 1440) ==="
$refTitle = Find-Box $ref 20 300 10 60 150
Write-Output "Ref Lulu Title: X=$($refTitle.minX) Y=$($refTitle.minY) W=$($refTitle.width) H=$($refTitle.height) -> Scaled(1440): X=$([math]::Round($refTitle.minX*1.40625,1)) Y=$([math]::Round($refTitle.minY*1.40625,1)) W=$([math]::Round($refTitle.width*1.40625,1)) H=$([math]::Round($refTitle.height*1.40625,1))"

$refSignUp = Find-Box $ref 480 800 60 100 150
Write-Output "Ref Sign Up: X=$($refSignUp.minX) Y=$($refSignUp.minY) W=$($refSignUp.width) H=$($refSignUp.height) -> Scaled(1440): X=$([math]::Round($refSignUp.minX*1.40625,1)) Y=$([math]::Round($refSignUp.minY*1.40625,1))"

$refEmailAddr = Find-Box $ref 480 800 85 125 150
Write-Output "Ref Email Addr: X=$($refEmailAddr.minX) Y=$($refEmailAddr.minY) W=$($refEmailAddr.width) H=$($refEmailAddr.height) -> Scaled(1440): X=$([math]::Round($refEmailAddr.minX*1.40625,1)) Y=$([math]::Round($refEmailAddr.minY*1.40625,1))"

$refDisc = Find-Box $ref 20 600 395 425 150
Write-Output "Ref Disclaimer: X=$($refDisc.minX) Y=$($refDisc.minY) W=$($refDisc.width) H=$($refDisc.height) -> Scaled(1440): X=$([math]::Round($refDisc.minX*1.40625,1)) Y=$([math]::Round($refDisc.minY*1.40625,1))"

$ref.Dispose()
$our.Dispose()
