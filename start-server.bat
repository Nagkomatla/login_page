@echo off
cd /d "%~dp0"

where node >nul 2>&1
if %errorlevel% equ 0 (
  node server.js
  goto :done
)

if exist "%LOCALAPPDATA%\Programs\cursor\resources\app\resources\helpers\node.exe" (
  "%LOCALAPPDATA%\Programs\cursor\resources\app\resources\helpers\node.exe" server.js
  goto :done
)

echo Node.js was not found. Install Node from https://nodejs.org/ then run this file again.
pause

:done
