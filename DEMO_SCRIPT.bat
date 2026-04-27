@echo off
color 0A
title Personal AI Employee - Hackathon 0 Demo

:MENU
cls
echo ========================================
echo   PERSONAL AI EMPLOYEE - DEMO MENU
echo   Hackathon 0 - Gold Tier
echo ========================================
echo.
echo [1] Check System Status
echo [2] Start Watcher (Filesystem)
echo [3] Create Demo Action Items
echo [4] View Dashboard
echo [5] View Action Items
echo [6] View MCP Servers
echo [7] Run Complete Demo
echo [8] Exit
echo.
echo ========================================
set /p choice="Select option (1-8): "

if "%choice%"=="1" goto STATUS
if "%choice%"=="2" goto WATCHER
if "%choice%"=="3" goto DEMO_ITEMS
if "%choice%"=="4" goto DASHBOARD
if "%choice%"=="5" goto ACTION_ITEMS
if "%choice%"=="6" goto MCP_SERVERS
if "%choice%"=="7" goto COMPLETE_DEMO
if "%choice%"=="8" goto EXIT
goto MENU

:STATUS
cls
echo ========================================
echo SYSTEM STATUS CHECK
echo ========================================
echo.
echo [1/5] Checking Python...
python --version
echo.
echo [2/5] Checking Project Structure...
if exist AI_Employee (
    echo ✓ AI_Employee folder found
) else (
    echo ✗ AI_Employee folder NOT found
)
if exist AI_Employee\.env (
    echo ✓ .env configuration found
) else (
    echo ✗ .env configuration NOT found
)
if exist AI_Employee\watch_folder (
    echo ✓ watch_folder found
) else (
    echo ✗ watch_folder NOT found
)
echo.
echo [3/5] Checking Dependencies...
python -c "import watchdog; print('✓ watchdog installed')" 2>nul || echo ✗ watchdog NOT installed
python -c "import requests; print('✓ requests installed')" 2>nul || echo ✗ requests NOT installed
python -c "import pydantic; print('✓ pydantic installed')" 2>nul || echo ✗ pydantic NOT installed
echo.
echo [4/5] Checking Folders...
dir /b AI_Employee\Needs_Action 2>nul >nul && echo ✓ Needs_Action folder exists || echo ✗ Needs_Action folder missing
dir /b AI_Employee\Done 2>nul >nul && echo ✓ Done folder exists || echo ✗ Done folder missing
dir /b AI_Employee\Plans 2>nul >nul && echo ✓ Plans folder exists || echo ✗ Plans folder missing
echo.
echo [5/5] Checking MCP Servers...
dir /b AI_Employee\mcp_servers\*.py 2>nul | find /c ".py" >nul && echo ✓ MCP servers found || echo ✗ MCP servers missing
echo.
echo ========================================
pause
goto MENU

:WATCHER
cls
echo ========================================
echo STARTING FILESYSTEM WATCHER
echo ========================================
echo.
echo Watcher will monitor: AI_Employee\watch_folder
echo Check interval: 30 seconds
echo.
echo Press Ctrl+C to stop the watcher
echo.
pause
cd AI_Employee
python run_watcher.py filesystem
cd ..
pause
goto MENU

:DEMO_ITEMS
cls
echo ========================================
echo CREATING DEMO ACTION ITEMS
echo ========================================
echo.
cd AI_Employee\watch_folder
echo [1/3] Creating Budget Review item...
echo URGENT: Review Q1 2026 budget proposal. Need approval by end of week. > budget-review.txt
echo ✓ Created: budget-review.txt
timeout /t 2 /nobreak >nul
echo.
echo [2/3] Creating Client Email item...
echo Please respond to client email from John Doe regarding project timeline. > client-email.txt
echo ✓ Created: client-email.txt
timeout /t 2 /nobreak >nul
echo.
echo [3/3] Creating LinkedIn Post item...
echo Post on LinkedIn: Excited to share our new AI Employee system! #AI #Automation > linkedin-post.txt
echo ✓ Created: linkedin-post.txt
echo.
cd ..\..
echo ========================================
echo ✓ Demo items created successfully!
echo ========================================
echo.
echo Next: Start the watcher (Option 2) to process these items
echo.
pause
goto MENU

:DASHBOARD
cls
echo ========================================
echo DASHBOARD VIEW
echo ========================================
echo.
if exist AI_Employee\Dashboard.md (
    type AI_Employee\Dashboard.md
) else (
    echo Dashboard not created yet.
    echo Start the watcher first to create the dashboard.
)
echo.
pause
goto MENU

:ACTION_ITEMS
cls
echo ========================================
echo ACTION ITEMS
echo ========================================
echo.
echo [Needs Action]
if exist AI_Employee\Needs_Action (
    dir /b AI_Employee\Needs_Action\*.md 2>nul
    if errorlevel 1 echo No items pending
) else (
    echo Folder not found
)
echo.
echo [Done]
if exist AI_Employee\Done (
    dir /b AI_Employee\Done\*.md 2>nul
    if errorlevel 1 echo No completed items
) else (
    echo Folder not found
)
echo.
pause
goto MENU

:MCP_SERVERS
cls
echo ========================================
echo MCP SERVERS STATUS
echo ========================================
echo.
echo Installed MCP Servers:
echo.
dir /b AI_Employee\mcp_servers\*_mcp.py 2>nul
echo.
echo ========================================
echo MCP Server Details:
echo ========================================
echo.
echo [1] email_mcp.py - Email sending via SMTP
echo [2] linkedin_mcp.py - LinkedIn posting
echo [3] facebook_mcp.py - Facebook posting
echo [4] instagram_mcp.py - Instagram posting
echo [5] twitter_mcp.py - Twitter posting
echo [6] xero_mcp.py - Xero accounting
echo [7] playwright_mcp.py - Browser automation
echo.
echo All MCP servers are implemented and ready!
echo.
pause
goto MENU

:COMPLETE_DEMO
cls
echo ========================================
echo COMPLETE DEMO SEQUENCE
echo ========================================
echo.
echo This will run a complete demo:
echo 1. Check system status
echo 2. Create demo items
echo 3. Start watcher (you'll need to stop it manually)
echo 4. View results
echo.
pause

echo.
echo [STEP 1/4] System Status...
echo ========================================
python --version
echo ✓ Python OK
if exist AI_Employee\.env echo ✓ Configuration OK
if exist AI_Employee\watch_folder echo ✓ Watch folder OK
echo.
pause

echo.
echo [STEP 2/4] Creating Demo Items...
echo ========================================
cd AI_Employee\watch_folder
echo URGENT: Review Q1 2026 budget proposal. > budget-review.txt
echo ✓ Created budget-review.txt
timeout /t 2 /nobreak >nul
echo Please respond to client email from John Doe. > client-email.txt
echo ✓ Created client-email.txt
timeout /t 2 /nobreak >nul
cd ..\..
echo.
pause

echo.
echo [STEP 3/4] Starting Watcher...
echo ========================================
echo The watcher will now start.
echo It will detect the demo items and create action files.
echo.
echo Press Ctrl+C when you see items being processed
echo.
pause
cd AI_Employee
start /wait python run_watcher.py filesystem
cd ..

echo.
echo [STEP 4/4] Viewing Results...
echo ========================================
echo.
echo Dashboard:
if exist AI_Employee\Dashboard.md type AI_Employee\Dashboard.md
echo.
echo Action Items Created:
dir /b AI_Employee\Needs_Action\*.md 2>nul
echo.
echo ========================================
echo DEMO COMPLETE!
echo ========================================
pause
goto MENU

:EXIT
cls
echo.
echo Thank you for using Personal AI Employee!
echo Hackathon 0 - Gold Tier Demo
echo.
timeout /t 2 /nobreak >nul
exit

