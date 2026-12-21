# Deployment

Healing Foods is a static site. No server-side processing, no database, no build step.

---

## GitHub Pages (current)

The site is deployed on **GitHub Pages** from the `main` branch.

**Live URL:** https://njambievelyne.github.io/nutrition-website/

### How to deploy an update

```bash
# 1. Make changes on feature/enhancements branch
git checkout feature/enhancements
# ... edit files ...
git add -A
git commit -m "feat: description"

# 2. Merge into main
git checkout main
git merge feature/enhancements

# 3. Push — GitHub Pages auto-deploys
git push origin main
```

GitHub Pages picks up the new commit and rebuilds within ~30 seconds.

### Configure GitHub Pages

1. Go to **Settings → Pages** in your repository
2. Set **Source** to `Deploy from a branch`
3. Set **Branch** to `main`, folder `/` (root)
4. Save — the site will be live at `https://<username>.github.io/<repo>/`

---

## Netlify

1. Go to [netlify.com](https://netlify.com) and log in
2. Click **Add new site → Import an existing project**
3. Connect to GitHub and select this repository
4. Set:
   - **Build command:** *(leave empty)*
   - **Publish directory:** `.` (root)
5. Click **Deploy site**

Netlify auto-deploys on every push to `main`.

**Custom domain:** Add under Site settings → Domain management.

---

## Vercel

```bash
npm i -g vercel
cd nutrition-website
vercel
```

Follow the prompts. No build settings needed. Auto-deploys on push.

---

## Manual / Any Web Host

Upload the entire project folder contents to your web host's `public_html` or `www` directory via FTP/SFTP. No `.htaccess` or server configuration needed.

```
public_html/
├── index.html
├── recipes.html
├── styles.css
├── ... (all files)
└── docs/
```

---

## 404 Handling

GitHub Pages automatically serves `404.html` for unmatched routes.

For Netlify, add a `_redirects` file:
```
/* /index.html 404
```

For Apache, add to `.htaccess`:
```apache
ErrorDocument 404 /404.html
```

---

## PWA Support

The site includes a `site.webmanifest` file making it installable as a Progressive Web App on mobile devices. No service worker is included, so offline support is not available.

---

## Environment Checklist Before Deploy

- [ ] All `<img>` tags have `alt` attributes
- [ ] All internal links work (no broken `href` values)
- [ ] `site.webmanifest` has correct `start_url`
- [ ] Meta `og:image` URLs are absolute
- [ ] No `console.log()` statements left in production JS
- [ ] `print.css` tested in browser print preview
