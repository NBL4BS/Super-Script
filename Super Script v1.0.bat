@ECHO OFF
setlocal
set "SS_FILE=%~f0"
::Used when a boot option reopens this script as admin
if /i "%~1"=="/boot" goto BOOT_ADMIN
::Refresh rate for tweak 5: MAX, or a number such as 60
set "REFRESH=MAX"
::Time zone for tweak 7 when automatic is off (list them with: tzutil /l)
set "TIMEZONE=Eastern Standard Time"

::Escape character, used for the big highlighted headings
for /f %%E in ('echo prompt $E ^| cmd') do set "ESC=%%E"
::Group bars are black on white, OFF goes back to white on blue (color 1F)
set "BAR=%ESC%[30;107m"
set "OFF=%ESC%[97;44m"

:MENU
cls
color 1F
echo       _____                          _____           _       __ 
echo      / ___/__  ______  ___  _____   / ___/__________(_)___  / /_
echo      \__ \/ / / / __ \/ _ \/ ___/   \__ \/ ___/ ___/ / __ \/ __/
echo     ___/ / /_/ / /_/ /  __/ /      ___/ / /__/ /  / / /_/ / /_  
echo    /____/\__,_/ .___/\___/_/      /____/\___/_/  /_/ .___/\__/ v1.0  
echo              /_/                                  /_/           
echo.
echo    I-INSTALL AND ACTIVATE WINDOWS/MS OFFICE
echo    A-APPS AND DRIVERS
echo    T-TWEAKS
echo    G-GAME NINJA
echo    B-BOOT OPTIONS
echo.
echo                                                  0-Official GitHub Page
echo.
set "CHOICE="
set /p CHOICE=">"
if "%CHOICE%"=="0" goto UPDATE
if /i "%CHOICE%"=="B" goto BOOT_MENU
if /i "%CHOICE%"=="I" goto INSTALL_WINDOWS_MENU
if /i "%CHOICE%"=="A" goto APPS_MENU
if /i "%CHOICE%"=="T" goto TWEAKS_MENU
if /i "%CHOICE%"=="G" goto GAME_NINJA
echo  "%CHOICE%" is not a valid option.
pause
goto MENU

:BOOT_MENU
cls
call :HEADING "BOOT OPTIONS"
echo.
echo  %BAR% RESTART INTO                                 %OFF%
echo    1-UEFI/BIOS/Select Boot Device
echo    2-Windows Advanced Startup Options(WinRE)
echo.
echo  %BAR% SAFE MODE                                    %OFF%
echo    3-Safe Mode with networking and CMD
echo    4-Exit safe mode and reboot
echo.
call :MENU_LINE
echo.
set "CHOICE="
set /p CHOICE=">"

if /i "%CHOICE%"=="1" goto BOOT_MENU_OPTION_1
if /i "%CHOICE%"=="2" goto BOOT_MENU_OPTION_2
if /i "%CHOICE%"=="3" goto BOOT_MENU_OPTION_3
if /i "%CHOICE%"=="4" goto BOOT_MENU_OPTION_4
if /i "%CHOICE%"=="M" goto MENU

echo  "%CHOICE%" is not a valid option.
pause
goto BOOT_MENU

:INSTALL_WINDOWS_MENU
cls
call :HEADING "INSTALL AND ACTIVATE WINDOWS/MS OFFICE"
echo.
echo  %BAR% INSTALL                                                                                  %OFF%
echo    1-Install Windows 11 Enterprise or restore a backup(no bloatware/Copilot/telemetry/ads)
echo    2-Strip Windows to the bare minimum with AtlasOS(for handhelds and VMware)
echo.
echo  %BAR% ACTIVATE                                                                                 %OFF%
echo    3-Activate Windows/MS Office(script)
echo.
call :MENU_LINE
echo.
set "CHOICE="
set /p CHOICE=">"

if /i "%CHOICE%"=="1" goto INSTALL_WINDOWS_OPTION1
if /i "%CHOICE%"=="2" goto INSTALL_WINDOWS_OPTION2
if /i "%CHOICE%"=="3" goto INSTALL_WINDOWS_OPTION3
if /i "%CHOICE%"=="m" goto MENU

echo  "%CHOICE%" is not a valid option.
pause
goto INSTALL_WINDOWS_MENU

:TWEAKS_MENU
set "RUN_ALL="
cls
call :HEADING "TWEAKS"
echo  No admin access needed
echo.
echo  %BAR% RUN EVERYTHING                                          %OFF%%ESC%[63G%BAR% START MENU AND SEARCH                                %OFF%
echo    0-Run all tweaks, then open startup apps(6) at the end%ESC%[63G  9-Cleanup Start menu
echo  %ESC%[63G     Remove: Recent/Most used/Recommendations
echo  %BAR% POWER                                                   %OFF%%ESC%[63G     Add: More pins
echo    1-Disable sleep/screen timeout/auto-lock%ESC%[63G  10-Disable search history
echo    2-Enable Energy Saver when unplugged
echo  %ESC%[63G%BAR% FILE EXPLORER                                        %OFF%
echo  %BAR% DISPLAY                                                 %OFF%%ESC%[63G  11-File Explorer options
echo    3-Disable visual effects(animations and transparency)%ESC%[63G     Open to This PC
echo    4-Enable dark mode%ESC%[63G     Hide frequent folders and cloud files
echo    5-Set recommended scale, native resolution%ESC%[63G  12-Restore Windows 10 style context menu
echo      and refresh rate(%REFRESH%)
echo  %ESC%[63G%BAR% TASKBAR                                              %OFF%
echo  %BAR% SYSTEM                                                  %OFF%%ESC%[63G  13-Cleanup Taskbar
echo    6-Disable startup apps(opens Settings)%ESC%[63G     Remove: Task view/Search/pins
echo    7-Set time zone(automatic, or %TIMEZONE%)%ESC%[63G     Add: End Task/Battery%%
echo    8-Clean up temporary files and caches
echo.
call :MENU_LINE
echo.
set "CHOICE="
set /p CHOICE=">"

if /i "%CHOICE%"=="0" goto OPTIONALL
if /i "%CHOICE%"=="1" goto OPTION1
if /i "%CHOICE%"=="2" goto OPTION2
if /i "%CHOICE%"=="3" goto OPTION3
if /i "%CHOICE%"=="4" goto OPTION4
if /i "%CHOICE%"=="5" goto OPTION5
if /i "%CHOICE%"=="6" goto OPTION6
if /i "%CHOICE%"=="7" goto OPTION7
if /i "%CHOICE%"=="8" goto OPTION8
if /i "%CHOICE%"=="9" goto OPTION9
if /i "%CHOICE%"=="10" goto OPTION10
if /i "%CHOICE%"=="11" goto OPTION11
if /i "%CHOICE%"=="12" goto OPTION12
if /i "%CHOICE%"=="13" goto OPTION13
if /i "%CHOICE%"=="m" goto MENU

echo  "%CHOICE%" is not a valid option.
pause
goto TWEAKS_MENU

:BOOT_MENU_OPTION_1
::Restart into the UEFI/BIOS settings
set "BOOT_OPT=1"
call :IS_ADMIN || goto BOOT_ASK_ADMIN
if /i "%firmware_type%"=="Legacy" echo ERROR: this PC uses an old BIOS. Press its setup key while it starts instead.
if /i "%firmware_type%"=="Legacy" goto BOOT_FAILED
call :COUNTDOWN "UEFI/BIOS" || goto BOOT_END
shutdown /r /fw /t 0 && goto quit
::Windows sometimes refuses the first attempt
timeout /t 2 /nobreak >nul
shutdown /r /fw /t 0 && goto quit
echo ERROR: Windows could not restart into UEFI/BIOS.
goto BOOT_FAILED

:BOOT_MENU_OPTION_2
::Restart into Advanced Startup Options (WinRE)
set "BOOT_OPT=2"
call :COUNTDOWN "Advanced Startup Options" || goto BOOT_END
shutdown /r /o /t 0 && goto quit
call :IS_ADMIN || goto BOOT_ASK_ADMIN
echo ERROR: could not open Advanced Startup. WinRE may be disabled.
echo To turn it on, run this as admin:  reagentc /enable
goto BOOT_FAILED

:BOOT_MENU_OPTION_3
::Restart into Safe Mode with networking and CMD
set "BOOT_OPT=3"
call :IS_ADMIN || goto BOOT_ASK_ADMIN
echo.
echo  The PC keeps starting in Safe Mode until you turn it off again.
echo  To get out, use option 4 of this menu, or type these in the CMD window:
echo     bcdedit /deletevalue {current} safeboot
echo     bcdedit /deletevalue {current} safebootalternateshell
echo     shutdown /r /t 0
echo  Sign in with your password. A PIN may not work in Safe Mode.
call :PS BITLOCKER
if errorlevel 1 echo  BITLOCKER IS ON. Have your recovery key ready, Windows may ask for it.
echo.
call :COUNTDOWN "Safe Mode" 30 || goto BOOT_END
bcdedit /set "{current}" safeboot network || goto SAFE_MODE_UNDO
bcdedit /set "{current}" safebootalternateshell yes || goto SAFE_MODE_UNDO
shutdown /r /t 0 && goto quit
:SAFE_MODE_UNDO
bcdedit /deletevalue "{current}" safeboot >nul 2>&1
bcdedit /deletevalue "{current}" safebootalternateshell >nul 2>&1
echo ERROR: could not start Safe Mode. The PC will start normally.
goto BOOT_FAILED

:BOOT_MENU_OPTION_4
::Turn Safe Mode off and restart
set "BOOT_OPT=4"
call :IS_ADMIN || goto BOOT_ASK_ADMIN
bcdedit /enum "{current}" | findstr /i /b /c:"safeboot " >nul
if errorlevel 1 echo Safe Mode is not turned on, so there is nothing to exit.
if errorlevel 1 goto BOOT_FAILED
call :COUNTDOWN "normal Windows" || goto BOOT_END
bcdedit /deletevalue "{current}" safeboot
if errorlevel 1 echo ERROR: could not turn Safe Mode off.
if errorlevel 1 goto BOOT_FAILED
bcdedit /deletevalue "{current}" safebootalternateshell >nul 2>&1
shutdown /r /t 0 && goto quit
echo Safe Mode is off, but Windows could not restart. Please restart the PC yourself.
goto BOOT_FAILED

:BOOT_FAILED
pause
:BOOT_END
::The admin window closes, the normal window goes back to the menu
if defined BOOT_ADMIN_WINDOW exit /b
goto BOOT_MENU

:BOOT_ASK_ADMIN
::Opens the chosen option again as admin
echo Windows will ask for admin permission...
powershell.exe -NoProfile -Command "try { Start-Process -FilePath $env:SS_FILE -ArgumentList '/boot','%BOOT_OPT%' -Verb RunAs -Wait -ErrorAction Stop } catch { 'ERROR: admin permission was not given.'; exit 1 }"
if errorlevel 1 pause
goto BOOT_MENU

:BOOT_ADMIN
color 1F
set "BOOT_ADMIN_WINDOW=1"
call :IS_ADMIN || exit /b 1
for %%N in (1 2 3 4) do if "%~2"=="%%N" goto BOOT_MENU_OPTION_%%N
exit /b 1

:IS_ADMIN
whoami /groups | findstr /c:"S-1-16-12288" >nul
exit /b %errorlevel%

:COUNTDOWN
::call :COUNTDOWN "where to" seconds. Fails if the user cancels.
set "WAIT=%~2"
if not defined WAIT set "WAIT=10"
echo Restarting into %~1 in %WAIT% seconds. Save your work.
choice /c RC /n /t %WAIT% /d R /m "Press R to restart now, or C to cancel. "
if errorlevel 2 exit /b 1
if errorlevel 1 exit /b 0
exit /b 1

:INSTALL_WINDOWS_OPTION1
::Install Windows 11 IoT LTSC. The links are in the LINKS table near the end of this file.
cls
echo  INSTALL WINDOWS 11 OR RESTORE A BACKUP (enter a number to open it):
echo.
call :HEADING "OPTION A: INSTALL WINDOWS 11"
echo.
echo   STEP A: Install Windows 11 IoT Enterprise LTSC(non evaluation, non subscription) to a USB stick using Rufus.
echo     1-Windows 11 IoT Enterprise LTSC
echo     2-Rufus(Check all boxes on Rufus for an automatic offline installation.)
echo.
echo   STEP B: Get a second USB stick and download Wi-Fi drivers and Super Script to it.
echo     3-Lenovo drivers
echo     4-ASUS drivers
echo     5-Super Script
echo.
echo.
call :HEADING "OPTION B: RESTORE A BACKUP"
echo.
echo     6-Backup and restore guide
echo.
call :MENU_LINE
echo.
set "CHOICE="
set /p CHOICE=">"
if /i "%CHOICE%"=="6" goto BACKUP_GUIDE
if /i "%CHOICE%"=="B" goto BACKUP_GUIDE
if /i "%CHOICE%"=="M" goto MENU
call :OPEN_LINK "W%CHOICE%" && goto INSTALL_WINDOWS_OPTION1
echo  "%CHOICE%" is not a valid option.
pause
goto INSTALL_WINDOWS_OPTION1

:BACKUP_GUIDE
::Back up or restore the whole SSD
cls
call :HEADING "BACKUP(entire SSD)"
echo.
echo    -Boot into Hiren's Boot USB(enter 1 to open the download page)
echo    -Launch AOMEI Backupper
echo    -Backup
echo    -Disk Backup
echo    -Choose source and destination
echo    -Start backup
echo.
call :HEADING "RESTORE(entire SSD)"
echo.
echo    -Boot into Hiren's Boot USB
echo    -Launch AOMEI Backupper ^> Restore
echo    -Select image file(This PC ^> Backups)
echo    -Select "Restore the entire disk"
echo    -Click the drive below to highlight it ^> Next
echo    -Select destination(your PC's SSD) ^> Next ^> Start Restore
echo.
echo  %BAR% DOWNLOAD                                     %OFF%
echo    1-Hiren's Boot USB
echo.
call :MENU_LINE
echo.
set "CHOICE="
set /p CHOICE=">"
if /i "%CHOICE%"=="M" goto MENU
call :OPEN_LINK "K%CHOICE%" && goto BACKUP_GUIDE
echo  "%CHOICE%" is not a valid option.
pause
goto BACKUP_GUIDE

:INSTALL_WINDOWS_OPTION2
::Download Install AtlasOS
start "" "https://atlasos.net/"
goto INSTALL_WINDOWS_MENU

:INSTALL_WINDOWS_OPTION3
::Activate Windows
powershell.exe -Command "irm https://get.activated.win | iex"
goto INSTALL_WINDOWS_MENU

:OPTION1
::Disable Windows sleep and auto-lock
set "FAILED="
::Disable screen timeout
powercfg -change -monitor-timeout-ac 0 || set "FAILED=1"
powercfg -change -monitor-timeout-dc 0 || set "FAILED=1"
::Disable standby
powercfg -change -standby-timeout-ac 0 || set "FAILED=1"
powercfg -change -standby-timeout-dc 0 || set "FAILED=1"
::Do nothing when you close the lid
powercfg /setACvalueIndex scheme_current sub_buttons lidAction 0
powercfg /setDCvalueIndex scheme_current sub_buttons lidAction 0
::Shut down when you push you the power button
powercfg /setDCvalueIndex scheme_current sub_buttons PBUTTONACTION 3
powercfg /setACvalueIndex scheme_current sub_buttons PBUTTONACTION 3
::Re-activate current scheme to make settings take effect immediately
powercfg /SETACTIVE SCHEME_CURRENT || set "FAILED=1"
::3D Text screensaver after 10 minutes, without asking for a password on resume
call :REG "HKCU\Control Panel\Desktop" SCRNSAVE.EXE REG_SZ "%SystemRoot%\system32\ssText3d.scr"
call :PS SCREENSAVER || set "FAILED=1"
echo.
if not defined FAILED echo -Disabled standby(sleep)
if not defined FAILED echo -Disabled screen timeout
if not defined FAILED echo -Closing the lid now does nothing, even on battery
if not defined FAILED echo -Power button now shuts down the PC
if not defined FAILED echo -Screensaver no longer locks the PC
goto TWEAK_RESULT

:OPTION2
::Enable power saver when unplugged
set "FAILED="
powercfg /setdcvalueindex SCHEME_CURRENT SUB_ENERGYSAVER ESBATTTHRESHOLD 100 || set "FAILED=1"
::Re-activate current scheme to make settings take effect immediately
powercfg /SETACTIVE SCHEME_CURRENT || set "FAILED=1"
if not defined FAILED echo -Energy Saver turns on whenever the PC is unplugged
goto TWEAK_RESULT

:OPTION3
::Disable visual effects
set "FAILED="
call :REG "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" EnableTransparency REG_DWORD 0
call :PS EFFECTS || set "FAILED=1"
if not defined FAILED echo -Animations and transparency are off
goto TWEAK_RESULT

:OPTION4
::Enable dark mode
set "FAILED="
call :REG "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" AppsUseLightTheme REG_DWORD 0
call :REG "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" SystemUsesLightTheme REG_DWORD 0
call :PS REFRESH_THEME
if not defined FAILED echo -Dark mode is on
goto TWEAK_RESULT

:OPTION5
::Set scale, resolution and refresh rate
set "FAILED="
call :PS DISPLAY || set "FAILED=1"
goto TWEAK_RESULT

:OPTION6
::Disable startup apps
start "" "ms-settings:startupapps"
goto TWEAKS_MENU

:OPTION7
::Set time zone. Automatic mode is kept if it is on, because turning it on needs admin.
set "FAILED="
reg query "HKLM\SYSTEM\CurrentControlSet\Services\tzautoupdate" /v Start 2>nul | findstr /c:"0x3" >nul
if errorlevel 1 (
    tzutil /s "%TIMEZONE%" || set "FAILED=1"
) else (
    echo -Windows already sets the time zone automatically
)
for /f "delims=" %%T in ('tzutil /g') do echo -Time zone: %%T
goto TWEAK_RESULT

:OPTION8
::Clean up temporary files and caches of this account
set "FAILED="
echo Cleaning up...
call :PS CLEANUP || set "FAILED=1"
goto TWEAK_RESULT

:OPTION9
::Cleanup Start menu
set "FAILED="
set "ADV=HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"
::Recently added and most used apps
call :REG "HKCU\Software\Microsoft\Windows\CurrentVersion\Start" ShowRecentList REG_DWORD 0
call :REG "HKCU\Software\Microsoft\Windows\CurrentVersion\Start" ShowFrequentList REG_DWORD 0
::Recommended files, tips and account notifications
call :REG "%ADV%" Start_TrackDocs REG_DWORD 0
call :REG "%ADV%" Start_IrisRecommendations REG_DWORD 0
call :REG "%ADV%" Start_AccountNotifications REG_DWORD 0
::Layout: more pins
call :REG "%ADV%" Start_Layout REG_DWORD 1
::Windows reopens the Start menu process by itself
taskkill /f /im StartMenuExperienceHost.exe >nul 2>&1
if not defined FAILED echo -Start menu cleaned up
goto TWEAK_RESULT

:OPTION10
::Disable search history
set "FAILED="
call :REG "HKCU\Software\Microsoft\Windows\CurrentVersion\SearchSettings" IsDeviceSearchHistoryEnabled REG_DWORD 0
if not defined FAILED echo -Search history on this device is off
goto TWEAK_RESULT

:OPTION11
::File Explorer options
set "FAILED="
set "EXP=HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer"
::Open File Explorer to: 1=This PC, 2=Home
call :REG "%EXP%\Advanced" LaunchTo REG_DWORD 1
::Hide frequently used folders and files from Office.com
call :REG "%EXP%" ShowFrequent REG_DWORD 0
call :REG "%EXP%" ShowCloudFilesInQuickAccess REG_DWORD 0
if not defined FAILED echo -File Explorer options set. Open a new window to see them.
goto TWEAK_RESULT

:OPTION12
::Restore Windows 10 style context menu
set "FAILED="
reg add "HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32" /f /ve >nul || set "FAILED=1"
call :RESTART_EXPLORER
if not defined FAILED echo -Windows 10 style context menu restored
goto TWEAK_RESULT

:OPTION13
set "FAILED="
set "ADV=HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"
:: Remove "Task view" from the taskbar
call :REG "%ADV%" ShowTaskViewButton REG_DWORD 0
:: Remove the search bar from the taskbar
call :REG "HKCU\Software\Microsoft\Windows\CurrentVersion\Search" SearchBoxTaskbarMode REG_DWORD 0
:: Add "End Task" to the taskbar
call :REG "%ADV%\TaskbarDeveloperSettings" TaskbarEndTask REG_DWORD 1
:: Show battery percentage
call :REG "%ADV%" ShowPowerPercent REG_DWORD 1
:: Remove all taskbar pins
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Taskband" /f >nul 2>&1
:: Center the Start button
call :REG "%ADV%" TaskbarAl REG_DWORD 1
:: Restart Explorer once to apply the changes
call :RESTART_EXPLORER
if not defined FAILED echo -Taskbar cleaned up and centered
goto TWEAK_RESULT

:OPTIONALL
::Run every tweak except 6, then open the startup apps page
::13 has to stay last, because it restarts Explorer for all of them
set "RUN_ALL=1"
set "ALL_FAILED="
set "ALL_QUEUE=1 2 3 4 5 7 8 9 10 11 12 13"
:ALL_NEXT
if not defined ALL_QUEUE goto ALL_DONE
for /f "tokens=1*" %%A in ("%ALL_QUEUE%") do (
    set "ALL_NOW=%%A"
    set "ALL_QUEUE=%%B"
)
echo.
echo  %BAR% TWEAK %ALL_NOW% %OFF%
goto OPTION%ALL_NOW%
:ALL_DONE
echo.
if defined ALL_FAILED echo  FINISHED, but these tweaks had a problem:%ALL_FAILED%. See above.
if not defined ALL_FAILED echo  ALL TWEAKS DONE.
echo  Now choose your startup apps in the window that opens.
call :PS STARTUP_PAGE || echo  It did not open. Choose option 6 in the menu to open it.
pause
goto TWEAKS_MENU

:TWEAK_RESULT
if defined RUN_ALL (
    if defined FAILED set "ALL_FAILED=%ALL_FAILED% %ALL_NOW%"
    goto ALL_NEXT
)
echo.
if defined FAILED (
    echo  SOMETHING WENT WRONG. Not everything was applied, see above.
    pause
) else (
    echo  DONE.
    timeout /t 4
)
goto TWEAKS_MENU

::==================== HELPERS ====================

:REG
::call :REG "key" name type data
reg add "%~1" /v "%~2" /t %3 /d "%~4" /f >nul
if errorlevel 1 (
    echo ERROR: could not set %~2
    set "FAILED=1"
)
exit /b

:HEADING
::Double size text, white on black. #3 draws the top half and #4 the bottom half.
::97;44 at the end goes back to white on blue (color 1F).
echo %ESC%#3%ESC%[40;97m %~1 %ESC%[97;44m
echo %ESC%#4%ESC%[40;97m %~1 %ESC%[97;44m
exit /b

:MENU_LINE
::Normal size M-Main Menu, centered in a 120 column window
echo                                                       M-Main Menu
exit /b

:OPEN_LINK
::call :OPEN_LINK A1   Opens a link from the LINKS table. Fails if there is no such link.
set "URL="
for /f "tokens=2*" %%A in ('findstr /b /l /c:"#LINK %~1 " "%SS_FILE%"') do set "URL=%%B"
if not defined URL exit /b 1
start "" "%URL%"
exit /b 0

:RESTART_EXPLORER
::When running all tweaks, restart it only once
if defined RUN_ALL if not "%ALL_NOW%"=="13" exit /b
taskkill /f /im explorer.exe >nul 2>&1
timeout /t 1 /nobreak >nul
::Windows often reopens it by itself, a second start would open an extra window
tasklist /fi "imagename eq explorer.exe" | find /i "explorer.exe" >nul || start "" explorer.exe
exit /b

:PS
::Runs one of the PowerShell blocks at the bottom of this file
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "$t=[IO.File]::ReadAllText($env:SS_FILE); $m=[regex]::Match($t,'(?s)#BEGIN %~1\r?\n(.*?)#END %~1'); if(-not $m.Success){'Missing block %~1'; exit 99}; & ([scriptblock]::Create($m.Groups[1].Value))"
exit /b %errorlevel%

:UPDATE
::Open the official GitHub page
start "" "https://github.com/NBL4BS/Super-Script"
goto quit

:APPS_MENU
::Apps and drivers. The links are in the LINKS table near the end of this file.
cls
call :HEADING "APPS AND DRIVERS"
echo.
echo  %BAR% GPU DRIVERS                                    %OFF%%ESC%[52G%BAR% BROWSERS                      %OFF%%ESC%[85G%BAR% UTILITIES                      %OFF%
echo    1-NVIDIA App%ESC%[52G  10-Brave%ESC%[85G  23-Bulk Crap Uninstaller
echo    2-AMD Adrenalin%ESC%[52G  11-Firefox%ESC%[85G  24-Twinkle Tray
echo    3-AMD interface(Microsoft Store)%ESC%[52G  12-Chrome%ESC%[85G  25-VLC
echo  %ESC%[85G  26-Controller Companion
echo  %BAR% AUTO DRIVER INSTALLER                          %OFF%%ESC%[52G%BAR% ARCHIVE                       %OFF%%ESC%[85G  27-CyLog FillDisk
echo    4-Lenovo%ESC%[52G  13-WinRAR%ESC%[85G  28-Recuva(file recovery)
echo    5-ASUS%ESC%[52G  14-7-Zip
echo  %ESC%[52G  15-WinCDEmu%ESC%[85G%BAR% PRODUCTIVITY                   %OFF%
echo  %BAR% OVERLAY                                        %OFF%%ESC%[85G  29-Adobe Reader
echo    Steam^>Settings^>In Game^>%ESC%[52G%BAR% VPN                           %OFF%%ESC%[85G  30-.RTF File Editor(UltraPad)
echo    Show performance monitor, OR%ESC%[52G  16-Proton%ESC%[85G  31-WhatsApp
echo    6-Fraps(FPS overlay app for ARM64)%ESC%[85G  32-Paint.NET
echo    7-VC++2010(for MSVCR100.dll and MSVCP100.dll)%ESC%[52G%BAR% GAMING                        %OFF%
echo  %ESC%[52G  17-Steam%ESC%[85G%BAR% DOWNLOAD MANAGERS              %OFF%
echo  %BAR% HANDHELDS                                      %OFF%%ESC%[52G  18-Epic Games Launcher%ESC%[85G  33-IDM
echo    8-Handheld Companion(for any make)%ESC%[52G  19-Battle.net%ESC%[85G  34-FDM
echo  %ESC%[52G  20-Ubisoft Connect(Uplay)%ESC%[85G  35-qBittorrent
echo  %BAR% EMULATION                                      %OFF%%ESC%[52G  21-EA app(Origin)
echo    9-PCSX2%ESC%[52G  22-Discord
echo.
call :MENU_LINE
echo.
set "CHOICE="
set /p CHOICE=">"
if /i "%CHOICE%"=="M" goto MENU
call :OPEN_LINK "A%CHOICE%" && goto APPS_MENU
echo  "%CHOICE%" is not a valid option.
pause
goto APPS_MENU

:GAME_NINJA
::Game Ninja
cls
call :HEADING "GAME NINJA"
echo  Type the name of a game to download it.
echo.
call :MENU_LINE
echo.
set "search_string="
set /p search_string=">"
if /i "%search_string%"=="M" goto MENU
if not defined search_string goto GAME_NINJA
echo Searching for %search_string%..
set search_string=%search_string: =+%
start "" "https://iplocation.com/"
TIMEOUT /T 3
start "" "https://fitgirl-repacks.site/?s=%search_string%"
start "" "https://www.skidrowreloaded.com/?s=%search_string%"
start "" "https://igg-games.com/?s=%search_string%"
start "" "https://www.ovagames.com/?s=%search_string%"
start "" "https://steamunlocked.net/?s=%search_string%"
start "" "https://dodi-repacks.site/?s=%search_string%"
goto MENU

:quit
endlocal
exit /b

==================== LINKS ====================
Batch never reaches this part. To change a link, edit it here and keep the number.
A = Apps and drivers, W = Install Windows 11, K = Backup guide

#LINK A1 https://www.nvidia.com/en-eu/software/nvidia-app/
#LINK A2 https://www.amd.com/en/products/software/adrenalin.html
#LINK A3 https://apps.microsoft.com/detail/9nz1bjqn6bhl?hl=en-us&gl=CA&ocid=pdpshare
#LINK A4 https://pcsupport.lenovo.com/us/en
#LINK A5 https://www.asus.com/ca-en/support/download-center/
#LINK A6 https://fraps.com/download.php
#LINK A7 https://www.microsoft.com/en-us/download/details.aspx?id=26999
#LINK A8 https://github.com/Valkirie/HandheldCompanion?tab=readme-ov-file
#LINK A9 https://pcsx2.net/
#LINK A10 https://brave.com/download/
#LINK A11 https://www.firefox.com/en-CA/
#LINK A12 https://www.google.com/intl/en_ca/chrome/
#LINK A13 https://www.win-rar.com/download.html?&L=0
#LINK A14 https://7-zip.org/download.html
#LINK A15 https://wincdemu.sysprogs.org/download/
#LINK A16 https://protonvpn.com/download
#LINK A17 https://store.steampowered.com/about/download
#LINK A18 https://www.epicgames.com/site/en-US/home
#LINK A19 https://download.battle.net/en-us/?platform=windows
#LINK A20 https://www.ubisoft.com/en-us/ubisoft-connect/download
#LINK A21 https://www.ea.com/ea-app#downloads
#LINK A22 https://discord.com/
#LINK A23 https://github.com/Klocman/Bulk-Crap-Uninstaller/releases
#LINK A24 https://twinkletray.com/
#LINK A25 https://www.videolan.org/vlc/
#LINK A26 https://drive.google.com/file/d/1GEpePA081kAHPpmRVH-TqA6VZQ2yzP95/view?usp=drive_link
#LINK A27 https://www.cylog.org/utilities/filldisk.jsp
#LINK A28 https://www.ccleaner.com/recuva/download
#LINK A29 https://get.adobe.com/reader/
#LINK A30 https://github.com/lixkote/ultrapad
#LINK A31 https://www.whatsapp.com/download
#LINK A32 https://www.dotpdn.com/downloads/pdn.html
#LINK A33 https://www.internetdownloadmanager.com/download.html
#LINK A34 https://www.freedownloadmanager.org/download.htm
#LINK A35 https://www.qbittorrent.org/download

#LINK W1 https://massgrave.dev/windows_ltsc_links
#LINK W2 https://rufus.ie/en/
#LINK W3 https://pcsupport.lenovo.com/us/en
#LINK W4 https://www.asus.com/ca-en/support/download-center/
#LINK W5 https://drive.google.com/drive/folders/1j7IAmIxmfZQL5Sa5FDp0Dh4wTP2qc1h9?usp=drive_link

#LINK K1 https://www.hirensbootcd.org/download/

==================== POWERSHELL BLOCKS ====================
Batch never reaches this part. The :PS helper reads it.

#BEGIN BITLOCKER
# Exit code 1 = the Windows drive is protected by BitLocker
$state = (New-Object -ComObject Shell.Application).NameSpace("$env:SystemDrive\").Self.ExtendedProperty('System.Volume.BitLockerProtection')
if ($state -eq 1 -or $state -eq 3) { exit 1 }
exit 0
#END BITLOCKER

#BEGIN SCREENSAVER
Add-Type -Namespace SS -Name Spi -MemberDefinition '[DllImport("user32.dll")] public static extern bool SystemParametersInfo(uint action, uint param, IntPtr value, uint flags);'
$ok = [SS.Spi]::SystemParametersInfo(0x11, 1, [IntPtr]::Zero, 1)            # screensaver on
$ok = [SS.Spi]::SystemParametersInfo(0x0F, 600, [IntPtr]::Zero, 1) -and $ok  # after 600 seconds
$ok = [SS.Spi]::SystemParametersInfo(0x77, 0, [IntPtr]::Zero, 3) -and $ok    # no password on resume
if (-not $ok) { 'ERROR: could not change the screensaver settings.'; exit 1 }
exit 0
#END SCREENSAVER

#BEGIN EFFECTS
# Same changes as turning off "Animation effects" in Settings
Add-Type -Namespace SS -Name Spi -MemberDefinition '[DllImport("user32.dll")] public static extern bool SystemParametersInfo(uint action, uint param, IntPtr value, uint flags); [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern IntPtr SendMessageTimeout(IntPtr hwnd, uint msg, IntPtr w, string l, uint flags, uint timeout, out IntPtr result);'
$ok = $true
# menus, combo boxes, list scrolling, selection fade, tooltips, controls inside windows
foreach ($action in 0x1003, 0x1005, 0x1007, 0x1015, 0x1017, 0x1043) {
    $ok = [SS.Spi]::SystemParametersInfo($action, 0, [IntPtr]::Zero, 1) -and $ok   # 1 = save
}
# minimize and maximize animation
$info = [Runtime.InteropServices.Marshal]::AllocHGlobal(8)
[Runtime.InteropServices.Marshal]::WriteInt32($info, 0, 8)
[Runtime.InteropServices.Marshal]::WriteInt32($info, 4, 0)
$ok = [SS.Spi]::SystemParametersInfo(0x49, 8, $info, 1) -and $ok
[Runtime.InteropServices.Marshal]::FreeHGlobal($info)
# tell open windows once, for the animations and the transparency
$r = [IntPtr]::Zero
foreach ($area in 'WindowMetrics', 'ImmersiveColorSet') {
    [void][SS.Spi]::SendMessageTimeout([IntPtr]0xffff, 0x1A, [IntPtr]::Zero, $area, 2, 200, [ref]$r)
}
if (-not $ok) { 'ERROR: could not turn off all animations.'; exit 1 }
exit 0
#END EFFECTS

#BEGIN REFRESH_THEME
# Tells open windows that the colors changed
Add-Type -Namespace SS -Name Msg -MemberDefinition '[DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern IntPtr SendMessageTimeout(IntPtr hwnd, uint msg, IntPtr w, string l, uint flags, uint timeout, out IntPtr result);'
$r = [IntPtr]::Zero
[void][SS.Msg]::SendMessageTimeout([IntPtr]0xffff, 0x1A, [IntPtr]::Zero, 'ImmersiveColorSet', 2, 200, [ref]$r)
exit 0
#END REFRESH_THEME

#BEGIN STARTUP_PAGE
# Opens the startup apps page and checks that it is really on screen.
# Windows ignores the request while Explorer is still restarting, so wait for the taskbar and retry.
Add-Type -Namespace SS -Name Win -MemberDefinition @"
[DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern IntPtr FindWindowExW(IntPtr parent, IntPtr after, string cls, string title);
[DllImport("user32.dll")] public static extern uint GetWindowThreadProcessId(IntPtr hwnd, out uint pid);
[DllImport("user32.dll")] public static extern bool IsIconic(IntPtr hwnd);
[DllImport("dwmapi.dll")] public static extern int DwmGetWindowAttribute(IntPtr hwnd, int attribute, out int value, int size);
"@
$none = [NullString]::Value
function Test-SettingsVisible {
    $ids = @(Get-Process SystemSettings -ErrorAction SilentlyContinue | ForEach-Object { $_.Id })
    $frame = [IntPtr]::Zero
    while ($ids.Count -and ($frame = [SS.Win]::FindWindowExW([IntPtr]::Zero, $frame, 'ApplicationFrameWindow', $none)) -ne [IntPtr]::Zero) {
        $core = [SS.Win]::FindWindowExW($frame, [IntPtr]::Zero, 'Windows.UI.Core.CoreWindow', $none)
        [uint32]$owner = 0; [void][SS.Win]::GetWindowThreadProcessId($core, [ref]$owner)
        $hidden = 0; [void][SS.Win]::DwmGetWindowAttribute($frame, 14, [ref]$hidden, 4)
        if ($ids -contains $owner -and -not $hidden -and -not [SS.Win]::IsIconic($frame)) { return $true }
    }
    $false
}
$end = (Get-Date).AddSeconds(20)
while ((Get-Date) -lt $end -and [SS.Win]::FindWindowExW([IntPtr]::Zero, [IntPtr]::Zero, 'Shell_TrayWnd', $none) -eq [IntPtr]::Zero) { Start-Sleep -Milliseconds 250 }
Start-Sleep -Seconds 2
foreach ($try in 1..4) {
    try { Start-Process 'ms-settings:startupapps' -ErrorAction Stop } catch { }
    foreach ($i in 1..8) {
        Start-Sleep -Milliseconds 500
        if (Test-SettingsVisible) { exit 0 }
    }
}
exit 1
#END STARTUP_PAGE

#BEGIN DISPLAY
# For every screen: native resolution, refresh rate from the REFRESH setting, recommended scale.
# Set SS_DRY=1 to only show what would change.
$ErrorActionPreference = 'Stop'
Add-Type -Namespace SS -Name Disp -MemberDefinition @'
[DllImport("user32.dll")] public static extern int GetDisplayConfigBufferSizes(uint flags, out uint paths, out uint modes);
[DllImport("user32.dll")] public static extern int QueryDisplayConfig(uint flags, ref uint paths, byte[] pathArray, ref uint modes, byte[] modeArray, IntPtr topology);
[DllImport("user32.dll")] public static extern int DisplayConfigGetDeviceInfo(byte[] packet);
[DllImport("user32.dll")] public static extern int DisplayConfigSetDeviceInfo(byte[] packet);
[DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern bool EnumDisplaySettingsW(string device, int mode, byte[] devmode);
[DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern int ChangeDisplaySettingsExW(string device, byte[] devmode, IntPtr hwnd, uint flags, IntPtr param);
'@
function Set-Int($buf, $at, $value) { [BitConverter]::GetBytes([int]$value).CopyTo($buf, $at) }
function Get-Int($buf, $at) { [BitConverter]::ToInt32($buf, $at) }
function New-Packet($type, $size, $adapter, $id) {
    $p = New-Object byte[] $size
    Set-Int $p 0 $type; Set-Int $p 4 $size
    $adapter.CopyTo($p, 8); Set-Int $p 16 $id
    , $p
}
function New-DevMode { $d = New-Object byte[] 220; $d[68] = 220; , $d }
function Set-Scale($s, $value) {
    $p = New-Packet -4 24 $s.Adapter $s.SourceId
    Set-Int $p 20 $value
    [SS.Disp]::DisplayConfigSetDeviceInfo($p)
}
function Get-Scale($s) {
    $p = New-Packet -3 32 $s.Adapter $s.SourceId
    if ([SS.Disp]::DisplayConfigGetDeviceInfo($p) -eq 0) { Get-Int $p 24 }   # 0 = recommended
}

try {
    [uint32]$np = 0; [uint32]$nm = 0
    if ([SS.Disp]::GetDisplayConfigBufferSizes(2, [ref]$np, [ref]$nm) -ne 0) { throw 'could not read the display setup.' }
    $paths = New-Object byte[] (72 * $np); $modes = New-Object byte[] (64 * $nm)
    if ([SS.Disp]::QueryDisplayConfig(2, [ref]$np, $paths, [ref]$nm, $modes, [IntPtr]::Zero) -ne 0) { throw 'could not read the display setup.' }

    $screens = @(for ($i = 0; $i -lt $np; $i++) {
        $o = 72 * $i
        $s = @{ Adapter = [byte[]]$paths[$o..($o + 7)]; SourceId = Get-Int $paths ($o + 8) }
        $name = New-Packet 1 84 $s.Adapter $s.SourceId
        if ([SS.Disp]::DisplayConfigGetDeviceInfo($name) -ne 0) { continue }
        $s.Name = [Text.Encoding]::Unicode.GetString($name, 20, 64).Split([char]0)[0]

        $s.Old = New-DevMode
        if (-not [SS.Disp]::EnumDisplaySettingsW($s.Name, -1, $s.Old)) { continue }
        $w = Get-Int $s.Old 172; $h = Get-Int $s.Old 176; $hz = Get-Int $s.Old 184

        $pref = New-Packet 3 80 ([byte[]]$paths[($o + 20)..($o + 27)]) (Get-Int $paths ($o + 28))
        if ([SS.Disp]::DisplayConfigGetDeviceInfo($pref) -eq 0) {
            $pw = Get-Int $pref 20; $ph = Get-Int $pref 24
            if ((Get-Int $s.Old 84) % 2) { $pw, $ph = $ph, $pw }   # rotated screen
        } else { $pw = $w; $ph = $h }

        $limit = if ($env:REFRESH -match '^\d+$') { [int]$env:REFRESH } else { [int]::MaxValue }
        $best = 0
        $dm = New-DevMode
        for ($m = 0; [SS.Disp]::EnumDisplaySettingsW($s.Name, $m, $dm); $m++) {
            $f = Get-Int $dm 184
            $interlaced = (Get-Int $dm 180) -band 2
            if ((Get-Int $dm 172) -eq $pw -and (Get-Int $dm 176) -eq $ph -and -not $interlaced -and $f -le $limit -and $f -gt $best) { $best = $f }
        }
        if (-not $best) { $pw = $w; $ph = $h; $best = $hz }   # nothing matched: leave the mode alone

        $s.New = [byte[]]$s.Old.Clone()
        Set-Int $s.New 72 0x580000   # width, height, frequency
        Set-Int $s.New 172 $pw; Set-Int $s.New 176 $ph; Set-Int $s.New 184 $best
        $s.ModeChange = ($pw -ne $w -or $ph -ne $h -or $best -ne $hz)
        $s.OldScale = Get-Scale $s
        $s.Text = "$($s.Name): ${w}x${h} ${hz}Hz -> ${pw}x${ph} ${best}Hz"
        $s
    })
    if (-not $screens.Count) { throw 'no screens found.' }

    $failed = $false; $changed = $false
    foreach ($s in $screens) {
        "-$($s.Text)"
        if ($env:SS_DRY) {
            "   test result: $([SS.Disp]::ChangeDisplaySettingsExW($s.Name, $s.New, [IntPtr]::Zero, 2, [IntPtr]::Zero)) (0 = supported), scale steps from recommended: $($s.OldScale)"
            continue
        }
        if ($s.ModeChange) {
            if ([SS.Disp]::ChangeDisplaySettingsExW($s.Name, $s.New, [IntPtr]::Zero, 2, [IntPtr]::Zero) -eq 0 -and
                [SS.Disp]::ChangeDisplaySettingsExW($s.Name, $s.New, [IntPtr]::Zero, 1, [IntPtr]::Zero) -eq 0) { $changed = $true }
            else { "   ERROR: the screen refused this mode."; $failed = $true }
        }
        $scale = Get-Scale $s
        if ($null -eq $scale) { '   ERROR: could not read the scale.'; $failed = $true }
        elseif ($scale -ne 0) {
            if ((Set-Scale $s 0) -eq 0) { $changed = $true; '   scale set to recommended' }
            else { '   ERROR: could not change the scale.'; $failed = $true }
        }
    }

    if ($changed) {
        'Keeping these settings. Press R within 10 seconds to undo.'
        $end = (Get-Date).AddSeconds(10); $undo = $false
        while ((Get-Date) -lt $end -and -not $undo) {
            if ([Console]::KeyAvailable) { $undo = [Console]::ReadKey($true).Key -eq 'R' }
            Start-Sleep -Milliseconds 100
        }
        if ($undo) {
            foreach ($s in $screens) {
                if ($s.ModeChange) { [void][SS.Disp]::ChangeDisplaySettingsExW($s.Name, $s.Old, [IntPtr]::Zero, 1, [IntPtr]::Zero) }
                if ($null -ne $s.OldScale) { [void](Set-Scale $s $s.OldScale) }
            }
            '-Put back the old display settings'
        }
    } elseif (-not $failed -and -not $env:SS_DRY) { '-Already set, nothing to change' }
    if ($failed) { exit 1 }
    exit 0
} catch { "ERROR: $_"; exit 1 }
#END DISPLAY

#BEGIN CLEANUP
# Only this account's temporary files and caches. Files in use are skipped and links are never followed.
$local = [Environment]::GetFolderPath('LocalApplicationData')
if (-not $local) { 'ERROR: could not find the AppData folder.'; exit 1 }
$script:freed = 0
function Clear-Old($folder, $days, $filter = '*') {
    $limit = (Get-Date).AddDays(-$days)
    foreach ($i in @(Get-ChildItem -LiteralPath $folder -Force -ErrorAction SilentlyContinue)) {
        if ($i.Attributes -band [IO.FileAttributes]::ReparsePoint) { continue }
        if ($i.PSIsContainer) {
            if ($filter -ne '*') { continue }
            $old = $i.LastWriteTime -lt $limit
            Clear-Old $i.FullName $days
            # Delete() without "recursive" only removes empty folders
            if ($old) { try { $i.Delete() } catch { } }
        } elseif ($i.Name -like $filter -and $i.LastWriteTime -lt $limit -and $i.CreationTime -lt $limit) {
            $size = $i.Length
            try { $i.Delete(); $script:freed += $size } catch { }
        }
    }
}
Clear-Old "$local\Temp" 7                                          # temporary files older than a week
Clear-Old "$local\CrashDumps" 0                                    # app crash dumps
Clear-Old "$local\Microsoft\Windows\WER\ReportArchive" 0           # error reports
Clear-Old "$local\Microsoft\Windows\WER\ReportQueue" 0
Clear-Old "$local\Microsoft\Windows\INetCache\IE" 0                # old internet cache
Clear-Old "$local\D3DSCache" 0                                     # DirectX shader cache
Clear-Old "$local\Microsoft\Windows\Explorer" 0 'thumbcache_*.db'  # thumbnails
'-Freed about {0:N0} MB' -f ($script:freed / 1MB)
exit 0
#END CLEANUP
