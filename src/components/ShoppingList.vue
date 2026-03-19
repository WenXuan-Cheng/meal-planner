<script setup>
import { computed } from 'vue'
const props = defineProps({ weekPlan: Object, getRecipeById: Function })
const shoppingItems = computed(() => {
  const m = {}
  for (const dk of Object.keys(props.weekPlan)) {
    const day = props.weekPlan[dk]; if (!day) continue
    for (const meal of ['breakfast', 'lunch', 'dinner']) {
      for (const rid of (day[meal] || [])) {
        const r = props.getRecipeById(rid); if (!r) continue
        for (const ing of r.ingredients) {
          if (!m[ing.name]) m[ing.name] = { name: ing.name, amounts: [], recipes: [] }
          m[ing.name].amounts.push(ing.amount)
          if (!m[ing.name].recipes.includes(r.name)) m[ing.name].recipes.push(r.name)
        }
      }
    }
  }
  return Object.values(m).sort((a, b) => a.name.localeCompare(b.name, 'zh-CN'))
})
const totalRecipes = computed(() => {
  let c = 0
  for (const dk of Object.keys(props.weekPlan)) { const d = props.weekPlan[dk]; if (!d) continue; for (const m of ['breakfast','lunch','dinner']) c += (d[m]||[]).length }
  return c
})
</script>
<template>
  <div class="shopping-list">
    <div class="shopping-header"><h2>🛒 采购清单</h2><p class="subtitle">根据本周规划自动生成</p></div>
    <div v-if="shoppingItems.length > 0">
      <div class="summary">共 <strong>{{ shoppingItems.length }}</strong> 种食材，来自 <strong>{{ totalRecipes }}</strong> 道菜</div>
      <div class="items-grid">
        <div v-for="item in shoppingItems" :key="item.name" class="shopping-item">
          <div class="item-name">{{ item.name }}</div>
          <div class="item-amounts"><span v-for="(a, i) in item.amounts" :key="i" class="amount-tag">{{ a }}</span></div>
          <div class="item-from">用于：{{ item.recipes.join('、') }}</div>
        </div>
      </div>
    </div>
    <div v-else class="empty"><div class="empty-icon">🛒</div><p>还没有规划任何菜品</p><p class="empty-hint">去「本周规划」添加菜品后，这里会自动生成采购清单</p></div>
  </div>
</template>
<style scoped>
.shopping-list { animation: fadeIn 0.3s ease; }
@keyframes fadeIn { from { opacity: 0; transform: translateY(10px); } to { opacity: 1; transform: translateY(0); } }
.shopping-header { margin-bottom: 20px; }
.shopping-header h2 { font-size: 24px; color: #d4577a; }
.subtitle { color: #999; font-size: 14px; margin-top: 4px; }
.summary { background: linear-gradient(135deg, #fef0f0, #fff9fa); padding: 14px 20px; border-radius: 12px; margin-bottom: 20px; font-size: 15px; color: #666; }
.summary strong { color: #d4577a; }
.items-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(250px, 1fr)); gap: 12px; }
.shopping-item { background: white; border-radius: 12px; padding: 16px; box-shadow: 0 2px 8px rgba(0,0,0,0.05); transition: box-shadow 0.2s; }
.shopping-item:hover { box-shadow: 0 4px 12px rgba(0,0,0,0.1); }
.item-name { font-size: 16px; font-weight: 600; color: #3a3a3a; }
.item-amounts { display: flex; gap: 6px; flex-wrap: wrap; margin: 8px 0; }
.amount-tag { font-size: 12px; padding: 2px 8px; background: #f5f0eb; border-radius: 6px; color: #666; }
.item-from { font-size: 12px; color: #bbb; }
.empty { text-align: center; padding: 60px 20px; }
.empty-icon { font-size: 48px; margin-bottom: 16px; }
.empty p { color: #999; font-size: 16px; }
.empty-hint { color: #ccc !important; font-size: 13px !important; margin-top: 8px; }
@media (max-width: 768px) { .items-grid { grid-template-columns: 1fr; } }
</style>
