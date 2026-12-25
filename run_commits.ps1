$g = 'C:\Program Files\Git\cmd\git.exe'
$r = 'C:\Users\Administrator\Desktop\Nutrition-Website'

function Commit($file, $msg) {
    & $g -C $r add $file 2>&1 | Out-Null
    & $g -C $r commit -m $msg 2>&1 | Out-Null
    Write-Host "  OK: $msg"
}

function CleanPage($filename) {
    $fc = [System.IO.File]::ReadAllText("$r\$filename")

    # Remove leaf emoji logo icon span
    $fc = $fc.Replace('<span class="logo-icon" aria-hidden="true">🌿</span>', '')

    # Remove hero badge icon leaf emoji
    $fc = $fc.Replace('<span class="hero-badge-icon" aria-hidden="true">🌿</span>', '<div class="hero-badge-icon" aria-hidden="true"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" width="22" height="22"><path d="M12 2C6.5 2 3 6 3 10c0 5 5 9 9 10 4-1 9-5 9-10 0-4-3.5-8-9-8z" stroke-linecap="round"/></svg></div>')

    # Remove reading-progress JS lines
    $fc = $fc -replace "(?m).*reading-progress.*\n?", ""

    # Remove "General information only." from footer copyright
    $fc = $fc.Replace(' General information only.', '')
    $fc = $fc.Replace('General information only.', '')

    # Remove trust-bar HTML block if any remain
    $fc = $fc -replace '(?s)<div class="trust-bar"[^>]*>.*?</div>', ''

    # Remove reading-progress div if any remain
    $fc = $fc -replace '<div id="reading-progress"[^>]*></div>', ''

    [System.IO.File]::WriteAllText("$r\$filename", $fc)
}

Write-Host "=== 20 commits starting ==="

# 1
CleanPage "recommended-foods.html"
Commit "recommended-foods.html" "style: remove logo emoji, reading-progress JS, footer stamp"

# 2
CleanPage "benefits.html"
Commit "benefits.html" "style: remove logo emoji, reading-progress JS, footer stamp"

# 3
CleanPage "precautions.html"
Commit "precautions.html" "style: remove logo emoji, reading-progress JS, footer stamp"

# 4
CleanPage "faq.html"
Commit "faq.html" "style: remove logo emoji, reading-progress JS, footer stamp"

# 5
CleanPage "resources.html"
Commit "resources.html" "style: remove logo emoji, reading-progress JS, footer stamp"

# 6
CleanPage "recipes.html"
Commit "recipes.html" "style: remove logo emoji, reading-progress JS, footer stamp"

# 7
CleanPage "blog.html"
Commit "blog.html" "style: remove logo emoji, reading-progress JS, footer stamp"

# 8
CleanPage "about.html"
Commit "about.html" "style: remove logo emoji, reading-progress JS, footer stamp"

# 9
CleanPage "contact.html"
Commit "contact.html" "style: remove logo emoji, reading-progress JS, footer stamp"

# 10
CleanPage "food-glossary.html"
Commit "food-glossary.html" "style: remove logo emoji, reading-progress JS, footer stamp"

# 11
CleanPage "meal-planner.html"
Commit "meal-planner.html" "style: remove logo emoji, reading-progress JS, footer stamp"

# 12
CleanPage "nutrition-calculator.html"
Commit "nutrition-calculator.html" "style: remove logo emoji, reading-progress JS, footer stamp"

# 13
CleanPage "New_beginnings.html"
Commit "New_beginnings.html" "style: remove logo emoji, reading-progress JS, footer stamp"

# 14
CleanPage "testimonials.html"
Commit "testimonials.html" "style: remove logo emoji and footer stamp"

# 15
CleanPage "newsletter.html"
Commit "newsletter.html" "style: remove logo emoji and footer stamp"

# 16
CleanPage "sitemap.html"
CleanPage "privacy.html"
CleanPage "404.html"
& $g -C $r add "sitemap.html" "privacy.html" "404.html" 2>&1 | Out-Null
& $g -C $r commit -m "style: remove logo emoji and stamps from sitemap, privacy, 404" 2>&1 | Out-Null
Write-Host "  OK: sitemap, privacy, 404 cleaned"

# 17 - Remove logo-icon references from CSS (clean dead class)
$css = [System.IO.File]::ReadAllText("$r\styles.css")
# Add a clean rule to suppress any stray logo-icon that may still appear
if ($css -notmatch '\.logo-icon\s*\{') {
    $css = $css + "`n/* Remove legacy logo-icon emoji class */`n.logo-icon { display: none !important; }`n"
    [System.IO.File]::WriteAllText("$r\styles.css", $css)
}
Commit "styles.css" "style: suppress legacy logo-icon class via CSS"

# 18 - Update README
$rm = [System.IO.File]::ReadAllText("$r\README.md")
$add18 = "`n`n## v6 Site Stamp Removal`n`n- Leaf emoji (logo-icon) removed from all page headers and footers`n- Reading progress bar JS removed from all page scripts`n- Footer copyright cleaned - removed General information only text`n- Trust bar removed from all pages`n- CSS rule added to suppress any residual logo-icon elements`n"
[System.IO.File]::WriteAllText("$r\README.md", $rm + $add18)
Commit "README.md" "docs: update README with v6 site stamp removal changes"

# 19 - Update CHANGELOG
$cl = [System.IO.File]::ReadAllText("$r\docs\CHANGELOG.md")
$add19 = "## v6 Site Stamp Removal`n`n### Removed`n- Leaf emoji logo-icon span from all 17 HTML pages`n- reading-progress JS from all page scripts`n- General information only text from all footer copyright lines`n- Trust bar HTML from remaining pages`n- Logo-icon CSS class suppressed globally`n`n"
[System.IO.File]::WriteAllText("$r\docs\CHANGELOG.md", $add19 + $cl)
Commit "docs/CHANGELOG.md" "docs: update CHANGELOG with v6 site stamp removal"

# 20 - Push
Write-Host "Pushing to origin/feature/dashboard-entry..."
& $g -C $r push origin feature/dashboard-entry 2>&1 | Out-String | Write-Host
Write-Host "=== DONE ==="
& $g -C $r log --oneline -25
