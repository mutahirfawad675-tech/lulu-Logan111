Add-Type -AssemblyName System.Drawing

$img2 = New-Object System.Drawing.Bitmap('C:\Users\SHEIKH FAWAD\.gemini\antigravity\brain\662227d6-7bab-44aa-b0ce-eb05564e80cb\.user_uploaded\media_1795810747509_c8b85896.png')
$scale = 1440.0 / 1024.0

Write-Output "--- LOWER FOOTER ANALYSIS (1024 scale -> 1440 scale) ---"

# 1. Realtor & Equal Housing Opportunity Logo:
# Logo bounds:
$logoMinX = 1000; $logoMaxX = 0; $logoMinY = 1000; $logoMaxY = 0
for ($y = 0; $y -lt 80; $y++) {
    for ($x = 20; $x -lt 200; $x++) {
        $c = $img2.GetPixel($x, $y)
        if ($c.R -lt 100) {
            if ($x -lt $logoMinX) { $logoMinX = $x }
            if ($x -gt $logoMaxX) { $logoMaxX = $x }
            if ($y -lt $logoMinY) { $logoMinY = $y }
            if ($y -gt $logoMaxY) { $logoMaxY = $y }
        }
    }
}
$logoW = $logoMaxX - $logoMinX
$logoH = $logoMaxY - $logoMinY
Write-Output ("Logo: X=" + $logoMinX + ", Y=" + $logoMinY + ", W=" + $logoW + ", H=" + $logoH)
Write-Output ("Scaled to 1440: X=" + [math]::Round($logoMinX * $scale, 1) + ", W=" + [math]::Round($logoW * $scale, 1) + ", H=" + [math]::Round($logoH * $scale, 1))

# 2. Broker Info Lines:
# Search between Y=70 and 150:
for ($y = 70; $y -lt 140; $y++) {
    $count = 0
    $minX = 1000; $maxX = 0
    for ($x = 30; $x -lt 300; $x++) {
        $c = $img2.GetPixel($x, $y)
        if ($c.R -lt 100) {
            $count++
            if ($x -lt $minX) { $minX = $x }
            if ($x -gt $maxX) { $maxX = $x }
        }
    }
    if ($count -gt 25) {
        Write-Output ("Broker line at Y=" + $y + " : X=" + $minX + " to " + $maxX)
    }
}

# 3. Divider Line:
# In measure_all_details.ps1:
# Lower Divider Line: Y=152, X=38 to 985, W=947, Color=#4D4D4D
Write-Output "Divider Line: Y=152, W=947 (Scaled 1440: W=1331.7px, left=53.4px)"

# 4. Bottom bar (Luxury Presence on left, Copyright/Sitemap + Social on right):
# Left: "Real Estate Website Design by Luxury Presence"
# Right: "Copyright © 2026 | Privacy Policy | Sitemap"
# Below right: 5 teal circular icons

# 5. Centered "Your Privacy Choices" at bottom:
# In measure_all_details.ps1:
# Your Privacy Choices: X=466 to 557 (Center=511.5, W=91), Y=315 to 320
# Scaled to 1440: Center = 719.3px (Dead center at 720px)

$img2.Dispose()
