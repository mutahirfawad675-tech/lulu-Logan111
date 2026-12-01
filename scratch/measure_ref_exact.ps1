Add-Type -AssemblyName System.Drawing

$img = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795809086861_547e169b.png')
Write-Output "Image Dimensions: $($img.Width) x $($img.Height)"

# Function to find top and bottom Y of text in a horizontal strip
function Get-Text-Y-Range($startX, $endX, $minY, $maxY) {
    $firstY = -1; $lastY = -1
    for ($y = $minY; $y -le $maxY; $y++) {
        $count = 0
        for ($x = $startX; $x -le $endX; $x++) {
            $c = $img.GetPixel($x, $y)
            if ($c.R -lt 150 -or $c.G -lt 150 -or $c.B -lt 150) {
                $count++
            }
        }
        if ($count -ge 3) {
            if ($firstY -eq -1) { $firstY = $y }
            $lastY = $y
        }
    }
    return @{ top = $firstY; bottom = $lastY; height = ($lastY - $firstY + 1) }
}

# Left Column Elements
$lulu = Get-Text-Y-Range 35 250 20 60
$emailLbl = Get-Text-Y-Range 35 150 65 80
$emailVal = Get-Text-Y-Range 35 250 82 98
$phoneLbl = Get-Text-Y-Range 35 150 105 122
$phoneVal = Get-Text-Y-Range 35 150 125 140
$addrLbl = Get-Text-Y-Range 35 150 148 165
$addr1 = Get-Text-Y-Range 35 250 168 184
$addr2 = Get-Text-Y-Range 35 250 186 205

Write-Output "--- LEFT COLUMN (1024 scale) ---"
Write-Output "Lulu Logan Group: Y=$($lulu.top) to $($lulu.bottom) (H=$($lulu.height))"
Write-Output "Gap Lulu -> EMAIL: $($emailLbl.top - $lulu.bottom)"
Write-Output "EMAIL label: Y=$($emailLbl.top) to $($emailLbl.bottom)"
Write-Output "Gap EMAIL -> Val: $($emailVal.top - $emailLbl.bottom)"
Write-Output "EMAIL value: Y=$($emailVal.top) to $($emailVal.bottom)"
Write-Output "Gap Val -> PHONE: $($phoneLbl.top - $emailVal.bottom)"
Write-Output "PHONE label: Y=$($phoneLbl.top) to $($phoneLbl.bottom)"
Write-Output "Gap PHONE -> Val: $($phoneVal.top - $phoneLbl.bottom)"
Write-Output "PHONE value: Y=$($phoneVal.top) to $($phoneVal.bottom)"
Write-Output "Gap Val -> ADDRESS: $($addrLbl.top - $phoneVal.bottom)"
Write-Output "ADDRESS label: Y=$($addrLbl.top) to $($addrLbl.bottom)"
Write-Output "Gap ADDRESS -> Line1: $($addr1.top - $addrLbl.bottom)"
Write-Output "Address Line 1: Y=$($addr1.top) to $($addr1.bottom)"
Write-Output "Gap Line1 -> Line2: $($addr2.top - $addr1.bottom)"
Write-Output "Address Line 2: Y=$($addr2.top) to $($addr2.bottom)"

# Right Column Elements
$signUp = Get-Text-Y-Range 500 750 65 85
$emailInpLbl = Get-Text-Y-Range 500 650 95 112
# Underline:
$lineY = 134
# Consent text:
$consentStart = Get-Text-Y-Range 510 980 150 170
$consentEnd = Get-Text-Y-Range 510 980 270 290
# Subscribe button:
$btnTop = 316; $btnBottom = 353

Write-Output "--- RIGHT COLUMN (1024 scale) ---"
Write-Output "SIGN UP FOR EXCLUSIVE NEWS: Y=$($signUp.top) to $($signUp.bottom)"
Write-Output "Offset from Lulu ($($lulu.top)): $($signUp.top - $lulu.top)"
Write-Output "Gap SIGN UP -> EMAIL ADDRESS: $($emailInpLbl.top - $signUp.bottom)"
Write-Output "EMAIL ADDRESS: Y=$($emailInpLbl.top) to $($emailInpLbl.bottom)"
Write-Output "Gap EMAIL ADDRESS -> Line: $($lineY - $emailInpLbl.bottom)"
Write-Output "Gap Line -> Consent: $($consentStart.top - $lineY)"
Write-Output "Consent block: Y=$($consentStart.top) to $($consentEnd.bottom)"
Write-Output "Gap Consent -> Button: $($btnTop - $consentEnd.bottom)"
Write-Output "Button: Y=$btnTop to $btnBottom (H=$($btnBottom - $btnTop))"

# Disclaimer
$disc = Get-Text-Y-Range 35 600 400 425
Write-Output "--- DISCLAIMER (1024 scale) ---"
Write-Output "Disclaimer: Y=$($disc.top) to $($disc.bottom)"
Write-Output "Gap Button -> Disclaimer: $($disc.top - $btnBottom)"

# Now scale everything to 1440 scale (factor = 1440 / 1024 = 1.40625)
$f = 1440.0 / 1024.0
Write-Output "=== EQUIVALENT IN 1440px VIEWPORT (factor = $f) ==="
Write-Output "Top Padding to Lulu: $([math]::Round($lulu.top * $f, 1))px"
Write-Output "Gap Lulu -> EMAIL: $([math]::Round(($emailLbl.top - $lulu.bottom) * $f, 1))px"
Write-Output "Gap EMAIL -> Val: $([math]::Round(($emailVal.top - $emailLbl.bottom) * $f, 1))px"
Write-Output "Gap Val -> PHONE: $([math]::Round(($phoneLbl.top - $emailVal.bottom) * $f, 1))px"
Write-Output "Gap PHONE -> Val: $([math]::Round(($phoneVal.top - $phoneLbl.bottom) * $f, 1))px"
Write-Output "Gap Val -> ADDRESS: $([math]::Round(($addrLbl.top - $phoneVal.bottom) * $f, 1))px"
Write-Output "Gap ADDRESS -> Line1: $([math]::Round(($addr1.top - $addrLbl.bottom) * $f, 1))px"
Write-Output "Gap Line1 -> Line2: $([math]::Round(($addr2.top - $addr1.bottom) * $f, 1))px"

Write-Output "Top Padding to SIGN UP: $([math]::Round($signUp.top * $f, 1))px"
Write-Output "Right Column Offset below Lulu: $([math]::Round(($signUp.top - $lulu.top) * $f, 1))px"
Write-Output "Gap SIGN UP -> EMAIL ADDRESS: $([math]::Round(($emailInpLbl.top - $signUp.bottom) * $f, 1))px"
Write-Output "Gap EMAIL ADDRESS -> Line: $([math]::Round(($lineY - $emailInpLbl.bottom) * $f, 1))px"
Write-Output "Gap Line -> Consent: $([math]::Round(($consentStart.top - $lineY) * $f, 1))px"
Write-Output "Gap Consent -> Button: $([math]::Round(($btnTop - $consentEnd.bottom) * $f, 1))px"
Write-Output "Button Dimensions: $([math]::Round(138 * $f, 1))px x $([math]::Round(37 * $f, 1))px"
Write-Output "Gap Button -> Disclaimer: $([math]::Round(($disc.top - $btnBottom) * $f, 1))px"

$img.Dispose()
