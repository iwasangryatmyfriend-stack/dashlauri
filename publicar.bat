@echo off
echo.
echo  Bling Dashboard - Publicar atualizacao
echo  ========================================
echo.

cd /d "%~dp0"

git add .
git commit -m "update dashboard %date% %time%"
git push

echo.
echo  Pronto! Netlify vai atualizar em 30 segundos.
echo.
pause
