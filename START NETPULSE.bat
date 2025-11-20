@echo off
title NetPulse Network Analyzer
color 0b
echo.
echo  ███╗   ██╗███████╗████████╗██████╗ ██╗   ██╗██╗     ███████╗███████╗
echo  ████╗  ██║██╔════╝╚══██╔══╝██╔══██╗██║   ██║██║     ██╔════╝██╔════╝
echo  ██╔██╗ ██║█████╗     ██║   ██████╔╝██║   ██║██║     ███████╗█████╗  
echo  ██║╚██╗██║██╔══╝     ██║   ██╔═══╝ ██║   ██║██║     ╚════██║██╔══╝  
echo  ██║ ╚████║███████╗   ██║   ██║     ╚██████╔╝███████╗███████║███████╗
echo  ╚═╝  ╚═══╝╚══════╝   ╚═╝   ╚═╝      ╚═════╝ ╚══════╝╚══════╝╚══════╝
echo.
echo  Network Speed and Latency Analyzer Dashboard
echo  ============================================
echo.

cd /d "%~dp0"

if not exist "node_modules" (
    echo [1/3] Installing dependencies...
    npm install --silent
    if errorlevel 1 (
        echo Error: Failed to install dependencies
        pause
        exit
    )
)

echo [2/3] Starting NetPulse server...
start /b /min node server.js

echo [3/3] Opening website in browser...
timeout /t 3 /nobreak >nul
start "" "http://localhost:3000"

echo.
echo ✓ NetPulse is now running!
echo ✓ Website opened at: http://localhost:3000
echo.
echo Press any key to stop NetPulse...
pause >nul

echo Stopping NetPulse server...
taskkill /f /im node.exe /t >nul 2>&1
echo NetPulse stopped. Goodbye!
timeout /t 2 /nobreak >nul