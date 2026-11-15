@echo off
rem One-time setup: lets the map page open homer-bisus folders in Explorer.
rem Installs for the current user only (no admin rights needed).
set "DEST=%LOCALAPPDATA%\chomer"
if not exist "%DEST%" mkdir "%DEST%"
copy /Y "%~dp0open-chomer.ps1" "%DEST%\open-chomer.ps1" >nul
reg add "HKCU\Software\Classes\chomer" /ve /d "URL:Chomer Bisus folder" /f >nul
reg add "HKCU\Software\Classes\chomer" /v "URL Protocol" /d "" /f >nul
reg add "HKCU\Software\Classes\chomer\shell\open\command" /ve /d "powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File \"%DEST%\open-chomer.ps1\" \"%%1\"" /f >nul
echo Done. The "Open folder" button on the map will now open Explorer.
pause
