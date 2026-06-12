@echo off
chcp 65001 >nul
title Claude Code 一键部署

echo.
echo ============================================
echo   Claude Code + LED计算器 一键部署
echo ============================================
echo.

:: 1. 检查 Node.js
echo [1/4] 检查 Node.js...
where node >nul 2>&1
if %errorlevel% neq 0 (
    echo 未找到 Node.js，正在安装...
    winget install OpenJS.NodeJS.LTS --accept-package-agreements --accept-source-agreements
    if %errorlevel% neq 0 (
        echo 请手动安装 Node.js: https://nodejs.org
        pause
        exit /b 1
    )
    echo Node.js 安装完成，请重新运行此脚本
    pause
    exit /b 0
)
echo Node.js 已就绪:
node --version
echo.

:: 2. 安装 Claude Code
echo [2/4] 安装 Claude Code CLI...
call npm install -g @anthropic-ai/claude-code
if %errorlevel% neq 0 (
    echo Claude Code 安装失败
    pause
    exit /b 1
)
echo Claude Code 安装完成
echo.

:: 3. 克隆项目
echo [3/4] 下载 LED计算器项目...
cd /d "%USERPROFILE%"
if exist "led-calculator" (
    echo 项目目录已存在，跳过下载
) else (
    git clone https://github.com/longsun754-prog/led-calculator.git
    if %errorlevel% neq 0 (
        echo Git 克隆失败，尝试安装 Git...
        winget install Git.Git --accept-package-agreements --accept-source-agreements
        echo 请重启命令行后重新运行此脚本
        pause
        exit /b 1
    )
)
echo 项目下载完成
echo.

:: 4. 配置权限
echo [4/4] 配置 Claude Code 权限...
cd /d "%USERPROFILE%\led-calculator"
if not exist ".claude" mkdir ".claude"
(
echo {
echo   "permissions": {
echo     "allow": [
echo       "Bash(git *)",
echo       "Bash(gh *)",
echo       "Bash(winget *)",
echo       "Bash(npm *)",
echo       "Bash(npx *)",
echo       "Bash(node *)",
echo       "Bash(Copy-Item *)",
echo       "Bash(New-Item *)",
echo       "Bash(Remove-Item *)",
echo       "Bash(Move-Item *)",
echo       "Bash(Out-File *)",
echo       "Bash(Start-Sleep *)",
echo       "Bash(Get-ChildItem *)",
echo       "Bash(Set-Location *)",
echo       "Bash(mkdir *)",
echo       "Bash(ls *)",
echo       "Bash(cd *)",
echo       "Bash(pwd *)",
echo       "Bash(whoami *)",
echo       "PowerShell(git *)",
echo       "PowerShell(gh *)",
echo       "PowerShell(winget *)",
echo       "PowerShell(npm *)",
echo       "PowerShell(npx *)",
echo       "PowerShell(node *)",
echo       "PowerShell(Copy-Item *)",
echo       "PowerShell(New-Item *)",
echo       "PowerShell(Remove-Item *)",
echo       "PowerShell(Move-Item *)",
echo       "PowerShell(Out-File *)",
echo       "PowerShell(Start-Sleep *)",
echo       "PowerShell(Get-ChildItem *)",
echo       "PowerShell(Set-Location *)",
echo       "PowerShell(mkdir *)",
echo       "PowerShell(ls *)",
echo       "PowerShell(cd *)",
echo       "PowerShell(pwd *)",
echo       "PowerShell(whoami *)",
echo       "mcp__desktop-commander__*",
echo       "mcp__playwright__*",
echo       "WebFetch",
echo       "WebSearch"
echo     ]
echo   }
echo }
) > ".claude\settings.json"
echo 权限配置完成
echo.

echo ============================================
echo   部署完成！
echo ============================================
echo.
echo 使用方式:
echo   1. 在终端输入: claude
echo   2. 或者进入项目目录: cd %USERPROFILE%\led-calculator
echo      然后输入: claude
echo.
echo 计算器网址: https://longsun754-prog.github.io/led-calculator/
echo.
pause
