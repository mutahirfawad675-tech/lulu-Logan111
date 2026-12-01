Add-Type -AssemblyName System.Drawing

$pRef = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795809086861_547e169b.png'
$pOur = 'C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\73693983-0206-4b61-8e51-07db32e55091\browser_sandbox\screenshots\step_1697_shot_1_homepage_footer_local_1440.png'

$bRef = New-Object System.Drawing.Bitmap($pRef)
$bOur = New-Object System.Drawing.Bitmap($pOur)

function Get-Text-Runs($bmp, $startX, $endX, $minY, $maxY) {
    # Scan horizontal line density
    $lines = @()
    $inLine = $false
    $lineStart = 0
    for ($y = $minY; $y -le $maxY; $y++) {
        $count = 0
        for ($x = $startX; $x -le $endX; $x++) {
            $c = $bmp.GetPixel($x, $y)
            if ($c.R -lt 180 -or $c.G -lt 180 -or $c.B -lt 180) {
                $count++
            }
        }
        if ($count -ge 3) {
            if (-not $inLine) {
                $inLine = $true
                $lineStart = $y
            }
        } else {
            if ($inLine) {
                $inLine = $false
                $lines += @{ start = $lineStart; end = ($y - 1); height = ($y - $lineStart) }
            }
        }
    }
    if ($inLine) {
        $lines += @{ start = $lineStart; end = $maxY; height = ($maxY - $lineStart + 1) }
    }
    return $lines
}

Write-Output "--- REF LEFT COLUMN (X: 30 to 450) ---"
$refLeftLines = Get-Text-Runs $bRef 30 450 0 ($bRef.Height - 1)
foreach ($l in $refLeftLines) {
    Write-Output "Line Y: $($l.start) - $($l.end) (H: $($l.height))"
}

Write-Output "--- OUR LEFT COLUMN (X: 30 to 450) ---"
$ourLeftLines = Get-Text-Runs $bOur 30 450 0 ($bOur.Height - 1)
foreach ($l in $ourLeftLines) {
    Write-Output "Line Y: $($l.start) - $($l.end) (H: $($l.height))"
}

Write-Output "--- REF RIGHT COLUMN (X: 500 to 1000) ---"
$refRightLines = Get-Text-Runs $bRef 500 1000 0 ($bRef.Height - 1)
foreach ($l in $refRightLines) {
    Write-Output "Line Y: $($l.start) - $($l.end) (H: $($l.height))"
}

Write-Output "--- OUR RIGHT COLUMN (X: 500 to 1000) ---"
$ourRightLines = Get-Text-Runs $bOur 500 1000 0 ($bOur.Height - 1)
foreach ($l in $ourRightLines) {
    Write-Output "Line Y: $($l.start) - $($l.end) (H: $($l.height))"
}

$bRef.Dispose()
$bOur.Dispose()
