@echo off
cd /d "%~dp0"
taskkill /f /im node.exe >nul 2>&1
if not exist "node_modules" npm install
start /b node server.js
timeout /t 2 /nobreak >nul
start "" "http://localhost:3000"
echo NetPulse started! Press any key to stop...
pause >nul
taskkill /f /im node.exe >nul 2>&1