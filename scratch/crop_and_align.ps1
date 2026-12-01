Add-Type -AssemblyName System.Drawing

$ref = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795809086861_547e169b.png')
$our = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\homepage_footer_upper_vercel_1440.png')

Write-Output "Ref width: $($ref.Width), height: $($ref.Height)"
Write-Output "Our width: $($our.Width), height: $($our.Height)"

# Let's save a crop of Our around the footer so we can see it clearly
# Where does Lulu Logan Group start in Our?
$ourLuluY = 0
for ($y = 0; $y -lt $our.Height; $y++) {
    for ($x = 40; $x -lt 200; $x++) {
        $c = $our.GetPixel($x, $y)
        if ($c.R -lt 50 -and $c.G -lt 50 -and $c.B -lt 50) {
            $ourLuluY = $y
            break
        }
    }
    if ($ourLuluY -gt 0) { break }
}

Write-Output "Our Lulu Logan Group top Y: $ourLuluY"

# In ref, Lulu Logan Group top Y: 33
# If we crop Our from (ourLuluY - 33) downwards:
$cropStartY = [Math]::Max(0, $ourLuluY - 33)
$cropH = [Math]::Min($ref.Height, $our.Height - $cropStartY)

$rect = New-Object System.Drawing.Rectangle(0, $cropStartY, [Math]::Min($our.Width, 1024), $cropH)
$croppedOur = $our.Clone($rect, $our.PixelFormat)
$croppedOur.Save('C:\Users\SHEIKH FAWAD\.gemini\antigravity\scratch\just1realestate\scratch\our_aligned_to_ref.png', [System.Drawing.Imaging.ImageFormat]::Png)

Write-Output "Saved our_aligned_to_ref.png (startY=$cropStartY, H=$cropH)"

$ref.Dispose()
$our.Dispose()
$croppedOur.Dispose()
