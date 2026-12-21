# Performance

Healing Foods is a static site with no build pipeline. Performance comes from keeping things simple.

---

## Image Optimisation

All images are served from **Unsplash CDN** with query parameters for resizing:

```
?auto=format&fit=crop&w=600&q=70   (recipe cards)
?auto=format&fit=crop&w=800&q=70   (hero images)
?auto=format&fit=crop&w=1200&q=80  (og:image social preview)
```

- `auto=format` — serves WebP to browsers that support it, JPEG otherwise
- `q=70` — 70% quality, good balance of size and clarity
- `w=600` — limits download to the displayed width

### Lazy loading
All images except the first hero image use `loading="lazy"`:

```html
<!-- Hero — load immediately -->
<img src="..." loading="eager" fetchpriority="high">

<!-- All others — defer until near viewport -->
<img src="..." loading="lazy">
```

---

## Font Loading

Google Fonts is loaded with `preconnect` to establish the connection early:

```html
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&family=Playfair+Display:wght@400;700&display=swap" rel="stylesheet">
```

`display=swap` ensures body text renders in a fallback font while Poppins/Playfair load.

---

## JavaScript

- No frameworks — zero JS payload from third-party libraries
- All scripts are at the bottom of `<body>` — non-render-blocking
- `IntersectionObserver` used for scroll effects — no scroll event listeners where avoidable
- Scroll event listeners use `{ passive: true }` to avoid blocking the main thread

---

## CSS

- Single stylesheet (`styles.css`) — one HTTP request for all styles
- CSS custom properties eliminate repeated values
- `auto-fill` grids avoid media-query overhead
- Animations scoped to `.reveal` class and gated by `IntersectionObserver`

---

## Caching

GitHub Pages serves files with standard HTTP caching headers. Static assets (CSS, images) are cached by browsers on repeat visits.

---

## Core Web Vitals Targets

| Metric | Target | Notes |
|---|---|---|
| LCP (Largest Contentful Paint) | < 2.5s | Hero image served from Unsplash CDN |
| FID / INP (Interaction) | < 100ms | No heavy JS, no main-thread blocking |
| CLS (Cumulative Layout Shift) | < 0.1 | All images have explicit `width`/`height` |

---

## Measuring Performance

Run a Lighthouse audit in Chrome DevTools:
1. Open the site in Chrome
2. DevTools → Lighthouse tab
3. Run audit for Mobile and Desktop

Or use [PageSpeed Insights](https://pagespeed.web.dev/) with the live URL.

---

## Future Improvements

- Add a `service-worker.js` for offline support
- Self-host fonts to eliminate Google Fonts DNS lookup
- Add `<link rel="preload">` for the hero image
- Add `srcset` and `sizes` to hero images for responsive images
- Minify `styles.css` for production using a CI step
