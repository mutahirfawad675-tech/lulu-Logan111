Add-Type -AssemblyName System.Drawing

function Compare-Imgs($p1, $p2) {
    $b1 = New-Object System.Drawing.Bitmap($p1)
    $b2 = New-Object System.Drawing.Bitmap($p2)
    Write-Output "Img1: $($b1.Width) x $($b1.Height)"
    Write-Output "Img2: $($b2.Width) x $($b2.Height)"
    
    # Check if dimensions match
    if ($b1.Width -eq $b2.Width -and $b1.Height -eq $b2.Height) {
        $diffCount = 0
        for ($y=0; $y -lt $b1.Height; $y++) {
            for ($x=0; $x -lt $b1.Width; $x++) {
                $c1 = $b1.GetPixel($x, $y)
                $c2 = $b2.GetPixel($x, $y)
                if ($c1.ToArgb() -ne $c2.ToArgb()) {
                    $diffCount++
                }
            }
        }
        Write-Output "Different pixels: $diffCount / $($b1.Width * $b1.Height)"
    }
    $b1.Dispose()
    $b2.Dispose()
}

$p1 = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795807843280_8ef0a229.png'
$p2 = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795809086861_547e169b.png'

Compare-Imgs $p1 $p2
