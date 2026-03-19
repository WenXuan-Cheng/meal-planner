<script setup>
import { ref, computed } from 'vue'
const props = defineProps({ recipes: Array })
const searchQuery = ref('')
const selectedCategory = ref('全部')
const expandedId = ref(null)
const categories = computed(() => ['全部', ...new Set(props.recipes.map(r => r.category))])
const filteredRecipes = computed(() => {
  let list = props.recipes
  if (selectedCategory.value !== '全部') list = list.filter(r => r.category === selectedCategory.value)
  if (searchQuery.value.trim()) { const q = searchQuery.value.trim().toLowerCase(); list = list.filter(r => r.name.toLowerCase().includes(q) || r.tags.some(t => t.includes(q)) || r.ingredients.some(i => i.name.includes(q))) }
  return list
})
function toggleExpand(id) { expandedId.value = expandedId.value === id ? null : id }
function difficultyStars(d) { return '⭐'.repeat(d) }
</script>
<template>
  <div class="recipe-browser">
    <div class="browser-header"><h2>菜谱库</h2><p class="subtitle">{{ recipes.length }} 道菜谱，点击查看详情</p></div>
    <div class="filters">
      <input v-model="searchQuery" type="text" placeholder="🔍 搜索菜名、食材..." class="search-input" />
      <div class="category-pills">
        <button v-for="cat in categories" :key="cat" :class="{ active: selectedCategory === cat }" @click="selectedCategory = cat">{{ cat }}</button>
      </div>
    </div>
    <div class="recipe-grid">
      <div v-for="recipe in filteredRecipes" :key="recipe.id" class="recipe-card" :class="{ expanded: expandedId === recipe.id }" @click="toggleExpand(recipe.id)">
        <div class="card-head">
          <h3>{{ recipe.name }}</h3>
          <div class="card-meta"><span>{{ recipe.category }}</span><span>{{ recipe.cookTime }}分钟</span><span>{{ difficultyStars(recipe.difficulty) }}</span></div>
        </div>
        <div class="card-tags"><span v-for="tag in recipe.tags" :key="tag" class="tag">{{ tag }}</span></div>
        <div v-if="expandedId === recipe.id" class="card-detail">
          <div class="detail-section"><h4>🥗 食材</h4><ul><li v-for="ing in recipe.ingredients" :key="ing.name">{{ ing.name }} — {{ ing.amount }}</li></ul></div>
          <div class="detail-section"><h4>👨‍🍳 步骤</h4><ol><li v-for="(step, i) in recipe.steps" :key="i">{{ step }}</li></ol></div>
          <div v-if="recipe.nutrition" class="nutrition-bar"><span>🔥 {{ recipe.nutrition.calories }}kcal</span><span>💪 蛋白质{{ recipe.nutrition.protein }}g</span><span>🌾 碳水{{ recipe.nutrition.carbs }}g</span><span>🧈 脂肪{{ recipe.nutrition.fat }}g</span></div>
        </div>
      </div>
    </div>
    <div v-if="filteredRecipes.length === 0" class="empty">没有找到匹配的菜谱 🤔</div>
  </div>
</template>
<style scoped>
.recipe-browser { animation: fadeIn 0.3s ease; }
@keyframes fadeIn { from { opacity: 0; transform: translateY(10px); } to { opacity: 1; transform: translateY(0); } }
.browser-header { margin-bottom: 20px; }
.browser-header h2 { font-size: 24px; color: #d4577a; }
.subtitle { color: #999; font-size: 14px; margin-top: 4px; }
.filters { margin-bottom: 20px; }
.search-input { width: 100%; padding: 12px 18px; border: 2px solid #f0ebe6; border-radius: 12px; font-size: 15px; outline: none; transition: border-color 0.2s; margin-bottom: 12px; }
.search-input:focus { border-color: #f8a4b8; }
.category-pills { display: flex; gap: 8px; flex-wrap: wrap; }
.category-pills button { padding: 6px 16px; border: 2px solid #f0ebe6; border-radius: 20px; background: white; font-size: 13px; cursor: pointer; transition: all 0.2s; color: #666; }
.category-pills button:hover { border-color: #f8a4b8; color: #d4577a; }
.category-pills button.active { background: linear-gradient(135deg, #f8a4b8, #d4577a); color: white; border-color: transparent; }
.recipe-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 14px; }
.recipe-card { background: white; border-radius: 14px; padding: 18px; cursor: pointer; box-shadow: 0 2px 8px rgba(0,0,0,0.05); transition: all 0.2s; }
.recipe-card:hover { box-shadow: 0 4px 16px rgba(0,0,0,0.1); transform: translateY(-2px); }
.recipe-card.expanded { grid-column: 1 / -1; }
.card-head h3 { font-size: 17px; color: #3a3a3a; margin-bottom: 6px; }
.card-meta { display: flex; gap: 12px; font-size: 12px; color: #999; }
.card-tags { display: flex; gap: 4px; flex-wrap: wrap; margin-top: 10px; }
.tag { font-size: 11px; padding: 2px 8px; border-radius: 6px; background: #fef0f0; color: #c4406a; }
.card-detail { margin-top: 16px; padding-top: 16px; border-top: 1px solid #f0ebe6; }
.detail-section { margin-bottom: 16px; }
.detail-section h4 { font-size: 14px; color: #d4577a; margin-bottom: 8px; }
.detail-section ul { list-style: none; padding: 0; }
.detail-section li { font-size: 14px; color: #666; padding: 3px 0; border-bottom: 1px dashed #f0ebe6; }
.detail-section ol { padding-left: 20px; }
.detail-section ol li { font-size: 14px; color: #555; padding: 6px 0; border-bottom: none; line-height: 1.5; }
.nutrition-bar { display: flex; gap: 16px; flex-wrap: wrap; padding: 12px 16px; background: #f5f0eb; border-radius: 10px; font-size: 13px; color: #666; }
.empty { text-align: center; padding: 60px 0; color: #bbb; font-size: 16px; }
@media (max-width: 768px) { .recipe-grid { grid-template-columns: 1fr; } }
</style>
