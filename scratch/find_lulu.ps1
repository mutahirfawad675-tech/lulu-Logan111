Add-Type -AssemblyName System.Drawing

$our = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\homepage_footer_upper_vercel_1440.png')

# Search for the letter 'L' shape or where the text is:
for ($y = 0; $y -lt 300; $y += 10) {
    for ($x = 20; $x -lt 100; $x += 10) {
        $c = $our.GetPixel($x, $y)
        if ($c.R -lt 50) {
            Write-Output "Found dark pixel at ($x, $y): $($c.R),$($c.G),$($c.B)"
        }
    }
}

$our.Dispose()
