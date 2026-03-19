<script setup>
import { ref } from 'vue'
import RecipePicker from './RecipePicker.vue'
const props = defineProps({ weekDates: Array, weekPlan: Object, recipes: Array, getRecipeById: Function })
const emit = defineEmits(['add', 'remove'])
const pickerVisible = ref(false)
const pickerTarget = ref({ dateKey: '', mealType: '' })
function openPicker(dateKey, mealType) { pickerTarget.value = { dateKey, mealType }; pickerVisible.value = true }
function handlePick(recipeId) { emit('add', pickerTarget.value.dateKey, pickerTarget.value.mealType, recipeId); pickerVisible.value = false }
function handleRemove(dateKey, mealType, recipeId) { emit('remove', dateKey, mealType, recipeId) }
const mealLabels = { breakfast: '🌅 早餐', lunch: '☀️ 午餐', dinner: '🌙 晚餐' }
function getDailyCalories(dateKey) {
  const day = props.weekPlan[dateKey]; if (!day) return 0
  let total = 0
  for (const meal of ['breakfast', 'lunch', 'dinner']) {
    for (const id of (day[meal] || [])) { const r = props.getRecipeById(id); if (r?.nutrition?.calories) total += r.nutrition.calories }
  }
  return total
}
</script>
<template>
  <div class="week-planner">
    <div class="planner-header"><h2>本周饮食规划</h2><p class="subtitle">点击「+」为每餐添加菜品</p></div>
    <div class="day-cards">
      <div v-for="day in weekDates" :key="day.date" class="day-card" :class="{ today: day.isToday }">
        <div class="day-header">
          <span class="day-label">{{ day.label }}</span>
          <span v-if="day.isToday" class="today-badge">今天</span>
          <span class="calories" v-if="getDailyCalories(day.date) > 0">{{ getDailyCalories(day.date) }} kcal</span>
        </div>
        <div class="meals">
          <div v-for="meal in ['breakfast', 'lunch', 'dinner']" :key="meal" class="meal-slot">
            <div class="meal-label">{{ mealLabels[meal] }}</div>
            <div class="meal-items">
              <div v-for="recipeId in (weekPlan[day.date]?.[meal] || [])" :key="recipeId" class="meal-item">
                <span class="item-name">{{ getRecipeById(recipeId)?.name }}</span>
                <button class="remove-btn" @click="handleRemove(day.date, meal, recipeId)">×</button>
              </div>
              <button class="add-btn" @click="openPicker(day.date, meal)">+</button>
            </div>
          </div>
        </div>
      </div>
    </div>
    <RecipePicker v-if="pickerVisible" :recipes="recipes" :mealType="pickerTarget.mealType" @pick="handlePick" @close="pickerVisible = false" />
  </div>
</template>
<style scoped>
.week-planner { animation: fadeIn 0.3s ease; }
@keyframes fadeIn { from { opacity: 0; transform: translateY(10px); } to { opacity: 1; transform: translateY(0); } }
.planner-header { margin-bottom: 24px; }
.planner-header h2 { font-size: 24px; color: #d4577a; }
.subtitle { color: #999; font-size: 14px; margin-top: 4px; }
.day-cards { display: grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap: 16px; }
.day-card { background: white; border-radius: 14px; padding: 20px; box-shadow: 0 2px 8px rgba(0,0,0,0.05); transition: box-shadow 0.2s; }
.day-card:hover { box-shadow: 0 4px 16px rgba(0,0,0,0.1); }
.day-card.today { border: 2px solid #f8a4b8; background: linear-gradient(135deg, #fff9fa, #fff); }
.day-header { display: flex; align-items: center; gap: 8px; margin-bottom: 16px; padding-bottom: 12px; border-bottom: 1px solid #f0ebe6; }
.day-label { font-size: 16px; font-weight: 600; color: #3a3a3a; }
.today-badge { background: linear-gradient(135deg, #f8a4b8, #d4577a); color: white; font-size: 11px; padding: 2px 8px; border-radius: 8px; font-weight: 600; }
.calories { margin-left: auto; font-size: 12px; color: #999; background: #f5f0eb; padding: 2px 8px; border-radius: 6px; }
.meal-slot { margin-bottom: 12px; }
.meal-label { font-size: 13px; color: #888; margin-bottom: 6px; }
.meal-items { display: flex; flex-wrap: wrap; gap: 6px; align-items: center; }
.meal-item { display: flex; align-items: center; gap: 4px; background: #fef0f0; color: #c4406a; padding: 4px 10px; border-radius: 8px; font-size: 13px; }
.remove-btn { border: none; background: none; color: #d4577a; font-size: 16px; cursor: pointer; padding: 0 2px; line-height: 1; opacity: 0.6; transition: opacity 0.2s; }
.remove-btn:hover { opacity: 1; }
.add-btn { width: 28px; height: 28px; border: 2px dashed #ddd; border-radius: 8px; background: transparent; color: #bbb; font-size: 16px; cursor: pointer; transition: all 0.2s; display: flex; align-items: center; justify-content: center; }
.add-btn:hover { border-color: #f8a4b8; color: #d4577a; background: #fef0f0; }
@media (max-width: 768px) { .day-cards { grid-template-columns: 1fr; } }
</style>
