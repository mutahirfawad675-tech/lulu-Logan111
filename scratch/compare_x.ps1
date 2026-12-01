Add-Type -AssemblyName System.Drawing
$ref = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\reference_crop.png')
$our = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\our_rendered_crop.png')

function GetXStats($bmp, $y) {
    $min = $bmp.Width
    $max = -1
    for ($x = 0; $x -lt $bmp.Width; $x++) {
        if ($bmp.GetPixel($x, $y).R -lt 150) {
            if ($x -lt $min) { $min = $x }
            if ($x -gt $max) { $max = $x }
        }
    }
    return "min=$min, max=$max, width=$(($max - $min) + 1)"
}

Write-Output "Ref Text 1 (y=18): $(GetXStats $ref 18)"
Write-Output "Ref Text 2 (y=52): $(GetXStats $ref 52)"
Write-Output "Ref Line (y=96): $(GetXStats $ref 96)"

Write-Output "Our Text 1 (y=62): $(GetXStats $our 62)"
Write-Output "Our Text 2 (y=90): $(GetXStats $our 90)"
Write-Output "Our Line (y=133): $(GetXStats $our 133)"

$ref.Dispose()
$our.Dispose()
