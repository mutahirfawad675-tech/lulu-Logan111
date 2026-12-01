Add-Type -AssemblyName System.Drawing
$shotPath = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\73693983-0206-4b61-8e51-07db32e55091\browser_sandbox\screenshots\step_882_shot_1_vercel-selling-footer-live1-top-1440x900.png'
$bmp = New-Object System.Drawing.Bitmap($shotPath)
Write-Output "Bmp dimensions: $($bmp.Width) x $($bmp.Height)"

# In step 882 shot 1, let's find the black horizontal line
# Let's search across the right half of the image (x from 500 to 950)
$blackLines = @()
for ($y = 0; $y -lt $bmp.Height; $y++) {
    $blackPixelCount = 0
    for ($x = 500; $x -lt $bmp.Width; $x++) {
        $c = $bmp.GetPixel($x, $y)
        if ($c.R -lt 50 -and $c.G -lt 50 -and $c.B -lt 50) {
            $blackPixelCount++
        }
    }
    if ($blackPixelCount -gt 200) {
        $blackLines += "$y (count: $blackPixelCount)"
    }
}
Write-Output "Horizontal lines with > 200 black pixels:"
$blackLines | ForEach-Object { Write-Output $_ }
$bmp.Dispose()
