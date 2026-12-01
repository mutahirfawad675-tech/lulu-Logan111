Add-Type -AssemblyName System.Drawing

$p1 = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795807843280_8ef0a229.png'
$p2 = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795809086861_547e169b.png'

$b1 = New-Object System.Drawing.Bitmap($p1)
$b2 = New-Object System.Drawing.Bitmap($p2)

# Shift y by 38:
$diff = 0
$total = 0
for ($y = 0; $y -lt ($b1.Height - 38) -and $y -lt $b2.Height; $y++) {
    for ($x = 0; $x -lt $b2.Width; $x++) {
        $c1 = $b1.GetPixel($x, $y + 38)
        $c2 = $b2.GetPixel($x, $y)
        if ($c1.ToArgb() -ne $c2.ToArgb()) {
            $diff++
        }
        $total++
    }
}
Write-Output "Difference with 38px shift: $diff / $total"

$b1.Dispose()
$b2.Dispose()
