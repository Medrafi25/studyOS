@echo off
setlocal
cd /d "%~dp0"
echo ==============================================
echo   STUDY OS - Installation / lancement local
echo ==============================================
node --version >nul 2>&1
if errorlevel 1 (
  echo Node.js est introuvable. Installe Node.js 20+ puis relance ce fichier.
  pause
  exit /b 1
)
echo Installation des dependances...
npm install
if errorlevel 1 (
  echo Echec de npm install. Verifie la connexion Internet et la version de Node.js.
  pause
  exit /b 1
)
echo Lancement de Study OS...
npm run dev
pause
