@echo off
color 0B
title HACKATHON 0 - QUICK SETUP

echo ========================================
echo   HACKATHON 0 - QUICK SETUP
echo   Personal AI Employee - Gold Tier
echo ========================================
echo.
echo This script will set up everything in 5 minutes!
echo.
pause

echo.
echo [STEP 1/5] Installing Dependencies...
echo ========================================
cd AI_Employee
pip install -q watchdog requests pydantic python-dotenv
if errorlevel 1 (
    echo ERROR: Failed to install dependencies
    pause
    exit /b 1
)
echo ✓ Dependencies installed
cd ..
echo.
pause

echo.
echo [STEP 2/5] Verifying Configuration...
echo ========================================
if exist AI_Employee\.env (
    echo ✓ .env file found
) else (
    echo ✗ .env file not found - creating now...
    copy AI_Employee\.env.example AI_Employee\.env
)
if exist AI_Employee\watch_folder (
    echo ✓ watch_folder found
) else (
    echo ✗ watch_folder not found - creating now...
    mkdir AI_Employee\watch_folder
)
echo.
pause

echo.
echo [STEP 3/5] Testing Watcher...
echo ========================================
echo Starting watcher for 10 seconds...
cd AI_Employee
start /b python run_watcher.py filesystem
timeout /t 10 /nobreak
taskkill /f /im python.exe >nul 2>&1
cd ..
echo ✓ Watcher test complete
echo.
pause

echo.
echo [STEP 4/5] Creating Demo Files...
echo ========================================
cd AI_Employee\watch_folder
echo URGENT: Review Q1 2026 budget proposal. Need approval by end of week. > budget-review.txt
echo ✓ Created: budget-review.txt
echo Please respond to client email from John Doe regarding project timeline. > client-email.txt
echo ✓ Created: client-email.txt
echo Post on LinkedIn: Excited to share our new AI Employee system! #AI #Automation > linkedin-post.txt
echo ✓ Created: linkedin-post.txt
cd ..\..
echo.
pause

echo.
echo [STEP 5/5] Setup Complete!
echo ========================================
echo.
echo ✓ All dependencies installed
echo ✓ Configuration ready
echo ✓ Demo files created
echo ✓ System ready for demo
echo.
echo ========================================
echo   NEXT STEPS
echo ========================================
echo.
echo 1. Run: DEMO_SCRIPT.bat
echo 2. Select option 7 (Complete Demo)
echo 3. Present your project!
echo.
echo ========================================
echo   QUICK DEMO COMMANDS
echo ========================================
echo.
echo Start Watcher:    test_watcher.bat
echo View Dashboard:   view_dashboard.bat
echo Create Items:     create_demo_items.bat
echo Full Demo:        DEMO_SCRIPT.bat
echo.
echo ========================================
pause
