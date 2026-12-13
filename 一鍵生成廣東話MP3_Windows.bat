@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ==================================================
echo   CHLL 2212 深夜溫習電台 — 一鍵生成香港廣東話 MP3
echo ==================================================
echo.
python --version >nul 2>&1
if errorlevel 1 (
    echo ❌ 找不到 Python！請先到 https://www.python.org/downloads/ 安裝 Python（記得勾選 Add Python to PATH）。
    pause
    exit /b 1
)
echo 正在檢查／安裝 edge-tts 語音套件...
python -m pip install -U edge-tts
echo.
python generate_podcast_mp3.py
echo.
pause
