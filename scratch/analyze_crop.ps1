Add-Type -AssemblyName System.Drawing
$imgPath = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795716259510_42e5c505.png'
$bmp = New-Object System.Drawing.Bitmap($imgPath)
Write-Output "Image Dimensions: $($bmp.Width) x $($bmp.Height)"

$nonWhiteRows = @()
for ($y = 0; $y -lt $bmp.Height; $y++) {
    $hasDark = $false
    for ($x = 0; $x -lt $bmp.Width; $x++) {
        $c = $bmp.GetPixel($x, $y)
        if ($c.R -lt 200 -or $c.G -lt 200 -or $c.B -lt 200) {
            $hasDark = $true
            break
        }
    }
    if ($hasDark) {
        $nonWhiteRows += $y
    }
}

Write-Output "Non-white rows count: $($nonWhiteRows.Count)"
# Find contiguous blocks
$blocks = @()
$currentStart = -1
$prev = -1
foreach ($r in $nonWhiteRows) {
    if ($currentStart -eq -1) {
        $currentStart = $r
        $prev = $r
    } elseif ($r -eq $prev + 1) {
        $prev = $r
    } else {
        $blocks += "$currentStart to $prev (height $(($prev - $currentStart) + 1))"
        $currentStart = $r
        $prev = $r
    }
}
if ($currentStart -ne -1) {
    $blocks += "$currentStart to $prev (height $(($prev - $currentStart) + 1))"
}

foreach ($b in $blocks) {
    Write-Output "Block: $b"
}
$bmp.Dispose()
