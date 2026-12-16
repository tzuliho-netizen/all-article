@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo Backing up your references to GitHub...
git add -A
git -c core.quotepath=false commit -m "Weekly backup %date%"
git push
echo.
echo Done. You can close this window.
pause
