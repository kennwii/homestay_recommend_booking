# 启动前后端开发服务
$projectRoot = $PSScriptRoot
$backendPath = Join-Path $projectRoot "homestay-backend"
$frontendPath = Join-Path $projectRoot "homestay-front"

# 1. 启动 Docker 依赖服务（MySQL + Redis + Elasticsearch）
Write-Host "🐳 正在启动 Docker 容器（MySQL + Redis + Elasticsearch）..." -ForegroundColor Cyan
docker-compose up -d mysql redis
Write-Host "⏳ 等待 MySQL 就绪..." -ForegroundColor Cyan
Start-Sleep -Seconds 5

# 2. 启动后端（新窗口）
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$backendPath'; mvn spring-boot:run"

# 3. 启动前端（新窗口）
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$frontendPath'; npm run dev"

Write-Host "✅ 已启动 Docker 容器、后端和前端的独立 PowerShell 窗口" -ForegroundColor Green
