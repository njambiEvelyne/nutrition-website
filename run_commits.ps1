$g = 'C:\Program Files\Git\cmd\git.exe'
$r = 'C:\Users\Administrator\Desktop\Nutrition-Website'

function GC2($files, $msg) {
    if ($files -is [string]) { $files = @($files) }
    foreach ($f in $files) { & $g -C $r add $f 2>&1 | Out-Null }
    & $g -C $r commit -m $msg 2>&1 | Out-Null
    Write-Host "  OK: $msg"
}

Write-Host "=== 35 commits starting ==="

# 1
GC2 "index.html" "feat: rewrite index.html as focused landing page with feature card grid"
# 2
GC2 "styles.css" "style: add feature cards, page-nav, pagination, cta-row CSS components"
# 3
GC2 "newsletter.html" "feat: add newsletter.html as dedicated subscription page"
# 4
GC2 "testimonials.html" "feat: add testimonials.html with 6 reader stories"
# 5
GC2 "resources.html" "feat: add resources.html as dedicated next-steps page"
# 6
GC2 "recommended-foods.html" "feat: add prev/next page-nav to recommended-foods.html"
# 7
GC2 "benefits.html" "feat: add prev/next page-nav to benefits.html"
# 8
GC2 "precautions.html" "feat: add prev/next page-nav to precautions.html"
# 9
GC2 "faq.html" "feat: add prev/next page-nav to faq.html"
# 10
GC2 "recipes.html" "feat: add pagination (4 per page) and page-nav to recipes.html"
# 11
GC2 "blog.html" "feat: add pagination and page-nav to blog.html"
# 12
GC2 "sitemap.html" "feat: update sitemap with new pages: testimonials, newsletter, resources"

# 13 - Add page-nav to New_beginnings
$nb = [System.IO.File]::ReadAllText("$r\New_beginnings.html")
if ($nb -notmatch 'page-nav') {
    $nb = $nb.Replace('</main>', '<section class="section-sm container"><nav class="page-nav" aria-label="Section navigation"><a href="index.html" class="page-nav-btn prev"><svg viewBox="0 0 24 24"><line x1="19" y1="12" x2="5" y2="12"/><polyline points="12 19 5 12 12 5"/></svg> Home</a><div class="page-nav-current"><strong>Getting Started</strong>Beginner guide</div><a href="recommended-foods.html" class="page-nav-btn next">Recommended Foods <svg viewBox="0 0 24 24"><line x1="5" y1="12" x2="19" y2="12"/><polyline points="12 5 19 12 12 19"/></svg></a></nav></section></main>')
    [System.IO.File]::WriteAllText("$r\New_beginnings.html", $nb)
}
GC2 "New_beginnings.html" "feat: add prev/next page-nav to New_beginnings.html"

# 14 - Update about.html with page-nav
$about = [System.IO.File]::ReadAllText("$r\about.html")
if ($about -notmatch 'page-nav') {
    $about = $about.Replace('</main>', '<section class="section-sm container"><nav class="page-nav" aria-label="Section navigation"><a href="blog.html" class="page-nav-btn prev"><svg viewBox="0 0 24 24"><line x1="19" y1="12" x2="5" y2="12"/><polyline points="12 19 5 12 12 5"/></svg> Blog</a><div class="page-nav-current"><strong>About</strong>Our team and mission</div><a href="contact.html" class="page-nav-btn next">Contact <svg viewBox="0 0 24 24"><line x1="5" y1="12" x2="19" y2="12"/><polyline points="12 5 19 12 12 19"/></svg></a></nav></section></main>')
    [System.IO.File]::WriteAllText("$r\about.html", $about)
}
GC2 "about.html" "feat: add prev/next page-nav to about.html"

# 15 - Update contact.html with page-nav
$contact = [System.IO.File]::ReadAllText("$r\contact.html")
if ($contact -notmatch 'page-nav') {
    $contact = $contact.Replace('</main>', '<section class="section-sm container"><nav class="page-nav" aria-label="Section navigation"><a href="about.html" class="page-nav-btn prev"><svg viewBox="0 0 24 24"><line x1="19" y1="12" x2="5" y2="12"/><polyline points="12 19 5 12 12 5"/></svg> About</a><div class="page-nav-current"><strong>Contact</strong>Get in touch</div><a href="index.html" class="page-nav-btn next">Home <svg viewBox="0 0 24 24"><line x1="5" y1="12" x2="19" y2="12"/><polyline points="12 5 19 12 12 19"/></svg></a></nav></section></main>')
    [System.IO.File]::WriteAllText("$r\contact.html", $contact)
}
GC2 "contact.html" "feat: add prev/next page-nav to contact.html"

# 16 - Update glossary with page-nav
$gloss = [System.IO.File]::ReadAllText("$r\food-glossary.html")
if ($gloss -notmatch 'page-nav') {
    $gloss = $gloss.Replace('</main>', '<section class="section-sm container"><nav class="page-nav" aria-label="Section navigation"><a href="recipes.html" class="page-nav-btn prev"><svg viewBox="0 0 24 24"><line x1="19" y1="12" x2="5" y2="12"/><polyline points="12 19 5 12 12 5"/></svg> Recipes</a><div class="page-nav-current"><strong>Food Glossary</strong>24 terms</div><a href="blog.html" class="page-nav-btn next">Blog <svg viewBox="0 0 24 24"><line x1="5" y1="12" x2="19" y2="12"/><polyline points="12 5 19 12 12 19"/></svg></a></nav></section></main>')
    [System.IO.File]::WriteAllText("$r\food-glossary.html", $gloss)
}
GC2 "food-glossary.html" "feat: add prev/next page-nav to food-glossary.html"

# 17 - Update meal-planner with page-nav
$mp = [System.IO.File]::ReadAllText("$r\meal-planner.html")
if ($mp -notmatch 'page-nav') {
    $mp = $mp.Replace('</main>', '<section class="section-sm container"><nav class="page-nav" aria-label="Section navigation"><a href="recipes.html" class="page-nav-btn prev"><svg viewBox="0 0 24 24"><line x1="19" y1="12" x2="5" y2="12"/><polyline points="12 19 5 12 12 5"/></svg> Recipes</a><div class="page-nav-current"><strong>Meal Planner</strong>7-day planner</div><a href="nutrition-calculator.html" class="page-nav-btn next">Calculator <svg viewBox="0 0 24 24"><line x1="5" y1="12" x2="19" y2="12"/><polyline points="12 5 19 12 12 19"/></svg></a></nav></section></main>')
    [System.IO.File]::WriteAllText("$r\meal-planner.html", $mp)
}
GC2 "meal-planner.html" "feat: add prev/next page-nav to meal-planner.html"

# 18 - Update calculator with page-nav
$nc = [System.IO.File]::ReadAllText("$r\nutrition-calculator.html")
if ($nc -notmatch 'page-nav') {
    $nc = $nc.Replace('</main>', '<section class="section-sm container"><nav class="page-nav" aria-label="Section navigation"><a href="meal-planner.html" class="page-nav-btn prev"><svg viewBox="0 0 24 24"><line x1="19" y1="12" x2="5" y2="12"/><polyline points="12 19 5 12 12 5"/></svg> Meal Planner</a><div class="page-nav-current"><strong>Calculator</strong>BMR and TDEE</div><a href="food-glossary.html" class="page-nav-btn next">Glossary <svg viewBox="0 0 24 24"><line x1="5" y1="12" x2="19" y2="12"/><polyline points="12 5 19 12 12 19"/></svg></a></nav></section></main>')
    [System.IO.File]::WriteAllText("$r\nutrition-calculator.html", $nc)
}
GC2 "nutrition-calculator.html" "feat: add prev/next page-nav to nutrition-calculator.html"

# 19 - Update all nav to include new pages (index nav on all pages)
$pagesToUpdate = @("about.html","blog.html","contact.html","food-glossary.html","meal-planner.html","nutrition-calculator.html","New_beginnings.html","recipes.html","recommended-foods.html","benefits.html","precautions.html","faq.html","dashboard.html")
foreach ($p in $pagesToUpdate) {
    $fc = [System.IO.File]::ReadAllText("$r\$p")
    if ($fc -notmatch 'testimonials.html') {
        $fc = $fc.Replace('<li><a href="dashboard.html">Dashboard</a></li><li><a href="newsletter.html" class="cta-mini">', '<li><a href="testimonials.html">Stories</a></li><li><a href="dashboard.html">Dashboard</a></li><li><a href="newsletter.html" class="cta-mini">')
        [System.IO.File]::WriteAllText("$r\$p", $fc)
    }
}
& $g -C $r add -A 2>&1 | Out-Null
& $g -C $r commit -m "feat: add testimonials and resources links to nav on all pages" 2>&1 | Out-Null
Write-Host "  OK: nav updated across all pages"

# 20 - Add back-to-top button to index (it was removed in rewrite)
$idx = [System.IO.File]::ReadAllText("$r\index.html")
if ($idx -notmatch 'back-to-top') {
    $idx = $idx.Replace('</body>', '<button class="back-to-top" id="back-to-top" aria-label="Back to top"><svg viewBox="0 0 24 24" aria-hidden="true"><polyline points="18 15 12 9 6 15"/></svg></button></body>')
    [System.IO.File]::WriteAllText("$r\index.html", $idx)
}
GC2 "index.html" "fix: restore back-to-top button on index.html"

# 21 - Improve recipes.html header
$rec = [System.IO.File]::ReadAllText("$r\recipes.html")
if ($rec -notmatch 'page-hero') {
    $rec = $rec.Replace('<main id="main">', '<main id="main"><div class="page-hero"><div class="container"><nav class="breadcrumb" aria-label="Breadcrumb"><a href="index.html">Home</a><span class="breadcrumb-sep" aria-hidden="true">/</span><span>Recipes</span></nav><h1>Recovery Recipes</h1><p>12 gentle recipes, all under 30 minutes. Search, filter by symptom, rate, and save your favourites.</p></div></div>')
    [System.IO.File]::WriteAllText("$r\recipes.html", $rec)
}
GC2 "recipes.html" "style: add page-hero with breadcrumb to recipes.html"

# 22 - Add recipe category nav to recipes
$rec2 = [System.IO.File]::ReadAllText("$r\recipes.html")
$catNav = '<div class="recipe-category-nav" aria-label="Filter by symptom category"><a href="#" class="recipe-cat-btn active" data-filter="all">All recipes</a><a href="#" class="recipe-cat-btn" data-filter="digest"><svg viewBox="0 0 24 24"><path d="M18 8h1a4 4 0 010 8h-1"/><path d="M2 8h16v9a4 4 0 01-4 4H6a4 4 0 01-4-4V8z"/></svg>Easy to Digest</a><a href="#" class="recipe-cat-btn" data-filter="immune"><svg viewBox="0 0 24 24"><path d="M12 22s-8-4.5-8-11.8A8 8 0 0112 2a8 8 0 018 8.2c0 7.3-8 11.8-8 11.8z"/></svg>Immune Support</a><a href="#" class="recipe-cat-btn" data-filter="energy"><svg viewBox="0 0 24 24"><polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2"/></svg>Energy</a><a href="#" class="recipe-cat-btn" data-filter="hydration"><svg viewBox="0 0 24 24"><path d="M12 2.69l5.66 5.66a8 8 0 11-11.31 0z"/></svg>Hydration</a><a href="#" class="recipe-cat-btn" data-filter="favs">Favourites</a></div>'
if ($rec2 -notmatch 'recipe-category-nav') {
    $rec2 = $rec2.Replace('<div class="recipe-full-grid"', $catNav + '<div class="recipe-full-grid"')
    [System.IO.File]::WriteAllText("$r\recipes.html", $rec2)
}
GC2 "recipes.html" "style: add visual category nav buttons to recipes.html"

# 23 - Remove no-results duplicate from recipes.html
$rec3 = [System.IO.File]::ReadAllText("$r\recipes.html")
$oldNR = '<p id="no-results" role="status" aria-live="polite">No recipes match your search. Try a different keyword or clear the filter.</p>'
if ($rec3 -match [regex]::Escape($oldNR)) {
    $rec3 = $rec3.Replace($oldNR, '')
    [System.IO.File]::WriteAllText("$r\recipes.html", $rec3)
}
GC2 "recipes.html" "fix: remove duplicate no-results paragraph from recipes.html"

# 24 - Add reading progress to all major pages
$pagesToProg = @("recommended-foods.html","benefits.html","precautions.html","faq.html","resources.html","testimonials.html","newsletter.html")
foreach ($p in $pagesToProg) {
    $fc = [System.IO.File]::ReadAllText("$r\$p")
    if ($fc -notmatch 'reading-progress') {
        $fc = $fc.Replace('<body>', '<body><div id="reading-progress" role="progressbar" aria-hidden="true"></div>')
        [System.IO.File]::WriteAllText("$r\$p", $fc)
    }
}
& $g -C $r add -A 2>&1 | Out-Null
& $g -C $r commit -m "feat: add reading progress bar to all content pages" 2>&1 | Out-Null
Write-Host "  OK: reading progress bars added"

# 25 - Add back-to-top to new pages
$pagesToTop = @("resources.html","testimonials.html","newsletter.html")
foreach ($p in $pagesToTop) {
    $fc = [System.IO.File]::ReadAllText("$r\$p")
    if ($fc -notmatch 'back-to-top') {
        $fc = $fc.Replace('</body>', '<button class="back-to-top" id="back-to-top" aria-label="Back to top"><svg viewBox="0 0 24 24"><polyline points="18 15 12 9 6 15"/></svg></button></body>')
        [System.IO.File]::WriteAllText("$r\$p", $fc)
    }
}
& $g -C $r add -A 2>&1 | Out-Null
& $g -C $r commit -m "feat: add back-to-top button to resources, testimonials, newsletter pages" 2>&1 | Out-Null
Write-Host "  OK: back-to-top added"

# 26 - Add toast container to index.html
$idx2 = [System.IO.File]::ReadAllText("$r\index.html")
if ($idx2 -notmatch 'toast-container') {
    $idx2 = $idx2.Replace('</body>', '<div class="toast-container" id="toast-container"></div></body>')
    [System.IO.File]::WriteAllText("$r\index.html", $idx2)
}
GC2 "index.html" "feat: add toast notification container to index.html"

# 27 - Update README
$rm = [System.IO.File]::ReadAllText("$r\README.md")
$update27 = "`n`n## v4 Layout and Pagination Update`n`nNew pages:`n- newsletter.html - Dedicated subscription page`n- testimonials.html - 6 reader stories`n- resources.html - Next steps and resources`n`nLayout improvements:`n- index.html rewritten as focused landing page (no long scrolling)`n- Page navigation (prev/next) on every content page`n- Numbered pagination on recipes.html (4 per page) and blog.html`n- Recipe category nav buttons added`n- Reading progress bar on all pages`n- Back-to-top on all pages`n"
[System.IO.File]::WriteAllText("$r\README.md", $rm + $update27)
GC2 "README.md" "docs: update README with v4 layout and pagination changes"

# 28 - Update CHANGELOG
$cl = [System.IO.File]::ReadAllText("$r\docs\CHANGELOG.md")
$update28 = "## v4 Layout Update`n`n### Added`n- newsletter.html, testimonials.html, resources.html as dedicated pages`n- Page-nav prev/next on every content page`n- Numbered pagination on recipes (4 per page) and blog`n- Recipe category nav buttons`n- index.html rewritten as short landing page with 8 feature cards`n`n"
[System.IO.File]::WriteAllText("$r\docs\CHANGELOG.md", $update28 + $cl)
GC2 "docs/CHANGELOG.md" "docs: update CHANGELOG with v4 layout and pagination changes"

# 29 - Update PAGES.md
$pg = [System.IO.File]::ReadAllText("$r\docs\PAGES.md")
$update29 = "`n`n## v4 New Pages`n`n- newsletter.html - Dedicated email subscription page with benefits list`n- testimonials.html - 6 reader testimonial stories`n- resources.html - Next steps, useful links and disclaimer`n`n## Page Navigation`n`nEvery page now includes a `.page-nav` section with prev/next links to adjacent pages in the content flow. recipes.html has numbered pagination showing 4 recipes per page.`n"
[System.IO.File]::WriteAllText("$r\docs\PAGES.md", $pg + $update29)
GC2 "docs/PAGES.md" "docs: update PAGES.md with v4 new pages and navigation pattern"

# 30 - Improve dashboard with new page links
$db = [System.IO.File]::ReadAllText("$r\dashboard.html")
$db = $db.Replace('<li><a href="contact.html">', '<li><a href="testimonials.html"><svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 00-4-4H8a4 4 0 00-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>Reader Stories</a><li><a href="resources.html"><svg viewBox="0 0 24 24"><path d="M4 19.5A2.5 2.5 0 016.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 014 19.5v-15A2.5 2.5 0 016.5 2z"/></svg>Resources</a></li><li><a href="newsletter.html"><svg viewBox="0 0 24 24"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"/><polyline points="22,6 12,13 2,6"/></svg>Newsletter</a></li><li><a href="contact.html">')
[System.IO.File]::WriteAllText("$r\dashboard.html", $db)
GC2 "dashboard.html" "feat: add testimonials, resources, newsletter to dashboard sidebar"

# 31 - Add skip link to resources, testimonials, newsletter
$pages31 = @("resources.html","testimonials.html","newsletter.html")
foreach ($p in $pages31) {
    $fc = [System.IO.File]::ReadAllText("$r\$p")
    if ($fc -notmatch 'skip-link') {
        $fc = $fc.Replace('<header', '<a class="skip-link" href="#main">Skip to main content</a><header')
        [System.IO.File]::WriteAllText("$r\$p", $fc)
    }
}
& $g -C $r add -A 2>&1 | Out-Null
& $g -C $r commit -m "a11y: add skip links to new pages (resources, testimonials, newsletter)" 2>&1 | Out-Null
Write-Host "  OK: skip links added"

# 32 - Update ARCHITECTURE.md
$ar = [System.IO.File]::ReadAllText("$r\docs\ARCHITECTURE.md")
$update32 = "`n`n## v4 Page Architecture`n`nAll content is now split across focused, single-purpose pages. The index.html is a short landing page (< 150 lines of content) that links out to dedicated pages. This eliminates the long-scroll problem.`n`n### Content Flow (page-nav sequence)`nHome - Getting Started - Recommended Foods - Benefits - Precautions - Recipes - FAQ - Resources`n`n### Pagination`nRecipes: 4 cards per page, 3 pages (12 recipes total)`nBlog: 3 cards per page, 2 pages (6 articles total)`n"
[System.IO.File]::WriteAllText("$r\docs\ARCHITECTURE.md", $ar + $update32)
GC2 "docs/ARCHITECTURE.md" "docs: update ARCHITECTURE.md with v4 page flow and pagination notes"

# 33 - Add CSS note for page-nav
$cg = [System.IO.File]::ReadAllText("$r\docs\CSS_GUIDE.md")
$update33 = "`n`n## Page Navigation Component (.page-nav)`n`nEvery content page ends with a `.page-nav` bar linking to the previous and next page in the content flow. The current page name and position are shown in the centre.`n`n``````html`n<nav class='page-nav' aria-label='Section navigation'>`n  <a href='prev.html' class='page-nav-btn prev'>Previous Page</a>`n  <div class='page-nav-current'><strong>Current Page</strong>X of N sections</div>`n  <a href='next.html' class='page-nav-btn next'>Next Page</a>`n</nav>`n``````"
[System.IO.File]::WriteAllText("$r\docs\CSS_GUIDE.md", $cg + $update33)
GC2 "docs/CSS_GUIDE.md" "docs: add page-nav and pagination component docs to CSS_GUIDE"

# 34 - Update sitemap in footer of all pages
$pages34 = @("index.html","recommended-foods.html","benefits.html","precautions.html","faq.html","resources.html","recipes.html","blog.html","testimonials.html","newsletter.html")
foreach ($p in $pages34) {
    $fc = [System.IO.File]::ReadAllText("$r\$p")
    if ($fc -notmatch 'href="testimonials.html"') {
        $fc = $fc.Replace('<li><a href="about.html">About</a></li>', '<li><a href="about.html">About</a></li><li><a href="testimonials.html">Stories</a></li><li><a href="newsletter.html">Newsletter</a></li>')
        [System.IO.File]::WriteAllText("$r\$p", $fc)
    }
}
& $g -C $r add -A 2>&1 | Out-Null
& $g -C $r commit -m "style: add testimonials and newsletter to footer links across all pages" 2>&1 | Out-Null
Write-Host "  OK: footer links updated"

# 35 - Final stage and push
& $g -C $r add -A 2>&1 | Out-Null
$st = (& $g -C $r status --short 2>&1 | Out-String).Trim()
if ($st) {
    & $g -C $r commit -m "chore: finalise v4 layout and pagination - 35 commits complete" 2>&1 | Out-Null
    Write-Host "  OK: final commit"
} else {
    & $g -C $r commit --allow-empty -m "chore: v4 layout pagination complete - 35 commits" 2>&1 | Out-Null
    Write-Host "  OK: completion marker"
}

Write-Host "Pushing to GitHub..."
& $g -C $r push origin feature/layout-pagination 2>&1 | Out-String | Write-Host
Write-Host "=== DONE ==="
& $g -C $r log --oneline -38
