# 电商网站一键部署脚本
# 右键此文件，选择 "使用 PowerShell 运行" 或 "以管理员身份运行"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "    电商网站 - 一键部署脚本" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 检查是否在正确的目录
$ProjectPath = "C:\Users\李成明\ecommerce-website"
if (!(Test-Path "$ProjectPath\index.html")) {
    Write-Host "[错误] 请确保脚本位于 ecommerce-website 目录中" -ForegroundColor Red
    Read-Host "按任意键退出"
    exit 1
}

# 进入项目目录
Set-Location $ProjectPath

Write-Host "[步骤 1/7] 初始化 Git 仓库..." -ForegroundColor Yellow
git init
if ($LASTEXITCODE -ne 0) {
    Write-Host "[错误] Git 初始化失败" -ForegroundColor Red
    Write-Host "[提示] 请先安装 Git: https://git-scm.com/download/win" -ForegroundColor Yellow
    Read-Host "按任意键退出"
    exit 1
}
Write-Host "[完成] Git 仓库已初始化" -ForegroundColor Green
Write-Host ""

Write-Host "[步骤 2/7] 添加所有文件到暂存区..." -ForegroundColor Yellow
git add .
if ($LASTEXITCODE -ne 0) {
    Write-Host "[错误] 添加文件失败" -ForegroundColor Red
    Read-Host "按任意键退出"
    exit 1
}
Write-Host "[完成] 文件已添加" -ForegroundColor Green
Write-Host ""

Write-Host "[步骤 3/7] 创建提交..." -ForegroundColor Yellow
git commit -m "Initial commit"
if ($LASTEXITCODE -ne 0) {
    Write-Host "[错误] 创建提交失败" -ForegroundColor Red
    Write-Host "[提示] 请先配置 Git 用户名和邮箱:" -ForegroundColor Yellow
    Write-Host "  git config --global user.name '你的名字'" -ForegroundColor Yellow
    Write-Host "  git config --global user.email '你的邮箱'" -ForegroundColor Yellow
    Read-Host "按任意键退出"
    exit 1
}
Write-Host "[完成] 提交已创建" -ForegroundColor Green
Write-Host ""

Write-Host "[步骤 4/7] 创建 GitHub 仓库..." -ForegroundColor Yellow
gh repo create ecommerce-website --public --source=. --remote=origin --push
if ($LASTEXITCODE -ne 0) {
    Write-Host "[错误] 创建 GitHub 仓库失败" -ForegroundColor Red
    Write-Host "[提示] 请先登录 GitHub: gh auth login" -ForegroundColor Yellow
    Write-Host "[提示] 或访问: https://github.com/new 手动创建" -ForegroundColor Yellow
    Read-Host "按任意键退出"
    exit 1
}
Write-Host "[完成] GitHub 仓库已创建并推送" -ForegroundColor Green
Write-Host ""

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "    部署成功！" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "下一步:" -ForegroundColor Yellow
Write-Host "1. 访问 https://vercel.com" -ForegroundColor White
Write-Host "2. 使用 GitHub 账号登录" -ForegroundColor White
Write-Host "3. 点击 'Add New Project'" -ForegroundColor White
Write-Host "4. 选择 ecommerce-website 仓库" -ForegroundColor White
Write-Host "5. 点击 'Deploy'" -ForegroundColor White
Write-Host ""
Write-Host "打开 GitHub 仓库..." -ForegroundColor Yellow
Start-Process "https://github.com/ecommerce-website"
Write-Host ""

Read-Host "按任意键退出"