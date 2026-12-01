Add-Type -AssemblyName System.Drawing
$imgPath = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795716259510_42e5c505.png'
$bmp = New-Object System.Drawing.Bitmap($imgPath)

Write-Output "Line at y=156:"
$linePixels = @()
for ($x = 0; $x -lt $bmp.Width; $x++) {
    $c = $bmp.GetPixel($x, 156)
    if ($c.R -lt 200) {
        $linePixels += "$(${x})_R$($c.R)"
    }
}
Write-Output "Total dark pixels on y=156: $($linePixels.Count)"
Write-Output "First 5: $($linePixels[0..4] -join '; ')"
Write-Output "Last 5: $($linePixels[-5..-1] -join '; ')"

for ($testY = 154; $testY -le 158; $testY++) {
    $count = 0
    for ($x = 0; $x -lt $bmp.Width; $x++) {
        if ($bmp.GetPixel($x, $testY).R -lt 200) { $count++ }
    }
    Write-Output "y=$testY count: $count"
}
$bmp.Dispose()
