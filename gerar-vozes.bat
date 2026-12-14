@echo off
chcp 65001 >nul
cd /d "%~dp0"
title MyAwards - vozes da apresentacao
node scripts\vozes.mjs
pause
