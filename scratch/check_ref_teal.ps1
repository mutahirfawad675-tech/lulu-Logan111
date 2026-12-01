Add-Type -AssemblyName System.Drawing

$ref = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795809086861_547e169b.png')

# Check bottom-left of Ref (X: 0 to 200, Y: 300 to 427):
$hasTealBottomLeft = $false
for ($y = 300; $y -lt $ref.Height; $y++) {
    for ($x = 0; $x -lt 200; $x++) {
        $c = $ref.GetPixel($x, $y)
        if ($c.G -gt 150 -and $c.B -gt 160 -and $c.R -lt 100) {
            $hasTealBottomLeft = $true
            Write-Output "Found teal at ($x, $y): $($c.R),$($c.G),$($c.B)"
            break
        }
    }
    if ($hasTealBottomLeft) { break }
}
Write-Output "Ref has teal in bottom-left: $hasTealBottomLeft"

# Check anywhere else in Ref for teal:
# Only the SUBSCRIBE button!
for ($y = 0; $y -lt $ref.Height; $y++) {
    for ($x = 0; $x -lt $ref.Width; $x++) {
        $c = $ref.GetPixel($x, $y)
        if ($c.G -gt 150 -and $c.B -gt 160 -and $c.R -lt 100) {
            if ($x -lt 500 -or $x -gt 660 -or $y -lt 300 -or $y -gt 360) {
                Write-Output "Found teal outside subscribe button at ($x, $y)!"
            }
        }
    }
}

$ref.Dispose()
