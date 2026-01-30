@echo off
chcp 65001 >nul
title 电商网站部署助手

echo ========================================
echo     电商网站 - 部署助手
echo ========================================
echo.
echo 请选择执行方式:
echo.
echo 1. 自动部署（需要 Git 和 GitHub CLI）
echo 2. 手动部署（不需要 Git，手动上传文件）
echo 3. 查看详细教程
echo 4. 退出
echo.

set /p choice=请输入选项 (1-4):

if "%choice%"=="1" goto auto
if "%choice%"=="2" goto manual
if "%choice%"=="3" goto tutorial
if "%choice%"=="4" goto end
goto invalid

:auto
cls
echo ========================================
echo     方案 1: 自动部署
echo ========================================
echo.
echo 此方式需要:
echo   1. 已安装 Git
echo   2. 已安装 GitHub CLI (gh)
echo   3. 已登录 GitHub
echo.
echo 准备开始...
echo.

if not exist "index.html" (
    echo [错误] 请确保在 ecommerce-website 目录中运行此脚本
    echo.
    pause
    goto start
)

echo [提示] 请以管理员身份运行此脚本以获得最佳效果
echo.

git --version >nul 2>&1
if errorlevel 1 (
    echo [错误] Git 未安装
    echo [提示] 请先安装 Git: https://git-scm.com/download/win
    echo.
    pause
    goto start
)
echo [√] Git 已安装
echo.

gh --version >nul 2>&1
if errorlevel 1 (
    echo [错误] GitHub CLI 未安装
    echo [提示] 请先安装 GitHub CLI: https://cli.github.com/
    echo.
    pause
    goto start
)
echo [√] GitHub CLI 已安装
echo.

gh auth status >nul 2>&1
if errorlevel 1 (
    echo [警告] 未登录 GitHub
    echo [提示] 请登录: gh auth login
    echo.
    pause
    goto start
)
echo [√] GitHub 已登录
echo.

echo 开始部署...
echo.

git init >nul 2>&1
git add . >nul 2>&1
git commit -m "Initial commit" >nul 2>&1

gh repo create ecommerce-website --public --source=. --remote=origin --push >nul 2>&1
if errorlevel 1 (
    echo [错误] 创建 GitHub 仓库失败
    echo [提示] 仓库名称可能已存在，请手动创建
    echo.
    pause
    goto start
)

echo [√] 部署成功！
echo.
echo 下一步:
echo 1. 访问 https://vercel.com
echo 2. 使用 GitHub 账号登录
echo 3. 点击 "Add New Project"
echo 4. 选择 ecommerce-website 仓库
echo 5. 点击 "Deploy"
echo.

gh repo view --web
pause
goto start

:manual
cls
echo ========================================
echo     方案 2: 手动部署
echo ========================================
echo.
echo 此方式不需要 Git，只需手动上传文件
echo.
echo 步骤:
echo.
echo 1. 访问 https://github.com/new 创建新仓库
echo    - 仓库名称: ecommerce-website
echo    - 选择 Public
echo.
echo 2. 进入创建的仓库
echo.
echo 3. 点击 "Add file" → "Upload files"
echo.
echo 4. 将以下文件拖入上传区域:
echo    - index.html
echo    - products.html
echo    - about.html
echo    - contact.html
echo    - cart.html
echo    - payment.html
echo    - README.md
echo    - css 文件夹 (整个文件夹)
echo    - js 文件夹 (整个文件夹)
echo.
echo 5. 点击 "Commit changes"
echo.
echo 6. 仓库创建成功后，访问 https://vercel.com 部署
echo.
pause
goto start

:tutorial
cls
echo ========================================
echo     详细部署教程
echo ========================================
echo.
echo 推荐步骤:
echo.
echo 1. 安装 Git: https://git-scm.com/download/win
echo    下载后双击安装，一路点击 Next
echo.
echo 2. 安装 GitHub CLI: https://cli.github.com/
echo    下载后双击安装
echo.
echo 3. 登录 GitHub:
echo    - 打开 CMD 或 PowerShell
echo    - 输入: gh auth login
echo    - 按提示操作
echo.
echo 4. 以管理员身份运行此脚本
echo.
echo 5. 选择方案 1 自动部署
echo.
echo 或者使用方案 2 手动上传文件
echo.
pause
goto start

:invalid
cls
echo [错误] 无效的选项
echo.
pause

:start
cls
goto begin

:begin
echo ========================================
echo     电商网站 - 部署助手
echo ========================================
echo.
echo 请选择执行方式:
echo.
echo 1. 自动部署（需要 Git 和 GitHub CLI）
echo 2. 手动部署（不需要 Git，手动上传文件）
echo 3. 查看详细教程
echo 4. 退出
echo.

set /p choice=请输入选项 (1-4):

if "%choice%"=="1" goto auto
if "%choice%"=="2" goto manual
if "%choice%"=="3" goto tutorial
if "%choice%"=="4" goto end
goto invalid

:end
echo 感谢使用！