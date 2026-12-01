Add-Type -AssemblyName System.Drawing
$bmp = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795715156346_1d288a58.png')

# Search around x=512 for text above y=125
for ($y = 40; $y -lt 125; $y++) {
    $dark = 0
    for ($x = 512; $x -lt 700; $x++) {
        if ($bmp.GetPixel($x, $y).R -lt 150) { $dark++ }
    }
    if ($dark -gt 5) {
        Write-Output "y=$y has $dark dark pixels"
    }
}
$bmp.Dispose()
