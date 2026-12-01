Add-Type -AssemblyName System.Drawing
$bmp = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\updated_line_crop.png')

for ($y = 50; $y -lt 85; $y++) {
    $dark = 0
    for ($x = 0; $x -lt $bmp.Width; $x++) {
        if ($bmp.GetPixel($x, $y).R -lt 150) { $dark++ }
    }
    if ($dark -gt 50) {
        Write-Output "Crop row y=$y has $dark dark pixels"
    }
}
$bmp.Dispose()
