<script setup>
import { ref } from 'vue'
import recipesData from './data/recipes.json'
import WeekPlanner from './components/WeekPlanner.vue'
import RecipeBrowser from './components/RecipeBrowser.vue'
import ShoppingList from './components/ShoppingList.vue'

const currentView = ref('planner')
const recipes = ref(recipesData)
const weekPlan = ref({})

function getWeekDates() {
  const today = new Date()
  const dates = []
  for (let i = 0; i < 7; i++) {
    const d = new Date(today)
    d.setDate(today.getDate() + i)
    dates.push({
      date: d.toISOString().split('T')[0],
      label: d.toLocaleDateString('zh-CN', { weekday: 'short', month: 'numeric', day: 'numeric' }),
      isToday: i === 0
    })
  }
  return dates
}

const weekDates = ref(getWeekDates())

function addRecipeToDate(dateKey, mealType, recipeId) {
  if (!weekPlan.value[dateKey]) {
    weekPlan.value[dateKey] = { breakfast: [], lunch: [], dinner: [] }
  }
  if (!weekPlan.value[dateKey][mealType]) {
    weekPlan.value[dateKey][mealType] = []
  }
  if (!weekPlan.value[dateKey][mealType].includes(recipeId)) {
    weekPlan.value[dateKey][mealType].push(recipeId)
  }
}

function removeRecipeFromDate(dateKey, mealType, recipeId) {
  if (weekPlan.value[dateKey]?.[mealType]) {
    weekPlan.value[dateKey][mealType] = weekPlan.value[dateKey][mealType].filter(id => id !== recipeId)
  }
}

function getRecipeById(id) {
  return recipes.value.find(r => r.id === id)
}
</script>

<template>
  <div class="app">
    <header class="app-header">
      <div class="logo">🌸 棠 · 家庭饮食规划</div>
      <nav class="nav">
        <button :class="{ active: currentView === 'planner' }" @click="currentView = 'planner'">📅 本周规划</button>
        <button :class="{ active: currentView === 'recipes' }" @click="currentView = 'recipes'">📖 菜谱库</button>
        <button :class="{ active: currentView === 'shopping' }" @click="currentView = 'shopping'">🛒 采购清单</button>
      </nav>
    </header>
    <main class="app-main">
      <WeekPlanner v-if="currentView === 'planner'" :weekDates="weekDates" :weekPlan="weekPlan" :recipes="recipes" :getRecipeById="getRecipeById" @add="addRecipeToDate" @remove="removeRecipeFromDate" />
      <RecipeBrowser v-if="currentView === 'recipes'" :recipes="recipes" />
      <ShoppingList v-if="currentView === 'shopping'" :weekPlan="weekPlan" :getRecipeById="getRecipeById" />
    </main>
  </div>
</template>

<style>
* { margin: 0; padding: 0; box-sizing: border-box; }
body { font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'PingFang SC', 'Microsoft YaHei', sans-serif; background: #f5f0eb; color: #3a3a3a; min-height: 100vh; }
.app { max-width: 1200px; margin: 0 auto; padding: 20px; }
.app-header { display: flex; align-items: center; justify-content: space-between; padding: 16px 24px; background: white; border-radius: 16px; box-shadow: 0 2px 12px rgba(0,0,0,0.06); margin-bottom: 24px; }
.logo { font-size: 22px; font-weight: 700; color: #d4577a; letter-spacing: 1px; }
.nav { display: flex; gap: 8px; }
.nav button { padding: 8px 18px; border: none; border-radius: 10px; background: transparent; font-size: 15px; cursor: pointer; color: #666; transition: all 0.2s; }
.nav button:hover { background: #fef0f0; color: #d4577a; }
.nav button.active { background: linear-gradient(135deg, #f8a4b8, #d4577a); color: white; font-weight: 600; }
.app-main { min-height: 60vh; }
@media (max-width: 768px) { .app-header { flex-direction: column; gap: 12px; } .nav button { padding: 6px 14px; font-size: 14px; } }
</style>
