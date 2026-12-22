@echo off
setlocal
cd /d "%~dp0"

set "STEAM_PATH="
for /f "tokens=2,*" %%A in ('reg query "HKCU\Software\Valve\Steam" /v SteamPath 2^>nul') do set "STEAM_PATH=%%B"
if not defined STEAM_PATH set "STEAM_PATH=C:\Program Files (x86)\Steam"
set "STEAM_PATH=%STEAM_PATH:/=\%"

set "STEAMVR_PATH=%STEAM_PATH%\steamapps\common\SteamVR"

if exist "%STEAMVR_PATH%\bin\vrclient.dll" (
    if not exist "%STEAMVR_PATH%\bin\win32\vrclient.dll" (
        mklink /H "%STEAMVR_PATH%\bin\win32\vrclient.dll" "%STEAMVR_PATH%\bin\vrclient.dll" >nul 2>&1
        if errorlevel 1 copy /Y "%STEAMVR_PATH%\bin\vrclient.dll" "%STEAMVR_PATH%\bin\win32\vrclient.dll" >nul
    )
)

set "VR_OVERRIDE=%STEAMVR_PATH%"
set "VR_CONFIG_PATH=%STEAM_PATH%\config"
set "VR_LOG_PATH=%STEAM_PATH%\logs"

start "" "SSER.exe" -vrmode openvr