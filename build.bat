@echo off
setlocal
cd /d "%~dp0"
chcp 65001 >nul
set PYTHONIOENCODING=utf-8

where python >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
  echo [ERROR] 找不到 python。
  echo 需要 Python 3 来同步 portable/skills 并重新打 zip。
  echo 装好 Python 后重跑，或让助手代跑 build.py。
  pause
  exit /b 1
)

python build.py %*
if %ERRORLEVEL% NEQ 0 (
  echo.
  echo [ERROR] 构建失败。
  pause
  exit /b 1
)

echo.
echo 下一步：
echo   1. 确认 plugin\software-launchpad\.codebuddy-plugin\plugin.json 的 version 已递增
echo   2. 同步到 WorkBuddy 插件目录：python build.py --sync-plugin
echo   3. 同步到其他客户端技能目录：portable\install.bat
pause
