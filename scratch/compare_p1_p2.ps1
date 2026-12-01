Add-Type -AssemblyName System.Drawing

$p1 = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795807843280_8ef0a229.png'
$p2 = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795809086861_547e169b.png'

$b1 = New-Object System.Drawing.Bitmap($p1)
$b2 = New-Object System.Drawing.Bitmap($p2)

Write-Output "b1: $($b1.Width) x $($b1.Height)"
Write-Output "b2: $($b2.Width) x $($b2.Height)"

# Compare top 427 rows:
$diff = 0
for ($y = 0; $y -lt 427; $y++) {
    for ($x = 0; $x -lt 1024; $x++) {
        if ($b1.GetPixel($x, $y).ToArgb() -ne $b2.GetPixel($x, $y).ToArgb()) {
            $diff++
        }
    }
}
Write-Output "Different pixels in top 427 rows: $diff"

$b1.Dispose()
$b2.Dispose()
