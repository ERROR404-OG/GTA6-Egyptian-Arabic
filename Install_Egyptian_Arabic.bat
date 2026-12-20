@echo off
setlocal EnableExtensions DisableDelayedExpansion
title GTA VI Egyptian Arabic v2.3.0 - By ERROR404
set "POWERSHELL=%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe"
if "%~1"=="" (
    "%POWERSHELL%" -NoLogo -NoProfile -STA -ExecutionPolicy Bypass -File "%~dp0Install_Egyptian_Arabic.ps1"
) else (
    "%POWERSHELL%" -NoLogo -NoProfile -STA -ExecutionPolicy Bypass -File "%~dp0Install_Egyptian_Arabic.ps1" -PortPath "%~1"
)
set "RESULT=%ERRORLEVEL%"
echo.
pause
exit /b %RESULT%
