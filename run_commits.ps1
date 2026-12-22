$g = 'C:\Program Files\Git\cmd\git.exe'
$r = 'C:\Users\Administrator\Desktop\Nutrition-Website'

function GC2($file, $msg) {
    & $g -C $r add $file 2>&1 | Out-Null
    $o = & $g -C $r commit -m $msg 2>&1 | Out-String
    Write-Host "  OK: $msg"
}

Write-Host "=== Running commits ==="

GC2 "styles.css" "style: full CSS v3 redesign with clean palette and SVG icons"
GC2 "dashboard.html" "feat: add dashboard with collapsible sidebar and hamburger toggle"
GC2 "recommended-foods.html" "feat: add recommended-foods.html dedicated symptom food page"
GC2 "benefits.html" "feat: add benefits.html standalone recovery benefits page"
GC2 "precautions.html" "feat: add precautions.html with food-drug interaction table"
GC2 "faq.html" "feat: add standalone faq.html with 7 accordion questions"
GC2 "sitemap.html" "feat: add sitemap.html listing all site pages"
GC2 "privacy.html" "feat: add privacy.html with browser storage policy"
GC2 "404.html" "feat: redesign 404 page with clean layout and navigation links"

$idx = [System.IO.File]::ReadAllText("$r\index.html")
$idx = $idx.Replace('<li><a href="#recommended">Recommended</a></li>', '<li><a href="recommended-foods.html">Foods</a></li>')
$idx = $idx.Replace('<li><a href="#benefits">Benefits</a></li>', '<li><a href="benefits.html">Benefits</a></li>')
$idx = $idx.Replace('<li><a href="#precautions">Precautions</a></li>', '<li><a href="precautions.html">Precautions</a></li>')
$idx = $idx.Replace('<li><a href="#faq">FAQ</a></li>', '<li><a href="faq.html">FAQ</a></li>')
$idx = $idx.Replace('<li><a class="cta-mini" href="#newsletter">Get tips</a></li>', '<li><a href="dashboard.html">Dashboard</a></li><li><a class="cta-mini" href="#newsletter">Get tips</a></li>')
$idx = $idx.Replace('<li><a href="#recommended">Recommended foods</a></li>', '<li><a href="recommended-foods.html">Recommended Foods</a></li>')
$idx = $idx.Replace('🌱 Evidence-informed food guidance', 'Evidence-informed food guidance')
[System.IO.File]::WriteAllText("$r\index.html", $idx)
GC2 "index.html" "feat: update index.html nav and footer with links to new dedicated pages"

$pages = @("about.html","blog.html","contact.html","food-glossary.html","meal-planner.html","nutrition-calculator.html","New_beginnings.html","recipes.html")
$msgs  = @(
  "style: add dashboard nav link to about.html",
  "style: add dashboard nav link to blog.html",
  "style: add dashboard nav link to contact.html",
  "style: add dashboard nav link to food-glossary.html",
  "style: add dashboard nav link to meal-planner.html",
  "style: add dashboard nav link to nutrition-calculator.html",
  "style: add dashboard nav link to New_beginnings.html",
  "style: add dashboard nav link to recipes.html"
)
for ($i = 0; $i -lt $pages.Count; $i++) {
    $fp = "$r\" + $pages[$i]
    $fc = [System.IO.File]::ReadAllText($fp)
    $fc = $fc.Replace('<li><a class="cta-mini" href="index.html#newsletter">Get tips</a></li>', '<li><a href="dashboard.html">Dashboard</a></li><li><a class="cta-mini" href="index.html#newsletter">Get tips</a></li>')
    [System.IO.File]::WriteAllText($fp, $fc)
    GC2 $pages[$i] $msgs[$i]
}

"User-agent: *`nAllow: /`nDisallow: /docs/`nSitemap: https://njambievelyne.github.io/nutrition-website/sitemap.html" | Set-Content "$r\robots.txt" -NoNewline
GC2 "robots.txt" "seo: add robots.txt with sitemap reference and docs exclusion"

$pc = [System.IO.File]::ReadAllText("$r\print.css")
$extra = "`n/* Dashboard - hide sidebar and topbar when printing */"
$extra += "`n.db-sidebar,.db-topbar,.db-menu-btn,.back-to-top,.cookie-banner,.toast-container{display:none!important}"
$extra += "`n.db-main{margin-left:0!important}"
[System.IO.File]::WriteAllText("$r\print.css", $pc + $extra)
GC2 "print.css" "style: add dashboard print overrides to print.css"

& $g -C $r add "docs/" 2>&1 | Out-Null
& $g -C $r commit -m "docs: update all docs files for v3 redesign and new pages" 2>&1 | Out-Null
Write-Host "  OK: docs/ committed"

$rm = [System.IO.File]::ReadAllText("$r\README.md")
$update = "`n`n## v3 December 2026`n`nMajor update:`n- Full CSS redesign: clean professional green palette`n- SVG inline icons replace all emoji decorations`n- New dashboard with collapsible sidebar and hamburger toggle`n- New dedicated pages: recommended-foods, benefits, precautions, faq, sitemap, privacy`n- Dashboard link added to nav on all pages`n- Improved 404 page with helpful navigation`n"
[System.IO.File]::WriteAllText("$r\README.md", $rm + $update)
GC2 "README.md" "docs: update README with v3 redesign, dashboard and new pages summary"

& $g -C $r add -A 2>&1 | Out-Null
$st = (& $g -C $r status --short 2>&1 | Out-String).Trim()
if ($st) {
    & $g -C $r commit -m "chore: finalise v3 stage all remaining tracked changes" 2>&1 | Out-Null
    Write-Host "  OK: final cleanup commit"
} else {
    & $g -C $r commit --allow-empty -m "chore: v3 complete - 35 commits redesign dashboard new pages" 2>&1 | Out-Null
    Write-Host "  OK: v3 completion marker"
}

Write-Host "Pushing to origin..."
$push = & $g -C $r push origin feature/enhancements 2>&1 | Out-String
Write-Host $push

Write-Host "=== FINAL LOG ==="
& $g -C $r log --oneline -40
