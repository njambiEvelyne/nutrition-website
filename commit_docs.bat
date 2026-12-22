@echo off
cd /d "C:\Users\Administrator\Desktop\Nutrition-Website"

git add README.md
git commit -m "docs: rewrite README with full project overview, features, and pages table"

git add docs/ARCHITECTURE.md
git commit -m "docs: add ARCHITECTURE.md explaining site structure and design principles"

git add docs/CSS_GUIDE.md
git commit -m "docs: add CSS_GUIDE.md documenting design tokens, layout, and components"

git add docs/JAVASCRIPT.md
git commit -m "docs: add JAVASCRIPT.md with full reference for all scripts and functions"

git add docs/COMPONENTS.md
git commit -m "docs: add COMPONENTS.md documenting every reusable HTML/CSS component"

git add docs/PAGES.md
git commit -m "docs: add PAGES.md with detailed description of all 10 pages"

git add docs/ACCESSIBILITY.md
git commit -m "docs: add ACCESSIBILITY.md covering ARIA, keyboard nav, and contrast"

git add docs/DEPLOYMENT.md
git commit -m "docs: add DEPLOYMENT.md with GitHub Pages, Netlify, and Vercel guides"

git add docs/CONTRIBUTING.md
git commit -m "docs: add CONTRIBUTING.md with branch strategy, commit format, and code style"

git add docs/CHANGELOG.md
git commit -m "docs: add CHANGELOG.md documenting all feature additions and releases"

git add docs/SEO.md
git commit -m "docs: add SEO.md covering meta tags, Open Graph, and JSON-LD schemas"

git add docs/PERFORMANCE.md
git commit -m "docs: add PERFORMANCE.md with image, font, and JS optimisation notes"

git add docs/LOCALSTORAGE.md
git commit -m "docs: add LOCALSTORAGE.md with full key reference and helper functions"

git add docs/DESIGN_TOKENS.md
git commit -m "docs: add DESIGN_TOKENS.md with full CSS custom property reference"

git add docs/ANIMATIONS.md
git commit -m "docs: add ANIMATIONS.md documenting every animation and transition"

git add docs/FORMS.md
git commit -m "docs: add FORMS.md documenting all three forms and their validation logic"

git add docs/TESTING.md
git commit -m "docs: add TESTING.md with manual test checklist and browser support matrix"

git add docs/RECIPES.md
git commit -m "docs: add RECIPES.md with metadata and nutrition for all 12 recipes"

git add docs/BROWSER_SUPPORT.md
git commit -m "docs: add BROWSER_SUPPORT.md with supported browsers and API compatibility"

git add docs/MEDICAL_DISCLAIMER.md
git commit -m "docs: add MEDICAL_DISCLAIMER.md with full editorial and legal policy"

git add docs/CREDITS.md
git commit -m "docs: add CREDITS.md attributing images, fonts, and contributors"

git add LICENSE
git commit -m "chore: add MIT LICENSE file with medical disclaimer addendum"

git push origin feature/enhancements

echo.
echo === All commits pushed successfully ===
git log --oneline -25
