@echo off
echo Starting NetPulse Network Analyzer...
echo.

REM Check if MongoDB is running
echo Checking MongoDB status...
sc query MongoDB >nul 2>&1
if %errorlevel% neq 0 (
    echo Starting MongoDB...
    net start MongoDB
) else (
    echo MongoDB is already running.
)

echo.
echo Starting NetPulse application...
npm start

pause