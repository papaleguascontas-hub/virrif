@echo off
cd /d %~dp0
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js nao encontrado. Instale o Node.js LTS: https://nodejs.org/
  pause
  exit /b 1
)
echo Instalando dependencias...
npm install
echo.
echo Pronto. Rode iniciar_windows.bat
pause
