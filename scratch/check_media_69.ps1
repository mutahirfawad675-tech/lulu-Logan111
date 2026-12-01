Add-Type -AssemblyName System.Drawing
$shotPath = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795807866047_69db4174.png'
$bmp = New-Object System.Drawing.Bitmap($shotPath)
Write-Output "Size: $($bmp.Width) x $($bmp.Height)"
$bmp.Dispose()
