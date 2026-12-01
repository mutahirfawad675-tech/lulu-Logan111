Add-Type -AssemblyName System.Drawing

$pRef = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795809086861_547e169b.png'
$pOur = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\homepage_footer_upper_vercel_1440.png'

$ref = New-Object System.Drawing.Bitmap($pRef)
$our = New-Object System.Drawing.Bitmap($pOur)

# Let's inspect the Subscribe button in ref:
# Where is the button in Ref?
# X: 513 to 651, Y: 316 to 353
$btnRefW = 651 - 513
$btnRefH = 353 - 316
Write-Output "Ref Button: W=$btnRefW, H=$btnRefH (Aspect: $([math]::Round($btnRefW/$btnRefH, 2)))"
# Scaled to 1440:
Write-Output "Ref Button in 1440: W=$([math]::Round($btnRefW * 1.40625, 1)), H=$([math]::Round($btnRefH * 1.40625, 1))"

# Button color in Ref:
$c = $ref.GetPixel(520, 330)
Write-Output "Ref Button Color: R=$($c.R), G=$($c.G), B=$($c.B) (Hex: #{0:X2}{1:X2}{2:X2})" -f $c.R, $c.G, $c.B

# Text inside button in Ref:
# Is it SUBSCRIBE?
$hasWhite = $false
for ($y = 316; $y -lt 353; $y++) {
    for ($x = 513; $x -lt 651; $x++) {
        $px = $ref.GetPixel($x, $y)
        if ($px.R -gt 240 -and $px.G -gt 240 -and $px.B -gt 240) {
            $hasWhite = $true
            break
        }
    }
    if ($hasWhite) { break }
}
Write-Output "Ref Button has white text: $hasWhite"

# Check our button in our Vercel screenshot:
# Where is our button?
$btnOurMinX = 1000; $btnOurMaxX = 0; $btnOurMinY = 1000; $btnOurMaxY = 0
for ($y = 0; $y -lt $our.Height; $y++) {
    for ($x = 0; $x -lt $our.Width; $x++) {
        $px = $our.GetPixel($x, $y)
        if ($px.G -gt 150 -and $px.B -gt 160 -and $px.R -lt 120) {
            if ($x -lt $btnOurMinX) { $btnOurMinX = $x }
            if ($x -gt $btnOurMaxX) { $btnOurMaxX = $x }
            if ($y -lt $btnOurMinY) { $btnOurMinY = $y }
            if ($y -gt $btnOurMaxY) { $btnOurMaxY = $y }
        }
    }
}
Write-Output "Our Button in screenshot: X=$btnOurMinX to $btnOurMaxX (W=$($btnOurMaxX - $btnOurMinX)), Y=$btnOurMinY to $btnOurMaxY (H=$($btnOurMaxY - $btnOurMinY))"

$ref.Dispose()
$our.Dispose()
