Add-Type -AssemblyName System.Drawing
$imgPath = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\selling_vercel_footer_1440.png'
$bmp = New-Object System.Drawing.Bitmap($imgPath)

# Let's crop around x=720, y=100 to 400
Write-Output "Bmp size: $($bmp.Width) x $($bmp.Height)"

# Let's find "SIGN UP FOR EXCLUSIVE NEWS" around x=720
for ($y = 100; $y -lt 400; $y++) {
    $c = $bmp.GetPixel(725, $y)
    # Check if dark
}
$bmp.Dispose()
