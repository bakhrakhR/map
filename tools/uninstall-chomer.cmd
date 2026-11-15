@echo off
reg delete "HKCU\Software\Classes\chomer" /f >nul 2>&1
rmdir /S /Q "%LOCALAPPDATA%\chomer" 2>nul
echo Removed.
pause
