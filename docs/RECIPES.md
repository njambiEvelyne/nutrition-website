# Recipes Reference

All 12 recovery recipes included in the site, with their metadata, categories, and nutrition estimates.

---

## Recipe Template (HTML)

```html
<article class="recipe-card reveal" data-category="<categories>" data-id="<id>">
  <button class="fav-btn" data-id="<id>" aria-label="Add to favourites">🤍</button>
  <img src="<unsplash-url>" alt="<description>" width="600" height="210" loading="lazy">
  <div class="recipe-card-body">
    <div class="recipe-meta">
      <span>⏱ <time> min</span>
      <span>🍽 <servings> servings</span>
    </div>
    <h2><Recipe Name></h2>
    <p><Short description></p>
    <div class="recipe-tags">
      <span class="tag-pill"><Category></span>
    </div>
    <div class="rating" data-recipe="<Recipe Name>">
      <span class="star" data-val="1">★</span>
      <span class="star" data-val="2">★</span>
      <span class="star" data-val="3">★</span>
      <span class="star" data-val="4">★</span>
      <span class="star" data-val="5">★</span>
      <span class="rating-label"></span>
    </div>
    <button class="expand-btn" aria-expanded="false">Show ingredients & method ↓</button>
    <div class="recipe-extra">
      <div class="recipe-detail">
        <h4>Ingredients</h4>
        <ul>...</ul>
        <h4>Method</h4>
        <ol>...</ol>
      </div>
    </div>
  </div>
</article>
```

---

## All Recipes

### 1. Healing Chicken Broth
- **ID:** `chicken-broth`
- **Categories:** `immune digest`
- **Time:** 20 min | **Servings:** 2
- **Nutrition (per serving):** 45 kcal, 6g protein, 3g carbs, 1g fat, 0g fibre, 380mg sodium
- **Best for:** Sore throat, respiratory infections, digestive upset

### 2. Banana Oat Porridge
- **ID:** `oat-porridge`
- **Categories:** `digest energy`
- **Time:** 10 min | **Servings:** 1
- **Nutrition:** 220 kcal, 6g protein, 38g carbs, 4g fat, 4g fibre, 40mg sodium
- **Best for:** Nausea, low appetite, morning sickness

### 3. Nourishing Veggie Rice Bowl
- **ID:** `veggie-rice-bowl`
- **Categories:** `energy digest`
- **Time:** 25 min | **Servings:** 2
- **Nutrition:** 310 kcal, 8g protein, 52g carbs, 5g fat, 5g fibre, 280mg sodium
- **Best for:** Sustained energy, mild digestive issues

### 4. Honey Lemon Ginger Tea
- **ID:** `honey-lemon-tea`
- **Categories:** `hydration`
- **Time:** 5 min | **Servings:** 1
- **Nutrition:** 30 kcal, 0g protein, 8g carbs, 0g fat, 0g fibre, 5mg sodium
- **Best for:** Sore throat, nausea, dehydration

### 5. Soft Scrambled Eggs on Toast
- **ID:** `scrambled-eggs`
- **Categories:** `energy`
- **Time:** 8 min | **Servings:** 1
- **Nutrition:** 280 kcal, 16g protein, 22g carbs, 12g fat, 2g fibre, 290mg sodium
- **Best for:** Protein recovery, fatigue, muscle preservation

### 6. Watermelon & Mint Cooler
- **ID:** `watermelon-cooler`
- **Categories:** `hydration digest`
- **Time:** 5 min | **Servings:** 1
- **Nutrition:** 70 kcal, 1g protein, 17g carbs, 0g fat, 1g fibre, 10mg sodium
- **Best for:** Fever, dehydration, low appetite

### 7. Simple Miso Soup
- **ID:** `miso-soup`
- **Categories:** `immune digest`
- **Time:** 10 min | **Servings:** 2
- **Nutrition:** 60 kcal, 5g protein, 5g carbs, 2g fat, 1g fibre, 420mg sodium
- **Best for:** Gut health, immune support, warming comfort

### 8. Red Lentil Soup
- **ID:** `red-lentil-soup`
- **Categories:** `energy`
- **Time:** 30 min | **Servings:** 3
- **Nutrition:** 280 kcal, 16g protein, 44g carbs, 4g fat, 11g fibre, 310mg sodium
- **Best for:** Long recovery, vegetarian protein, sustained energy

### 9. Sweet Potato Mash
- **ID:** `sweet-potato`
- **Categories:** `digest energy`
- **Time:** 15 min | **Servings:** 2
- **Nutrition:** 180 kcal, 3g protein, 38g carbs, 3g fat, 5g fibre, 55mg sodium
- **Best for:** Easy digestion, gentle carbohydrates, mild illness

### 10. Golden Milk
- **ID:** `golden-milk`
- **Categories:** `immune hydration`
- **Time:** 5 min | **Servings:** 1
- **Nutrition:** 120 kcal, 6g protein, 14g carbs, 4g fat, 0g fibre, 95mg sodium
- **Best for:** Inflammation, immune support, calming evening drink

### 11. Steamed Fish with Lemon
- **ID:** `steamed-fish`
- **Categories:** `energy immune`
- **Time:** 15 min | **Servings:** 2
- **Nutrition:** 200 kcal, 30g protein, 2g carbs, 7g fat, 0g fibre, 180mg sodium
- **Best for:** High protein recovery, post-surgery, muscle repair

### 12. Apple Cinnamon Compote
- **ID:** `apple-compote`
- **Categories:** `digest energy`
- **Time:** 10 min | **Servings:** 2
- **Nutrition:** 95 kcal, 0g protein, 24g carbs, 0g fat, 3g fibre, 5mg sodium
- **Best for:** Gentle digestion, low appetite, sweet cravings

---

## Adding a New Recipe

1. Add a new `<article class="recipe-card">` block to `recipes.html`
2. Choose a unique `data-id` (kebab-case, e.g. `ginger-rice`)
3. Set `data-category` to one or more of: `digest`, `immune`, `energy`, `hydration`
4. Add the recipe's nutrition data to the `nutritionData` object in the page script
5. Update the recipe count stat on `index.html` if needed
