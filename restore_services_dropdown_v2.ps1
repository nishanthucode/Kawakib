# PowerShell script to restore SERVICES dropdown functionality with clickable parent link

$dropdownContent = @"
							<li class="dropdown">
								<a href="services.html" class="dropdown-toggle" data-hover="dropdown"
									role="button" aria-haspopup="true" aria-expanded="false">SERVICES <span
										class="caret"></span></a>
								<ul class="dropdown-menu">
									<li><a href="services.html#equipment-rental">EQUIPMENT RENTAL SERVICES </a></li>
									<li><a href="services.html#manpower-supply">MANPOWER SUPPLY</a></li>
									<li><a href="services.html#trading-material">TRADING AND MATERIAL SUPPLY</a></li>
									<li><a href="services.html#construction-contracting">CONSTRUCTION AND CONTRACTING</a></li>
									<li><a href="services.html#road-construction">ROAD CONSTRUCTION AND SURFACING</a></li>
									<li><a href="services.html#earth-works">EARTH WORKS</a></li>
								</ul>
							</li>
"@

$htmlFiles = Get-ChildItem -Path "d:\MAINFILE\HTML" -Filter "*.html"

foreach ($file in $htmlFiles) {
    Write-Host "Processing: $($file.Name)"
    
    $content = Get-Content $file.FullName -Raw
    
    # Matches the simple SERVICES link block
    # <li>
    #   <a href="services.html">SERVICES</a>
    # </li>
    $pattern = '(?s)\s*<li>\s*<a href="services.html">SERVICES</a>\s*</li>'
    
    if ($content -match $pattern) {
        $content = $content -replace $pattern, $dropdownContent
        Set-Content -Path $file.FullName -Value $content -NoNewline
        Write-Host "  Restored dropdown in $($file.Name)" -ForegroundColor Green
    } else {
        # Check if it's already a dropdown but needs the href/data-toggle fix
        if ($content -match 'SERVICES <span\s+class="caret"></span></a>') {
             # Replace href="#" with href="services.html" if needed
             $content = $content -replace 'href="#"', 'href="services.html"'
             # Remove data-toggle="dropdown" to allow click navigation
             $content = $content -replace 'data-toggle="dropdown"', ''
             Set-Content -Path $file.FullName -Value $content -NoNewline
             Write-Host "  Updated existing dropdown in $($file.Name)" -ForegroundColor Cyan
        } else {
             Write-Host "  Pattern not found in $($file.Name)" -ForegroundColor Yellow
        }
    }
}

Write-Host "`nServices dropdown restoration complete!" -ForegroundColor Cyan
