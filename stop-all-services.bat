@echo off
echo Stopping All Services...
echo ========================

REM Kill all Java processes (Spring Boot services)
echo Stopping Java processes...
taskkill /f /im java.exe >nul 2>&1

REM Kill specific service windows by title
echo Stopping service windows...
taskkill /f /fi "WINDOWTITLE eq User Service*" >nul 2>&1
taskkill /f /fi "WINDOWTITLE eq Movie Service*" >nul 2>&1
taskkill /f /fi "WINDOWTITLE eq Theater Service*" >nul 2>&1
taskkill /f /fi "WINDOWTITLE eq Showtime Service*" >nul 2>&1
taskkill /f /fi "WINDOWTITLE eq Booking Service*" >nul 2>&1
taskkill /f /fi "WINDOWTITLE eq Payment Service*" >nul 2>&1
taskkill /f /fi "WINDOWTITLE eq Review Service*" >nul 2>&1
taskkill /f /fi "WINDOWTITLE eq Search Service*" >nul 2>&1
taskkill /f /fi "WINDOWTITLE eq Notification Service*" >nul 2>&1
taskkill /f /fi "WINDOWTITLE eq Settings Service*" >nul 2>&1
taskkill /f /fi "WINDOWTITLE eq Dashboard Service*" >nul 2>&1
taskkill /f /fi "WINDOWTITLE eq API Gateway*" >nul 2>&1

REM Kill Node.js processes (Frontend)
echo Stopping Node.js processes...
taskkill /f /im node.exe >nul 2>&1

echo.
echo All services stopped!
echo.
echo To verify, check:
echo   netstat -an | findstr :808
echo   netstat -an | findstr :420