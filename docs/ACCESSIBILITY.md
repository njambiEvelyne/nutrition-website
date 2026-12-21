# Accessibility

Healing Foods aims to meet **WCAG 2.1 Level AA** as a baseline.

---

## Implemented Features

### Skip Link
Every page has a skip-to-main-content link as the first focusable element:

```html
<a class="skip-link" href="#main">Skip to main content</a>
```

It is visually hidden until focused, then slides into view.

### Semantic HTML
- `<header>`, `<main>`, `<footer>`, `<nav>`, `<article>`, `<section>`, `<figure>` used throughout
- `<h1>` appears exactly once per page
- Heading hierarchy is maintained (h1 → h2 → h3 → h4)

### ARIA
| Element | ARIA attribute |
|---|---|
| Nav toggle button | `aria-expanded`, `aria-controls` |
| Tab buttons | `role="tab"`, `aria-selected`, `aria-controls` |
| Tab panels | `role="tabpanel"`, `aria-labelledby` |
| FAQ buttons | `aria-expanded` |
| Progress bar | `role="progressbar"`, `aria-hidden="true"` |
| Nav landmark | `aria-label="Primary"` |
| Footer | `aria-label="Site footer"` |
| Sections | `aria-labelledby` pointing to heading ID |
| Toast area | `aria-live="polite"`, `role="status"` |
| Search input | `aria-label="Search recipes"` |

### Focus Styles
All interactive elements show a visible focus ring when navigated by keyboard:

```css
:focus-visible {
  outline: 3px solid var(--accent);
  outline-offset: 3px;
  border-radius: 4px;
  box-shadow: 0 0 0 5px rgba(34,197,94,0.18);
}
```

### Keyboard Navigation
| Interaction | Keys |
|---|---|
| Symptom tabs | `Tab` to reach tab list, `←` / `→` to switch tabs |
| FAQ accordion | `Tab` to reach, `Enter` or `Space` to toggle |
| Checklist items | `Tab` to reach, `Enter` or `Space` to toggle |
| Mobile nav | `Escape` closes the menu |
| Filter buttons | `Tab` + `Enter` / `Space` |

### Colour Contrast
All text/background combinations use high-contrast colour pairs:
- Body text `#0f2d1a` on `#f4fbf4` — ratio > 7:1
- Muted text `#4b7a5a` on white — ratio > 4.5:1
- White on `--accent` (#22c55e) — ratio > 4.5:1 for large/bold text

### Images
Every `<img>` has a descriptive `alt` attribute. Decorative icons use `aria-hidden="true"`.

### Reduced Motion
```css
@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    animation-duration: 0.01ms !important;
    transition-duration: 0.01ms !important;
  }
  .reveal { opacity: 1; transform: none; }
}
```
All animations and transitions are disabled for users who have enabled "reduce motion" in their OS settings.

### Forms
- All inputs have associated `<label>` elements
- Required fields are marked with `required` attribute
- Error messages are associated with their fields
- Form submission feedback uses `aria-live` regions

---

## Known Limitations

- The nutrition calculator results are not read aloud by screen readers on calculation — a future improvement would be to use `aria-live="polite"` on the results container.
- The star rating widget uses `<span>` elements rather than proper `<input type="radio">` controls; keyboard access is limited to click/tap.

---

## Testing Checklist

- [ ] Tab through every page — all interactive elements reachable
- [ ] Activate every button/link with Enter/Space
- [ ] Test mobile nav open/close with keyboard only
- [ ] Verify skip link appears on focus
- [ ] Run page through [axe DevTools](https://www.deque.com/axe/) browser extension
- [ ] Test with VoiceOver (macOS) or NVDA (Windows)
- [ ] Verify colour contrast with [WebAIM Contrast Checker](https://webaim.org/resources/contrastchecker/)
