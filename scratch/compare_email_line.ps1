Add-Type -AssemblyName System.Drawing

$our = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\homepage_footer_as_shown_in_image_local.png')
$ref = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795810742292_bd90d760.png')

Write-Output "Our: $($our.Width) x $($our.Height)"
Write-Output "Ref: $($ref.Width) x $($ref.Height)"

# In Ref:
# Where is "EMAIL ADDRESS" text and where is the line?
# In Ref: X: 513 to 986, line at Y=134
# "EMAIL ADDRESS" text in Ref:
$refEmailLblY = 0
for ($y = 95; $y -lt 120; $y++) {
    for ($x = 513; $x -lt 650; $x++) {
        if ($ref.GetPixel($x, $y).R -lt 100) {
            $refEmailLblY = $y
            break
        }
    }
    if ($refEmailLblY -gt 0) { break }
}
Write-Output "In Ref: 'EMAIL ADDRESS' at Y=$refEmailLblY, Line at Y=134. Gap between label and line = $(134 - $refEmailLblY)"

# In Our screenshot:
# Find "EMAIL ADDRESS" label and the line:
$ourEmailLblY = 0
for ($y = 50; $y -lt 300; $y++) {
    for ($x = 500; $x -lt 750; $x++) {
        $c = $our.GetPixel($x, $y)
        if ($c.R -lt 100) {
            # Check if this is EMAIL ADDRESS
            # Look at row
            $dark = 0
            for ($k = 500; $k -lt 650; $k++) {
                if ($our.GetPixel($k, $y).R -lt 100) { $dark++ }
            }
            if ($dark -gt 15) {
                $ourEmailLblY = $y
                break
            }
        }
    }
    if ($ourEmailLblY -gt 0) { break }
}

# Find the horizontal line in Our:
$ourLineY = 0
$ourLineMinX = 1000; $ourLineMaxX = 0
for ($y = 100; $y -lt 400; $y++) {
    $dark = 0
    for ($x = 450; $x -lt $our.Width; $x++) {
        $c = $our.GetPixel($x, $y)
        if ($c.R -lt 100 -and $c.G -lt 100 -and $c.B -lt 100) {
            $dark++
            if ($x -lt $ourLineMinX) { $ourLineMinX = $x }
            if ($x -gt $ourLineMaxX) { $ourLineMaxX = $x }
        }
    }
    if ($dark -gt 200) {
        $ourLineY = $y
        Write-Output "In Our: Line found at Y=$y, X: $ourLineMinX to $ourLineMaxX (width: $($ourLineMaxX - $ourLineMinX)), dark count=$dark"
        break
    }
}

Write-Output "In Our: 'EMAIL ADDRESS' at Y=$ourEmailLblY, Line at Y=$ourLineY. Gap = $($ourLineY - $ourEmailLblY)"

$our.Dispose()
$ref.Dispose()
