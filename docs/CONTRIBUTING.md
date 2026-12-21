# Contributing

Thank you for your interest in contributing to Healing Foods. This is a small static website project — contributions are welcome in the form of bug reports, content corrections, accessibility improvements, and new features.

---

## Getting Started

```bash
# Fork the repository on GitHub, then:
git clone https://github.com/<your-username>/nutrition-website.git
cd nutrition-website

# Create a feature branch
git checkout -b feat/your-feature-name

# Open index.html in your browser to view the site
# (or use a local server: npx serve . )
```

There is no install step. No Node, no npm, no build tools required.

---

## Branch Strategy

| Branch | Purpose |
|---|---|
| `main` | Stable, deployed to GitHub Pages |
| `feature/enhancements` | Active development branch |
| `feat/<name>` | Your feature branch — branch from `feature/enhancements` |
| `fix/<name>` | Bug fix branch |
| `docs/<name>` | Documentation-only changes |

---

## Commit Message Format

Use conventional commits:

```
feat: add water intake tracker widget
fix: correct typo in ginger tea recipe
style: improve card hover shadow on mobile
docs: add JavaScript reference to docs/
perf: add loading="lazy" to blog images
a11y: add aria-label to share buttons
seo: add JSON-LD to blog page
```

**Types:** `feat`, `fix`, `style`, `docs`, `perf`, `a11y`, `seo`, `refactor`, `chore`

---

## Code Style

### HTML
- Use 2-space indentation
- Always include `alt` on `<img>` elements
- Use semantic elements (`<article>`, `<section>`, `<nav>`, etc.)
- Include `aria-label` on landmark regions that need disambiguation

### CSS
- Use CSS custom properties (`var(--accent)`) — never hardcode colour hex values
- Add new components at the bottom of `styles.css` with a `/* ---------- Component Name ---------- */` comment header
- Mobile-first approach — base styles work on small screens, use `min-width` for larger

### JavaScript
- Vanilla ES6+ only — no frameworks, no libraries
- Use `const` and `let`, never `var`
- Add `{ passive: true }` to scroll event listeners
- Always guard against null before accessing DOM elements: `if (el) el.addEventListener(...)`

---

## What to Contribute

### Good first issues
- Fix a typo in content
- Improve alt text on an image
- Add a new recipe card
- Add a new glossary term
- Improve a form's error messaging

### Larger contributions
- New page (follow the page template in `docs/ARCHITECTURE.md`)
- New interactive widget
- Accessibility improvements
- Performance improvements

### Content contributions
- All nutritional information must be evidence-based
- Cite sources in a comment if the content is specific or clinical
- Never make prescriptive medical claims
- Always pair guidance with "consult your healthcare provider"

---

## Pull Request Process

1. Push your branch: `git push origin feat/your-feature-name`
2. Open a Pull Request against `feature/enhancements` (not `main`)
3. Fill in the PR description: what changed, why, and how to test
4. Request a review from the maintainer
5. Address any feedback
6. The maintainer will merge and deploy

---

## Reporting Issues

Open a GitHub Issue with:
- **Bug:** What you expected, what happened, steps to reproduce, browser/OS
- **Feature request:** What problem it solves, rough description of the solution
- **Content correction:** The incorrect text, the correct information, your source
