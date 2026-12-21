# Components

This document describes every reusable UI component in the project: its HTML structure, CSS classes, and behaviour.

---

## Header / Navigation

**File:** Every page  
**Classes:** `.site-header`, `.header-inner`, `.logo`, `.nav`, `.nav-toggle`, `.hamburger`

```html
<header class="site-header" id="site-header">
  <div class="container header-inner">
    <a href="index.html" class="logo">
      <span class="logo-icon">🌿</span>
      Healing Foods
      <span class="tag">— gentle nutrition</span>
    </a>
    <button class="nav-toggle" aria-expanded="false" aria-controls="primary-nav">
      <span class="hamburger"></span>
    </button>
    <nav aria-label="Primary" id="primary-nav">
      <ul class="nav" role="list">
        <li><a href="...">Link</a></li>
        <li><a class="cta-mini" href="...">CTA</a></li>
      </ul>
    </nav>
  </div>
</header>
```

**Behaviour:** Sticky top, blurred glass background. Adds `.scrolled` shadow on scroll. Mobile nav collapses behind `.nav-toggle` hamburger button.

---

## Button

**Classes:** `.btn`, `.btn.ghost`, `.btn-warm`

```html
<a class="btn" href="#">Primary action</a>
<a class="btn ghost" href="#">Outline action</a>
<button class="btn btn-warm">Warning action</button>
```

All variants lift 3px on hover with a deepened shadow.

---

## Card

**Classes:** `.card`, `.card-icon`, `.card ul`, `.card .when`, `.card-link`

```html
<article class="card">
  <div class="card-icon">🌾</div>
  <h3>Card Title</h3>
  <ul>
    <li>Item one</li>
    <li>Item two</li>
  </ul>
  <div class="when"><strong>Best for:</strong> description</div>
  <a href="#" class="card-link">Learn more</a>
</article>
```

Hover: lifts 6px with deepened shadow and brightened border.

---

## Recipe Card

**Classes:** `.recipe-card`, `.recipe-card-body`, `.recipe-meta`, `.recipe-tags`, `.expand-btn`, `.recipe-extra`, `.recipe-detail`

```html
<article class="recipe-card reveal" data-category="immune digest" data-id="chicken-broth">
  <button class="fav-btn" data-id="chicken-broth">🤍</button>
  <img src="..." alt="...">
  <div class="recipe-card-body">
    <div class="recipe-meta"><span>⏱ 20 min</span><span>🍽 2 servings</span></div>
    <h2>Recipe Title</h2>
    <p>Description</p>
    <div class="recipe-tags">
      <span class="tag-pill">Category</span>
    </div>
    <div class="rating" data-recipe="Recipe Title">
      <span class="star" data-val="1">★</span>
      <!-- ... up to 5 -->
      <span class="rating-label"></span>
    </div>
    <button class="expand-btn" aria-expanded="false">Show ingredients & method ↓</button>
    <div class="recipe-extra">
      <div class="recipe-detail">
        <h4>Ingredients</h4><ul>...</ul>
        <h4>Method</h4><ol>...</ol>
      </div>
    </div>
  </div>
</article>
```

---

## Tag Pill

```html
<span class="tag-pill">Immune support</span>
```

Small rounded label with pale green background. Used in recipe cards and blog posts.

---

## Section Header

```html
<div class="section-header reveal">
  <span class="section-label">Eyebrow label</span>
  <h2>Section Heading</h2>
  <p class="muted">Supporting description.</p>
</div>
```

Centred, max-width 58ch, with bottom margin `3rem`.

---

## FAQ Accordion

```html
<div class="faq-item reveal">
  <button class="faq-question" aria-expanded="false">
    Question text
    <svg class="faq-chevron" ...></svg>
  </button>
  <div class="faq-answer">
    <p>Answer text</p>
  </div>
</div>
```

One item open at a time. Chevron rotates 180° when open.

---

## Toast Notification

Generated via JS `showToast()`. Container is always present in body:

```html
<div class="toast-container" id="toast-container"></div>
```

Slides in from the right, auto-dismisses after 3 seconds.

---

## Progress Bar

```html
<div class="progress-bar-track">
  <div class="progress-bar-fill" id="checklist-fill" style="width: 0%"></div>
</div>
<p class="progress-label" id="checklist-label">0 of 6 completed</p>
```

Green gradient fill, animated width transition.

---

## Notice / Disclaimer Box

```html
<div class="notice reveal">
  <h3>⚠️ Heading</h3>
  <p>Body text.</p>
  <p class="disclaimer">Small print.</p>
</div>
```

Yellow gradient background with amber left border.

---

## Meal Plan CTA Banner

```html
<div class="meal-plan-cta">
  <div>
    <h3>Heading</h3>
    <p>Description</p>
  </div>
  <a href="..." class="btn">CTA →</a>
</div>
```

Full-width gradient green banner with two-column layout.

---

## Share Bar

```html
<div class="share-bar reveal">
  <span class="share-label">Share:</span>
  <a class="share-btn" href="https://twitter.com/..." target="_blank">𝕏</a>
  <a class="share-btn" href="https://wa.me/..." target="_blank">💬</a>
  <button class="share-btn" id="copy-link">🔗</button>
</div>
```

---

## Cookie/Storage Banner

```html
<div class="cookie-banner" id="cookie-banner">
  <p>Notice text…</p>
  <div class="cookie-actions">
    <button class="btn" id="cookie-accept">Got it</button>
    <a href="privacy.html">Privacy policy</a>
  </div>
</div>
```

Slides up from bottom of screen after 1200ms if not yet dismissed.

---

## Footer

```html
<footer class="site-footer">
  <div class="container">
    <div class="footer-grid">
      <div class="footer-brand">...</div>
      <div class="footer-col"><h5>Section</h5><ul class="footer-links">...</ul></div>
    </div>
    <div class="footer-bottom">
      <p>Copyright</p>
      <p><a href="#">Link</a></p>
    </div>
  </div>
</footer>
```

Dark green gradient background. 4-column grid collapses to 2-col on tablet, 1-col on mobile.
