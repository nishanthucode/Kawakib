# PowerShell script to update SERVICES link to be clickable

$htmlFiles = Get-ChildItem -Path "d:\MAINFILE\HTML" -Filter "*.html"

foreach ($file in $htmlFiles) {
    Write-Host "Processing: $($file.Name)"
    
    $content = Get-Content $file.FullName -Raw
    
    # Pattern to match the specific SERVICES link with href="#" and data-toggle="dropdown"
    # We want to change href="#" to href="services.html" and REMOVE data-toggle="dropdown"
    # to allow the link to be followed on click.
    
    $pattern = '<a href="#" class="dropdown-toggle" data-toggle="dropdown" data-hover="dropdown"(\s+)role="button" aria-haspopup="true" aria-expanded="false">SERVICES'
    $replacement = '<a href="services.html" class="dropdown-toggle" data-hover="dropdown" role="button" aria-haspopup="true" aria-expanded="false">SERVICES'
    
    # Use regex replace to handle potential whitespace variations slightly better if needed, 
    # but exact string match is safer if consistent.
    # The snippet from previous turn:
    # <a href="#" class="dropdown-toggle" data-toggle="dropdown" data-hover="dropdown"
	# 								role="button" aria-haspopup="true" aria-expanded="false">SERVICES <span
    
    # We'll use a regex that captures the surrounding whitespace flexibility
    $regexPattern = '<a href="#" class="dropdown-toggle" data-toggle="dropdown" data-hover="dropdown"\s+role="button" aria-haspopup="true" aria-expanded="false">SERVICES'
    $regexReplacement = '<a href="services.html" class="dropdown-toggle" data-hover="dropdown" role="button" aria-haspopup="true" aria-expanded="false">SERVICES'
    
    if ($content -match $regexPattern) {
        $content = $content -replace $regexPattern, $regexReplacement
        Set-Content -Path $file.FullName -Value $content -NoNewline
        Write-Host "  Updated SERVICES link in $($file.Name)" -ForegroundColor Green
    } else {
        # Fallback check: maybe it's already updated or formatting differs slightly?
        if ($content -match '<a href="services.html" class="dropdown-toggle" data-toggle="dropdown"') {
             # If it has services.html but STILL has data-toggle, we need to remove data-toggle
             $content = $content -replace 'data-toggle="dropdown" ', ''
             Set-Content -Path $file.FullName -Value $content -NoNewline
             Write-Host "  Fixed existing SERVICES link (removed data-toggle) in $($file.Name)" -ForegroundColor Cyan
        } else {
             Write-Host "  Pattern not found in $($file.Name)" -ForegroundColor Yellow
        }
    }
}

Write-Host "`nServices link update complete!" -ForegroundColor Cyan
