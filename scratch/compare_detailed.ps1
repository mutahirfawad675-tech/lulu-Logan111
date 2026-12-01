Add-Type -AssemblyName System.Drawing
$ref = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\reference_crop.png')
$our = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\our_rendered_crop.png')

Write-Output "=== REFERENCE CROP ==="
Write-Output "Size: $($ref.Width) x $($ref.Height)"
for ($y = 0; $y -lt $ref.Height; $y++) {
    $dark = 0
    for ($x = 0; $x -lt $ref.Width; $x++) {
        if ($ref.GetPixel($x, $y).R -lt 150) { $dark++ }
    }
    if ($dark -gt 5) {
        Write-Output "Ref y=$y has $dark dark pixels"
    }
}

Write-Output "=== OUR CROP ==="
Write-Output "Size: $($our.Width) x $($our.Height)"
for ($y = 0; $y -lt $our.Height; $y++) {
    $dark = 0
    for ($x = 0; $x -lt $our.Width; $x++) {
        if ($our.GetPixel($x, $y).R -lt 150) { $dark++ }
    }
    if ($dark -gt 5) {
        Write-Output "Our y=$y has $dark dark pixels"
    }
}

$ref.Dispose()
$our.Dispose()
