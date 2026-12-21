# Animations

All animations in Healing Foods use CSS transitions, CSS keyframe animations, or the Web Animations API via `requestAnimationFrame`. No animation libraries are used.

---

## Scroll Reveal (`.reveal`)

**How it works:** Elements with `.reveal` start invisible and translated down. An `IntersectionObserver` adds `.visible` when they enter the viewport.

```css
.reveal {
  opacity: 0;
  transform: translateY(22px);
  transition: opacity 0.6s ease, transform 0.6s ease;
}
.reveal.visible {
  opacity: 1;
  transform: none;
}
```

```js
const revealObserver = new IntersectionObserver((entries) => {
  entries.forEach(entry => {
    if (entry.isIntersecting) {
      entry.target.classList.add('visible');
      revealObserver.unobserve(entry.target);  // only triggers once
    }
  });
}, { threshold: 0.12 });
```

**Applied to:** Section headers, cards, benefit items, precaution items, recipe cards, timeline items, blog cards, team cards.

---

## Animated Counters

Hero stat numbers count up from 0 when scrolled into view.

```js
function animateCounter(el, target, suffix) {
  const duration = 1200;  // ms
  const startTime = performance.now();
  const update = (now) => {
    const progress = Math.min((now - startTime) / duration, 1);
    el.textContent = Math.floor(progress * target) + suffix;
    if (progress < 1) requestAnimationFrame(update);
  };
  requestAnimationFrame(update);
}
```

Triggered once by `IntersectionObserver` on `.hero-stats`.

---

## Reading Progress Bar

A thin bar at the very top of the page fills as the user scrolls.

```js
window.addEventListener('scroll', () => {
  const docHeight = document.documentElement.scrollHeight - window.innerHeight;
  progress.style.width = (window.scrollY / docHeight * 100) + '%';
}, { passive: true });
```

```css
#reading-progress {
  position: fixed; top: 0; left: 0;
  height: 3px;
  background: linear-gradient(90deg, var(--accent), var(--accent-warm));
  transition: width 0.1s linear;
}
```

---

## Hover Transitions

Applied to cards, buttons, links, and nav items:

```css
.card {
  transition: transform var(--transition), box-shadow var(--transition), border-color var(--transition);
}
.card:hover {
  transform: translateY(-6px);
  box-shadow: var(--shadow-md);
}

.btn {
  transition: transform var(--transition), box-shadow var(--transition), background var(--transition);
}
.btn:hover {
  transform: translateY(-3px);
}
```

---

## Mobile Nav Slide Down

```css
@keyframes slideDown {
  from { opacity: 0; transform: translateY(-10px); }
  to   { opacity: 1; transform: translateY(0); }
}
.nav.open { animation: slideDown 0.25s ease; }
```

---

## Toast Slide In

```css
.toast {
  transform: translateX(120%);
  transition: transform 0.3s ease;
}
.toast.show {
  transform: translateX(0);
}
```

The double `requestAnimationFrame` trick ensures the browser paints the initial state before the transition starts:

```js
requestAnimationFrame(() => {
  requestAnimationFrame(() => toast.classList.add('show'));
});
```

---

## Cookie Banner Slide Up

```css
.cookie-banner {
  transform: translateY(100%);
  transition: transform 0.4s ease;
}
.cookie-banner.show {
  transform: translateY(0);
}
```

---

## FAQ Chevron Rotate

```css
.faq-chevron {
  transition: transform var(--transition);
}
.faq-question[aria-expanded="true"] .faq-chevron {
  transform: rotate(180deg);
}
```

---

## Favourite Button Pop

```css
.fav-btn.faved { animation: heartPop 0.3s ease; }

@keyframes heartPop {
  0%,100% { transform: scale(1); }
  50%     { transform: scale(1.4); }
}
```

---

## Progress Bar Fill

```css
.progress-bar-fill {
  transition: width 0.4s ease;
}
```

Updated via `element.style.width = percentage + '%'` in JS.

---

## Reduced Motion

All animations and transitions are disabled when the user has enabled "Reduce motion" in OS accessibility settings:

```css
@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    animation-duration: 0.01ms !important;
    transition-duration: 0.01ms !important;
  }
  .reveal { opacity: 1; transform: none; }
}
```
