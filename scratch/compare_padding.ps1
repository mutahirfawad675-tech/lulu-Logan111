Add-Type -AssemblyName System.Drawing

$pRef = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795809086861_547e169b.png'
$pOurVercel = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\homepage_footer_upper_vercel_1440.png'

$bRef = New-Object System.Drawing.Bitmap($pRef)
$bOur = New-Object System.Drawing.Bitmap($pOurVercel)

Write-Output "bRef size: $($bRef.Width) x $($bRef.Height)"
Write-Output "bOur size: $($bOur.Width) x $($bOur.Height)"

# In our Vercel screenshot, let's find the top of #global-footer (where the background becomes pure white #ffffff)
# The section above (#work-with-us) is an image with dark pixels.
$footerY = 0
for ($y = 0; $y -lt $bOur.Height; $y++) {
    $c = $bOur.GetPixel(100, $y)
    # Check if this entire row is pure white:
    $isWhite = $true
    for ($x = 10; $x -lt $bOur.Width; $x += 50) {
        $px = $bOur.GetPixel($x, $y)
        if ($px.R -lt 254 -or $px.G -lt 254 -or $px.B -lt 254) {
            $isWhite = $false
            break
        }
    }
    if ($isWhite) {
        $footerY = $y
        break
    }
}
Write-Output "In Our Vercel shot, pure white footer starts at Y = $footerY"

# Let's find Lulu Logan Group in our Vercel shot:
$ourLuluY = 0
for ($y = $footerY; $y -lt $bOur.Height; $y++) {
    for ($x = 40; $x -lt 200; $x++) {
        $c = $bOur.GetPixel($x, $y)
        if ($c.R -lt 50 -and $c.G -lt 50 -and $c.B -lt 50) {
            $ourLuluY = $y
            break
        }
    }
    if ($ourLuluY -gt 0) { break }
}
Write-Output "In Our Vercel shot, 'Lulu Logan Group' text top = $ourLuluY (Padding from footer top: $($ourLuluY - $footerY))"

# Now in Ref:
# Is Ref starting directly at the top of the footer?
# In Ref: Y=0 to Y=33 is white space. Y=33 is Lulu Logan Group.
Write-Output "In Ref, white space before 'Lulu Logan Group' is: 33px in 1024 scale -> $([math]::Round(33 * 1.40625, 1))px in 1440 scale!"

$bRef.Dispose()
$bOur.Dispose()
