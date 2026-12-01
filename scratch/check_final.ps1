Add-Type -AssemblyName System.Drawing
$shotPath = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\browser_evidence\73693983-0206-4b61-8e51-07db32e55091\final_step_882.png'
$bmp = New-Object System.Drawing.Bitmap($shotPath)
Write-Output "final_step_882 Size: $($bmp.Width) x $($bmp.Height)"
$bmp.Dispose()
