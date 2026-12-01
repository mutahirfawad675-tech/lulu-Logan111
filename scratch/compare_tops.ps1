Add-Type -AssemblyName System.Drawing

$pRef = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795809086861_547e169b.png'
$pOur = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\73693983-0206-4b61-8e51-07db32e55091\browser_sandbox\screenshots\step_1697_shot_1_homepage_footer_local_1440.png'

$bRef = New-Object System.Drawing.Bitmap($pRef)
$bOur = New-Object System.Drawing.Bitmap($pOur)

Write-Output "bRef size: $($bRef.Width) x $($bRef.Height)"
Write-Output "bOur size: $($bOur.Width) x $($bOur.Height)"

# Let's crop our screenshot around the footer content and scale both to same width: 1024
# First let's find the top of 'Lulu Logan Group' in our screenshot:
$ourTop = -1
for ($y = 0; $y -lt $bOur.Height; $y++) {
    for ($x = 40; $x -lt 200; $x++) {
        $c = $bOur.GetPixel($x, $y)
        if ($c.R -lt 50 -and $c.G -lt 50 -and $c.B -lt 50) {
            $ourTop = $y
            break
        }
    }
    if ($ourTop -ge 0) { break }
}

# Top of 'Lulu Logan Group' in ref:
$refTop = -1
for ($y = 0; $y -lt $bRef.Height; $y++) {
    for ($x = 30; $x -lt 150; $x++) {
        $c = $bRef.GetPixel($x, $y)
        if ($c.R -lt 50 -and $c.G -lt 50 -and $c.B -lt 50) {
            $refTop = $y
            break
        }
    }
    if ($refTop -ge 0) { break }
}

Write-Output "Ref 'Lulu Logan Group' top Y: $refTop"
Write-Output "Our 'Lulu Logan Group' top Y: $ourTop"

$bRef.Dispose()
$bOur.Dispose()
