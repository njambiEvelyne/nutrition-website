# Design Tokens

Design tokens are CSS custom properties defined on `:root` in `styles.css`. They create a single source of truth for every visual decision.

---

## Full Token Reference

```css
:root {
  /* ── Backgrounds ─────────────────────────────── */
  --bg:            #f4fbf4;   /* Page background */
  --bg-alt:        #eaf7ea;   /* Alternate section (every other section) */
  --bg-section:    #ffffff;   /* White section background */
  --card:          #ffffff;   /* Card / panel background */

  /* ── Brand greens ────────────────────────────── */
  --accent:        #22c55e;   /* Primary buttons, progress bars, links */
  --accent-2:      #16a34a;   /* Secondary buttons, hover states */
  --accent-dark:   #15803d;   /* Headings, active states, footer */
  --accent-light:  #bbf7d0;   /* Tag backgrounds, hover fills */
  --accent-xlight: #dcfce7;   /* Icon backgrounds, row highlights */

  /* ── Warm accent (warnings) ──────────────────── */
  --accent-warm:   #f97316;   /* Precaution cards border, warning buttons */
  --accent-warm-2: #ea580c;   /* Warning button hover */

  /* ── Text ────────────────────────────────────── */
  --text:          #0f2d1a;   /* Primary body text */
  --text-light:    #374151;   /* Secondary body text */
  --muted:         #4b7a5a;   /* Captions, metadata, placeholder text */

  /* ── Borders ─────────────────────────────────── */
  --border:        #d1fae5;        /* Default light border */
  --border-strong: rgba(34,197,94,0.3);  /* Stronger border on inputs/focus */

  /* ── Layout ──────────────────────────────────── */
  --max-width:     1160px;    /* Container max-width */
  --radius:        18px;      /* Card corner radius */
  --radius-sm:     10px;      /* Button/input corner radius */
  --radius-xs:     6px;       /* Small element corner radius */

  /* ── Shadows ─────────────────────────────────── */
  --shadow-sm:     0 2px 12px rgba(21,128,61,0.08);
  --shadow-md:     0 8px 28px rgba(21,128,61,0.13);
  --shadow-lg:     0 20px 50px rgba(21,128,61,0.18);

  /* ── Motion ──────────────────────────────────── */
  --transition:    0.22s cubic-bezier(0.4,0,0.2,1);

  /* ── Glass (header backdrop) ─────────────────── */
  --glass:         rgba(255,255,255,0.88);
}
```

---

## Usage Examples

### Colour
```css
/* Use token, never hardcode */
background: var(--accent);        /* ✓ */
background: #22c55e;              /* ✗ */

color: var(--text);               /* ✓ */
color: #0f2d1a;                   /* ✗ */
```

### Spacing
```css
/* Use rem for spacing, not px */
padding: 1.75rem;    /* ✓ */
padding: 28px;       /* ✗ */
```

### Radius
```css
border-radius: var(--radius);     /* 18px — cards */
border-radius: var(--radius-sm);  /* 10px — buttons, inputs */
border-radius: var(--radius-xs);  /* 6px — small badges */
border-radius: 999px;             /* pill/tag shapes */
```

### Shadows
```css
box-shadow: var(--shadow-sm);  /* resting state */
box-shadow: var(--shadow-md);  /* hover state */
box-shadow: var(--shadow-lg);  /* modals, elevated elements */
```

### Transitions
```css
transition: transform var(--transition), background var(--transition);
```

---

## Colour Decisions

| Token | Rationale |
|---|---|
| `--accent: #22c55e` | Bright, saturated green — eye-catching but not harsh |
| `--accent-dark: #15803d` | Used for headings — dark enough for high contrast on white |
| `--muted: #4b7a5a` | Green-tinted grey — harmonises with the palette without being full green |
| `--accent-warm: #f97316` | Orange — complementary to green, used only for warnings/cautions |
| `--bg: #f4fbf4` | Near-white with a green tint — avoids pure white harshness |

---

## Adding New Tokens

Add new tokens at the bottom of the `:root` block, with a comment:

```css
:root {
  /* ... existing tokens ... */

  /* ── New feature ───────────── */
  --my-token: value;
}
```

Never add one-off hardcoded values in component CSS.
