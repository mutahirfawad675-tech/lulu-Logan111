Add-Type -AssemblyName System.Drawing
$bmp = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795716259510_42e5c505.png')

$minVal = 255
for ($y = 108; $y -le 116; $y++) {
    for ($x = 61; $x -le 186; $x++) {
        $c = $bmp.GetPixel($x, $y)
        if ($c.R -lt $minVal) { $minVal = $c.R }
    }
}
Write-Output "Min R in EMAIL ADDRESS: $minVal"
$bmp.Dispose()
