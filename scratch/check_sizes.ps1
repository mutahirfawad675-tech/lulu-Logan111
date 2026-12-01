Add-Type -AssemblyName System.Drawing
$shotPath = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\73693983-0206-4b61-8e51-07db32e55091\browser_sandbox\screenshots\step_1707_shot_1_homepage_footer_upper_vercel_1440.png'
$bmp = New-Object System.Drawing.Bitmap($shotPath)
Write-Output "Step 1707 Shot: $($bmp.Width) x $($bmp.Height)"
$bmp.Dispose()

$refPath = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795809086861_547e169b.png'
$bmpRef = New-Object System.Drawing.Bitmap($refPath)
Write-Output "Uploaded Ref: $($bmpRef.Width) x $($bmpRef.Height)"
$bmpRef.Dispose()
