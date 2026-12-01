Add-Type -AssemblyName System.Drawing
$imgPath = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\our_input.png'
$bmp = New-Object System.Drawing.Bitmap($imgPath)
Write-Output "our_input size: $($bmp.Width) x $($bmp.Height)"

# Let's crop around x=500 to 850, y=50 to 180 (scaled down to 1024)
$cropRect = New-Object System.Drawing.Rectangle(500, 50, 450, 150)
$cropped = $bmp.Clone($cropRect, $bmp.PixelFormat)
$cropped.Save('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\our_rendered_crop.png', [System.Drawing.Imaging.ImageFormat]::Png)
$cropped.Dispose()
$bmp.Dispose()
Write-Output "Saved our_rendered_crop.png"
