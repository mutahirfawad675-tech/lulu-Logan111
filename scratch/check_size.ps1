Add-Type -AssemblyName System.Drawing
$shotPath = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\73693983-0206-4b61-8e51-07db32e55091\browser_sandbox\screenshots\step_882_shot_1_vercel-selling-footer-live1-top-1440x900.png'
$bmp = New-Object System.Drawing.Bitmap($shotPath)
Write-Output "Size: $($bmp.Width) x $($bmp.Height)"
$bmp.Dispose()
