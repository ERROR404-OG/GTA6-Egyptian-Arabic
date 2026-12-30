@echo off
setlocal EnableExtensions DisableDelayedExpansion
title GTA VI Egyptian Arabic - By ERROR404
set "POWERSHELL=%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe"
if /I "%~1"=="/suspectnative" (
    "%POWERSHELL%" -NoLogo -NoProfile -NonInteractive -ExecutionPolicy Bypass -File "%~dp0Install_Egyptian_Arabic.ps1" -ScanSuspectNative
) else if /I "%~1"=="/scan" (
    "%POWERSHELL%" -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0Install_Egyptian_Arabic.ps1" -ScanPorts "%~2"
) else if /I "%~1"=="/installall" (
    "%POWERSHELL%" -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0Install_Egyptian_Arabic.ps1" -ScanPorts "%~2" -InstallAll
) else if /I "%~1"=="/uninstall" (
    if "%~2"=="" (
        "%POWERSHELL%" -NoLogo -NoProfile -STA -ExecutionPolicy Bypass -File "%~dp0Install_Egyptian_Arabic.ps1" -Uninstall
    ) else (
        "%POWERSHELL%" -NoLogo -NoProfile -STA -ExecutionPolicy Bypass -File "%~dp0Install_Egyptian_Arabic.ps1" -PortPath "%~2" -Prompt -Uninstall
    )
) else if /I "%~1"=="-Uninstall" (
    if "%~2"=="" (
        "%POWERSHELL%" -NoLogo -NoProfile -STA -ExecutionPolicy Bypass -File "%~dp0Install_Egyptian_Arabic.ps1" -Uninstall
    ) else (
        "%POWERSHELL%" -NoLogo -NoProfile -STA -ExecutionPolicy Bypass -File "%~dp0Install_Egyptian_Arabic.ps1" -PortPath "%~2" -Prompt -Uninstall
    )
) else if /I "%~1"=="/offline" (
    if "%~2"=="" (
        "%POWERSHELL%" -NoLogo -NoProfile -STA -ExecutionPolicy Bypass -File "%~dp0Install_Egyptian_Arabic.ps1" -Prompt
    ) else (
        "%POWERSHELL%" -NoLogo -NoProfile -STA -ExecutionPolicy Bypass -File "%~dp0Install_Egyptian_Arabic.ps1" -Prompt -PortPath "%~2"
    )
) else if "%~1"=="" (
    "%POWERSHELL%" -NoLogo -NoProfile -STA -ExecutionPolicy Bypass -File "%~dp0Install_Egyptian_Arabic.ps1" -Prompt -CheckUpdates
) else (
    "%POWERSHELL%" -NoLogo -NoProfile -STA -ExecutionPolicy Bypass -File "%~dp0Install_Egyptian_Arabic.ps1" -Prompt -CheckUpdates -PortPath "%~1"
)
set "RESULT=%ERRORLEVEL%"
echo.
pause
exit /b %RESULT%
