Add-Type -AssemblyName System.Drawing
$ref = [System.Drawing.Image]::FromFile('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795715156346_1d288a58.png')
$live = [System.Drawing.Image]::FromFile('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\selling_vercel_footer_1440.png')

Write-Output "Ref image dimensions: $($ref.Width) x $($ref.Height)"
Write-Output "Live image dimensions: $($live.Width) x $($live.Height)"

$ref.Dispose()
$live.Dispose()
