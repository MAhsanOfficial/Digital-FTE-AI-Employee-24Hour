@echo off
echo ========================================
echo Testing Personal AI Employee Watcher
echo ========================================
echo.

cd AI_Employee

echo [1/3] Checking Python...
python --version
if errorlevel 1 (
    echo ERROR: Python not found!
    pause
    exit /b 1
)
echo.

echo [2/3] Starting Filesystem Watcher...
echo Press Ctrl+C to stop the watcher
echo.
echo Watching folder: watch_folder
echo Check interval: 30 seconds
echo.

python run_watcher.py filesystem

pause
