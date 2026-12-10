@echo off
setlocal

set SRC=%~dp0skills

set T1=%USERPROFILE%\.agents\skills
set T2=%USERPROFILE%\.codex\skills
set T3=%USERPROFILE%\.qoder-cn\skills
set T4=%USERPROFILE%\.lingma\skills
set T5=%USERPROFILE%\.qoder\skills

rem 这 6 个技能是本套包独占的名字。
rem 安装前先删掉目标目录里的同名旧版本，避免技能改名或删减后残留旧文件、
rem 导致两个版本同时被命中。
rem 注意：不能用 robocopy /MIR —— 目标目录里还有用户自己的其他技能，镜像会全部删掉。
set SKILLS=app-idea-to-plan dev-environment-setup dev-iterate launchpad-router project-scaffold ship-and-share

if not exist "%SRC%" (
  echo [ERROR] skills folder not found: %SRC%
  pause
  exit /b 1
)

call :install "Codex + generic" "%T1%"
call :install "Codex CLI" "%T2%"
call :install "Qoder CN CLI" "%T3%"
if exist "%USERPROFILE%\.lingma" call :install "Lingma / Qoder IDE" "%T4%"
if exist "%USERPROFILE%\.qoder" call :install "Qoder international" "%T5%"

echo.
echo Done. Restart the client to take effect.
echo   Auto trigger:  say "I want to build something"
echo   Manual call:   /launchpad-router
echo.
pause
exit /b 0

:install
echo [install] %~1 -^> %~2
if not exist "%~2" mkdir "%~2"
for %%S in (%SKILLS%) do (
  if exist "%~2\%%S" rmdir /s /q "%~2\%%S"
)
robocopy "%SRC%" "%~2" /E /NFL /NDL /NJH /NJS /R:1 /W:1 >nul
exit /b 0
