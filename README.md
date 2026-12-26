# 🌿 Healing Foods — Nutrition Guidance for Recovery

> Evidence-informed food guidance for people during illness and recovery. Gentle recipes, symptom-based recommendations, and practical precautions — all in a fast, accessible static website.

[![Branch](https://img.shields.io/badge/branch-feature%2Fenhancements-brightgreen)](https://github.com/njambiEvelyne/nutrition-website/tree/feature/enhancements)
[![Pages](https://img.shields.io/badge/pages-10%2B-22c55e)](#pages)
[![License](https://img.shields.io/badge/license-MIT-green)](#license)

---

## Table of Contents

- [Overview](#overview)
- [Live Demo](#live-demo)
- [Features](#features)
- [Pages](#pages)
- [Tech Stack](#tech-stack)
- [Project Structure](#project-structure)
- [Getting Started](#getting-started)
- [Documentation](#documentation)
- [Contributing](#contributing)
- [Credits](#credits)
- [License](#license)

---

## Overview

**Healing Foods** is a fully static, no-backend nutrition guidance website built for people who are ill or recovering. It provides:

- Symptom-based food recommendations (digestive, immune, energy, hydration)
- 12+ gentle recovery recipes with expandable ingredients and method
- A BMR/TDEE nutrition calculator
- An interactive 7-day meal planner
- A wellness blog and food glossary
- A daily recovery checklist with progress tracking

All content is evidence-informed and clearly labelled as general guidance — not medical advice.

---

## Live Demo

**GitHub Pages:** [https://njambievelyne.github.io/nutrition-website/](https://njambievelyne.github.io/nutrition-website/)

---

## Features

| Feature | Description |
|---|---|
| 🥣 Symptom tabs | Filter recommended foods by symptom category |
| 🍲 Recovery recipes | 12+ recipes with search, category filter, expand/collapse |
| ⭐ Recipe ratings | Star ratings saved to localStorage per recipe |
| ❤️ Favourites | Save favourite recipes, filter by favourites |
| 🧮 Nutrition calculator | BMR + TDEE estimator using Mifflin-St Jeor formula |
| 📅 Meal planner | 7-day interactive planner with localStorage save/restore |
| ✅ Recovery checklist | Daily checklist with animated progress bar |
| 📖 Blog | 6 wellness articles with category tags |
| 📚 Food glossary | 20+ terms with A–Z filter and search |
| 📢 Social sharing | Share via X, Facebook, WhatsApp, or copy link |
| 🍪 Storage notice | Transparent local-storage consent banner |
| 📱 Responsive | Mobile-first, works on all screen sizes |
| ♿ Accessible | ARIA roles, skip links, keyboard navigation, focus styles |
| 🖨️ Print styles | Clean printer-friendly output on all pages |
| 🔄 Scroll animations | Intersection Observer reveal animations |
| 📊 Animated counters | Hero statistics count up on scroll-into-view |
| 🔔 Toast notifications | Lightweight feedback toasts for user actions |

---

## Pages

| File | URL path | Description |
|---|---|---|
| `index.html` | `/` | Home — hero, food tabs, benefits, recipes, precautions, FAQ, newsletter |
| `recipes.html` | `/recipes.html` | Full recipe library with search, filter, ratings, favourites |
| `New_beginnings.html` | `/New_beginnings.html` | Beginner guide — steps, timeline, checklist, topic finder |
| `nutrition-calculator.html` | `/nutrition-calculator.html` | BMR & TDEE calculator |
| `meal-planner.html` | `/meal-planner.html` | 7-day interactive meal planner |
| `blog.html` | `/blog.html` | Wellness blog — 6 recovery articles |
| `food-glossary.html` | `/food-glossary.html` | Nutrition glossary with A–Z filter |
| `about.html` | `/about.html` | Mission, team, values, timeline |
| `contact.html` | `/contact.html` | Contact form with validation |
| `404.html` | `/404.html` | Custom 404 error page |

---

## Tech Stack

- **HTML5** — semantic markup, ARIA attributes
- **CSS3** — custom properties (tokens), Grid, Flexbox, animations
- **Vanilla JavaScript** — no frameworks, no dependencies
- **Google Fonts** — Poppins + Playfair Display
- **Unsplash** — recipe and hero images (free licence)
- **localStorage** — for ratings, favourites, meal plans, subscription state

---

## Project Structure

```
nutrition-website/
├── index.html                 # Home page
├── recipes.html               # Recipe library
├── New_beginnings.html        # Beginner guide
├── nutrition-calculator.html  # BMR/TDEE calculator
├── meal-planner.html          # 7-day meal planner
├── blog.html                  # Wellness blog
├── food-glossary.html         # Nutrition glossary
├── about.html                 # About page
├── contact.html               # Contact page
├── 404.html                   # Error page
├── styles.css                 # Main stylesheet
├── print.css                  # Print styles
├── site.webmanifest           # PWA manifest
├── README.md                  # This file
└── docs/                      # Extended documentation
    ├── ARCHITECTURE.md
    ├── COMPONENTS.md
    ├── CSS_GUIDE.md
    ├── JAVASCRIPT.md
    ├── PAGES.md
    ├── RECIPES.md
    ├── ACCESSIBILITY.md
    ├── SEO.md
    ├── PERFORMANCE.md
    ├── DEPLOYMENT.md
    ├── CONTRIBUTING.md
    ├── CHANGELOG.md
    ├── TESTING.md
    ├── LOCALSTORAGE.md
    ├── DESIGN_TOKENS.md
    ├── FORMS.md
    ├── ANIMATIONS.md
    ├── BROWSER_SUPPORT.md
    ├── MEDICAL_DISCLAIMER.md
    └── CREDITS.md
```

---

## Getting Started

This is a pure static site — no build step, no package manager.

### View locally

```bash
git clone https://github.com/njambiEvelyne/nutrition-website.git
cd nutrition-website
# Open index.html in your browser, or use a local server:
npx serve .
# or
python -m http.server 8000
```

Then open [http://localhost:8000](http://localhost:8000).

### Deploy

Upload the entire folder to any static host: GitHub Pages, Netlify, Vercel, or any web server. No server-side code required.

---

## Documentation

Full documentation lives in the [`docs/`](./docs/) folder:

- [Architecture](./docs/ARCHITECTURE.md) — how the site is structured
- [Components](./docs/COMPONENTS.md) — reusable HTML/CSS components
- [CSS Guide](./docs/CSS_GUIDE.md) — design tokens, layout system
- [JavaScript](./docs/JAVASCRIPT.md) — all scripts explained
- [Accessibility](./docs/ACCESSIBILITY.md) — ARIA, keyboard, focus
- [SEO](./docs/SEO.md) — meta tags, structured data
- [Deployment](./docs/DEPLOYMENT.md) — how to deploy
- [Changelog](./docs/CHANGELOG.md) — version history
- [Contributing](./docs/CONTRIBUTING.md) — how to contribute

---

## Contributing

See [CONTRIBUTING.md](./docs/CONTRIBUTING.md).

---

## Credits

- **Author:** Evelyne Njambi
- **Images:** [Unsplash](https://unsplash.com) (free licence)
- **Fonts:** [Google Fonts](https://fonts.google.com) — Poppins, Playfair Display
- **Content reviewed by:** Dr. Kamau Waweru, MD (general guidance only)

---

## License

MIT © 2026 Evelyne Njambi. See [LICENSE](./LICENSE) for details.

> ⚠️ **Medical Disclaimer:** Healing Foods provides general nutrition information only. It is not a substitute for professional medical advice, diagnosis, or treatment. Always consult your doctor or a registered dietitian.


## v3 December 2026

Major update:
- Full CSS redesign: clean professional green palette
- SVG inline icons replace all emoji decorations
- New dashboard with collapsible sidebar and hamburger toggle
- New dedicated pages: recommended-foods, benefits, precautions, faq, sitemap, privacy
- Dashboard link added to nav on all pages
- Improved 404 page with helpful navigation


## v4 Layout and Pagination Update

New pages:
- newsletter.html - Dedicated subscription page
- testimonials.html - 6 reader stories
- resources.html - Next steps and resources

Layout improvements:
- index.html rewritten as focused landing page (no long scrolling)
- Page navigation (prev/next) on every content page
- Numbered pagination on recipes.html (4 per page) and blog.html
- Recipe category nav buttons added
- Reading progress bar on all pages
- Back-to-top on all pages


## v5 Entry Point Update

- Dashboard is now the site entry point
- index.html redirects to dashboard.html
- Trust bar and reading-progress stamp removed site-wide
- Logo links point to dashboard.html on all pages
- Footer home links updated to dashboard.html
- PWA start_url set to dashboard.html


## v6 Site Stamp Removal

- Leaf emoji (logo-icon) removed from all page headers and footers
- Reading progress bar JS removed from all page scripts
- Footer copyright cleaned - removed General information only text
- Trust bar removed from all pages
- CSS rule added to suppress any residual logo-icon elements


## v7 Unified Dashboard Layout

- All 20 pages now use the dashboard sidebar layout
- Old site-header nav removed from all content pages
- index.html is the real home page
- Sidebar hamburger appears on every page
- Each page topbar has contextual action links
- Sidebar highlights the active page


## v7 Unified Dashboard Layout

- All 20 pages now use the dashboard sidebar layout
- Old site-header nav removed from all content pages
- index.html is the real home page
- Sidebar hamburger appears on every page
- Each page topbar has contextual action links
- Sidebar highlights the active page
