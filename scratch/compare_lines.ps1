Add-Type -AssemblyName System.Drawing
$ref = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795715156346_1d288a58.png')
$live = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\selling_vercel_footer_1440.png')

function AnalyzeLine($bmp, $name) {
    Write-Output "=== $name ==="
    for ($y = 100; $y -lt 250; $y++) {
        $minX = $bmp.Width
        $maxX = -1
        $count = 0
        for ($x = 400; $x -lt $bmp.Width; $x++) {
            $c = $bmp.GetPixel($x, $y)
            if ($c.R -lt 50 -and $c.G -lt 50 -and $c.B -lt 50) {
                $count++
                if ($x -lt $minX) { $minX = $x }
                if ($x -gt $maxX) { $maxX = $x }
            }
        }
        if ($count -gt 200) {
            Write-Output "y=$y count=$count minX=$minX maxX=$maxX width=$(($maxX - $minX) + 1)"
        }
    }
}

AnalyzeLine $ref "Reference (1024x389)"
AnalyzeLine $live "Live Vercel (1024x640)"

$ref.Dispose()
$live.Dispose()
