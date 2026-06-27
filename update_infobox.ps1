# PowerShell script to update info box across all HTML files

$infoBoxContent = @"
	<!-- INFO BOX -->
	<div class="section info overlap-bottom">
		<div class="container">
			<div class="row gutter-20">

				<div class="col-sm-4 col-md-4">
					<!-- BOX 1 -->
					<div class="box-icon-4">
						<div class="icon"><i class="fa fa-phone"></i></div>
						<div class="body-content">
							<div class="heading">CALL US NOW</div>
							+966 53 469 7889 <br>

						</div>
					</div>
				</div>
				<div class="col-sm-4 col-md-4">
					<!-- BOX 2 -->
					<div class="box-icon-4">
						<div class="icon"><i class="fa fa-map-marker"></i></div>
						<div class="body-content">
							<div class="heading">COME VISIT US</div>
							8813 Thalab bin Hamad, Al-Azizia District,
							Riyadh 14514 – 4521, Saudi Arabia

							C.R.: 1010745276
						</div>
					</div>
				</div>
				<div class="col-sm-4 col-md-4">
					<!-- BOX 3 -->
					<div class="box-icon-4">
						<div class="icon"><i class="fa fa-envelope"></i></div>
						<div class="body-content">
							<div class="heading">SEND US A MESSAGE</div>
							info@kawakibalshaml.com<br>
						</div>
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
    
    # Match INFO BOX section
    $pattern = '(?s)(\s*<!-- INFO BOX -->.*?)?<div class="section info overlap-bottom">.*?</div>\s*</div>\s*(?=\s*<!-- FOOTER)'
    
    if ($content -match $pattern) {
        $content = $content -replace $pattern, $infoBoxContent
        Set-Content -Path $file.FullName -Value $content -NoNewline
        Write-Host "Updated info box in $($file.Name)" -ForegroundColor Green
    } else {
        Write-Host "Info box pattern not found in $($file.Name)" -ForegroundColor Yellow
    }
}

Write-Host "Info box update complete!" -ForegroundColor Cyan
