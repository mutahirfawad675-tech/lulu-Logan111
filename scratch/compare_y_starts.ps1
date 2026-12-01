Add-Type -AssemblyName System.Drawing
$ref = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795715156346_1d288a58.png')
$live = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\selling_vercel_footer_1440.png')

for ($y = 0; $y -lt 100; $y++) {
    $refDark = 0
    $liveDark = 0
    for ($x = 30; $x -lt 250; $x++) {
        if ($ref.GetPixel($x, $y).R -lt 150) { $refDark++ }
        if ($live.GetPixel($x, $y).R -lt 150) { $liveDark++ }
    }
    if ($refDark -gt 10 -or $liveDark -gt 10) {
        Write-Output "y=${y}: RefDark=$refDark, LiveDark=$liveDark"
    }
}
$ref.Dispose()
$live.Dispose()
