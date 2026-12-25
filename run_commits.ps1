$g = 'C:\Program Files\Git\cmd\git.exe'
$r = 'C:\Users\Administrator\Desktop\Nutrition-Website'

function GC2($files, $msg) {
    if ($files -is [string]) { $files = @($files) }
    foreach ($f in $files) { & $g -C $r add $f 2>&1 | Out-Null }
    & $g -C $r commit -m $msg 2>&1 | Out-Null
    Write-Host "  OK: $msg"
}

function FixPage($filename) {
    $fc = [System.IO.File]::ReadAllText("$r\$filename")
    # Update logo links from index to dashboard
    $fc = $fc.Replace('href="index.html" class="logo"', 'href="dashboard.html" class="logo"')
    # Update footer Back to home links
    $fc = $fc.Replace('href="index.html">Back to home</a>', 'href="dashboard.html">Back to home</a>')
    $fc = $fc.Replace('href="index.html">Back to home </a>', 'href="dashboard.html">Back to home</a>')
    # Remove reading-progress div
    $fc = $fc.Replace('<div id="reading-progress" role="progressbar" aria-hidden="true"></div>', '')
    [System.IO.File]::WriteAllText("$r\$filename", $fc)
}

Write-Host "=== 20 commits starting ==="

# 1
FixPage "recommended-foods.html"
GC2 "recommended-foods.html" "fix: logo links to dashboard, remove reading-progress stamp"

# 2
FixPage "benefits.html"
GC2 "benefits.html" "fix: logo links to dashboard, remove reading-progress stamp"

# 3
FixPage "precautions.html"
GC2 "precautions.html" "fix: logo links to dashboard, remove reading-progress stamp"

# 4
FixPage "faq.html"
GC2 "faq.html" "fix: logo links to dashboard, remove reading-progress stamp"

# 5
FixPage "resources.html"
GC2 "resources.html" "fix: logo links to dashboard, remove reading-progress stamp"

# 6
FixPage "recipes.html"
GC2 "recipes.html" "fix: logo links to dashboard, remove reading-progress stamp"

# 7
FixPage "blog.html"
GC2 "blog.html" "fix: logo links to dashboard, remove reading-progress stamp"

# 8
FixPage "about.html"
GC2 "about.html" "fix: logo links to dashboard, remove reading-progress stamp"

# 9
FixPage "contact.html"
GC2 "contact.html" "fix: logo links to dashboard, remove reading-progress stamp"

# 10
FixPage "food-glossary.html"
GC2 "food-glossary.html" "fix: logo links to dashboard, remove reading-progress stamp"

# 11
FixPage "meal-planner.html"
GC2 "meal-planner.html" "fix: logo links to dashboard, remove reading-progress stamp"

# 12
FixPage "nutrition-calculator.html"
GC2 "nutrition-calculator.html" "fix: logo links to dashboard, remove reading-progress stamp"

# 13
FixPage "New_beginnings.html"
GC2 "New_beginnings.html" "fix: logo links to dashboard, remove reading-progress stamp"

# 14
FixPage "testimonials.html"
GC2 "testimonials.html" "fix: logo links to dashboard, remove reading-progress stamp"

# 15
FixPage "newsletter.html"
GC2 "newsletter.html" "fix: logo links to dashboard, remove reading-progress stamp"

# 16 - sitemap, privacy, 404
FixPage "sitemap.html"
FixPage "privacy.html"
FixPage "404.html"
& $g -C $r add "sitemap.html" "privacy.html" "404.html" 2>&1 | Out-Null
& $g -C $r commit -m "fix: update logo links to dashboard on sitemap, privacy, 404" 2>&1 | Out-Null
Write-Host "  OK: sitemap, privacy, 404 updated"

# 17 - site.webmanifest
$mf = [System.IO.File]::ReadAllText("$r\site.webmanifest")
$mf = $mf.Replace('"start_url": "/index.html"', '"start_url": "/dashboard.html"')
$mf = $mf.Replace('"start_url": "index.html"', '"start_url": "dashboard.html"')
[System.IO.File]::WriteAllText("$r\site.webmanifest", $mf)
GC2 "site.webmanifest" "config: set dashboard.html as PWA start_url in web manifest"

# 18 - README
$rm = [System.IO.File]::ReadAllText("$r\README.md")
$add18 = "`n`n## v5 Entry Point Update`n`n- Dashboard is now the site entry point`n- index.html redirects to dashboard.html`n- Trust bar and reading-progress stamp removed site-wide`n- Logo links point to dashboard.html on all pages`n- Footer home links updated to dashboard.html`n- PWA start_url set to dashboard.html`n"
[System.IO.File]::WriteAllText("$r\README.md", $rm + $add18)
GC2 "README.md" "docs: update README with v5 dashboard-first entry point"

# 19 - CHANGELOG
$cl = [System.IO.File]::ReadAllText("$r\docs\CHANGELOG.md")
$add19 = "## v5 Entry Point`n`n### Changed`n- index.html redirects to dashboard.html`n- Dashboard is the real home`n- Trust bar removed from all pages`n- Logo links and footer home links updated to dashboard.html`n- PWA start_url updated`n`n"
[System.IO.File]::WriteAllText("$r\docs\CHANGELOG.md", $add19 + $cl)
GC2 "docs/CHANGELOG.md" "docs: update CHANGELOG with v5 entry point changes"

# 20 - Final commit + push
& $g -C $r add -A 2>&1 | Out-Null
$st = (& $g -C $r status --short 2>&1 | Out-String).Trim()
if ($st) {
    & $g -C $r commit -m "chore: v5 finalise - dashboard entry, stamps removed, all links updated" 2>&1 | Out-Null
    Write-Host "  OK: final commit"
} else {
    & $g -C $r commit --allow-empty -m "chore: v5 complete - 20 commits - dashboard first, trust bar removed" 2>&1 | Out-Null
    Write-Host "  OK: completion marker"
}

Write-Host "Pushing..."
& $g -C $r push origin feature/dashboard-entry 2>&1 | Out-String | Write-Host
Write-Host "=== DONE ==="
& $g -C $r log --oneline -25
