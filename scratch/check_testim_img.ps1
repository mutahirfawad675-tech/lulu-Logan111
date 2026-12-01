Add-Type -AssemblyName System.Drawing
$img1 = [System.Drawing.Image]::FromFile('C:\Users\SHEIKH FAWAD\.gemini\antigravity\scratch\just1realestate\images\testimonials-hero.jpg')
$img2 = [System.Drawing.Image]::FromFile('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795717889791_b056fddb.jpg')

Write-Output "testimonials-hero.jpg: $($img1.Width) x $($img1.Height)"
Write-Output "User uploaded media: $($img2.Width) x $($img2.Height)"

$img1.Dispose()
$img2.Dispose()
