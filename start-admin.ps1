# 启动后端 + 管理后台
$projectRoot = $PSScriptRoot
$backendPath = Join-Path $projectRoot "homestay-backend"
$adminPath = Join-Path $projectRoot "homestay-admin"

# 1. 启动 Docker 依赖服务（MySQL + Redis）
Write-Host "🐳 正在启动 Docker 容器（MySQL + Redis）..." -ForegroundColor Cyan
docker-compose up -d mysql redis
Write-Host "⏳ 等待 MySQL 就绪..." -ForegroundColor Cyan
Start-Sleep -Seconds 5

# 2. 启动后端（新窗口）
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$backendPath'; mvn spring-boot:run"

# 3. 启动管理后台（新窗口）
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$adminPath'; npm run dev"

Write-Host "✅ 已启动 Docker 容器、后端和管理后台的独立 PowerShell 窗口" -ForegroundColor Green
