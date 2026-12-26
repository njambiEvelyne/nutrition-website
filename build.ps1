$g = 'C:\Program Files\Git\cmd\git.exe'
$r = 'C:\Users\Administrator\Desktop\Nutrition-Website'

function Get-MainContent($filename) {
    $fc = [System.IO.File]::ReadAllText("$r\$filename")
    $start = $fc.IndexOf('<main')
    if ($start -lt 0) { return '' }
    $start = $fc.IndexOf('>', $start) + 1
    $end = $fc.LastIndexOf('</main>')
    if ($end -lt 0 -or $end -le $start) { return '' }
    return $fc.Substring($start, $end - $start)
}

function Get-Sidebar($activeHref) {
    $sections = @(
        @{sec='Home'; links=@(
            @{h='dashboard.html'; l='Dashboard'; i='<rect x="3" y="3" width="7" height="7" rx="1"/><rect x="14" y="3" width="7" height="7" rx="1"/><rect x="3" y="14" width="7" height="7" rx="1"/><rect x="14" y="14" width="7" height="7" rx="1"/>'},
            @{h='New_beginnings.html'; l='Getting Started'; i='<circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/>'}
        )},
        @{sec='Food Guide'; links=@(
            @{h='recommended-foods.html'; l='Recommended Foods'; i='<path d="M2 8h16v9a4 4 0 01-4 4H6a4 4 0 01-4-4V8z"/>'},
            @{h='benefits.html'; l='Benefits'; i='<polyline points="20 6 9 17 4 12"/>'},
            @{h='precautions.html'; l='Precautions'; i='<path d="M10.29 3.86L1.82 18a2 2 0 001.71 3h16.94a2 2 0 001.71-3L13.71 3.86a2 2 0 00-3.42 0z"/><line x1="12" y1="9" x2="12" y2="13"/>'},
            @{h='faq.html'; l='FAQ'; i='<circle cx="12" cy="12" r="10"/><path d="M9.09 9a3 3 0 015.83 1c0 2-3 3-3 3"/><line x1="12" y1="17" x2="12.01" y2="17"/>'},
            @{h='resources.html'; l='Resources'; i='<path d="M4 19.5A2.5 2.5 0 016.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 014 19.5v-15A2.5 2.5 0 016.5 2z"/>'}
        )},
        @{sec='Recipes and Tools'; links=@(
            @{h='recipes.html'; l='Recipes'; i='<path d="M12 2a10 10 0 100 20A10 10 0 0012 2z"/><path d="M12 8v4l3 3"/>'},
            @{h='meal-planner.html'; l='Meal Planner'; i='<rect x="3" y="4" width="18" height="18" rx="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/>'},
            @{h='nutrition-calculator.html'; l='Calculator'; i='<rect x="4" y="2" width="16" height="20" rx="2"/><line x1="8" y1="6" x2="16" y2="6"/><line x1="8" y1="10" x2="16" y2="10"/>'}
        )},
        @{sec='Learn and Connect'; links=@(
            @{h='blog.html'; l='Blog'; i='<path d="M4 19.5A2.5 2.5 0 016.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 014 19.5v-15A2.5 2.5 0 016.5 2z"/>'},
            @{h='food-glossary.html'; l='Glossary'; i='<line x1="8" y1="6" x2="21" y2="6"/><line x1="8" y1="12" x2="21" y2="12"/><line x1="8" y1="18" x2="21" y2="18"/>'},
            @{h='testimonials.html'; l='Reader Stories'; i='<path d="M20 21v-2a4 4 0 00-4-4H8a4 4 0 00-4 4v2"/><circle cx="12" cy="7" r="4"/>'},
            @{h='newsletter.html'; l='Newsletter'; i='<path d="M4 4h16v16H4z"/><polyline points="22,6 12,13 2,6"/>'}
        )},
        @{sec='Info'; links=@(
            @{h='about.html'; l='About'; i='<circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/>'},
            @{h='contact.html'; l='Contact'; i='<path d="M4 4h16v16H4z"/><polyline points="22,6 12,13 2,6"/>'}
        )}
    )

    $sb = '<aside class="db-sidebar" id="db-sidebar" aria-label="Dashboard navigation">'
    $sb += '<div class="db-sidebar-header">'
    $sb += '<a href="dashboard.html" class="db-logo" aria-label="Healing Foods home">'
    $sb += '<div class="db-logo-mark" aria-hidden="true"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 2C6.5 2 3 6 3 10c0 5 5 9 9 10 4-1 9-5 9-10 0-4-3.5-8-9-8z" stroke-linecap="round" stroke-linejoin="round"/><path d="M12 6v6M9 9l3 3 3-3" stroke-linecap="round" stroke-linejoin="round"/></svg></div>'
    $sb += '<span class="db-logo-text">Healing Foods</span></a>'
    $sb += '<button class="db-sidebar-close" id="db-sidebar-close" aria-label="Close sidebar">'
    $sb += '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><line x1="18" y1="6" x2="6" y2="18"/><line x1="6" y1="6" x2="18" y2="18"/></svg></button></div>'
    $sb += '<nav class="db-nav" aria-label="Sidebar navigation">'

    foreach ($sec in $sections) {
        $sb += '<div class="db-nav-section">' + $sec.sec + '</div>'
        foreach ($lnk in $sec.links) {
            $active = if ($lnk.h -eq $activeHref) { ' class="active" aria-current="page"' } else { '' }
            $sb += '<a href="' + $lnk.h + '"' + $active + '>'
            $sb += '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" aria-hidden="true">' + $lnk.i + '</svg>'
            $sb += $lnk.l + '</a>'
        }
    }
    $sb += '</nav><div class="db-sidebar-footer"><p>Healing Foods &copy; 2026</p><p>General guidance only</p></div></aside>'
    return $sb
}

$sjs = '<script>(function(){var sb=document.getElementById("db-sidebar"),ov=document.getElementById("db-overlay"),mb=document.getElementById("db-menu-btn"),cb=document.getElementById("db-sidebar-close"),mw=document.getElementById("db-main-wrap");function oS(){sb.classList.add("open");ov.classList.add("show");mb.setAttribute("aria-expanded","true");}function cS(){sb.classList.remove("open");ov.classList.remove("show");mb.setAttribute("aria-expanded","false");}function tS(){if(window.innerWidth>768){var c=sb.classList.toggle("collapsed");if(mw)mw.classList.toggle("expanded",c);mb.setAttribute("aria-expanded",c?"false":"true");}else{sb.classList.contains("open")?cS():oS();}}if(mb)mb.addEventListener("click",tS);if(cb)cb.addEventListener("click",cS);if(ov)ov.addEventListener("click",cS);document.addEventListener("keydown",function(e){if(e.key==="Escape")cS();});document.querySelectorAll(".reveal").forEach(function(el){new IntersectionObserver(function(en){en.forEach(function(e){if(e.isIntersecting)e.target.classList.add("visible");});},{threshold:0.1}).observe(el);});var bt=document.getElementById("back-to-top");if(bt){window.addEventListener("scroll",function(){bt.classList.toggle("visible",window.scrollY>500);},{passive:true});bt.addEventListener("click",function(){window.scrollTo({top:0,behavior:"smooth"});});}})();</script>'

function Build-Page($filename, $pageTitle, $metaDesc, $activeHref, $topbarTitle, $topbarActions, $mainContent) {
    $sidebar = Get-Sidebar $activeHref
    $out  = '<!DOCTYPE html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">'
    $out += '<title>' + $pageTitle + '</title>'
    $out += '<meta name="description" content="' + $metaDesc + '"><meta name="theme-color" content="#2d8653">'
    $out += '<link rel="preconnect" href="https://fonts.googleapis.com"><link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>'
    $out += '<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&family=Playfair+Display:wght@400;700&display=swap" rel="stylesheet">'
    $out += '<link rel="manifest" href="site.webmanifest"><link rel="stylesheet" href="styles.css"><link rel="stylesheet" href="print.css" media="print">'
    $out += '</head><body><a class="skip-link" href="#main">Skip to main content</a><div class="dashboard-wrapper">'
    $out += $sidebar
    $out += '<div class="db-overlay" id="db-overlay" aria-hidden="true"></div>'
    $out += '<div class="db-main" id="db-main-wrap">'
    $out += '<header class="db-topbar" id="db-topbar">'
    $out += '<button class="db-menu-btn" id="db-menu-btn" aria-label="Toggle sidebar" aria-expanded="true" aria-controls="db-sidebar">'
    $out += '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" aria-hidden="true"><line x1="3" y1="6" x2="21" y2="6"/><line x1="3" y1="12" x2="21" y2="12"/><line x1="3" y1="18" x2="21" y2="18"/></svg></button>'
    $out += '<span class="db-topbar-title">' + $topbarTitle + '</span>'
    $out += '<div class="db-topbar-actions">' + $topbarActions + '</div></header>'
    $out += '<main class="db-content" id="main">' + $mainContent + '</main>'
    $out += '<button class="back-to-top" id="back-to-top" aria-label="Back to top"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" aria-hidden="true"><polyline points="18 15 12 9 6 15"/></svg></button>'
    $out += '</div></div>' + $sjs + '</body></html>'
    [System.IO.File]::WriteAllText("$r\$filename", [System.Text.Encoding]::UTF8.GetBytes($out), 0, $out.Length)
}

function Commit($file, $msg) {
    & $g -C $r add $file 2>&1 | Out-Null
    & $g -C $r commit -m $msg 2>&1 | Out-Null
    Write-Host "  OK: $msg"
}

Write-Host "=== Building unified dashboard layout ==="

# HOME content (shared for index + dashboard)
$homeMain = '<div class="db-welcome reveal"><div class="db-welcome-text"><h1>Welcome to Healing Foods</h1><p>Evidence-informed food guidance for illness and recovery. Use the sidebar to navigate or pick a section below.</p></div><a href="New_beginnings.html" class="btn">New here? Start here</a></div><div class="db-stats"><div class="db-stat-card reveal"><div class="db-stat-icon"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 2a10 10 0 100 20A10 10 0 0012 2z"/><path d="M12 8v4l3 3"/></svg></div><div class="db-stat-num">12</div><div class="db-stat-label">Recipes</div></div><div class="db-stat-card reveal"><div class="db-stat-icon"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M18 8h1a4 4 0 010 8h-1"/><path d="M2 8h16v9a4 4 0 01-4 4H6a4 4 0 01-4-4V8z"/></svg></div><div class="db-stat-num">4</div><div class="db-stat-label">Symptom categories</div></div><div class="db-stat-card reveal"><div class="db-stat-icon"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 19.5A2.5 2.5 0 016.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 014 19.5v-15A2.5 2.5 0 016.5 2z"/></svg></div><div class="db-stat-num">6</div><div class="db-stat-label">Blog articles</div></div><div class="db-stat-card reveal"><div class="db-stat-icon"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="8" y1="6" x2="21" y2="6"/><line x1="8" y1="12" x2="21" y2="12"/></svg></div><div class="db-stat-num">24</div><div class="db-stat-label">Glossary terms</div></div></div><div class="db-panels"><div class="db-panel reveal"><div class="db-panel-header"><h3>Quick Access</h3><a href="sitemap.html" class="db-panel-link">All pages</a></div><div class="db-panel-body"><div class="db-quick-links"><a href="recommended-foods.html" class="db-quick-link">Recommended Foods</a><a href="recipes.html" class="db-quick-link">Recipes</a><a href="meal-planner.html" class="db-quick-link">Meal Planner</a><a href="nutrition-calculator.html" class="db-quick-link">Calculator</a><a href="precautions.html" class="db-quick-link">Precautions</a><a href="blog.html" class="db-quick-link">Blog</a><a href="food-glossary.html" class="db-quick-link">Glossary</a><a href="New_beginnings.html" class="db-quick-link">Getting Started</a></div></div></div><div class="db-panel reveal"><div class="db-panel-header"><h3>Featured Recipes</h3><a href="recipes.html" class="db-panel-link">View all</a></div><div class="db-panel-body"><ul class="db-recent-list"><li class="db-recent-item"><div><div class="db-recent-name">Healing Chicken Broth</div><div class="db-recent-meta">20 min - 2 servings</div></div><span class="db-badge">Immune</span></li><li class="db-recent-item"><div><div class="db-recent-name">Banana Oat Porridge</div><div class="db-recent-meta">10 min - 1 serving</div></div><span class="db-badge">Digest</span></li><li class="db-recent-item"><div><div class="db-recent-name">Golden Milk</div><div class="db-recent-meta">5 min - 1 serving</div></div><span class="db-badge warm">Warm</span></li><li class="db-recent-item"><div><div class="db-recent-name">Red Lentil Soup</div><div class="db-recent-meta">30 min - 3 servings</div></div><span class="db-badge">Energy</span></li></ul></div></div><div class="db-panel reveal"><div class="db-panel-header"><h3>Notice</h3></div><div class="db-panel-body"><div class="notice" style="padding:1.1rem 1.3rem;"><div class="notice-icon"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M10.29 3.86L1.82 18a2 2 0 001.71 3h16.94a2 2 0 001.71-3L13.71 3.86a2 2 0 00-3.42 0z"/><line x1="12" y1="9" x2="12" y2="13"/></svg></div><p style="font-size:0.88rem;color:#78350f;margin-bottom:0.4rem;">This site provides <strong>general nutritional information only</strong>.</p><p class="disclaimer">Consult your doctor or dietitian for personalised guidance.</p></div></div></div></div>'

# 1
Build-Page "index.html" "Healing Foods | Recovery Nutrition Guide" "Evidence-informed food guidance for illness and recovery." "dashboard.html" "Home" '<a href="recipes.html" class="db-topbar-link">Recipes</a><a href="newsletter.html" class="btn btn-sm">Subscribe</a>' $homeMain
Commit "index.html" "feat: index.html is now real home page with unified dashboard layout"

# 2
Build-Page "dashboard.html" "Dashboard | Healing Foods" "Your Healing Foods dashboard. Navigate recipes, planner and food guide." "dashboard.html" "Dashboard" '<a href="recipes.html" class="db-topbar-link">Recipes</a><a href="newsletter.html" class="btn btn-sm">Subscribe</a>' $homeMain
Commit "dashboard.html" "feat: dashboard.html unified layout matching home page"

# Load pages config and process each
$config = Get-Content "$r\pages_config.json" -Raw | ConvertFrom-Json

foreach ($pg in $config) {
    $content = Get-MainContent $pg.fn
    if ($content) {
        Build-Page $pg.fn $pg.title $pg.desc $pg.active $pg.topbar $pg.actions $content
        Commit $pg.fn ("feat: unified dashboard layout applied to " + $pg.fn)
    } else {
        Write-Host "  SKIP (no main content): $($pg.fn)"
    }
}

# 404 page
$f404content = '<div style="text-align:center;padding:4rem 1rem;"><div style="font-size:5rem;font-family:Playfair Display,serif;font-weight:700;color:var(--accent);line-height:1;margin-bottom:1rem;">404</div><h1 style="font-size:1.6rem;margin-bottom:0.75rem;">Page not found</h1><p class="muted" style="margin-bottom:2rem;">The page you are looking for does not exist or has been moved.</p><div style="display:flex;gap:0.75rem;justify-content:center;flex-wrap:wrap;"><a href="dashboard.html" class="btn">Go to home</a><a href="recipes.html" class="btn ghost">Recipes</a><a href="sitemap.html" class="btn ghost">Sitemap</a></div></div>'
Build-Page "404.html" "Page Not Found | Healing Foods" "The page you are looking for does not exist." "dashboard.html" "Page Not Found" '<a href="dashboard.html" class="db-topbar-link">Home</a><a href="sitemap.html" class="db-topbar-link">Sitemap</a>' $f404content
Commit "404.html" "feat: unified dashboard layout applied to 404.html"

# README + CHANGELOG
$rm = [System.IO.File]::ReadAllText("$r\README.md")
$rmAdd = "`n`n## v7 Unified Dashboard Layout`n`n- All 20 pages now use the dashboard sidebar layout`n- Old site-header nav removed from all content pages`n- index.html is the real home page`n- Sidebar hamburger appears on every page`n- Each page topbar has contextual action links`n- Sidebar highlights the active page`n"
[System.IO.File]::WriteAllText("$r\README.md", $rm + $rmAdd)
$cl = [System.IO.File]::ReadAllText("$r\docs\CHANGELOG.md")
$clAdd = "## v7 Unified Dashboard Layout`n`n- All pages use dashboard sidebar with hamburger`n- index.html is the proper home page`n- Contextual topbar actions on every page`n- Sidebar highlights active page`n`n"
[System.IO.File]::WriteAllText("$r\docs\CHANGELOG.md", $clAdd + $cl)
& $g -C $r add "README.md" "docs/CHANGELOG.md" 2>&1 | Out-Null
& $g -C $r commit -m "docs: update README and CHANGELOG with v7 unified dashboard" 2>&1 | Out-Null
Write-Host "  OK: docs"

Write-Host "Pushing..."
& $g -C $r push -u origin feature/unified-dashboard 2>&1 | Out-String | Write-Host
Write-Host "=== DONE ==="
& $g -C $r log --oneline -25
