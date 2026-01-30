@echo off
chcp 65001 >nul
echo ██╗░░░██╗████████╗░░░░░░██████╗░██╗░░░░░██████╗░
echo ╚██╗░██╔╝╚══██╔══╝░░░░░░██╔══██╗██║░░░░░██╔══██╗
echo ░╚████╔╝░░░░██║░░░█████╗██║░░██║██║░░░░░██████╔╝
echo ░░╚██╔╝░░░░░██║░░░╚════╝██║░░██║██║░░░░░██╔═══╝░
echo ░░░██║░░░░░░██║░░░░░░░░░██████╔╝███████╗██║░░░░░
echo ░░░╚═╝░░░░░░╚═╝░░░░░░░░░╚═════╝░╚══════╝╚═╝░░░░░
echo.
echo Easy Command By:
echo ▄▀█ ▀█ █ ▄▀█ █▄░█ █▀▀ █▀▀ █░░ █▀█
echo █▀█ █▄ █ █▀█ █░▀█ █▄█ ██▄ █▄▄ █▄█
echo ------------------------------------------------
echo.
echo Pick a format:
echo 1 - mp3
echo 2 - mp4
echo.

set /p choice="Enter: "

if "%choice%"=="1" (
    python downloadmp3.py
) else if "%choice%"=="2" (
    python downloadmp4.py
) else (
    echo Invalid choice :)
    pause
)