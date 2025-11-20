@echo off
echo NetPulse Network Analyzer Starting...
cd /d "%~dp0"
if not exist "node_modules" (
    echo Installing dependencies...
    npm install
)
echo Starting server...
start /b node server.js
timeout /t 5 /nobreak >nul
start "" "http://localhost:3000"
echo Website opened in browser!
echo Press any key to stop server...
pause >nul
taskkill /f /im node.exe