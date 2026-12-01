Add-Type -AssemblyName System.Drawing
$imgPath = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795716259510_42e5c505.png'
$bmp = New-Object System.Drawing.Bitmap($imgPath)

# Let's save a clean crop of the text and line
# x: 50 to 400, y: 60 to 170
$cropRect = New-Object System.Drawing.Rectangle(50, 60, 350, 110)
$cropped = $bmp.Clone($cropRect, $bmp.PixelFormat)
$cropped.Save('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\reference_crop.png', [System.Drawing.Imaging.ImageFormat]::Png)
$cropped.Dispose()
$bmp.Dispose()
Write-Output "Saved reference_crop.png"
