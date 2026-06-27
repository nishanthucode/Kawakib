# PowerShell script to update OUR PARTNER link to 404page.html

$htmlFiles = Get-ChildItem -Path "d:\MAINFILE\HTML" -Filter "*.html"

foreach ($file in $htmlFiles) {
    Write-Host "Processing: $($file.Name)"
    
    $content = Get-Content $file.FullName -Raw
    
    # Replace OUR PARTNER link
    $pattern = '<a href="pricing-table\.html">OUR PARTNER</a>'
    $replacement = '<a href="404page.html">OUR PARTNER</a>'
    
    if ($content -match $pattern) {
        $content = $content -replace $pattern, $replacement
        Set-Content -Path $file.FullName -Value $content -NoNewline
        Write-Host "  Updated OUR PARTNER link in $($file.Name)" -ForegroundColor Green
    } else {
        Write-Host "  Pattern not found or already updated in $($file.Name)" -ForegroundColor Yellow
    }
}

Write-Host "`nOUR PARTNER link update complete!" -ForegroundColor Cyan
