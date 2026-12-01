Add-Type -AssemblyName System.Drawing
$shotPath = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\73693983-0206-4b61-8e51-07db32e55091\browser_sandbox\screenshots\step_882_shot_1_vercel-selling-footer-live1-top-1440x900.png'
$bmp = New-Object System.Drawing.Bitmap($shotPath)

$cropRect = New-Object System.Drawing.Rectangle(700, 150, 720, 200)
$cropped = $bmp.Clone($cropRect, $bmp.PixelFormat)
$cropped.Save('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\our_crop.png', [System.Drawing.Imaging.ImageFormat]::Png)

$cropped.Dispose()
$bmp.Dispose()
Write-Output "Saved our_crop.png"
