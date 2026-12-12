@echo off
setlocal
cd /d "%~dp0"
where node >nul 2>nul
if not errorlevel 1 (
  set "NODE_EXE=node"
) else (
  set "NODE_EXE=%USERPROFILE%\.cache\codex-runtimes\codex-primary-runtime\dependencies\node\bin\node.exe"
)
if not exist "%NODE_EXE%" (
  echo Node.js was not found on this computer.
  echo Install Node.js 20 or later, then double-click this file again.
  pause
  exit /b 1
)
start "EduTech Academy Server" /min /d "%~dp0" cmd /k ""%NODE_EXE%" server.js"
timeout /t 2 /nobreak >nul
start "" "http://localhost:3000"
endlocal
