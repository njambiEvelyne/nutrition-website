# Browser Support

Healing Foods targets **modern evergreen browsers**. It does not support Internet Explorer.

---

## Supported Browsers

| Browser | Minimum version | Notes |
|---|---|---|
| Chrome | 90+ | Full support |
| Firefox | 90+ | Full support |
| Safari | 14+ | Full support |
| Edge | 90+ | Full support |
| Samsung Internet | 14+ | Full support |
| Mobile Chrome (Android) | 90+ | Full support |
| Mobile Safari (iOS) | 14+ | Full support |

---

## JavaScript APIs Used

| API | Chrome | Firefox | Safari | Notes |
|---|---|---|---|---|
| `IntersectionObserver` | 51+ | 55+ | 12.1+ | Used for scroll reveal and counters |
| `localStorage` | All | All | All | Used for ratings, favourites, plans |
| `navigator.clipboard.writeText` | 66+ | 63+ | 13.1+ | Copy link button — fails silently on older browsers |
| `requestAnimationFrame` | All | All | All | Animated counters, toast transitions |
| CSS custom properties | 49+ | 31+ | 9.1+ | Required for the design system |
| CSS Grid | 57+ | 52+ | 10.1+ | Required for page layout |
| CSS `clamp()` | 79+ | 75+ | 13.1+ | Used in font size scaling |
| `backdrop-filter` | 76+ | 70+ | 9+ | Header blur — degrades gracefully (solid background fallback) |

---

## Graceful Degradation

The site works without JavaScript — the CSS layout is complete without it. JS adds:
- Scroll reveal (elements are visible by default without JS)
- Interactive tabs (content of first tab is always visible)
- FAQ accordion (content visible in a stacked layout without JS)
- Toast notifications (actions work without feedback)
- Animated counters (numbers are static without JS)

```css
/* Fallback: reveal elements are always visible if JS doesn't run */
.reveal { opacity: 1; transform: none; }
/* JS overrides this by keeping opacity:0 until .visible is added */
```

---

## CSS Feature Detection

No `@supports` rules are currently used. The design degrades gracefully:

| Feature | Fallback |
|---|---|
| `backdrop-filter` blur | Solid `rgba` background colour |
| CSS `clamp()` | Fixed font size in older browsers |
| CSS custom properties | Properties resolve to their initial value |

---

## Known Issues

- `navigator.clipboard` requires HTTPS. On `http://localhost` some browsers block it. The copy-link button catches this error and fails silently.
- `backdrop-filter` is not supported in Firefox < 70 and older Android browsers. The header still appears correctly with a solid background fallback.
- CSS `:has()` selector (used for FAQ border highlight) is not supported in Firefox < 121. The highlight simply won't appear — the accordion still works.
