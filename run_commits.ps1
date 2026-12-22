$git = 'C:\Program Files\Git\cmd\git.exe'
$r   = 'C:\Users\Administrator\Desktop\Nutrition-Website'

$items = @(
  "README.md|docs: rewrite README with full project overview and pages table",
  "docs/ARCHITECTURE.md|docs: add ARCHITECTURE.md - site structure and design principles",
  "docs/CSS_GUIDE.md|docs: add CSS_GUIDE.md - design tokens and layout system",
  "docs/JAVASCRIPT.md|docs: add JAVASCRIPT.md - full JS reference for all scripts",
  "docs/COMPONENTS.md|docs: add COMPONENTS.md - every reusable HTML/CSS component",
  "docs/PAGES.md|docs: add PAGES.md - detailed description of all 10 pages",
  "docs/ACCESSIBILITY.md|docs: add ACCESSIBILITY.md - ARIA, keyboard nav, focus styles",
  "docs/DEPLOYMENT.md|docs: add DEPLOYMENT.md - GitHub Pages Netlify Vercel guides",
  "docs/CONTRIBUTING.md|docs: add CONTRIBUTING.md - branch strategy and code style",
  "docs/CHANGELOG.md|docs: add CHANGELOG.md - all feature additions and releases",
  "docs/SEO.md|docs: add SEO.md - meta tags Open Graph and JSON-LD",
  "docs/PERFORMANCE.md|docs: add PERFORMANCE.md - image and JS optimisation notes",
  "docs/LOCALSTORAGE.md|docs: add LOCALSTORAGE.md - full localStorage key reference",
  "docs/DESIGN_TOKENS.md|docs: add DESIGN_TOKENS.md - CSS custom property reference",
  "docs/ANIMATIONS.md|docs: add ANIMATIONS.md - every animation and transition",
  "docs/FORMS.md|docs: add FORMS.md - all three forms and validation logic",
  "docs/TESTING.md|docs: add TESTING.md - manual test checklist and browser matrix",
  "docs/RECIPES.md|docs: add RECIPES.md - metadata and nutrition for all 12 recipes",
  "docs/BROWSER_SUPPORT.md|docs: add BROWSER_SUPPORT.md - browser compatibility table",
  "docs/MEDICAL_DISCLAIMER.md|docs: add MEDICAL_DISCLAIMER.md - editorial and legal policy",
  "docs/CREDITS.md|docs: add CREDITS.md - images fonts and contributors",
  "LICENSE|chore: add MIT LICENSE with medical disclaimer addendum"
)

foreach ($item in $items) {
  $parts = $item -split '\|'
  $file  = $parts[0]
  $msg   = $parts[1]
  & $git -C $r add $file
  & $git -C $r commit -m $msg
  Write-Host "DONE: $file"
}

# Stage all remaining tracked changes (HTML, CSS files)
& $git -C $r add -A
& $git -C $r commit -m "chore: stage all updated HTML and CSS files with new documentation"

# Push
& $git -C $r push origin feature/enhancements

Write-Host "===PUSH COMPLETE==="
& $git -C $r log --oneline -28
