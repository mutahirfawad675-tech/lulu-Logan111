Add-Type -AssemblyName System.Drawing

$our1 = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\homepage_footer_upper_match_vercel.png')
$ref1 = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795811569482_485f2565.png')

Write-Output "Our Vercel Shot 1: $($our1.Width) x $($our1.Height)"
Write-Output "Ref Image 1: $($ref1.Width) x $($ref1.Height)"

# Function to get cap height of a specific text
function Get-Cap-Height($bmp, $startX, $endX, $minY, $maxY) {
    $min = 1000; $max = 0
    for ($y = $minY; $y -le $maxY; $y++) {
        $dark = 0
        for ($x = $startX; $x -le $endX; $x++) {
            $c = $bmp.GetPixel($x, $y)
            if ($c.R -lt 150 -or $c.G -lt 150 -or $c.B -lt 150) { $dark++ }
        }
        if ($dark -gt 4) {
            if ($y -lt $min) { $min = $y }
            if ($y -gt $max) { $max = $y }
        }
    }
    return ($max - $min + 1)
}

# Compare text heights between Our and Ref:
# In Ref:
$refLuluH = Get-Cap-Height $ref1 40 100 30 50
$refEmailLblH = Get-Cap-Height $ref1 35 100 67 78
$refEmailValH = Get-Cap-Height $ref1 35 250 84 94
$refSignUpH = Get-Cap-Height $ref1 500 750 70 81
$refEmailInpH = Get-Cap-Height $ref1 500 650 97 107
$refConsentH = Get-Cap-Height $ref1 530 980 153 164
$refSubBtnH = Get-Cap-Height $ref1 530 650 326 342
$refDiscH = Get-Cap-Height $ref1 35 600 406 416

# In Our:
# Find Lulu Logan Group in Our:
$ourLuluY = 0
for ($y = 20; $y -lt 300; $y++) {
    for ($x = 40; $x -lt 100; $x++) {
        if ($our1.GetPixel($x, $y).R -lt 100) { $ourLuluY = $y; break }
    }
    if ($ourLuluY -gt 0) { break }
}
$ourLuluH = Get-Cap-Height $our1 40 100 $ourLuluY ($ourLuluY + 30)

Write-Output "Ref 'Lulu' Cap Height: $refLuluH px | Our 'Lulu' Height: $ourLuluH px"
Write-Output "Ref 'EMAIL' Height: $refEmailLblH px"
Write-Output "Ref 'SIGN UP' Height: $refSignUpH px"
Write-Output "Ref 'EMAIL ADDRESS' Height: $refEmailInpH px"
Write-Output "Ref Consent Line Height: $refConsentH px"
Write-Output "Ref Subscribe Btn Text Height: $refSubBtnH px"
Write-Output "Ref Disclaimer Height: $refDiscH px"

$our1.Dispose()
$ref1.Dispose()
