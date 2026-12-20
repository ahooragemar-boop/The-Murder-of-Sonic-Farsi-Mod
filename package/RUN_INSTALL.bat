@echo off
chcp 65001 >nul
title Team Mr.s0mic - Sonic Farsi Mod Public Installer
cd /d "%~dp0"
echo ============================================================
echo Team Mr.s0mic - The Murder of Sonic Farsi Mod
echo Public No-Python Runtime-Safe Installer
echo ============================================================
echo.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0INSTALLER_UI.ps1"
pause
