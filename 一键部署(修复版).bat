@echo off
chcp 65001 >nul
echo ========================================
echo     电商网站 - 一键部署脚本
echo ========================================
echo.
pause

REM 检查是否在正确的目录
if not exist "index.html" (
    echo [错误] 请确保在 ecommerce-website 目录中运行此脚本
    echo.
    pause
    exit /b 1
)

echo [步骤 1/7] 检查 Git 是否已安装...
git --version
if errorlevel 1 (
    echo [错误] Git 未安装
    echo [提示] 请先安装 Git: https://git-scm.com/download/win
    echo.
    pause
    exit /b 1
)
echo [完成] Git 已安装
echo.

echo [步骤 2/7] 初始化 Git 仓库...
git init
if errorlevel 1 (
    echo [错误] Git 初始化失败
    echo.
    pause
    exit /b 1
)
echo [完成] Git 仓库已初始化
echo.

echo [步骤 3/7] 添加所有文件到暂存区...
git add .
if errorlevel 1 (
    echo [错误] 添加文件失败
    echo.
    pause
    exit /b 1
)
echo [完成] 文件已添加
echo.

echo [步骤 4/7] 检查 Git 配置...
git config user.name >nul 2>&1
if errorlevel 1 (
    echo [警告] Git 未配置用户名
    echo [提示] 请输入你的名字:
    set /p username=
    git config --global user.name "%username%"
)
git config user.email >nul 2>&1
if errorlevel 1 (
    echo [警告] Git 未配置邮箱
    echo [提示] 请输入你的邮箱:
    set /p email=
    git config --global user.email "%email%"
)
echo [完成] Git 配置已完成
echo.

echo [步骤 5/7] 创建提交...
git commit -m "Initial commit"
if errorlevel 1 (
    echo [错误] 创建提交失败
    echo.
    pause
    exit /b 1
)
echo [完成] 提交已创建
echo.

echo [步骤 6/7] 检查 GitHub CLI 是否已安装...
gh --version
if errorlevel 1 (
    echo [错误] GitHub CLI 未安装
    echo [提示] 请先安装 GitHub CLI: https://cli.github.com/
    echo.
    echo 或者手动在 GitHub 创建仓库，然后运行:
    echo   git remote add origin https://github.com/你的用户名/ecommerce-website.git
    echo   git branch -M main
    echo   git push -u origin main
    echo.
    pause
    exit /b 1
)
echo [完成] GitHub CLI 已安装
echo.

echo [步骤 7/7] 检查 GitHub 登录状态...
gh auth status
if errorlevel 1 (
    echo [警告] 未登录 GitHub
    echo [提示] 正在打开登录页面...
    gh auth login
    if errorlevel 1 (
        echo [错误] GitHub 登录失败
        echo.
        pause
        exit /b 1
    )
)
echo [完成] GitHub 已登录
echo.

echo [创建 GitHub 仓库并推送...]
gh repo create ecommerce-website --public --source=. --remote=origin --push
if errorlevel 1 (
    echo [错误] 创建 GitHub 仓库失败
    echo.
    echo 可能的原因:
    echo 1. 仓库名称已存在
    echo 2. 权限不足
    echo 3. 网络连接问题
    echo.
    echo 建议: 访问 https://github.com/new 手动创建仓库
    echo.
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
echo 正在打开你的 GitHub 仓库...
gh repo view --web
echo.
pause