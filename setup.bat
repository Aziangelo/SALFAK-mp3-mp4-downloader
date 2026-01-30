@echo off
chcp 65001 >nul
echo Installing necessary libraries...
echo.

python -m pip install --upgrade pip
python -m pip install yt-dlp pathlib

echo.
echo Done! Everything is ready to go ^_____^
pause