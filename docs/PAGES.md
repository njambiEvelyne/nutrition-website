# Pages Reference

Detailed description of every page in the project.

---

## index.html — Home

**Purpose:** Main entry point and primary content page.

**Sections (in order):**

| Section | ID | Description |
|---|---|---|
| Reading progress bar | `#reading-progress` | Fixed top bar showing scroll percentage |
| Hero | — | Headline, description, CTAs, stats, hero image |
| Trust bar | — | 4 trust signals in a dark green banner |
| Share bar | — | Social share buttons |
| Recommended Foods | `#recommended` | Symptom tabs with food cards |
| Benefits | `#benefits` | 6 benefit items in a grid |
| Recipes preview | `#recipes` | 3 recipe cards linking to recipes.html |
| Meal plan CTA | — | Full-width banner linking to meal-planner.html |
| Precautions | `#precautions` | 6 warning items |
| Testimonials | — | 3 reader testimonials |
| FAQ | `#faq` | 5 accordion questions |
| Newsletter | `#newsletter` | Email signup form |
| Resources | `#resources` | 4 resource links + disclaimer notice |
| Footer | — | 4-column footer grid |

**Interactive features:**
- Symptom tabs (keyboard navigable with arrow keys)
- FAQ accordion (one open at a time)
- Animated hero counters on scroll
- Reading progress bar
- Newsletter form with inline validation and subscription persistence
- Toast notifications
- Cookie/storage consent banner

---

## recipes.html — Recipe Library

**Purpose:** Full library of recovery recipes with filtering, search, ratings, and favourites.

**Features:**
- Search input (live filter on keyup)
- Filter buttons: All / Easy to digest / Immune support / Energy / Hydration / Favourites
- 12 recipe cards, each with:
  - Category tags
  - Star rating widget (saves to localStorage)
  - Favourite heart button (saves to localStorage)
  - Expand button showing ingredients and method
- Share bar
- Toast notifications for rating/favourite actions

**Recipe list:**

| # | Name | Categories |
|---|---|---|
| 1 | Healing Chicken Broth | immune, digest |
| 2 | Banana Oat Porridge | digest, energy |
| 3 | Nourishing Veggie Rice Bowl | energy, digest |
| 4 | Honey Lemon Ginger Tea | hydration |
| 5 | Soft Scrambled Eggs on Toast | energy |
| 6 | Watermelon & Mint Cooler | hydration, digest |
| 7 | Simple Miso Soup | immune, digest |
| 8 | Red Lentil Soup | energy |
| 9 | Sweet Potato Mash | digest, energy |
| 10 | Golden Milk | immune, hydration |
| 11 | Steamed Fish with Lemon | energy, immune |
| 12 | Apple Cinnamon Compote | digest, energy |

---

## New_beginnings.html — Beginner Guide

**Purpose:** Welcoming entry point for people new to recovery nutrition.

**Sections:**
- Hero with two CTAs
- 4-step guide (numbered cards)
- Topic guide form (dropdown navigates to a section)
- What you'll find (4 feature cards)
- Recovery eating timeline (4 milestones)
- Daily recovery checklist with animated progress bar

**Interactive features:**
- Checklist items toggled by click or keyboard
- Progress bar updates live
- Topic guide form navigates to selected page section

---

## nutrition-calculator.html — Nutrition Calculator

**Purpose:** Estimate daily calorie needs using the Mifflin-St Jeor BMR formula.

**Inputs:**
- Age (years)
- Sex (Male / Female)
- Weight (kg)
- Height (cm)
- Activity level (5 options from Sedentary to Very Active)

**Outputs:**
- BMR (basal metabolic rate)
- TDEE (total daily energy expenditure)
- Recovery calorie range (+10% to +20%)

**Formula:**
```
Men:   BMR = (10 × weight) + (6.25 × height) − (5 × age) + 5
Women: BMR = (10 × weight) + (6.25 × height) − (5 × age) − 161
TDEE  = BMR × activity_multiplier
```

---

## meal-planner.html — 7-Day Meal Planner

**Purpose:** Plan meals for the week interactively.

**Structure:** 7 columns (Mon–Sun), 4 rows each (Breakfast, Lunch, Dinner, Snack). Each cell is a `<textarea>`.

**Features:**
- Auto-saves to `localStorage` on every keystroke
- Loads saved plan on page load
- "Save Plan" button with toast confirmation
- "Clear Plan" button clears all cells and localStorage
- "Print Plan" button triggers `window.print()`

---

## blog.html — Wellness Blog

**Purpose:** Educational articles about recovery nutrition.

**Articles:**

| Title | Category |
|---|---|
| The BRAT Diet: Does It Still Work? | Digestion |
| 5 Anti-Inflammatory Foods Worth Eating Every Day | Immunity |
| Staying Hydrated When You Have No Appetite | Hydration |
| Protein During Recovery: How Much Do You Really Need? | Nutrition |
| Ginger: The Humble Root with Remarkable Recovery Benefits | Ingredients |
| When Food Isn't Enough: Signs You Should See a Doctor | Wellness |

---

## food-glossary.html — Food Glossary

**Purpose:** A reference glossary of nutrition and recovery-related terms.

**Features:**
- A–Z letter filter buttons
- Search input (live filter)
- 24 terms from Antioxidant to Zinc

---

## about.html — About

**Purpose:** Introduces the people and mission behind the site.

**Sections:**
- Mission statement
- Why we built this
- Team cards (Evelyne Njambi, Dr. Kamau Waweru)
- Values grid (Evidence-based, Accessible, Compassionate, Non-prescriptive)
- Site milestone timeline
- Newsletter CTA

---

## contact.html — Contact

**Purpose:** Allow users to send inquiries.

**Form fields:** Name, Email, Subject (dropdown), Message

**Subjects:** General question / Recipe suggestion / Report an error / Dietitian inquiry

**Validation:** Client-side only. Required fields checked on submit. Success message shown on valid submission. No data is sent to any server.

---

## 404.html — Error Page

**Purpose:** Catch all invalid URLs on GitHub Pages.

**Content:** Friendly message, links back to home and key pages.


## v4 New Pages

- newsletter.html - Dedicated email subscription page with benefits list
- testimonials.html - 6 reader testimonial stories
- resources.html - Next steps, useful links and disclaimer

## Page Navigation

Every page now includes a .page-nav section with prev/next links to adjacent pages in the content flow. recipes.html has numbered pagination showing 4 recipes per page.
