Add-Type -AssemblyName System.Drawing

$ref = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795809086861_547e169b.png')
$our = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\scratch\just1realestate\scratch\our_aligned_to_ref.png')

# Let's inspect differences section by section:
# 1. Lulu Logan Group:
# 2. EMAIL label & value
# 3. PHONE NUMBER label & value
# 4. ADDRESS label & lines
# 5. SIGN UP FOR EXCLUSIVE NEWS
# 6. EMAIL ADDRESS label & line
# 7. Consent checkbox & text
# 8. SUBSCRIBE button
# 9. Disclaimer text

Write-Output "--- 1. Lulu Logan Group ---"
# Ref:
for ($y = 30; $y -lt 60; $y++) {
    $c = $ref.GetPixel(45, $y)
    if ($c.R -lt 50) {
        Write-Output "Ref Lulu Group pixel at (45, $y): $($c.R),$($c.G),$($c.B)"
        break
    }
}
for ($y = 20; $y -lt 60; $y++) {
    $c = $our.GetPixel(45, $y)
    if ($c.R -lt 50) {
        Write-Output "Our Lulu Group pixel at (45, $y): $($c.R),$($c.G),$($c.B)"
        break
    }
}

# Check Right Column horizontal offset:
# In ref:
$refRightX = -1
for ($x = 450; $x -lt 600; $x++) {
    $c = $ref.GetPixel($x, 75)
    if ($c.R -lt 100) {
        $refRightX = $x
        break
    }
}
Write-Output "Ref 'SIGN UP FOR EXCLUSIVE NEWS' X: $refRightX"

# In our:
$ourRightX = -1
for ($y = 60; $y -lt 160; $y++) {
    for ($x = 450; $x -lt 700; $x++) {
        $c = $our.GetPixel($x, $y)
        if ($c.R -lt 100) {
            $ourRightX = $x
            break
        }
    }
    if ($ourRightX -ge 0) { break }
}
Write-Output "Our 'SIGN UP FOR EXCLUSIVE NEWS' X: $ourRightX, Y: $y"

# Check button:
# In ref:
$refBtnX = -1; $refBtnY = -1
for ($y = 300; $y -lt 360; $y++) {
    for ($x = 500; $x -lt 550; $x++) {
        $c = $ref.GetPixel($x, $y)
        if ($c.G -gt 150 -and $c.B -gt 150 -and $c.R -lt 120) {
            $refBtnX = $x; $refBtnY = $y
            break
        }
    }
    if ($refBtnX -ge 0) { break }
}
Write-Output "Ref button top-left: X: $refBtnX, Y: $refBtnY"

$ourBtnX = -1; $ourBtnY = -1
for ($y = 250; $y -lt 450; $y++) {
    for ($x = 450; $x -lt 700; $x++) {
        $c = $our.GetPixel($x, $y)
        if ($c.G -gt 150 -and $c.B -gt 150 -and $c.R -lt 120) {
            $ourBtnX = $x; $ourBtnY = $y
            break
        }
    }
    if ($ourBtnX -ge 0) { break }
}
Write-Output "Our button top-left: X: $ourBtnX, Y: $ourBtnY"

$ref.Dispose()
$our.Dispose()
