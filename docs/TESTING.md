# Testing

Healing Foods has no automated test suite. Testing is manual. This document covers what to check before every merge to `main`.

---

## Pre-merge Checklist

### Functionality
- [ ] Home page loads without console errors
- [ ] Symptom tabs switch correctly (all 4 tabs)
- [ ] FAQ accordion opens and closes correctly
- [ ] Newsletter form: submit with valid email → success message shown
- [ ] Newsletter form: submit with empty/invalid email → no submission
- [ ] Recipe search: typing filters cards correctly
- [ ] Recipe filter buttons: each category shows correct cards
- [ ] Recipe "Favourites" filter: works after adding a favourite
- [ ] Recipe expand button: shows/hides ingredients and method
- [ ] Star rating: click saves rating, persists on page reload
- [ ] Favourite button: adds/removes, persists on reload
- [ ] Meal planner: type in a cell → reload → content still there
- [ ] Meal planner clear button: clears all cells
- [ ] Nutrition calculator: calculate with valid inputs → results shown
- [ ] Nutrition calculator: calculate with empty inputs → error shown
- [ ] Recovery checklist: click items → progress bar updates
- [ ] Glossary A–Z filter: each letter shows/hides correct terms
- [ ] Glossary search: typing filters terms correctly
- [ ] Contact form: submit with all fields valid → success shown
- [ ] Contact form: submit with missing fields → errors shown
- [ ] Cookie banner: appears on first visit, dismisses on click, stays dismissed on reload
- [ ] Copy link button: copies URL to clipboard
- [ ] Back-to-top button: appears after scrolling, scrolls to top
- [ ] 404 page: navigating to a non-existent URL shows the 404 page

### Navigation
- [ ] All nav links point to correct destinations
- [ ] Active nav link highlights on current page
- [ ] Logo links back to index.html from every page
- [ ] Mobile nav opens and closes correctly on small screens

### Responsive Design
- [ ] Home page at 320px width — no horizontal overflow
- [ ] Home page at 768px width — mobile nav visible, 2-col layout
- [ ] Home page at 1200px width — full desktop layout
- [ ] Recipe grid wraps correctly at all widths
- [ ] Meal planner grid is usable on mobile
- [ ] Footer columns collapse to 1-col on mobile

### Accessibility
- [ ] Tab through the full page — focus is visible at every step
- [ ] Skip link appears when tabbed to
- [ ] Mobile nav accessible by keyboard (open/close)
- [ ] No keyboard focus traps
- [ ] Screen reader announces toast messages
- [ ] All images have alt text

### Browser Testing

| Browser | Version | Status |
|---|---|---|
| Chrome | Latest | Primary development browser |
| Firefox | Latest | Test before each release |
| Safari | Latest | Test before each release |
| Edge | Latest | Test before each release |
| Mobile Chrome (Android) | Latest | Test responsive layout |
| Mobile Safari (iOS) | Latest | Test responsive layout |

### Print
- [ ] Print index.html — header, footer, nav hidden; content readable
- [ ] Print recipes.html — recipe cards print cleanly

---

## Manual Testing Steps for Key Features

### Newsletter persistence
1. Open index.html
2. Submit the newsletter form with a valid email
3. Close the tab
4. Reopen index.html
5. Expected: success message shown, form hidden

### Recipe rating persistence
1. Open recipes.html
2. Click 4 stars on the first recipe
3. Reload the page
4. Expected: 4 stars still highlighted, label shows "4/5"

### Meal planner persistence
1. Open meal-planner.html
2. Type "Oat porridge" in Monday Breakfast
3. Reload the page
4. Expected: "Oat porridge" still there

---

## Tools

| Tool | Purpose |
|---|---|
| Chrome DevTools | Console errors, responsive preview, Lighthouse |
| [axe DevTools](https://www.deque.com/axe/) | Accessibility audit |
| [PageSpeed Insights](https://pagespeed.web.dev/) | Core Web Vitals |
| [WebAIM Contrast Checker](https://webaim.org/resources/contrastchecker/) | Colour contrast |
| [W3C Validator](https://validator.w3.org/) | HTML validation |
| [W3C CSS Validator](https://jigsaw.w3.org/css-validator/) | CSS validation |
