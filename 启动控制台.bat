@echo off
chcp 65001 >nul
cd /d "%~dp0"
title 智慧树刷题控制台
set PYTHONUTF8=1

if not exist ".venv\Scripts\python.exe" (
    echo [错误] 未找到 .venv 虚拟环境，请确认项目完整解压，或重新安装依赖。
    pause
    exit /b 1
)

start "" /min cmd /c "timeout /t 2 >nul & start http://127.0.0.1:8787"
".venv\Scripts\python.exe" webgui.py
echo.
echo 控制台已退出。
pause
