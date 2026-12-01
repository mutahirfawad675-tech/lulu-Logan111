Add-Type -AssemblyName System.Drawing
$shotPath = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\73693983-0206-4b61-8e51-07db32e55091\browser_sandbox\screenshots\step_882_shot_1_vercel-selling-footer-live1-top-1440x900.png'
$bmp = New-Object System.Drawing.Bitmap($shotPath)

for ($y = 0; $y -lt $bmp.Height; $y += 10) {
    $dark = 0
    for ($x = 0; $x -lt $bmp.Width; $x += 5) {
        $c = $bmp.GetPixel($x, $y)
        if ($c.R -lt 150) { $dark++ }
    }
    if ($dark -gt 20) {
        Write-Output "y=$y has $dark dark samples"
    }
}
$bmp.Dispose()
