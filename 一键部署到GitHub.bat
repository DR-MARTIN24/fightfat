@echo off
chcp 65001 >nul
echo 夫妻健身轻应用 - 一键部署到 GitHub
echo.

set "ROOT=%~dp0"
set "PARENT=%~dp0.."
cd /d "%PARENT%"

:: 复制到上级目录，使 index.html 在仓库根目录（GitHub Pages 需要）
copy /Y "%ROOT%index.html" "%PARENT%index.html" >nul
copy /Y "%ROOT%README.md" "%PARENT%README-app.md" >nul
copy /Y "%ROOT%DEPLOY.md" "%PARENT%DEPLOY-app.md" >nul
echo [1/4] 已复制 index.html 等到仓库根目录

:: 若尚未初始化，则初始化
if not exist "%PARENT%.git" (
    cd /d "%PARENT%"
    git init
    git branch -M main
    echo [2/4] 已初始化 Git 仓库
) else (
    echo [2/4] Git 仓库已存在
)

cd /d "%PARENT%"
git add index.html README-app.md DEPLOY-app.md 2>nul
git add 健身轻应用\index.html 健身轻应用\README.md 健身轻应用\DEPLOY.md 2>nul
git status
git commit -m "夫妻健身轻应用 v0.1" 2>nul
if errorlevel 1 (
    echo [3/4] 无新更改或提交完成
) else (
    echo [3/4] 已提交
)

echo.
echo [4/4] 尝试推送到 GitHub...
where gh >nul 2>nul
if %errorlevel% neq 0 goto :manual
echo 检测到 GitHub CLI (gh)，尝试创建仓库并推送...
cd /d "%PARENT%"
gh repo create couple-fitness --public --source=. --remote=origin --push
if %errorlevel% neq 0 goto :manual
echo 已创建仓库并推送成功！请到 https://github.com 打开 couple-fitness 仓库，Settings - Pages 开启 Pages。
goto :end
:manual
echo 请手动执行（把 你的用户名 和 仓库名 换成你的）：
echo    cd /d "%PARENT%"
echo    git remote add origin https://github.com/你的用户名/仓库名.git
echo    git push -u origin main
echo 推送后在仓库 Settings - Pages - Source 选 main、根目录。
:end
echo.
pause
