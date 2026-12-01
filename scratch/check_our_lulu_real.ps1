Add-Type -AssemblyName System.Drawing

$our1 = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\homepage_footer_upper_match_vercel.png')

# In step 1759, the subagent report said:
# "#global-footer y: 100.20 -> .footer-brand-title y: 160.20"
# Let's inspect rows around Y=160 in our1:
for ($y = 150; $y -lt 185; $y++) {
    $dark = 0
    for ($x = 40; $x -lt 240; $x++) {
        $c = $our1.GetPixel($x, $y)
        if ($c.R -lt 100) { $dark++ }
    }
    if ($dark -gt 5) {
        Write-Output ("Y=" + $y + " dark: " + $dark)
    }
}

$our1.Dispose()
