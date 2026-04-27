@echo off
echo ========================================
echo Creating Demo Action Items
echo ========================================
echo.

cd AI_Employee\watch_folder

echo Creating test item 1: Budget Review...
echo URGENT: Review Q1 2026 budget proposal. Need approval by end of week. > budget-review.txt
echo Created: budget-review.txt
echo.

timeout /t 2 /nobreak >nul

echo Creating test item 2: Client Email...
echo Please respond to client email from John Doe regarding project timeline. > client-email.txt
echo Created: client-email.txt
echo.

timeout /t 2 /nobreak >nul

echo Creating test item 3: Social Media Post...
echo Post on LinkedIn: Excited to share our new AI Employee system! #AI #Automation > linkedin-post.txt
echo Created: linkedin-post.txt
echo.

echo ========================================
echo Demo items created successfully!
echo ========================================
echo.
echo Check AI_Employee\Needs_Action folder for processed items
echo.

cd ..\..
pause
