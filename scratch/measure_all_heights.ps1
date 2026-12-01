Add-Type -AssemblyName System.Drawing

$img1 = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795811569482_485f2565.png')
$img2 = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795811581272_4f66bc3e.png')

function Get-Height($bmp, $startX, $endX, $minY, $maxY, $name) {
    $min = 1000; $max = 0
    for ($y = $minY; $y -le $maxY; $y++) {
        $dark = 0
        for ($x = $startX; $x -le $endX; $x++) {
            $c = $bmp.GetPixel($x, $y)
            if ($c.R -lt 150 -or $c.G -lt 150 -or $c.B -lt 150) { $dark++ }
        }
        if ($dark -gt 4) {
            if ($y -lt $min) { $min = $y }
            if ($y -gt $max) { $max = $y }
        }
    }
    $h = $max - $min + 1
    $f1440 = 1440.0 / 1024.0
    Write-Host ("$name | Y: $min to $max (Height = $h px) | Scaled to 1440: $([math]::Round($h * $f1440, 1)) px")
}

Write-Host "=== UPPER FOOTER (img1: 1024x427) ==="
Get-Height $img1 40 240 30 55 "Lulu Logan Group"
Get-Height $img1 35 150 67 78 "EMAIL label"
Get-Height $img1 35 250 84 94 "OFFICE@... value"
Get-Height $img1 35 150 109 119 "PHONE NUMBER label"
Get-Height $img1 35 150 126 136 "(669) 222-0704 value"
Get-Height $img1 35 150 151 161 "ADDRESS label"
Get-Height $img1 35 250 170 180 "2181 N TRACY BLVD #275"
Get-Height $img1 35 250 189 199 "TRACY, CA 95376"

Get-Height $img1 500 750 70 81 "SIGN UP FOR EXCLUSIVE NEWS"
Get-Height $img1 500 650 97 107 "EMAIL ADDRESS label"
Get-Height $img1 530 980 153 164 "Consent Line 1"
Get-Height $img1 530 650 326 342 "SUBSCRIBE button text"
Get-Height $img1 35 600 406 416 "Disclaimer text"

Write-Host ""
Write-Host "=== LOWER FOOTER (img2: 1024x334) ==="
Get-Height $img2 35 250 74 85 "Broker line 1: Just 1 Real Estate"
Get-Height $img2 35 250 93 104 "Broker line 2: Lulu Logan | DRE..."
Get-Height $img2 35 250 113 124 "Broker line 3: Broker: Grobecker..."
Get-Height $img2 35 450 193 204 "Design by Luxury Presence"
Get-Height $img2 600 750 193 204 "Copyright © 2026"
Get-Height $img2 850 950 193 204 "Sitemap"
Get-Height $img2 440 600 313 323 "Your Privacy Choices"

$img1.Dispose()
$img2.Dispose()
