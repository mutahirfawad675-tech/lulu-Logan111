Add-Type -AssemblyName System.Drawing

$our = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\homepage_footer_as_shown_in_image_local.png')

# Print pixel colors in a vertical column X=600 from Y=80 to Y=150:
for ($y = 80; $y -lt 160; $y++) {
    $c = $our.GetPixel(600, $y)
    if ($c.R -lt 250 -or $c.G -lt 250 -or $c.B -lt 250) {
        Write-Output "Y=$y : R=$($c.R), G=$($c.G), B=$($c.B)"
    }
}

$our.Dispose()
