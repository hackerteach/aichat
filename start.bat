@echo off
setlocal
cd /d "%~dp0"
set "HOST=0.0.0.0"
set "NODE_EXE=%~dp0runtime\node\node.exe"
if not exist "%NODE_EXE%" (
  where node >nul 2>nul
  if errorlevel 1 (
    echo Node.js was not found on this computer.
    echo.
    echo To use this folder on computers without Node.js, run:
    echo   install-portable-node.bat
    echo.
    echo It will download a portable Node runtime into runtime\node\.
    pause
    exit /b 1
  )
  set "NODE_EXE=node"
)
for /f "tokens=5" %%p in ('netstat -ano ^| findstr /R /C:":8787 .*LISTENING"') do (
  start "" "http://127.0.0.1:8787"
  echo The local page is already running at http://127.0.0.1:8787
  pause
  exit /b 0
)
start "" "http://127.0.0.1:8787"
"%NODE_EXE%" server.js
pause
