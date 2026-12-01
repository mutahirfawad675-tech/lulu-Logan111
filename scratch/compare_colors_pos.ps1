Add-Type -AssemblyName System.Drawing

$p1 = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795807843280_8ef0a229.png'
$p2 = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795809086861_547e169b.png'

$b1 = New-Object System.Drawing.Bitmap($p1)
$b2 = New-Object System.Drawing.Bitmap($p2)

# Check button color in b1 vs b2:
Write-Output "b1 pixel at (550, 335): $($b1.GetPixel(550, 335).R), $($b1.GetPixel(550, 335).G), $($b1.GetPixel(550, 335).B)"
Write-Output "b2 pixel at (550, 335): $($b2.GetPixel(550, 335).R), $($b2.GetPixel(550, 335).G), $($b2.GetPixel(550, 335).B)"

# Check background color in b1 vs b2:
Write-Output "b1 pixel at (10, 10): $($b1.GetPixel(10, 10).R), $($b1.GetPixel(10, 10).G), $($b1.GetPixel(10, 10).B)"
Write-Output "b2 pixel at (10, 10): $($b2.GetPixel(10, 10).R), $($b2.GetPixel(10, 10).G), $($b2.GetPixel(10, 10).B)"

# Check text color of Lulu Logan Group in b1 vs b2:
Write-Output "b1 pixel at (45, 45): $($b1.GetPixel(45, 45).R), $($b1.GetPixel(45, 45).G), $($b1.GetPixel(45, 45).B)"
Write-Output "b2 pixel at (45, 45): $($b2.GetPixel(45, 45).R), $($b2.GetPixel(45, 45).G), $($b2.GetPixel(45, 45).B)"

# Check where "Lulu Logan Group" is in b1 vs b2:
function Find-Text-Start($bmp) {
    for ($y=0; $y -lt $bmp.Height; $y++) {
        for ($x=0; $x -lt 200; $x++) {
            $c = $bmp.GetPixel($x, $y)
            if ($c.R -lt 100 -and $c.G -lt 100 -and $c.B -lt 100) {
                return @{ x = $x; y = $y }
            }
        }
    }
    return $null
}

$s1 = Find-Text-Start $b1
$s2 = Find-Text-Start $b2
Write-Output "b1 text start: X=$($s1.x), Y=$($s1.y)"
Write-Output "b2 text start: X=$($s2.x), Y=$($s2.y)"

$b1.Dispose()
$b2.Dispose()
