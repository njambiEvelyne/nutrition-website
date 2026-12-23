# CSS Guide

All styles live in `styles.css`. There are no preprocessors — it is plain CSS3 using custom properties for theming.

## Design Tokens

Tokens are defined on `:root` and used throughout via `var()`.

### Colour Palette

```css
:root {
  /* Backgrounds */
  --bg:            #f4fbf4;   /* page background — very light green */
  --bg-alt:        #eaf7ea;   /* alternate section background */
  --card:          #ffffff;   /* card/panel background */

  /* Brand greens */
  --accent:        #22c55e;   /* primary action colour — bright green */
  --accent-2:      #16a34a;   /* secondary green */
  --accent-dark:   #15803d;   /* headings, hover states */
  --accent-light:  #bbf7d0;   /* soft tint for tags, hover backgrounds */
  --accent-xlight: #dcfce7;   /* very pale tint for icon backgrounds */

  /* Warm accent (warnings, precautions) */
  --accent-warm:   #f97316;   /* orange */
  --accent-warm-2: #ea580c;

  /* Text */
  --text:          #0f2d1a;   /* primary text — dark green-black */
  --text-light:    #374151;   /* secondary text */
  --muted:         #4b7a5a;   /* captions, metadata */

  /* Borders */
  --border:        #d1fae5;   /* default border — pale green */
  --border-strong: rgba(34,197,94,0.3);
}
```

### Spacing & Layout

```css
--max-width: 1160px;   /* container max width */
--radius:    18px;     /* card border radius */
--radius-sm: 10px;     /* button/input border radius */
--radius-xs: 6px;      /* small elements */
```

### Shadows

```css
--shadow-sm: 0 2px 12px rgba(21,128,61,0.08);
--shadow-md: 0 8px 28px rgba(21,128,61,0.13);
--shadow-lg: 0 20px 50px rgba(21,128,61,0.18);
```

### Transitions

```css
--transition: 0.22s cubic-bezier(0.4,0,0.2,1);
```

---

## Typography Scale

| Element | Size | Font |
|---|---|---|
| `h1` | `clamp(2.2rem, 5vw, 3.5rem)` | Playfair Display |
| `h2` | `clamp(1.8rem, 4vw, 2.6rem)` | Playfair Display |
| `h3` | `clamp(1.3rem, 3vw, 1.75rem)` | Playfair Display |
| `h4` | `1.1rem` | Playfair Display |
| Body | `1rem` / `line-height: 1.7` | Poppins |
| Small | `0.88rem` | Poppins |
| Label | `0.75–0.8rem` | Poppins |

---

## Layout System

### Container

```css
.container {
  max-width: var(--max-width);  /* 1160px */
  margin: 0 auto;
  padding: 0 2rem;
}
```

### Section Spacing

```css
.section    { padding: 5rem 0; }
.section-sm { padding: 3rem 0; }
```

### Grids

Most grids use `auto-fill` with a minimum column width so they reflow automatically without media query breakpoints:

```css
.cards          { grid-template-columns: repeat(auto-fill, minmax(270px, 1fr)); }
.benefits-grid  { grid-template-columns: repeat(auto-fill, minmax(250px, 1fr)); }
.recipe-grid    { grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); }
.blog-grid      { grid-template-columns: repeat(auto-fill, minmax(310px, 1fr)); }
```

---

## Component Classes

| Class | Purpose |
|---|---|
| `.btn` | Primary green button |
| `.btn.ghost` | Outline button |
| `.btn-warm` | Orange CTA button |
| `.card` | White content card with border |
| `.tag-pill` | Small rounded label |
| `.section-label` | Uppercase eyebrow label |
| `.notice` | Yellow warning/disclaimer box |
| `.reveal` | Scroll-triggered fade-up animation |
| `.toast` | Slide-in notification |
| `.share-btn` | Circular social share icon button |

---

## Responsive Breakpoints

| Breakpoint | Target |
|---|---|
| `max-width: 1024px` | Tablets — hero stacks, footer 2-col |
| `max-width: 768px` | Mobile — mobile nav, single-col sections |
| `max-width: 480px` | Small phones — tighter padding, hidden badges |

---

## Print Styles (`print.css`)

Loaded only when printing (`media="print"`). Key rules:
- Hide header, footer, nav, buttons, back-to-top
- Black text on white background
- Remove box-shadows and border-radius
- Show full URLs after links


## Page Navigation Component (.page-nav)

Every content page ends with a .page-nav bar linking to the previous and next page in the content flow. The current page name and position are shown in the centre.

```html
<nav class='page-nav' aria-label='Section navigation'>
  <a href='prev.html' class='page-nav-btn prev'>Previous Page</a>
  <div class='page-nav-current'><strong>Current Page</strong>X of N sections</div>
  <a href='next.html' class='page-nav-btn next'>Next Page</a>
</nav>
```