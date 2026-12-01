Add-Type -AssemblyName System.Drawing
$img1 = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\scratch\just1realestate\images\testimonials-hero.jpg')
$img2 = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795717889791_b056fddb.jpg')

# Sample middle pixel
$c1 = $img1.GetPixel([int]($img1.Width/2), [int]($img1.Height/2))
$c2 = $img2.GetPixel([int]($img2.Width/2), [int]($img2.Height/2))

Write-Output "img1 center pixel: R=$($c1.R), G=$($c1.G), B=$($c1.B)"
Write-Output "img2 center pixel: R=$($c2.R), G=$($c2.G), B=$($c2.B)"

$img1.Dispose()
$img2.Dispose()
