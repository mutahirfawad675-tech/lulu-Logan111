Add-Type -AssemblyName System.Drawing

$our = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\homepage_footer_upper_vercel_1440.png')

# Find where "Lulu" is in our screenshot:
# In our screenshot, Lulu Logan Group start was around (36, 31)
for ($y = 28; $y -le 52; $y++) {
    $line = ""
    for ($x = 35; $x -le 85; $x++) {
        $c = $our.GetPixel($x, $y)
        if ($c.R -lt 100) {
            $line += "#"
        } elseif ($c.R -lt 200) {
            $line += "+"
        } else {
            $line += " "
        }
    }
    Write-Output $line
}

$our.Dispose()
