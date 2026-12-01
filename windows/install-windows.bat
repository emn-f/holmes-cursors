@echo off
setlocal enabledelayedexpansion
title Holmes OS Cursors - Windows Installer ^& Manager

:: ============================================================================
:: INTERNAL ELEVATED WORKER (Handles C:\Windows\Cursors file operations)
:: ============================================================================
if "%~1"=="--elevated" goto :ELEVATED_ENTRY

:: ============================================================================
:: MAIN MENU (Runs in Current User context so HKCU is always written properly)
:: ============================================================================
:MENU
cls
echo ============================================================================
echo               HOLMES OS CURSORS - WINDOWS INSTALLER ^& MANAGER
echo ============================================================================
echo.
echo  Welcome! This tool installs, applies, or removes the Holmes OS Cursor
echo  themes (holmes-dark ^& holmes-light) on Windows 10/11.
echo.
echo  What this script will do:
echo    - Copy cursor files to C:\Windows\Cursors\holmes-dark (or holmes-light)
echo    - Register the cursor scheme in your Windows User Registry (HKCU)
echo    - Apply the selected cursor theme immediately
echo.
echo  Requirements:
echo    - Administrator permission (UAC prompt) will be requested briefly to
echo      manage files inside C:\Windows\Cursors.
echo.
echo ----------------------------------------------------------------------------
echo  Please choose an option:
echo.
echo    [1] Install ^& Apply "holmes-dark"  (Spider-Verse dark theme)
echo    [2] Install ^& Apply "holmes-light" (Editorial light theme)
echo    [3] Install BOTH themes (holmes-dark ^& holmes-light)
echo    [4] Uninstall "holmes-dark"
echo    [5] Uninstall "holmes-light"
echo    [6] Uninstall BOTH themes
echo    [0] Exit
echo ----------------------------------------------------------------------------
echo.
set "CHOICE="
set /p "CHOICE=Enter your choice [0-6]: "

if "%CHOICE%"=="1" goto :DO_INSTALL_DARK
if "%CHOICE%"=="2" goto :DO_INSTALL_LIGHT
if "%CHOICE%"=="3" goto :DO_INSTALL_BOTH
if "%CHOICE%"=="4" goto :DO_UNINSTALL_DARK
if "%CHOICE%"=="5" goto :DO_UNINSTALL_LIGHT
if "%CHOICE%"=="6" goto :DO_UNINSTALL_BOTH
if "%CHOICE%"=="0" exit /b 0

echo.
echo [!] Invalid option. Please try again.
timeout /t 2 >nul
goto :MENU

:: ============================================================================
:: ELEVATED ENTRYPOINT
:: ============================================================================
:ELEVATED_ENTRY
call :WORKER "%~2"
exit 0

:: ============================================================================
:: ACTIONS
:: ============================================================================
:DO_INSTALL_DARK
echo.
echo [*] Installing "holmes-dark"...
call :RUN_ELEVATED "install_dark"
if not exist "C:\Windows\Cursors\holmes-dark\holmes-arrow.cur" goto :INSTALL_FAILED
call :REGISTER_SCHEME "holmes-dark"
call :APPLY_THEME "holmes-dark"
goto :FINISH_INSTALL

:DO_INSTALL_LIGHT
echo.
echo [*] Installing "holmes-light"...
call :RUN_ELEVATED "install_light"
if not exist "C:\Windows\Cursors\holmes-light\holmes-arrow.cur" goto :INSTALL_FAILED
call :REGISTER_SCHEME "holmes-light"
call :APPLY_THEME "holmes-light"
goto :FINISH_INSTALL

:DO_INSTALL_BOTH
echo.
echo [*] Installing "holmes-dark" and "holmes-light"...
call :RUN_ELEVATED "install_both"
if not exist "C:\Windows\Cursors\holmes-dark\holmes-arrow.cur" goto :INSTALL_FAILED
if not exist "C:\Windows\Cursors\holmes-light\holmes-arrow.cur" goto :INSTALL_FAILED
call :REGISTER_SCHEME "holmes-dark"
call :REGISTER_SCHEME "holmes-light"
echo.
set "APPLY_CHOICE="
set /p "APPLY_CHOICE=Apply a theme now? [1 - holmes-dark / 2 - holmes-light / N - None]: "
if /i "%APPLY_CHOICE%"=="1" call :APPLY_THEME "holmes-dark"
if /i "%APPLY_CHOICE%"=="2" call :APPLY_THEME "holmes-light"
goto :FINISH_INSTALL

:DO_UNINSTALL_DARK
echo.
echo [*] Removing "holmes-dark"...
call :UNREGISTER_SCHEME "holmes-dark"
call :RUN_ELEVATED "uninstall_dark"
goto :FINISH_UNINSTALL

:DO_UNINSTALL_LIGHT
echo.
echo [*] Removing "holmes-light"...
call :UNREGISTER_SCHEME "holmes-light"
call :RUN_ELEVATED "uninstall_light"
goto :FINISH_UNINSTALL

:DO_UNINSTALL_BOTH
echo.
echo [*] Removing both "holmes-dark" and "holmes-light"...
call :UNREGISTER_SCHEME "holmes-dark"
call :UNREGISTER_SCHEME "holmes-light"
call :RUN_ELEVATED "uninstall_both"
goto :FINISH_UNINSTALL

:: ============================================================================
:: COMPLETION SCREENS
:: ============================================================================
:INSTALL_FAILED
echo.
echo ============================================================================
echo  [ERROR] Cursor files were not copied to C:\Windows\Cursors.
echo  Make sure you accepted the UAC prompt and that the "holmes-dark" and
echo  "holmes-light" folders exist next to this script.
echo ============================================================================
echo.
echo  Press any key to close this window...
pause >nul
exit /b 1

:FINISH_INSTALL
echo.
echo ============================================================================
echo  [OK] Installation completed successfully!
echo ============================================================================
echo.
echo  Press any key to finish and close this window...
pause >nul
exit /b 0

:FINISH_UNINSTALL
echo.
echo ============================================================================
echo  [OK] Removal completed!
echo  Note: If the removed theme was active, open Mouse Settings (main.cpl)
echo        to pick a new default cursor scheme.
echo ============================================================================
echo.
echo  Press any key to finish and close this window...
pause >nul
exit /b 0

:: ============================================================================
:: SUBROUTINES
:: ============================================================================
:RUN_ELEVATED
net session >nul 2>&1
if %errorLevel% equ 0 (
    call :WORKER "%~1"
) else (
    echo [*] Requesting Administrator privileges for C:\Windows\Cursors...
    powershell -NoProfile -Command "Start-Process -FilePath 'cmd.exe' -ArgumentList '/c \"\"%~f0\" --elevated %~1\"' -Verb RunAs -Wait"
)
exit /b 0

:WORKER
set "ACTION=%~1"
if "%ACTION%"=="install_dark" goto :W_INSTALL_DARK
if "%ACTION%"=="install_light" goto :W_INSTALL_LIGHT
if "%ACTION%"=="install_both" goto :W_INSTALL_BOTH
if "%ACTION%"=="uninstall_dark" goto :W_UNINSTALL_DARK
if "%ACTION%"=="uninstall_light" goto :W_UNINSTALL_LIGHT
if "%ACTION%"=="uninstall_both" goto :W_UNINSTALL_BOTH
exit /b 1

:W_INSTALL_DARK
call :COPY_THEME "holmes-dark"
exit /b 0

:W_INSTALL_LIGHT
call :COPY_THEME "holmes-light"
exit /b 0

:W_INSTALL_BOTH
call :COPY_THEME "holmes-dark"
call :COPY_THEME "holmes-light"
exit /b 0

:W_UNINSTALL_DARK
call :REMOVE_DIR "holmes-dark"
exit /b 0

:W_UNINSTALL_LIGHT
call :REMOVE_DIR "holmes-light"
exit /b 0

:W_UNINSTALL_BOTH
call :REMOVE_DIR "holmes-dark"
call :REMOVE_DIR "holmes-light"
exit /b 0

:COPY_THEME
set "THEME_NAME=%~1"
set "SRC_DIR=%~dp0%THEME_NAME%"
set "DST_DIR=C:\Windows\Cursors\%THEME_NAME%"
if not exist "%SRC_DIR%" exit /b 1
if exist "%DST_DIR%" rmdir /s /q "%DST_DIR%"
mkdir "%DST_DIR%"
if exist "%SRC_DIR%\*.cur" copy /y "%SRC_DIR%\*.cur" "%DST_DIR%\" >nul
if exist "%SRC_DIR%\*.ani" copy /y "%SRC_DIR%\*.ani" "%DST_DIR%\" >nul
exit /b 0

:REMOVE_DIR
set "DST_DIR=C:\Windows\Cursors\%~1"
if exist "%DST_DIR%" rmdir /s /q "%DST_DIR%"
exit /b 0

:REGISTER_SCHEME
set "S_NAME=%~1"
set "D=C:\Windows\Cursors\%S_NAME%"
reg delete "HKCU\Control Panel\Cursors\Schemes" /v "%S_NAME%" /f >nul 2>&1
set "VAL=%D%\holmes-arrow.cur,%D%\holmes-help.cur,%D%\holmes-work.cur,%D%\holmes-busy.cur,%D%\holmes-cross.cur,%D%\holmes-text.cur,%D%\holmes-hand.cur,%D%\holmes-unavail.cur,%D%\holmes-vert.cur,%D%\holmes-horz.cur,%D%\holmes-dgn1.cur,%D%\holmes-dgn2.cur,%D%\holmes-move.cur,%D%\holmes-alternate.cur,%D%\holmes-pointer.cur,%D%\holmes-location.cur,%D%\holmes-person.cur"
reg add "HKCU\Control Panel\Cursors\Schemes" /v "%S_NAME%" /t REG_SZ /d "%VAL%" /f >nul
exit /b 0

:UNREGISTER_SCHEME
reg delete "HKCU\Control Panel\Cursors\Schemes" /v "%~1" /f >nul 2>&1
exit /b 0

:APPLY_THEME
set "S_NAME=%~1"
set "D=C:\Windows\Cursors\%S_NAME%"
echo [*] Applying "%S_NAME%" to your current session...
reg add "HKCU\Control Panel\Cursors" /ve /t REG_SZ /d "%S_NAME%" /f >nul
reg add "HKCU\Control Panel\Cursors" /v "Scheme Source" /t REG_DWORD /d 1 /f >nul
reg add "HKCU\Control Panel\Cursors" /v "Arrow"       /t REG_SZ /d "%D%\holmes-arrow.cur" /f >nul
reg add "HKCU\Control Panel\Cursors" /v "Help"        /t REG_SZ /d "%D%\holmes-help.cur" /f >nul
reg add "HKCU\Control Panel\Cursors" /v "AppStarting" /t REG_SZ /d "%D%\holmes-work.cur" /f >nul
reg add "HKCU\Control Panel\Cursors" /v "Wait"        /t REG_SZ /d "%D%\holmes-busy.cur" /f >nul
reg add "HKCU\Control Panel\Cursors" /v "Crosshair"   /t REG_SZ /d "%D%\holmes-cross.cur" /f >nul
reg add "HKCU\Control Panel\Cursors" /v "IBeam"       /t REG_SZ /d "%D%\holmes-text.cur" /f >nul
reg add "HKCU\Control Panel\Cursors" /v "NWPen"       /t REG_SZ /d "%D%\holmes-hand.cur" /f >nul
reg add "HKCU\Control Panel\Cursors" /v "No"          /t REG_SZ /d "%D%\holmes-unavail.cur" /f >nul
reg add "HKCU\Control Panel\Cursors" /v "SizeNS"      /t REG_SZ /d "%D%\holmes-vert.cur" /f >nul
reg add "HKCU\Control Panel\Cursors" /v "SizeWE"      /t REG_SZ /d "%D%\holmes-horz.cur" /f >nul
reg add "HKCU\Control Panel\Cursors" /v "SizeNWSE"    /t REG_SZ /d "%D%\holmes-dgn1.cur" /f >nul
reg add "HKCU\Control Panel\Cursors" /v "SizeNESW"    /t REG_SZ /d "%D%\holmes-dgn2.cur" /f >nul
reg add "HKCU\Control Panel\Cursors" /v "SizeAll"     /t REG_SZ /d "%D%\holmes-move.cur" /f >nul
reg add "HKCU\Control Panel\Cursors" /v "UpArrow"     /t REG_SZ /d "%D%\holmes-alternate.cur" /f >nul
reg add "HKCU\Control Panel\Cursors" /v "Hand"        /t REG_SZ /d "%D%\holmes-pointer.cur" /f >nul
reg add "HKCU\Control Panel\Cursors" /v "Pin"         /t REG_SZ /d "%D%\holmes-location.cur" /f >nul
reg add "HKCU\Control Panel\Cursors" /v "Person"      /t REG_SZ /d "%D%\holmes-person.cur" /f >nul

:: Reload system cursors immediately via Win32 API
powershell -NoProfile -Command "Add-Type -MemberDefinition '[DllImport(\"user32.dll\")] public static extern bool SystemParametersInfo(int uAction, int uParam, IntPtr lpvParam, int fuWinIni);' -Name 'Win32' -Namespace 'CursorRefresh'; [CursorRefresh.Win32]::SystemParametersInfo(0x0057, 0, [IntPtr]::Zero, 0x01 -bor 0x02) | Out-Null"
exit /b 0