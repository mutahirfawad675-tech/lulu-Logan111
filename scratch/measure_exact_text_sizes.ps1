Add-Type -AssemblyName System.Drawing

$img1 = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795811569482_485f2565.png')
$img2 = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795811581272_4f66bc3e.png')

function Measure-Text-Height($bmp, $startX, $endX, $minY, $maxY, $name) {
    $firstY = -1; $lastY = -1
    for ($y = $minY; $y -le $maxY; $y++) {
        $count = 0
        for ($x = $startX; $x -le $endX; $x++) {
            $c = $bmp.GetPixel($x, $y)
            if ($c.R -lt 150 -or $c.G -lt 150 -or $c.B -lt 150) {
                $count++
            }
        }
        if ($count -ge 2) {
            if ($firstY -eq -1) { $firstY = $y }
            $lastY = $y
        }
    }
    $h = $lastY - $firstY + 1
    # Scale from 1024 to 1440:
    $scale1440 = 1440.0 / 1024.0
    $scaledH = [math]::Round($h * $scale1440, 1)
    # Typically font-size in CSS is ~1.3 to 1.4 x cap-height
    Write-Output ($name + ": Glyph Pixel Height in Image = " + $h + "px | at 1440px viewport = " + $scaledH + "px")
    return @{ rawH = $h; scaledH = $scaledH; top = $firstY; bottom = $lastY }
}

Write-Output "=== IMAGE 1: UPPER FOOTER ==="
$m1 = Measure-Text-Height $img1 35 250 25 55 "Lulu Logan Group"
$m2 = Measure-Text-Height $img1 35 150 65 78 "EMAIL Label"
$m3 = Measure-Text-Height $img1 35 250 82 95 "OFFICE@... Value"
$m4 = Measure-Text-Height $img1 35 150 105 120 "PHONE NUMBER Label"
$m5 = Measure-Text-Height $img1 35 150 125 137 "(669) 222-0704 Value"
$m6 = Measure-Text-Height $img1 35 150 148 162 "ADDRESS Label"
$m7 = Measure-Text-Height $img1 35 250 168 181 "2181 N TRACY BLVD #275"
$m8 = Measure-Text-Height $img1 35 250 187 200 "TRACY, CA 95376"

$m9 = Measure-Text-Height $img1 500 750 68 82 "SIGN UP FOR EXCLUSIVE NEWS"
$m10 = Measure-Text-Height $img1 500 650 96 108 "EMAIL ADDRESS Label"
$m11 = Measure-Text-Height $img1 530 980 152 165 "Consent Line 1"
$m12 = Measure-Text-Height $img1 513 651 325 345 "SUBSCRIBE Button Text"
$m13 = Measure-Text-Height $img1 35 600 405 418 "Disclaimer Line"

Write-Output ""
Write-Output "=== IMAGE 2: LOWER FOOTER ==="
$m14 = Measure-Text-Height $img2 35 250 70 85 "Just 1 Real Estate"
$m15 = Measure-Text-Height $img2 35 250 90 105 "Lulu Logan | DRE #01452747"
$m16 = Measure-Text-Height $img2 35 250 110 125 "Broker: Grobecker Holland"
$m17 = Measure-Text-Height $img2 35 450 190 205 "Real Estate Website Design..."
$m18 = Measure-Text-Height $img2 600 950 190 205 "Copyright / Privacy / Sitemap"
$m19 = Measure-Text-Height $img2 440 600 310 325 "Your Privacy Choices"

$img1.Dispose()
$img2.Dispose()
