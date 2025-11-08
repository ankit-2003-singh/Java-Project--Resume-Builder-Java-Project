@echo off
echo Starting Resume Builder Application...

echo Checking Node.js installation...
node --version 2>nul
if errorlevel 1 (
    echo Error: Node.js is not installed or not in PATH
    echo Please install Node.js from https://nodejs.org/
    pause
    exit /b 1
)

echo Starting Backend Server...
cd backend
start "Backend" cmd /k "run-backend.bat"
cd ..

echo Waiting for backend to start...
timeout /t 15

echo Starting Frontend Server...
cd frontend/resume-builder
start "Frontend" cmd /k "npm start"

echo.
echo Resume Builder Application started!
echo Frontend: http://localhost:3000
echo Backend: http://localhost:8080
echo.

rem Open the frontend application in the default browser
start http://localhost:3000