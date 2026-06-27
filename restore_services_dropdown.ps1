# PowerShell script to restore SERVICES dropdown in navbar

$navbarContent = @"
					<nav class="navbar-collapse collapse">
						<ul class="nav navbar-nav navbar-right">
							<li>
								<a href="index.html">HOME</a>
							</li>
							<li>
								<a href="about-company.html">ABOUT US</a>
							</li>
							<li class="dropdown">
								<a href="#" class="dropdown-toggle" data-toggle="dropdown" data-hover="dropdown"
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
    
    # Match navbar section
    $pattern = '(?s)<nav class="navbar-collapse collapse">.*?</nav>'
    
    if ($content -match $pattern) {
        $content = $content -replace $pattern, $navbarContent
        Set-Content -Path $file.FullName -Value $content -NoNewline
        Write-Host "  Updated navbar with SERVICES dropdown in $($file.Name)" -ForegroundColor Green
    } else {
        Write-Host "  Navbar pattern not found in $($file.Name)" -ForegroundColor Yellow
    }
}

Write-Host "`nNavbar update complete - SERVICES dropdown restored!" -ForegroundColor Cyan
