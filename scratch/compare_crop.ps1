Add-Type -AssemblyName System.Drawing
$img1 = [System.Drawing.Image]::FromFile('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795715156346_1d288a58.png')
$img2 = [System.Drawing.Image]::FromFile('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795716259510_42e5c505.png')
Write-Output "Img1 (full): $($img1.Width) x $($img1.Height)"
Write-Output "Img2 (crop): $($img2.Width) x $($img2.Height)"
$img1.Dispose()
$img2.Dispose()
