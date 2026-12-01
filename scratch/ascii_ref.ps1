Add-Type -AssemblyName System.Drawing
$bmp = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\reference_crop.png')

for ($y = 0; $y -lt 105; $y += 2) {
    $line = ""
    for ($x = 10; $x -lt 250; $x += 3) {
        $c = $bmp.GetPixel($x, $y)
        if ($c.R -lt 100) {
            $line += "#"
        } elseif ($c.R -lt 200) {
            $line += "."
        } else {
            $line += " "
        }
    }
    if ($line.Trim().Length -gt 0) {
        Write-Output ("{0,3}: {1}" -f $y, $line)
    }
}
$bmp.Dispose()
