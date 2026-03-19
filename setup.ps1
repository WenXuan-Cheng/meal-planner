param()
$projectDir = "E:\project\meal-planner"
$srcDir = "$projectDir\src"
$compDir = "$srcDir\components"
$dataDir = "$srcDir\data"
New-Item -ItemType Directory -Force -Path $compDir,$dataDir | Out-Null

# package.json
Set-Content -Encoding utf8 "$projectDir\package.json" @'
{"name":"meal-planner","version":"0.0.0","private":true,"type":"module","scripts":{"dev":"vite","build":"vite build","preview":"vite preview"},"dependencies":{"vue":"^3.5.13"},"devDependencies":{"@vitejs/plugin-vue":"^5.2.4","vite":"^6.4.1"}}
'@

# index.html
Set-Content -Encoding utf8 "$projectDir\index.html" @'
<!doctype html><html lang="zh-CN"><head><meta charset="UTF-8"/><link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🌸</text></svg>"/><meta name="viewport" content="width=device-width, initial-scale=1.0"/><title>棠 · 家庭饮食规划</title></head><body><div id="app"></div><script type="module" src="/src/main.js"></script></body></html>
'@

# vite.config.js
Set-Content -Encoding utf8 "$projectDir\vite.config.js" @'
import { defineConfig } from 'vite'
import vue from '@vitejs/plugin-vue'
export default defineConfig({ plugins: [vue()] })
'@

# src/main.js
Set-Content -Encoding utf8 "$srcDir\main.js" @'
import { createApp } from 'vue'
import App from './App.vue'
createApp(App).mount('#app')
'@

Write-Host "✅ 基础文件已创建"
Write-Host ""
Write-Host "现在需要创建 5 个 Vue/JSON 文件。"
Write-Host "请打开以下文件，将对应的内容粘贴进去："
Write-Host ""
Write-Host "1. $dataDir\recipes.json"
Write-Host "2. $srcDir\App.vue"
Write-Host "3. $compDir\WeekPlanner.vue"
Write-Host "4. $compDir\RecipePicker.vue"
Write-Host "5. $compDir\RecipeBrowser.vue"
Write-Host "6. $compDir\ShoppingList.vue"
Write-Host ""
Write-Host "创建完后运行: cd $projectDir; npm install; npm run dev"
