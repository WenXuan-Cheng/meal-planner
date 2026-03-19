<script setup>
import { ref, computed } from 'vue'
const props = defineProps({ recipes: Array, mealType: String })
const emit = defineEmits(['pick', 'close'])
const searchQuery = ref('')
const mealTypeMap = { breakfast: '早餐', lunch: '午餐', dinner: '晚餐' }
const filteredRecipes = computed(() => {
  let list = props.recipes
  if (props.mealType) list = list.filter(r => r.mealType.includes(props.mealType))
  if (searchQuery.value.trim()) { const q = searchQuery.value.trim().toLowerCase(); list = list.filter(r => r.name.toLowerCase().includes(q) || r.category.includes(q) || r.tags.some(t => t.includes(q)) || r.ingredients.some(i => i.name.includes(q))) }
  return list
})
function difficultyStars(d) { return '⭐'.repeat(d) }
</script>
<template>
  <div class="picker-overlay" @click.self="emit('close')">
    <div class="picker-panel">
      <div class="picker-header"><h3>选择{{ mealTypeMap[mealType] || '' }}菜品</h3><button class="close-btn" @click="emit('close')">✕</button></div>
      <div class="search-bar"><input v-model="searchQuery" type="text" placeholder="搜索菜名、食材、标签..." autofocus /></div>
      <div class="recipe-list">
        <div v-for="recipe in filteredRecipes" :key="recipe.id" class="recipe-option" @click="emit('pick', recipe.id)">
          <div class="recipe-main">
            <span class="recipe-name">{{ recipe.name }}</span>
            <span class="recipe-meta">{{ recipe.cookTime }}分钟 · {{ difficultyStars(recipe.difficulty) }}<template v-if="recipe.nutrition?.calories"> · {{ recipe.nutrition.calories }}kcal</template></span>
          </div>
          <div class="recipe-tags"><span v-for="tag in recipe.tags" :key="tag" class="tag">{{ tag }}</span></div>
        </div>
        <div v-if="filteredRecipes.length === 0" class="empty">没有找到匹配的菜谱 😅</div>
      </div>
    </div>
  </div>
</template>
<style scoped>
.picker-overlay { position: fixed; top: 0; left: 0; right: 0; bottom: 0; background: rgba(0,0,0,0.3); backdrop-filter: blur(4px); display: flex; align-items: center; justify-content: center; z-index: 100; }
.picker-panel { background: white; border-radius: 18px; width: 90%; max-width: 520px; max-height: 80vh; display: flex; flex-direction: column; box-shadow: 0 20px 60px rgba(0,0,0,0.15); animation: slideUp 0.3s ease; }
@keyframes slideUp { from { transform: translateY(20px); opacity: 0; } to { transform: translateY(0); opacity: 1; } }
.picker-header { display: flex; align-items: center; justify-content: space-between; padding: 20px 24px 0; }
.picker-header h3 { font-size: 18px; color: #d4577a; }
.close-btn { border: none; background: #f5f0eb; width: 32px; height: 32px; border-radius: 50%; font-size: 14px; cursor: pointer; color: #999; display: flex; align-items: center; justify-content: center; transition: all 0.2s; }
.close-btn:hover { background: #eee; color: #666; }
.search-bar { padding: 16px 24px; }
.search-bar input { width: 100%; padding: 10px 16px; border: 2px solid #f0ebe6; border-radius: 10px; font-size: 15px; outline: none; transition: border-color 0.2s; }
.search-bar input:focus { border-color: #f8a4b8; }
.recipe-list { overflow-y: auto; padding: 0 24px 20px; flex: 1; }
.recipe-option { padding: 14px 16px; border-radius: 12px; cursor: pointer; transition: all 0.15s; margin-bottom: 6px; }
.recipe-option:hover { background: #fef0f0; }
.recipe-main { display: flex; align-items: center; justify-content: space-between; margin-bottom: 4px; }
.recipe-name { font-weight: 600; font-size: 15px; color: #3a3a3a; }
.recipe-meta { font-size: 12px; color: #999; }
.recipe-tags { display: flex; gap: 4px; flex-wrap: wrap; }
.tag { font-size: 11px; padding: 1px 8px; border-radius: 6px; background: #f5f0eb; color: #888; }
.empty { text-align: center; padding: 40px 0; color: #bbb; }
</style>
