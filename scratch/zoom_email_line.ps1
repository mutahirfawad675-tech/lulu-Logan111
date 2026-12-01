Add-Type -AssemblyName System.Drawing

$img1 = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795810742292_bd90d760.png')

# Print ASCII of EMAIL ADDRESS and line:
# EMAIL ADDRESS is at Y: 95 to 105, X: 510 to 620
# Line is at Y: 134, X: 513 to 986
Write-Output "--- EMAIL ADDRESS LABEL & LINE IN REF ---"
for ($y = 95; $y -le 140; $y++) {
    $line = ""
    # Sample every 2 pixels
    for ($x = 510; $x -le 620; $x++) {
        $c = $img1.GetPixel($x, $y)
        if ($c.R -lt 100) { $line += "#" }
        elseif ($c.R -lt 200) { $line += "+" }
        else { $line += " " }
    }
    if ($line.Trim().Length -gt 0) {
        Write-Output ("Y=" + $y + ": " + $line.Substring(0, [math]::Min(50, $line.Length)))
    }
}

# Check thickness of the horizontal line at Y=134:
Write-Output "--- Line thickness check at X=550 ---"
for ($y = 130; $y -le 138; $y++) {
    $c = $img1.GetPixel(550, $y)
    Write-Output ("Y=" + $y + ": R=" + $c.R + ", G=" + $c.G + ", B=" + $c.B)
}

$img1.Dispose()
