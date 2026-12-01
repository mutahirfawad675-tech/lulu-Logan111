Add-Type -AssemblyName System.Drawing

$ref = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795809086861_547e169b.png')

# In ref, Lulu Logan Group is from X=40 to 240, Y=33 to 55
# Let's print ASCII art of the word "Lulu":
for ($y = 33; $y -le 54; $y++) {
    $line = ""
    for ($x = 40; $x -le 90; $x++) {
        $c = $ref.GetPixel($x, $y)
        if ($c.R -lt 100) {
            $line += "#"
        } elseif ($c.R -lt 200) {
            $line += "+"
        } else {
            $line += " "
        }
    }
    Write-Output $line
}

$ref.Dispose()
