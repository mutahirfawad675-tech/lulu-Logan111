Add-Type -AssemblyName System.Drawing

$ref = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795809086861_547e169b.png')

# Button is at X: 513 to 651, Y: 316 to 353
# Let's inspect all pixels inside the button:
$colorMap = @{}
for ($y = 316; $y -lt 353; $y++) {
    for ($x = 513; $x -lt 651; $x++) {
        $px = $ref.GetPixel($x, $y)
        # Check colors that differ from the background teal (R~59, G~185, B~202)
        if ([Math]::Abs($px.R - 59) -gt 20 -or [Math]::Abs($px.G - 185) -gt 20 -or [Math]::Abs($px.B - 202) -gt 20) {
            $key = "$($px.R),$($px.G),$($px.B)"
            $colorMap[$key] = ($colorMap[$key] + 1)
        }
    }
}
Write-Output "Different colors inside Ref button:"
$colorMap.GetEnumerator() | Sort-Object Value -Descending | Select-Object -First 15 | ForEach-Object {
    Write-Output "Color $($_.Key): $($_.Value) pixels"
}

$ref.Dispose()
