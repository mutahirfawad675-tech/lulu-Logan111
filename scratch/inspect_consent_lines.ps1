Add-Type -AssemblyName System.Drawing

$ref = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795809086861_547e169b.png')
$our = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\homepage_footer_upper_vercel_1440.png')

Write-Output "Ref size: $($ref.Width) x $($ref.Height)"
Write-Output "Our size: $($our.Width) x $($our.Height)"

$refLuluX = 0; $refLuluY = 0
for ($x = 0; $x -lt 200; $x++) {
    for ($y = 0; $y -lt 60; $y++) {
        if ($ref.GetPixel($x, $y).R -lt 50) {
            $refLuluX = $x; $refLuluY = $y
            break
        }
    }
    if ($refLuluX -gt 0) { break }
}
Write-Output "Ref Lulu Logan Group start: ($refLuluX, $refLuluY)"

$ourLuluX = 0; $ourLuluY = 0
for ($x = 0; $x -lt 200; $x++) {
    for ($y = 0; $y -lt 150; $y++) {
        if ($our.GetPixel($x, $y).R -lt 50) {
            $ourLuluX = $x; $ourLuluY = $y
            break
        }
    }
    if ($ourLuluX -gt 0) { break }
}
Write-Output "Our Lulu Logan Group start: ($ourLuluX, $ourLuluY)"

Write-Output "=== Ref Consent Lines ==="
$inLine = $false
$lineY = 0
for ($y = 145; $y -lt 300; $y++) {
    $dark = 0
    $minX = 1000; $maxX = 0
    for ($x = 530; $x -lt 990; $x++) {
        if ($ref.GetPixel($x, $y).R -lt 120) {
            $dark++
            if ($x -lt $minX) { $minX = $x }
            if ($x -gt $maxX) { $maxX = $x }
        }
    }
    if ($dark -gt 20) {
        if (-not $inLine) {
            $inLine = $true
            Write-Output "Ref text line around Y=$y : X=$minX to $maxX, width=$($maxX - $minX)"
        }
    } else {
        $inLine = $false
    }
}

$ref.Dispose()
$our.Dispose()
