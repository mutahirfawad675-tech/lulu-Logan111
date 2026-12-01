Add-Type -AssemblyName System.Drawing

$ourBmp = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\homepage_footer_upper_vercel_1440.png')
$refBmp = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795809086861_547e169b.png')

Write-Output "Our Vercel Shot: $($ourBmp.Width) x $($ourBmp.Height)"
Write-Output "Ref Shot: $($refBmp.Width) x $($refBmp.Height)"

# Let's inspect our Vercel shot:
# Where is Lulu Logan Group, where is EMAIL, PHONE, ADDRESS, SIGN UP, SUBSCRIBE, Disclaimer?
# In our Vercel shot:
$scale = 1440.0 / 1024.0
Write-Output "Scale factor from 1024 to 1440: $scale"

$ourBmp.Dispose()
$refBmp.Dispose()
