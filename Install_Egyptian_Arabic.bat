@echo off
setlocal EnableExtensions EnableDelayedExpansion
title GTA VI - Egyptian Arabic Localization by ERROR404 (v1.1.0 Hotfix)
color 0F

set "SCRIPT_DIR=%~dp0"
if "%SCRIPT_DIR:~-1%"=="\" set "SCRIPT_DIR=%SCRIPT_DIR:~0,-1%"

if not exist "%SCRIPT_DIR%\mods\gta6_arabic_fr.dll" (
    echo [ERROR] Missing mods\gta6_arabic_fr.dll next to this script.
    echo Extract the full zip archive first, then run Install_Egyptian_Arabic.bat again.
    pause
    exit /b 1
)

echo ================================================================
echo    GTA VI - Egyptian Arabic Localization by ERROR404 (v1.1.0 Hotfix)
echo    Supports: VODKA / LARP / LARPCity / any native mods\ port
echo ================================================================
echo.

:: Auto-detect common GTA VI port locations
set "PORT_DIR="
for %%P in (
    "D:\Games\ports\vodka"
    "C:\Games\ports\vodka"
    "D:\Games\vodka"
    "C:\Games\vodka"
    "D:\Games\ports\larp"
    "C:\Games\ports\larp"
    "D:\Games\ports\larpcity"
    "C:\Games\ports\larpcity"
) do (
    if not defined PORT_DIR (
        if exist "%%~P\vodka.exe" set "PORT_DIR=%%~P"
        if not defined PORT_DIR if exist "%%~P\larp.exe" set "PORT_DIR=%%~P"
        if not defined PORT_DIR if exist "%%~P\mods" set "PORT_DIR=%%~P"
    )
)

if defined PORT_DIR (
    echo Detected port folder: "%PORT_DIR%"
    set /p "USE_DET=Use this folder? (Y/n): "
    if /i "!USE_DET!"=="n" set "PORT_DIR="
)

:ASK_DIR
if not defined PORT_DIR (
    echo.
    echo Paste or drag-and-drop your GTA VI port folder (the folder with vodka.exe / mods\):
    set /p "PORT_DIR=> "
)
:: Strip surrounding quotes and trailing backslash
set "PORT_DIR=!PORT_DIR:"=!"
if "!PORT_DIR:~-1!"=="\" set "PORT_DIR=!PORT_DIR:~0,-1!"

if not exist "!PORT_DIR!\" (
    echo [ERROR] Folder does not exist: "!PORT_DIR!"
    set "PORT_DIR="
    goto ASK_DIR
)

echo.
echo Select Localization Mode:
echo   [1] Full Egyptian Arabic (UI + Phone + Social + Subtitles)  [Recommended]
echo   [2] Subtitles Only (English UI + Egyptian Arabic Subtitles)
set /p "MODE_CHOICE=Choose 1 or 2 [default 1]: "
if "!MODE_CHOICE!"=="2" (
    set "SUBS_ONLY=true"
    set "MODE_NAME=Subtitles Only"
) else (
    set "SUBS_ONLY=false"
    set "MODE_NAME=Full Egyptian Arabic"
)

echo.
echo Select Arabic Font:
echo   [1] Cairo Comfort   (4-style native-matched, overlap-free)  [Recommended]
echo   [2] Tajawal Comfort (3-weight clean modern alternative)
set /p "FONT_CHOICE=Choose 1 or 2 [default 1]: "
if "!FONT_CHOICE!"=="2" (
    set "FONT_NAME=tajawal_comfort"
) else (
    set "FONT_NAME=cairo_comfort"
)

echo.
echo Installing to: "!PORT_DIR!\mods" ...
if not exist "!PORT_DIR!\mods\arabic_data\fonts" mkdir "!PORT_DIR!\mods\arabic_data\fonts"

copy /Y "%SCRIPT_DIR%\mods\gta6_arabic_fr.dll" "!PORT_DIR!\mods\gta6_arabic_fr.dll" >nul
if errorlevel 1 (
    echo [ERROR] Failed to copy gta6_arabic_fr.dll. Close the game/launcher and retry.
    pause
    exit /b 1
)

copy /Y "%SCRIPT_DIR%\mods\arabic_data\ar_strings_packed.bin" "!PORT_DIR!\mods\arabic_data\ar_strings_packed.bin" >nul
if errorlevel 1 (
    echo [ERROR] Failed to copy ar_strings_packed.bin. Close the game and retry.
    pause
    exit /b 1
)

copy /Y "%SCRIPT_DIR%\mods\arabic_data\ar_subtitles_only.bin" "!PORT_DIR!\mods\arabic_data\ar_subtitles_only.bin" >nul
copy /Y "%SCRIPT_DIR%\mods\arabic_data\fonts\ar_font_cairo_comfort.bin" "!PORT_DIR!\mods\arabic_data\fonts\ar_font_cairo_comfort.bin" >nul
copy /Y "%SCRIPT_DIR%\mods\arabic_data\fonts\ar_font_tajawal_comfort.bin" "!PORT_DIR!\mods\arabic_data\fonts\ar_font_tajawal_comfort.bin" >nul

> "!PORT_DIR!\mods\gta6_arabic_fr.ini" (
    echo # GTA VI Egyptian Arabic Localization by ERROR404
    echo # Switch subtitles_only = true for English UI + Egyptian Arabic subtitles only
    echo # Available fonts: cairo_comfort ^| tajawal_comfort
    echo.
    echo [arabic]
    echo enabled = true
    echo target_language = all
    echo subtitles_only = !SUBS_ONLY!
    echo font = !FONT_NAME!
)

echo.
echo ================================================================
echo  [DONE] Installed successfully!
echo    Port : !PORT_DIR!
echo    Mode : !MODE_NAME!
echo    Font : !FONT_NAME!
echo.
echo  Open your port launcher, make sure gta6_arabic_fr.dll is ON,
echo  and launch GTA VI. Enjoy!
echo ================================================================
pause
exit /b 0
