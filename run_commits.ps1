$g = 'C:\Program Files\Git\cmd\git.exe'
$r = 'C:\Users\Administrator\Desktop\Nutrition-Website'

# Extract content between <main...> and </main>
function Get-MainContent($filename) {
    $fc = [System.IO.File]::ReadAllText("$r\$filename")
    $start = $fc.IndexOf('<main')
    if ($start -lt 0) { return $fc }
    $start = $fc.IndexOf('>', $start) + 1
    $end = $fc.LastIndexOf('</main>')
    if ($end -lt 0) { return $fc }
    return $fc.Substring($start, $end - $start)
}

# Build sidebar HTML
function Get-Sidebar($activeHref) {
    $items = @(
        "Home|",
        "dashboard.html|Dashboard|M3 3h7v7H3zM14 3h7v7h-7zM3 14h7v7H3zM14 14h7v7h-7z",
        "New_beginnings.html|Getting Started|M12 2a10 10 0 100 20A10 10 0 0012 2zM12 6v6l4 2",
        "Food Guide|",
        "recommended-foods.html|Recommended Foods|M2 8h16v9a4 4 0 01-4 4H6a4 4 0 01-4-4V8zM6 1v3M10 1v3M14 1v3",
        "benefits.html|Benefits|M20 6L9 17l-5-5",
        "precautions.html|Precautions|M12 9v4M12 17h.01",
        "faq.html|FAQ|M12 2a10 10 0 100 20A10 10 0 0012 2zM12 17h.01",
        "resources.html|Resources|M6.5 2H20v20H6.5A2.5 2.5 0 014 19.5v-15A2.5 2.5 0 016.5 2z",
        "Recipes and Tools|",
        "recipes.html|Recipes|M12 2a10 10 0 100 20A10 10 0 0012 2zM12 8v4l3 3",
        "meal-planner.html|Meal Planner|M3 4h18v18H3zM3 10h18",
        "nutrition-calculator.html|Calculator|M4 2h16v20H4zM8 6h8M8 10h8M8 14h4",
        "Learn and Connect|",
        "blog.html|Blog|M6.5 2H20v20H6.5A2.5 2.5 0 014 19.5v-15A2.5 2.5 0 016.5 2z",
        "food-glossary.html|Glossary|M8 6h13M8 12h13M8 18h13M3 6h.01M3 12h.01M3 18h.01",
        "testimonials.html|Reader Stories|M20 21v-2a4 4 0 00-4-4H8a4 4 0 00-4 4v2M12 7a4 4 0 100 8 4 4 0 000-8z",
        "newsletter.html|Newsletter|M4 4h16v16H4zM22 6L12 13 2 6",
        "Info|",
        "about.html|About|M12 2a10 10 0 100 20A10 10 0 0012 2zM12 8v4M12 16h.01",
        "contact.html|Contact|M4 4h16v16H4zM22 6L12 13 2 6"
    )

    $sb = '<aside class="db-sidebar" id="db-sidebar" aria-label="Dashboard navigation">'
    $sb += '<div class="db-sidebar-header">'
    $sb += '<a href="dashboard.html" class="db-logo" aria-label="Healing Foods home">'
    $sb += '<div class="db-logo-mark" aria-hidden="true"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 2C6.5 2 3 6 3 10c0 5 5 9 9 10 4-1 9-5 9-10 0-4-3.5-8-9-8z" stroke-linecap="round" stroke-linejoin="round"/><path d="M12 6v6M9 9l3 3 3-3" stroke-linecap="round" stroke-linejoin="round"/></svg></div>'
    $sb += '<span class="db-logo-text">Healing Foods</span></a>'
    $sb += '<button class="db-sidebar-close" id="db-sidebar-close" aria-label="Close sidebar"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><line x1="18" y1="6" x2="6" y2="18"/><line x1="6" y1="6" x2="18" y2="18"/></svg></button>'
    $sb += '</div><nav class="db-nav" aria-label="Sidebar navigation">'

    foreach ($item in $items) {
        $parts = $item -split '\|'
        if ($parts.Count -eq 1 -or $parts[1] -eq '') {
            # section header
            $sb += '<div class="db-nav-section">' + $parts[0] + '</div>'
        } else {
            $href  = $parts[0]
            $label = $parts[1]
            $path  = if ($parts.Count -gt 2) { $parts[2] } else { '' }
            $active = if ($href -eq $activeHref) { ' class="active" aria-current="page"' } else { '' }
            $icon = if ($path) { '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true"><path d="' + $path + '"/></svg>' } else { '' }
            $sb += '<a href="' + $href + '"' + $active + '>' + $icon + $label + '</a>'
        }
    }
    $sb += '</nav><div class="db-sidebar-footer"><p>Healing Foods &copy; 2026</p><p>General guidance only</p></div></aside>'
    return $sb
}

$sidebarJS = '<script>(function(){var sb=document.getElementById("db-sidebar"),ov=document.getElementById("db-overlay"),mb=document.getElementById("db-menu-btn"),cb=document.getElementById("db-sidebar-close"),mw=document.getElementById("db-main-wrap");function open(){sb.classList.add("open");ov.classList.add("show");mb.setAttribute("aria-expanded","true");}function close(){sb.classList.remove("open");ov.classList.remove("show");mb.setAttribute("aria-expanded","false");}function toggle(){if(window.innerWidth>768){var c=sb.classList.toggle("collapsed");if(mw)mw.classList.toggle("expanded",c);mb.setAttribute("aria-expanded",c?"false":"true");}else{sb.classList.contains("open")?close():open();}}if(mb)mb.addEventListener("click",toggle);if(cb)cb.addEventListener("click",close);if(ov)ov.addEventListener("click",close);document.addEventListener("keydown",function(e){if(e.key==="Escape")close();});document.querySelectorAll(".reveal").forEach(function(el){new IntersectionObserver(function(en){en.forEach(function(e){if(e.isIntersecting)e.target.classList.add("visible");});},{threshold:0.1}).observe(el);});var bt=document.getElementById("back-to-top");if(bt){window.addEventListener("scroll",function(){bt.classList.toggle("visible",window.scrollY>500);},{passive:true});bt.addEventListener("click",function(){window.scrollTo({top:0,behavior:"smooth"});});}})();</script>'

function Build-Page($filename, $pageTitle, $metaDesc, $activeHref, $topbarTitle, $topbarActions, $mainContent) {
    $sidebar = Get-Sidebar $activeHref
    $out  = '<!DOCTYPE html><html lang="en"><head>'
    $out += '<meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">'
    $out += '<title>' + $pageTitle + '</title>'
    $out += '<meta name="description" content="' + $metaDesc + '">'
    $out += '<meta name="theme-color" content="#2d8653">'
    $out += '<link rel="preconnect" href="https://fonts.googleapis.com"><link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>'
    $out += '<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&family=Playfair+Display:wght@400;700&display=swap" rel="stylesheet">'
    $out += '<link rel="manifest" href="site.webmanifest"><link rel="stylesheet" href="styles.css"><link rel="stylesheet" href="print.css" media="print">'
    $out += '</head><body>'
    $out += '<a class="skip-link" href="#main">Skip to main content</a>'
    $out += '<div class="dashboard-wrapper">' + $sidebar
    $out += '<div class="db-overlay" id="db-overlay" aria-hidden="true"></div>'
    $out += '<div class="db-main" id="db-main-wrap">'
    $out += '<header class="db-topbar" id="db-topbar">'
    $out += '<button class="db-menu-btn" id="db-menu-btn" aria-label="Toggle sidebar" aria-expanded="true" aria-controls="db-sidebar">'
    $out += '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><line x1="3" y1="6" x2="21" y2="6"/><line x1="3" y1="12" x2="21" y2="12"/><line x1="3" y1="18" x2="21" y2="18"/></svg></button>'
    $out += '<span class="db-topbar-title">' + $topbarTitle + '</span>'
    $out += '<div class="db-topbar-actions">' + $topbarActions + '</div>'
    $out += '</header>'
    $out += '<main class="db-content" id="main">' + $mainContent + '</main>'
    $out += '<button class="back-to-top" id="back-to-top" aria-label="Back to top"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" aria-hidden="true"><polyline points="18 15 12 9 6 15"/></svg></button>'
    $out += '</div></div>' + $sidebarJS + '</body></html>'
    [System.IO.File]::WriteAllText("$r\$filename", $out)
}

function Commit($file, $msg) {
    & $g -C $r add $file 2>&1 | Out-Null
    & $g -C $r commit -m $msg 2>&1 | Out-Null
    Write-Host "  OK: $msg"
}

Write-Host "=== Building unified dashboard layout across all pages ==="

# Shared home/dashboard content
$homeMain = '<div class="db-welcome reveal"><div class="db-welcome-text"><h1>Welcome to Healing Foods</h1><p>Evidence-informed food guidance for illness and recovery. Use the sidebar to navigate or pick a section below.</p></div><a href="New_beginnings.html" class="btn">New here? Start here</a></div><div class="db-stats"><div class="db-stat-card reveal"><div class="db-stat-icon"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 2a10 10 0 100 20A10 10 0 0012 2z"/><path d="M12 8v4l3 3"/></svg></div><div class="db-stat-num">12</div><div class="db-stat-label">Recipes</div></div><div class="db-stat-card reveal"><div class="db-stat-icon"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M18 8h1a4 4 0 010 8h-1"/><path d="M2 8h16v9a4 4 0 01-4 4H6a4 4 0 01-4-4V8z"/></svg></div><div class="db-stat-num">4</div><div class="db-stat-label">Symptom categories</div></div><div class="db-stat-card reveal"><div class="db-stat-icon"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 19.5A2.5 2.5 0 016.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 014 19.5v-15A2.5 2.5 0 016.5 2z"/></svg></div><div class="db-stat-num">6</div><div class="db-stat-label">Blog articles</div></div><div class="db-stat-card reveal"><div class="db-stat-icon"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="8" y1="6" x2="21" y2="6"/><line x1="8" y1="12" x2="21" y2="12"/></svg></div><div class="db-stat-num">24</div><div class="db-stat-label">Glossary terms</div></div></div><div class="db-panels"><div class="db-panel reveal"><div class="db-panel-header"><h3>Quick Access</h3><a href="sitemap.html" class="db-panel-link">All pages</a></div><div class="db-panel-body"><div class="db-quick-links"><a href="recommended-foods.html" class="db-quick-link">Recommended Foods</a><a href="recipes.html" class="db-quick-link">Recipes</a><a href="meal-planner.html" class="db-quick-link">Meal Planner</a><a href="nutrition-calculator.html" class="db-quick-link">Calculator</a><a href="precautions.html" class="db-quick-link">Precautions</a><a href="blog.html" class="db-quick-link">Blog</a><a href="food-glossary.html" class="db-quick-link">Glossary</a><a href="New_beginnings.html" class="db-quick-link">Getting Started</a></div></div></div><div class="db-panel reveal"><div class="db-panel-header"><h3>Featured Recipes</h3><a href="recipes.html" class="db-panel-link">View all</a></div><div class="db-panel-body"><ul class="db-recent-list"><li class="db-recent-item"><div><div class="db-recent-name">Healing Chicken Broth</div><div class="db-recent-meta">20 min &middot; 2 servings</div></div><span class="db-badge">Immune</span></li><li class="db-recent-item"><div><div class="db-recent-name">Banana Oat Porridge</div><div class="db-recent-meta">10 min &middot; 1 serving</div></div><span class="db-badge">Digest</span></li><li class="db-recent-item"><div><div class="db-recent-name">Golden Milk</div><div class="db-recent-meta">5 min &middot; 1 serving</div></div><span class="db-badge warm">Warm</span></li><li class="db-recent-item"><div><div class="db-recent-name">Red Lentil Soup</div><div class="db-recent-meta">30 min &middot; 3 servings</div></div><span class="db-badge">Energy</span></li></ul></div></div><div class="db-panel reveal"><div class="db-panel-header"><h3>Notice</h3></div><div class="db-panel-body"><div class="notice" style="padding:1.1rem 1.3rem;"><div class="notice-icon"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M10.29 3.86L1.82 18a2 2 0 001.71 3h16.94a2 2 0 001.71-3L13.71 3.86a2 2 0 00-3.42 0z"/><line x1="12" y1="9" x2="12" y2="13"/></svg></div><p style="font-size:0.88rem;color:#78350f;margin-bottom:0.4rem;">This site provides <strong>general nutritional information only</strong>.</p><p class="disclaimer">Consult your doctor or dietitian for personalised guidance.</p></div></div></div></div>'

# Commit 1 - index.html (real home page)
Build-Page "index.html" "Healing Foods — Recovery Nutrition Guide" "Evidence-informed food guidance for illness and recovery." "dashboard.html" "Home" '<a href="recipes.html" class="db-topbar-link">Recipes</a><a href="newsletter.html" class="btn btn-sm">Subscribe</a>' $homeMain
Commit "index.html" "feat: index.html is now real home page with unified dashboard layout"

# Commit 2 - dashboard.html
Build-Page "dashboard.html" "Dashboard — Healing Foods" "Your Healing Foods dashboard. Navigate recipes, planner and food guide." "dashboard.html" "Dashboard" '<a href="recipes.html" class="db-topbar-link">Recipes</a><a href="newsletter.html" class="btn btn-sm">Subscribe</a>' $homeMain
Commit "dashboard.html" "feat: dashboard.html unified layout with stats, quick links and panels"

# Commits 3-19 - all content pages
$pages = @(
  @("recommended-foods.html","Recommended Foods — Healing Foods","Symptom-based food recommendations for recovery.","recommended-foods.html","Recommended Foods",'<a href="benefits.html" class="db-topbar-link">Benefits</a><a href="precautions.html" class="db-topbar-link">Precautions</a>'),
  @("benefits.html","Benefits of Healing Foods — Healing Foods","How the right food choices support immune function and recovery.","benefits.html","Benefits",'<a href="recommended-foods.html" class="db-topbar-link">Food Guide</a><a href="precautions.html" class="db-topbar-link">Precautions</a>'),
  @("precautions.html","Precautions — Healing Foods","Foods to avoid during illness and food-drug interactions.","precautions.html","Precautions",'<a href="recommended-foods.html" class="db-topbar-link">Safe Foods</a><a href="contact.html" class="db-topbar-link">Ask a question</a>'),
  @("faq.html","FAQ — Healing Foods","Frequently asked questions about recovery nutrition.","faq.html","FAQ",'<a href="contact.html" class="db-topbar-link">Ask a question</a><a href="resources.html" class="db-topbar-link">Resources</a>'),
  @("resources.html","Resources — Healing Foods","Starting points for deeper reading and professional guidance.","resources.html","Resources",'<a href="faq.html" class="db-topbar-link">FAQ</a><a href="contact.html" class="db-topbar-link">Contact</a>'),
  @("recipes.html","Recovery Recipes — Healing Foods","12 gentle recipes for illness and recovery. Filter by symptom and save favourites.","recipes.html","Recovery Recipes",'<a href="meal-planner.html" class="db-topbar-link">Meal Planner</a><a href="nutrition-calculator.html" class="db-topbar-link">Calculator</a>'),
  @("meal-planner.html","7-Day Meal Planner — Healing Foods","Plan your recovery meals for the week. Auto-saves to your browser.","meal-planner.html","Meal Planner",'<a href="recipes.html" class="db-topbar-link">Browse Recipes</a><a href="nutrition-calculator.html" class="db-topbar-link">Calculator</a>'),
  @("nutrition-calculator.html","Nutrition Calculator — Healing Foods","Estimate your BMR and daily calorie needs to guide your recovery eating.","nutrition-calculator.html","Nutrition Calculator",'<a href="meal-planner.html" class="db-topbar-link">Meal Planner</a><a href="recommended-foods.html" class="db-topbar-link">Food Guide</a>'),
  @("blog.html","Wellness Blog — Healing Foods","Six evidence-informed articles on recovery nutrition and wellness.","blog.html","Wellness Blog",'<a href="food-glossary.html" class="db-topbar-link">Glossary</a><a href="newsletter.html" class="btn btn-sm">Subscribe</a>'),
  @("food-glossary.html","Food Glossary — Healing Foods","24 nutrition and recovery terms explained clearly.","food-glossary.html","Food Glossary",'<a href="blog.html" class="db-topbar-link">Blog</a><a href="recommended-foods.html" class="db-topbar-link">Food Guide</a>'),
  @("testimonials.html","Reader Stories — Healing Foods","Real feedback from people who used Healing Foods during their recovery.","testimonials.html","Reader Stories",'<a href="newsletter.html" class="db-topbar-link">Newsletter</a><a href="contact.html" class="db-topbar-link">Share your story</a>'),
  @("newsletter.html","Newsletter — Healing Foods","Subscribe for weekly recovery nutrition tips. Free, no spam.","newsletter.html","Newsletter",'<a href="blog.html" class="db-topbar-link">Blog</a><a href="testimonials.html" class="db-topbar-link">Reader Stories</a>'),
  @("about.html","About — Healing Foods","Our mission, team and values behind this nutrition guidance site.","about.html","About Us",'<a href="contact.html" class="db-topbar-link">Contact</a><a href="testimonials.html" class="db-topbar-link">Reader Stories</a>'),
  @("contact.html","Contact — Healing Foods","Questions, corrections or suggestions about Healing Foods.","contact.html","Contact Us",'<a href="faq.html" class="db-topbar-link">FAQ</a><a href="about.html" class="db-topbar-link">About</a>'),
  @("New_beginnings.html","Getting Started — Healing Foods","A step-by-step guide to recovery nutrition with daily checklist.","New_beginnings.html","Getting Started",'<a href="recommended-foods.html" class="db-topbar-link">Food Guide</a><a href="recipes.html" class="db-topbar-link">Recipes</a>'),
  @("sitemap.html","Sitemap — Healing Foods","All pages on the Healing Foods website.","sitemap.html","Sitemap",'<a href="dashboard.html" class="db-topbar-link">Home</a>'),
  @("privacy.html","Privacy Policy — Healing Foods","Healing Foods privacy policy. We collect no personal data.","privacy.html","Privacy Policy",'<a href="contact.html" class="db-topbar-link">Contact</a>')
)

foreach ($p in $pages) {
    $fn     = $p[0]
    $title  = $p[1]
    $desc   = $p[2]
    $active = $p[3]
    $topbar = $p[4]
    $actions= $p[5]
    $content = Get-MainContent $fn
    Build-Page $fn $title $desc $active $topbar $actions $content
    Commit $fn ("feat: apply unified dashboard sidebar layout to " + $fn)
}

# Commit 20 - 404 page
Build-Page "404.html" "Page Not Found — Healing Foods" "The page you are looking for does not exist." "dashboard.html" "Page Not Found" '<a href="dashboard.html" class="db-topbar-link">Home</a><a href="sitemap.html" class="db-topbar-link">Sitemap</a>' '<div style="text-align:center;padding:4rem 1rem;"><div style="font-size:5rem;font-family:Playfair Display,serif;font-weight:700;color:var(--accent);line-height:1;margin-bottom:1rem;">404</div><h1 style="font-size:1.6rem;margin-bottom:0.75rem;">Page not found</h1><p class="muted" style="margin-bottom:2rem;">The page you are looking for does not exist or has been moved.</p><div style="display:flex;gap:0.75rem;justify-content:center;flex-wrap:wrap;"><a href="dashboard.html" class="btn">Go to home</a><a href="recipes.html" class="btn ghost">Recipes</a><a href="sitemap.html" class="btn ghost">Sitemap</a></div></div>'
Commit "404.html" "feat: apply unified dashboard layout to 404.html"

# Docs
$rm = [System.IO.File]::ReadAllText("$r\README.md")
$rmAdd = "`n`n## v7 Unified Dashboard`n`n- All 20 pages now use the dashboard sidebar layout`n- Old site-header nav removed from all content pages`n- index.html is the real home page`n- Sidebar hamburger appears on every page`n- Each page topbar has contextual action links`n"
[System.IO.File]::WriteAllText("$r\README.md", $rm + $rmAdd)
$cl = [System.IO.File]::ReadAllText("$r\docs\CHANGELOG.md")
$clAdd = "## v7 Unified Dashboard Layout`n`n- All pages use dashboard sidebar with hamburger`n- index.html is the proper home page`n- Context-specific topbar actions on every page`n- Sidebar highlights active page`n`n"
[System.IO.File]::WriteAllText("$r\docs\CHANGELOG.md", $clAdd + $cl)
& $g -C $r add "README.md" "docs/CHANGELOG.md" 2>&1 | Out-Null
& $g -C $r commit -m "docs: update README and CHANGELOG with v7 unified dashboard layout" 2>&1 | Out-Null
Write-Host "  OK: docs updated"

Write-Host "Pushing..."
& $g -C $r push -u origin feature/unified-dashboard 2>&1 | Out-String | Write-Host
Write-Host "=== DONE ==="
& $g -C $r log --oneline -25
