# PowerShell script to update footer across all HTML files

$footerContent = @"
	<!-- FOOTER SECTION -->
	<div class="footer">

		<div class="container">

			<div class="row">
				<div class="col-sm-3 col-md-3">
					<div class="footer-item">
						<img src="images/logg.png" alt="logo bottom" class="logo-bottom" width="167" height="48">
						<p>Kawakib Al-Shamal Contracting Est. is a Riyadh-based contracting company specializing in
							painting, general contracting, and excavation services. We prioritize quality, safety, and
							customer satisfaction .</p>
						<div class="footer-sosmed">
							<a href="#" title="">
								<div class="item">
									<i class="fa fa-facebook"></i>
								</div>
							</a>
							<a href="#" title="">
								<div class="item">
									<i class="fa fa-twitter"></i>
								</div>
							</a>
							<a href="#" title="">
								<div class="item">
									<i class="fa fa-instagram"></i>
								</div>
							</a>
							<a href="#" title="">
								<div class="item">
									<i class="fa fa-pinterest"></i>
								</div>
							</a>
						</div>
					</div>
				</div>
				<div class="col-sm-3 col-md-3">
					<div class="footer-item">
						<div class="footer-title">
							Our Services
						</div>
						<ul class="list">
							<li><a href="#" title=""></a></li>
							<li><a href="index.html">HOME</a></li>
							<li><a href="about-company.html">ABOUT </a></li>
							<li><a href="services.html">SERVICES</a></li>
							<li><a href="404page.html">OUR PARTNER</a></li>
							<li><a href="contact.html">CONTACT</a></li>
						</ul>
					</div>
				</div>
				<div class="col-sm-3 col-md-3">
					<div class="footer-item">
						<div class="footer-title">
							Our Services
						</div>
						<ul class="list">
							<li><a href="#" title="">General Contracting</a></li>
							<li><a href="#" title="">Construction Consultant</a></li>
							<li><a href="#" title="">Special Projects</a></li>
							<li><a href="#" title="">House Renovation</a></li>
							<li><a href="#" title="">Tiling And Painting</a></li>
							<li><a href="#" title="">Laminate Flooring</a></li>
						</ul>
					</div>
				</div>
				<div class="col-sm-3 col-md-3">
					<div class="footer-item">
						<div class="footer-title">
							Address
						</div>
						<p>8813 Thalab bin Hamad, Al-Azizia District,
							Riyadh 14514 – 4521, Saudi Arabia C.R.: 1010745276</p>
					</div>
				</div>
			</div>
		</div>

		<div class="fcopy">
			<div class="container">
				<div class="row">
					<div class="col-sm-12 col-md-12">
						<p class="ftex">Copyright &copy; 2026 All Right Reserved To Kawakib Al-Shamal Contracting Est.
							Designed by <a href="https://oneplanet360.com" style="color: #fff;"
								target="_blank">Oneplanet360.com</a>
						</p>
					</div>
				</div>
			</div>
		</div>

	</div>
"@

$htmlFiles = Get-ChildItem -Path "d:\MAINFILE\HTML" -Filter "*.html"

foreach ($file in $htmlFiles) {
    Write-Host "Processing: $($file.Name)"
    
    $content = Get-Content $file.FullName -Raw
    
    $pattern = '(?s)(\s*<!-- FOOTER SECTION -->.*?)?<div class="footer">.*?</div>\s*(?=\s*<!-- JS VENDOR -->)'
    
    if ($content -match $pattern) {
        $content = $content -replace $pattern, $footerContent
        Set-Content -Path $file.FullName -Value $content -NoNewline
        Write-Host "Updated footer in $($file.Name)" -ForegroundColor Green
    } else {
        Write-Host "Footer pattern not found in $($file.Name)" -ForegroundColor Yellow
    }
}

Write-Host "Footer update complete!" -ForegroundColor Cyan
