@echo off
if "%~1"=="" goto setup
title BO3 + T7 Patch (leave open, closes itself)
set "PATCH=t7dwidm_protect.exe"
set "SYS=%SystemRoot%\System32"

rem Open the patch unless it is already running
"%SYS%\tasklist.exe" /nh /fi "imagename eq %PATCH%" | "%SYS%\find.exe" /i "%PATCH%" >nul
if errorlevel 1 start "" /D "%~dp0." "%~dp0%PATCH%"
"%SYS%\ping.exe" -n 4 127.0.0.1 >nul

rem Start the game exactly as Steam asked for it
%*

rem Wait until the game has really closed, then close the patch
:wait
"%SYS%\ping.exe" -n 6 127.0.0.1 >nul
"%SYS%\tasklist.exe" /nh /fi "imagename eq BlackOps3.exe" | "%SYS%\find.exe" /i "BlackOps3.exe" >nul
if not errorlevel 1 goto wait
"%SYS%\taskkill.exe" /im "%PATCH%" >nul 2>&1
exit /b 0

:setup
title BO3 + T7 Patch setup
if not exist "%~dp0t7dwidm_protect.exe" goto missing
echo "%~f0" %%command%%| "%SystemRoot%\System32\clip.exe"
echo.
echo  Your Steam launch line has been copied:
echo.
echo  "%~f0" %%command%%
echo.
echo  In Steam: right-click Black Ops III, Properties, General,
echo  click in the Launch Options box and press Ctrl+V.
echo.
pause
exit /b 0

:missing
echo.
echo  t7dwidm_protect.exe is not in this folder.
echo  Put play_bo3.bat in the same folder as the T7 Patch files, then try again.
echo.
pause
exit /b 1
