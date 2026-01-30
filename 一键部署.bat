@echo off
echo ========================================
echo     电商网站 - 一键部署脚本
echo ========================================
echo.

REM 检查是否在正确的目录
if not exist "index.html" (
    echo [错误] 请确保在 ecommerce-website 目录中运行此脚本
    echo.
    pause
    exit /b 1
)

echo [步骤 1/7] 初始化 Git 仓库...
git init
if errorlevel 1 (
    echo [错误] Git 初始化失败
    pause
    exit /b 1
)
echo [完成] Git 仓库已初始化
echo.

echo [步骤 2/7] 添加所有文件到暂存区...
git add .
if errorlevel 1 (
    echo [错误] 添加文件失败
    pause
    exit /b 1
)
echo [完成] 文件已添加
echo.

echo [步骤 3/7] 创建提交...
git commit -m "Initial commit"
if errorlevel 1 (
    echo [错误] 创建提交失败
    echo [提示] 请先配置 Git 用户名和邮箱:
    echo   git config --global user.name "你的名字"
    echo   git config --global user.email "你的邮箱"
    pause
    exit /b 1
)
echo [完成] 提交已创建
echo.

echo [步骤 4/7] 创建 GitHub 仓库...
gh repo create ecommerce-website --public --source=. --remote=origin --push
if errorlevel 1 (
    echo [错误] 创建 GitHub 仓库失败
    echo [提示] 请先登录 GitHub: gh auth login
    pause
    exit /b 1
)
echo [完成] GitHub 仓库已创建并推送
echo.

echo ========================================
echo     部署成功！
echo ========================================
echo.
echo 下一步:
echo 1. 访问 https://vercel.com
echo 2. 使用 GitHub 账号登录
echo 3. 点击 "Add New Project"
echo 4. 选择 ecommerce-website 仓库
echo 5. 点击 "Deploy"
echo.
echo 你的 GitHub 仓库地址:
gh repo view --web
echo.
pause