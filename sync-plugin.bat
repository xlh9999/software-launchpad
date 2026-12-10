@echo off
setlocal
cd /d "%~dp0"

rem 插件目录是 software-launchpad 独占的，可以整目录镜像。
rem 直接委托 build.py，顺带把 portable/skills 和 zip 一起重做，避免两处内容不一致。
where python >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
  echo [ERROR] 找不到 python，无法同步。
  echo 装好 Python 后重跑，或让助手代跑 build.py --sync-plugin
  pause
  exit /b 1
)

python build.py --sync-plugin
if %ERRORLEVEL% NEQ 0 (
  echo.
  echo [ERROR] 同步失败。
  pause
  exit /b 1
)

echo.
echo 下一步：在 WorkBuddy 里更新插件。
echo   version 必须在 .codebuddy-plugin\plugin.json 里递增，否则不会被识别为更新。
pause
