@echo off
echo.
echo  Bling Dashboard - Configuracao inicial GitHub
echo  ================================================
echo.

cd /d "%~dp0"

set /p USUARIO="Digite seu usuario do GitHub: "
set /p EMAIL="Digite seu email do GitHub: "

git init
git config user.name "%USUARIO%"
git config user.email "%EMAIL%"
git add .
git commit -m "primeiro commit"
git branch -M main
git remote add origin https://github.com/%USUARIO%/bling-dashboard.git
git push -u origin main

echo.
echo  Pronto! Repositorio criado no GitHub.
echo  Agora conecte o Netlify ao GitHub.
echo.
pause
