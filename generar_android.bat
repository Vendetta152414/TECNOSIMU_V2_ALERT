@echo off
echo ===================================================
echo   GENERADOR DE PROYECTO ANDROID - TECNOELECTRIC
echo ===================================================
call npm install
call npx cap add android
call npx cap sync android
echo.
echo Listo. Abriendo Android Studio...
call npx cap open android
pause
