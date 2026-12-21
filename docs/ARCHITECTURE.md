# Architecture

## Overview

Healing Foods is a **fully static website** — no server, no database, no build pipeline. Every page is a plain HTML file that loads one shared CSS file and runs inline vanilla JavaScript.

```
Browser → HTML file → styles.css + print.css → Inline JS → localStorage
```

## Design Principles

| Principle | Implementation |
|---|---|
| Zero dependencies | No npm, no frameworks, no bundlers |
| Progressively enhanced | Works without JS; JS adds interactions |
| Single stylesheet | `styles.css` shared by all pages |
| Component-like CSS | BEM-inspired class names, CSS custom properties |
| No server-side logic | All state lives in `localStorage` |

## File Relationships

```
index.html          ← entry point, links all sections
  └── styles.css    ← shared design tokens + all component styles
  └── print.css     ← print-only overrides
  └── site.webmanifest  ← PWA metadata

recipes.html        ← standalone page, same header/footer pattern
New_beginnings.html ← standalone page
nutrition-calculator.html
meal-planner.html
blog.html
food-glossary.html
about.html
contact.html
404.html
```

## Page Template Pattern

Every page follows the same shell:

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <!-- meta, fonts, styles -->
</head>
<body>
  <a class="skip-link" href="#main">Skip to main content</a>
  <div id="reading-progress"></div>

  <header class="site-header" id="site-header">
    <!-- logo + nav -->
  </header>

  <main id="main">
    <!-- page-specific content -->
  </main>

  <footer class="site-footer">
    <!-- footer grid + bottom bar -->
  </footer>

  <button class="back-to-top" id="back-to-top">↑</button>
  <div class="toast-container" id="toast-container"></div>

  <script>
    // shared JS: header scroll, mobile nav, reveal, back-to-top
    // page-specific JS
  </script>
</body>
</html>
```

## State Management

All persistent state uses `localStorage` with consistent key prefixes:

| Key | Used by |
|---|---|
| `hf_subscribed` | Newsletter subscription flag |
| `hf_cookie_ok` | Storage banner dismissed flag |
| `hf_favs` | JSON array of favourite recipe IDs |
| `rating_<recipeId>` | Integer star rating per recipe |
| `hf_meal_<day>_<slot>` | Meal planner cell content |

## Routing

There is no router. Navigation is handled by:
- Anchor links for in-page sections (`#recommended`)
- Direct HTML file links for separate pages (`recipes.html`)
- The `404.html` page catches unknown paths on GitHub Pages
