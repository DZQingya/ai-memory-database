@echo off
setlocal
cd /d "%~dp0"

echo.
echo  ============================================
echo   推送到 GitHub
echo  ============================================
echo.
echo  前提：已经在 GitHub 网页上创建了仓库
echo        https://github.com/new
echo        仓库名建议：ai-memory-database
echo        不要勾选 Add a README
echo.

set /p REPO_NAME=仓库名（直接回车=ai-memory-database）：
if "%REPO_NAME%"=="" set REPO_NAME=ai-memory-database

set /p USER_NAME=GitHub 用户名（直接回车=DZQingya）：
if "%USER_NAME%"=="" set USER_NAME=DZQingya

set URL=https://github.com/%USER_NAME%/%REPO_NAME%.git
echo.
echo  目标：%URL%
echo.

git remote remove origin >nul 2>&1
git remote add origin "%URL%"
git push -u origin main

if errorlevel 1 (
    echo.
    echo  [失败] 推送没成功，常见原因：
    echo    1. 仓库还没创建
    echo    2. 没登录 / 凭据过期（会弹窗让你登录）
    echo    3. 网络不稳
    echo.
    pause
    exit /b 1
)

echo.
echo  [OK] 推送完成
echo  仓库地址：https://github.com/%USER_NAME%/%REPO_NAME%
echo.
pause

