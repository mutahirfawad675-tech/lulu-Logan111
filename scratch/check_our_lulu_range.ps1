Add-Type -AssemblyName System.Drawing

$our1 = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\homepage_footer_upper_match_vercel.png')

for ($y = 170; $y -lt 230; $y++) {
    $dark = 0
    for ($x = 35; $x -lt 240; $x++) {
        $c = $our1.GetPixel($x, $y)
        if ($c.R -lt 150) { $dark++ }
    }
    if ($dark -gt 5) {
        Write-Output ("Y=" + $y + " dark: " + $dark)
    }
}

$our1.Dispose()
