@echo off
setlocal
cd /d "%~dp0"
echo Verification TypeScript...
npm run typecheck
if errorlevel 1 goto failed
echo Construction de production...
npm run build
if errorlevel 1 goto failed
echo.
echo Build reussi. Les fichiers sont dans le dossier dist.
pause
exit /b 0
:failed
echo.
echo La verification a echoue. Lis les messages ci-dessus.
pause
exit /b 1
