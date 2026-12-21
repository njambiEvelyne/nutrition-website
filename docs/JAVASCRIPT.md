# JavaScript Reference

All JavaScript is **inline** at the bottom of each HTML file. There are no external JS files and no dependencies. Every feature uses vanilla ES6+.

---

## Shared Functions (present on every page)

### Sticky Header Shadow
```js
const header = document.getElementById('site-header');
window.addEventListener('scroll', () => {
  header.classList.toggle('scrolled', window.scrollY > 10);
}, { passive: true });
```
Adds `.scrolled` to the header when the user scrolls past 10px, triggering a drop shadow via CSS.

### Mobile Navigation Toggle
```js
const navToggle = document.querySelector('.nav-toggle');
const nav = document.getElementById('primary-nav').querySelector('.nav');
navToggle.addEventListener('click', () => {
  const expanded = navToggle.getAttribute('aria-expanded') === 'true';
  navToggle.setAttribute('aria-expanded', String(!expanded));
  nav.classList.toggle('open', !expanded);
});
```
Opens/closes the mobile nav. Closes automatically when any nav link is clicked.

### Scroll Reveal
```js
const revealEls = document.querySelectorAll('.reveal');
const revealObserver = new IntersectionObserver((entries) => {
  entries.forEach(entry => {
    if (entry.isIntersecting) {
      entry.target.classList.add('visible');
      revealObserver.unobserve(entry.target);
    }
  });
}, { threshold: 0.12 });
revealEls.forEach(el => revealObserver.observe(el));
```
Fades elements up when they enter the viewport. Uses `IntersectionObserver` for performance. The `.reveal` class starts with `opacity:0; transform:translateY(22px)` and `.visible` transitions it to full opacity.

### Back to Top
```js
const backBtn = document.getElementById('back-to-top');
window.addEventListener('scroll', () => {
  backBtn.classList.toggle('visible', window.scrollY > 500);
}, { passive: true });
backBtn.addEventListener('click', () => window.scrollTo({ top: 0, behavior: 'smooth' }));
```

---

## Toast Notifications
Used on `index.html` and `recipes.html`.

```js
function showToast(msg, type = 'success', duration = 3000) {
  const container = document.getElementById('toast-container');
  const toast = document.createElement('div');
  toast.className = `toast ${type}`;
  toast.textContent = msg;
  container.appendChild(toast);
  requestAnimationFrame(() => { requestAnimationFrame(() => toast.classList.add('show')); });
  setTimeout(() => {
    toast.classList.remove('show');
    setTimeout(() => toast.remove(), 400);
  }, duration);
}
```

**Types:** `success` (default), `warning`

**Triggers:**
- Newsletter subscribe → `showToast('You\'re subscribed!')`
- Recipe rated → `showToast('Rating saved!')`
- Link copied → `showToast('Link copied to clipboard!')`
- Recipe favourited → `showToast('Added to favourites!')`

---

## Reading Progress Bar (`index.html`)
```js
const progress = document.getElementById('reading-progress');
window.addEventListener('scroll', () => {
  const docHeight = document.documentElement.scrollHeight - window.innerHeight;
  progress.style.width = (window.scrollY / docHeight * 100) + '%';
}, { passive: true });
```

---

## Animated Counters (`index.html`)
```js
function animateCounter(el, target, suffix) {
  const duration = 1200;
  const startTime = performance.now();
  const update = (now) => {
    const progress = Math.min((now - startTime) / duration, 1);
    el.textContent = Math.floor(progress * target) + suffix;
    if (progress < 1) requestAnimationFrame(update);
  };
  requestAnimationFrame(update);
}
```
Triggered by `IntersectionObserver` when `.hero-stats` scrolls into view.

---

## Symptom Tabs (`index.html`)
```js
tabBtns.forEach(btn => {
  btn.addEventListener('click', () => {
    tabBtns.forEach(b => b.setAttribute('aria-selected', 'false'));
    tabPanels.forEach(p => p.classList.remove('active'));
    btn.setAttribute('aria-selected', 'true');
    document.getElementById(btn.getAttribute('aria-controls')).classList.add('active');
  });
});
```
Arrow key support: left/right arrow keys cycle through tabs when focused.

---

## FAQ Accordion (`index.html`)
Opens one item at a time. Closes the previously open item on each click.

---

## Recipe Filter & Search (`recipes.html`)
```js
function applyFilter() {
  const activeFilter = document.querySelector('.filter-btn.active').dataset.filter;
  const searchVal = document.getElementById('recipe-search').value.toLowerCase().trim();
  const favs = getFavs();
  recipeCards.forEach(card => {
    const favMatch   = activeFilter !== 'favs' || favs.includes(card.dataset.id);
    const catMatch   = activeFilter === 'all' || activeFilter === 'favs' || card.dataset.category.includes(activeFilter);
    const textMatch  = !searchVal || card.textContent.toLowerCase().includes(searchVal);
    card.hidden = !(catMatch && textMatch && favMatch);
  });
}
```
Runs on every filter-button click and every keystroke in the search input.

---

## Star Ratings (`recipes.html`)
Ratings are stored as integers in `localStorage` with key `rating_<recipeTitle>`.
Hover highlights stars up to the hovered one. Click saves the value.

---

## Favourite Recipes (`recipes.html`)
Stored as a JSON array in `localStorage` key `hf_favs`. The `❤️ Favourites` filter button filters cards to only those whose `data-id` appears in the array.

---

## BMR Calculator (`nutrition-calculator.html`)
Implements the Mifflin-St Jeor equation:
- **Men:** `(10 × weight) + (6.25 × height) − (5 × age) + 5`
- **Women:** `(10 × weight) + (6.25 × height) − (5 × age) − 161`

TDEE = BMR × activity multiplier. Recovery range = TDEE × 1.1 to TDEE × 1.2.

---

## Meal Planner (`meal-planner.html`)
Saves each textarea value to `localStorage` with key `hf_meal_<day>_<slot>` on every `input` event. Loads saved values on `DOMContentLoaded`. Clear button removes all keys matching `hf_meal_*`.

---

## Recovery Checklist (`New_beginnings.html`)
Click or Enter/Space toggles `.checked` on each list item. A progress bar updates to `(checked / total) * 100%` after each toggle.

---

## Glossary Filter (`food-glossary.html`)
A–Z buttons show/hide `.glossary-letter-section` elements by their `data-letter` attribute. The search input filters individual `.glossary-term` elements by their text content.

---

## Contact Form Validation (`contact.html`)
On submit, checks each required field. Invalid fields receive `.invalid` class. On success, hides the form and shows a confirmation message. No data is sent anywhere.

---

## Cookie/Storage Banner
Shows after 1200ms if `hf_cookie_ok` is not set in `localStorage`. Dismissed by clicking "Got it", which sets the key.
