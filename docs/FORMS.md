# Forms

There are three forms in Healing Foods. None send data to a server — all feedback is purely client-side.

---

## Newsletter Form (`index.html`)

**Purpose:** Email newsletter signup.

**HTML structure:**
```html
<form class="newsletter-form" id="newsletter-form" novalidate>
  <input type="email" id="newsletter-email" name="email"
    placeholder="your@email.com" required autocomplete="email">
  <button class="btn" type="submit">Subscribe →</button>
</form>
<p class="newsletter-success" id="newsletter-success" role="status" aria-live="polite">
  ✅ You're in! Check your inbox.
</p>
```

**Validation:**
- `blur` event checks the email format with regex: `/^[^\s@]+@[^\s@]+\.[^\s@]+$/`
- Adds `.valid` (green border) or `.invalid` (red border) class
- Prevents submit if the email field is empty

**Persistence:**
- On submit, sets `localStorage.setItem('hf_subscribed', '1')`
- On page load, if `hf_subscribed === '1'`, the form is hidden immediately and success shown

**Success behaviour:** Hides the form, shows the success message, fires a toast notification.

---

## Contact Form (`contact.html`)

**Purpose:** Send a question or suggestion to the site team.

**Fields:**

| Field | Type | Required |
|---|---|---|
| Name | `text` | Yes |
| Email | `email` | Yes |
| Subject | `select` | Yes |
| Message | `textarea` | Yes |

**Subject options:**
- General question
- Recipe suggestion
- Report an error
- Dietitian inquiry

**Validation:** On submit, each required field is checked. Empty or invalid fields receive the `.invalid` CSS class and an error message is shown. No data is sent anywhere — this is a UI prototype.

**Success:** Form is hidden, a styled success card is shown with a checkmark and confirmation message.

---

## Topic Guide Form (`New_beginnings.html`)

**Purpose:** Navigate the user to the section most relevant to them.

```html
<form id="quick-guide-form" novalidate>
  <select id="guide-topic" name="topic" required>
    <option value="">Select a section…</option>
    <option value="index.html#recommended">🥣 Easy-to-digest foods</option>
    <!-- ... -->
  </select>
  <button class="btn" type="submit">Go to section →</button>
</form>
```

**Behaviour:** On submit, navigates to the selected URL using `window.location.assign(value)`.

---

## Form Styling

All form elements share common styles:

```css
.form-group input,
.form-group select,
.form-group textarea {
  padding: 0.85rem 1rem;
  border: 2px solid var(--border-strong);
  border-radius: var(--radius-sm);
  font: inherit;
  color: var(--text);
  background: var(--bg);
  transition: border-color var(--transition), box-shadow var(--transition);
}

/* Focus ring */
:focus {
  outline: none;
  border-color: var(--accent);
  box-shadow: 0 0 0 4px rgba(34,197,94,0.15);
}

/* Validation states */
.invalid { border-color: #ef4444; }
.valid   { border-color: var(--accent); }
```

---

## Accessibility Notes

- Every `<input>`, `<select>`, `<textarea>` has an associated `<label>`
- Required fields have the `required` HTML attribute
- Error feedback is delivered both visually (red border) and textually (`.field-error` message)
- Form submission feedback uses `role="status"` and `aria-live="polite"` where appropriate
- `novalidate` is on the `<form>` to suppress browser-native popups in favour of custom messages
