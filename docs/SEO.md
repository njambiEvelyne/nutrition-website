# SEO

This document covers all SEO-related implementation in Healing Foods.

---

## Meta Tags

Every page includes:

```html
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="description" content="Page-specific description (120–160 chars)">
<meta name="theme-color" content="#22c55e">
<meta name="robots" content="index, follow">
```

---

## Open Graph (Social Sharing)

```html
<meta property="og:title"       content="Page title">
<meta property="og:description" content="Page description">
<meta property="og:type"        content="website">
<meta property="og:image"       content="https://...absolute-url.jpg">
```

The `og:image` uses an Unsplash image URL with `?auto=format&fit=crop&w=1200&q=80` for a correctly-sized social preview.

---

## Page Titles

| Page | Title |
|---|---|
| index.html | Healing Foods — Nutrition Guidance for Recovery |
| recipes.html | Recovery Recipes — Healing Foods |
| New_beginnings.html | New Beginnings — Healing Foods |
| nutrition-calculator.html | Nutrition Calculator — Healing Foods |
| meal-planner.html | 7-Day Meal Planner — Healing Foods |
| blog.html | Wellness Blog — Healing Foods |
| food-glossary.html | Food Glossary — Healing Foods |
| about.html | About — Healing Foods |
| contact.html | Contact — Healing Foods |

Pattern: `Page Name — Healing Foods`

---

## JSON-LD Structured Data

### index.html — WebSite schema
```json
{
  "@context": "https://schema.org",
  "@type": "WebSite",
  "name": "Healing Foods",
  "description": "Evidence-informed nutrition guidance for illness and recovery.",
  "url": "https://njambievelyne.github.io/nutrition-website/",
  "potentialAction": {
    "@type": "ReadAction",
    "target": "https://njambievelyne.github.io/nutrition-website/#recommended"
  }
}
```

### about.html — Organization schema
```json
{
  "@context": "https://schema.org",
  "@type": "Organization",
  "name": "Healing Foods",
  "foundingDate": "2024"
}
```

### nutrition-calculator.html — WebApplication schema
```json
{
  "@context": "https://schema.org",
  "@type": "WebApplication",
  "name": "Healing Foods Nutrition Calculator",
  "applicationCategory": "HealthApplication"
}
```

---

## Site Performance (SEO Signal)

- All images use `loading="lazy"` (except the first hero image)
- Hero image has `loading="eager"` and `fetchpriority="high"`
- Google Fonts loaded with `rel="preconnect"` and `crossorigin`
- No render-blocking JavaScript (all scripts at bottom of `<body>`)
- CSS in `<head>` — no flash of unstyled content

---

## Canonical URLs

No `<link rel="canonical">` is currently set. For a future improvement, add to each page:

```html
<link rel="canonical" href="https://njambievelyne.github.io/nutrition-website/page.html">
```

---

## Sitemap

No `sitemap.xml` is currently generated. For GitHub Pages, you can add one manually or use a tool like [XML-Sitemaps.com](https://www.xml-sitemaps.com/).

Minimal `sitemap.xml`:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
  <url><loc>https://njambievelyne.github.io/nutrition-website/</loc></url>
  <url><loc>https://njambievelyne.github.io/nutrition-website/recipes.html</loc></url>
  <url><loc>https://njambievelyne.github.io/nutrition-website/blog.html</loc></url>
</urlset>
```

---

## robots.txt

Not currently included. Add a `robots.txt` at the root:

```
User-agent: *
Allow: /
Sitemap: https://njambievelyne.github.io/nutrition-website/sitemap.xml
```
