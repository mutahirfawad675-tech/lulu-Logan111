Add-Type -AssemblyName System.Drawing

$ref = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795809086861_547e169b.png')

# In ref, where is the disclaimer?
# Disclaimer text was at Y: 408 to 416
# Let's check from Y=417 to 426 (bottom of image):
$darkPixels = 0
for ($y = 417; $y -lt $ref.Height; $y++) {
    for ($x = 0; $x -lt $ref.Width; $x++) {
        $c = $ref.GetPixel($x, $y)
        if ($c.R -lt 250 -or $c.G -lt 250 -or $c.B -lt 250) {
            $darkPixels++
        }
    }
}
Write-Output "Dark pixels below disclaimer (Y: 417 to 426): $darkPixels"

$ref.Dispose()
