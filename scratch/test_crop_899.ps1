Add-Type -AssemblyName System.Drawing
$shot = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\browser_evidence\73693983-0206-4b61-8e51-07db32e55091\final_step_899.png')
Write-Output "Shot size: $($shot.Width) x $($shot.Height)"

# Crop around x=500 to 950, y=80 to 200
$crop = $shot.Clone((New-Object System.Drawing.Rectangle(500, 80, 450, 100)), $shot.PixelFormat)
$crop.Save('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\updated_line_crop.png', [System.Drawing.Imaging.ImageFormat]::Png)
$crop.Dispose()
$shot.Dispose()
Write-Output "Saved updated_line_crop.png"
