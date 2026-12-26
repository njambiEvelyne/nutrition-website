## v7 Unified Dashboard Layout

- All pages use dashboard sidebar with hamburger
- index.html is the proper home page
- Contextual topbar actions on every page
- Sidebar highlights active page

## v7 Unified Dashboard Layout

- All pages use dashboard sidebar with hamburger
- index.html is the proper home page
- Contextual topbar actions on every page
- Sidebar highlights active page

## v6 Site Stamp Removal

### Removed
- Leaf emoji logo-icon span from all 17 HTML pages
- reading-progress JS from all page scripts
- General information only text from all footer copyright lines
- Trust bar HTML from remaining pages
- Logo-icon CSS class suppressed globally

## v5 Entry Point

### Changed
- index.html redirects to dashboard.html
- Dashboard is the real home
- Trust bar removed from all pages
- Logo links and footer home links updated to dashboard.html
- PWA start_url updated

## v4 Layout Update

### Added
- newsletter.html, testimonials.html, resources.html as dedicated pages
- Page-nav prev/next on every content page
- Numbered pagination on recipes (4 per page) and blog
- Recipe category nav buttons
- index.html rewritten as short landing page with 8 feature cards

# Changelog

All notable changes to Healing Foods are documented here.

Format: `[version] — date — description`

---

## [Unreleased] — feature/enhancements branch

### Added
- Dark mode toggle with localStorage persistence (later removed per design decision)
- Nutrition calculator — BMR and TDEE using Mifflin-St Jeor formula
- Interactive 7-day meal planner with localStorage save/restore
- Star rating system on recipe cards (saves to localStorage)
- Dynamic reading time estimator on main pages
- 4 additional recipes: Sweet Potato Mash, Golden Milk, Steamed Fish, Apple Compote
- Animated progress tracker on recovery checklist
- Wellness blog page with 6 recovery-focused articles
- Food glossary page with A–Z filter and search (24 terms)
- About page with mission, team, values, and timeline
- Animated counter animation on hero statistics
- Toast notification system for user feedback
- Contact page with client-side validated inquiry form
- Full CSS redesign — bright green colour palette, improved spacing
- Social share buttons (X, Facebook, WhatsApp, copy link)
- Cookie/storage consent banner
- Inline newsletter form validation
- Favourite recipe toggle (localStorage-persisted)
- Favourites filter button on recipe page
- `docs/` folder with 20 documentation files

### Removed
- Dark mode toggle (removed to simplify the design)

---

## [1.0.0] — 2026 — Initial release on main

### Added
- `index.html` — full home page with hero, symptom tabs, benefits, recipes, precautions, FAQ, newsletter, footer
- `recipes.html` — 8 recovery recipes with search, category filter, expandable detail
- `New_beginnings.html` — beginner guide with checklist, timeline, topic finder
- `404.html` — custom error page
- `site.webmanifest` — PWA web app manifest
- `styles.css` — complete design system with CSS tokens
- `print.css` — printer-friendly styles for all pages
- JSON-LD structured data on index.html
- Manifest links on all pages
- Reading progress bar
- Back-to-top button
- Scroll reveal animations
- Mobile responsive navigation
- Active nav link highlighting via IntersectionObserver

### Infrastructure
- GitHub repository created
- GitHub Pages deployment configured
- Conventional commit messages from first commit
