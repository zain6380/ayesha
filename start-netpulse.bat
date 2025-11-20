@echo off
echo Starting NetPulse...
cd /d "d:\Personal\Codes\NetPulse"
start /B node server.js
timeout /t 3 /nobreak >nul
start http://localhost:3000
echo NetPulse is running at http://localhost:3000
pause