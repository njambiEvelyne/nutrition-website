# localStorage Reference

Healing Foods uses `localStorage` for all client-side persistence. No cookies, no server, no account system.

---

## Keys

| Key | Type | Set by | Used by | Description |
|---|---|---|---|---|
| `hf_subscribed` | `"1"` | Newsletter form submit | index.html | Hides form, shows success on return visits |
| `hf_cookie_ok` | `"1"` | Cookie banner dismiss | All pages | Prevents banner re-appearing |
| `hf_favs` | JSON array `["id1","id2"]` | Favourite button click | recipes.html | List of favourite recipe IDs |
| `rating_<recipeTitle>` | Integer string `"4"` | Star click | recipes.html | Per-recipe star rating |
| `hf_meal_<day>_<slot>` | String | Meal planner textarea | meal-planner.html | Meal plan cell content |

---

## Recipe ID Reference

The `data-id` values used for favourites and ratings:

| data-id | Recipe |
|---|---|
| `chicken-broth` | Healing Chicken Broth |
| `oat-porridge` | Banana Oat Porridge |
| `veggie-rice-bowl` | Nourishing Veggie Rice Bowl |
| `honey-lemon-tea` | Honey Lemon Ginger Tea |
| `scrambled-eggs` | Soft Scrambled Eggs on Toast |
| `watermelon-cooler` | Watermelon & Mint Cooler |
| `miso-soup` | Simple Miso Soup |
| `red-lentil-soup` | Red Lentil Soup |
| `sweet-potato` | Sweet Potato Mash |
| `golden-milk` | Golden Milk |
| `steamed-fish` | Steamed Fish with Lemon |
| `apple-compote` | Apple Cinnamon Compote |

---

## Meal Planner Keys

Days: `mon`, `tue`, `wed`, `thu`, `fri`, `sat`, `sun`  
Slots: `breakfast`, `lunch`, `dinner`, `snack`

Example: `hf_meal_mon_breakfast` = `"Banana oat porridge"`

---

## Helper Functions

```js
// Get favourites array safely
function getFavs() {
  try { return JSON.parse(localStorage.getItem('hf_favs') || '[]'); }
  catch(e) { return []; }
}

// Save favourites array
function saveFavs(arr) {
  localStorage.setItem('hf_favs', JSON.stringify(arr));
}

// Add a favourite
function addFav(id) {
  const favs = getFavs();
  if (!favs.includes(id)) { favs.push(id); saveFavs(favs); }
}

// Remove a favourite
function removeFav(id) {
  saveFavs(getFavs().filter(f => f !== id));
}

// Save a recipe rating
function saveRating(recipeTitle, value) {
  localStorage.setItem('rating_' + recipeTitle, String(value));
}

// Get a recipe rating (0 if unrated)
function getRating(recipeTitle) {
  return parseInt(localStorage.getItem('rating_' + recipeTitle) || '0');
}
```

---

## Clearing Data

Users can clear all Healing Foods data via the browser console:

```js
// Clear all Healing Foods localStorage keys
Object.keys(localStorage)
  .filter(k => k.startsWith('hf_') || k.startsWith('rating_'))
  .forEach(k => localStorage.removeItem(k));
```

Or clear everything: `localStorage.clear()`

---

## Privacy

- No data ever leaves the browser
- Nothing is sent to any server
- Data is scoped to the domain and cannot be read by other websites
- Clearing browser data or switching browsers resets all saved state
