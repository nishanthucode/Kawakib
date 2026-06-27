# PowerShell script to update navbar across all HTML files

$navbarContent = @"
					<nav class="navbar-collapse collapse">
						<ul class="nav navbar-nav navbar-right">
							<li>
								<a href="index.html">HOME</a>
							</li>
							<li>
								<a href="about-company.html">ABOUT US</a>
							</li>
							<li>
								<a href="services.html">SERVICES</a>
							</li>
							<li>
								<a href="pricing-table.html">OUR PARTNER</a>
							</li>
							<li class="white-hover">
								<a href="contact.html">CONTACT</a>
							</li>
						</ul>
					</nav>
"@

$htmlFiles = Get-ChildItem -Path "d:\MAINFILE\HTML" -Filter "*.html"

foreach ($file in $htmlFiles) {
    Write-Host "Processing: $($file.Name)"
    
    $content = Get-Content $file.FullName -Raw
    
    # Add title tag if missing
    if ($content -notmatch '<title>') {
        $content = $content -replace '(<meta name="viewport"[^>]*>)', "`$1`r`n`t<title>Kawakib Al-Shamal Contracting Est.</title>"
        Write-Host "  Added title tag to $($file.Name)" -ForegroundColor Yellow
    }
    
    # Match navbar section with dropdown menus
    $pattern = '(?s)<nav class="navbar-collapse collapse">.*?</nav>'
    
    if ($content -match $pattern) {
        $content = $content -replace $pattern, $navbarContent
        Set-Content -Path $file.FullName -Value $content -NoNewline
        Write-Host "  Updated navbar in $($file.Name)" -ForegroundColor Green
    } else {
        Write-Host "  Navbar pattern not found in $($file.Name)" -ForegroundColor Yellow
    }
}

Write-Host "`nNavbar update complete!" -ForegroundColor Cyan
