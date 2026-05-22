@echo off
setlocal
for /f "tokens=5" %%p in ('netstat -ano ^| findstr /R /C:":8787 .*LISTENING"') do (
  taskkill /PID %%p /F
)
echo Stopped local page on port 8787 if it was running.
pause
