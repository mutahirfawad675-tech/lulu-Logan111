Add-Type -AssemblyName System.Drawing
$refPath = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795809086861_547e169b.png'
$bmp = New-Object System.Drawing.Bitmap($refPath)
Write-Output "Size: $($bmp.Width) x $($bmp.Height)"
Write-Output "Resolution: $($bmp.HorizontalResolution) x $($bmp.VerticalResolution)"

# Let's inspect some bounding boxes:
# Where is the button, where is the text, where are the lines
$bmp.Dispose()
