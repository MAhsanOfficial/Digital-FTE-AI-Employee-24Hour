@echo off
echo ========================================
echo Personal AI Employee Dashboard
echo ========================================
echo.

if exist AI_Employee\Dashboard.md (
    type AI_Employee\Dashboard.md
) else (
    echo Dashboard not found. Start the watcher first!
)

echo.
echo ========================================
echo Recent Action Items
echo ========================================
echo.

if exist AI_Employee\Needs_Action (
    dir /b AI_Employee\Needs_Action\*.md 2>nul
    if errorlevel 1 (
        echo No action items found.
    )
) else (
    echo Needs_Action folder not found.
)

echo.
pause
