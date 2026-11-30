@echo off
setlocal EnableExtensions EnableDelayedExpansion
title OPTIMIZER v2.0
mode con: cols=86 lines=34
color 0B

:: ============================================================
::                    OPTIMIZER v2.0
::          RAM | CPU PRO | GAMING | CLEANUP | LOOP
:: ============================================================

set "VERSION=v2.0"
set "RAMMAP=%~dp0NOT_DELETE\RAMMap64.exe"
set "LOGFILE=%~dp0optimizer.log"

:: ============================================================
:: ADMIN CHECK
:: ============================================================

net session >nul 2>&1
if %errorlevel% neq 0 (
    cls
    echo.
    echo  ==============================================================================
    echo                         OPTIMIZER v2.0
    echo  ==============================================================================
    echo.
    echo       [!] Administrator permissions are required.
    echo       [!] Requesting Administrator access...
    echo.
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

:: ============================================================
:: MAIN MENU
:: ============================================================

:MENU
cls
call :HEADER

echo.
echo       SYSTEM STATUS
echo  ------------------------------------------------------------------------------

call :SYSTEM_INFO

echo.
echo  ------------------------------------------------------------------------------
echo.
echo       [1]  One-Click Optimization
echo       [2]  RAM Optimization
echo       [3]  CPU Optimizer PRO
echo       [4]  Gaming Mode
echo       [5]  Clean TEMP
echo       [6]  Flush DNS
echo       [7]  System Information
echo       [8]  Restore Settings
echo       [9]  Experimental
echo       [0]  Exit
echo.
echo  ------------------------------------------------------------------------------

set "choice="
set /p "choice=       Select option: "

if "%choice%"=="1" goto FULL
if "%choice%"=="2" goto RAM
if "%choice%"=="3" goto CPU
if "%choice%"=="4" goto GAMING
if "%choice%"=="5" goto TEMP
if "%choice%"=="6" goto DNS
if "%choice%"=="7" goto INFO
if "%choice%"=="8" goto RESTORE
if "%choice%"=="9" goto EXPERIMENTAL
if "%choice%"=="0" goto EXIT

echo.
echo       [!] Invalid option.
timeout /t 2 /nobreak >nul
goto MENU


:: ============================================================
:: HEADER
:: ============================================================

:HEADER
echo.
echo  ==============================================================================
echo.
echo                         OPTIMIZER %VERSION%
echo                RAM ^| CPU PRO ^| GAMING ^| CLEANUP ^| LOOP
echo.
echo  ==============================================================================
exit /b


:: ============================================================
:: SYSTEM INFO
:: ============================================================

:SYSTEM_INFO

powershell -NoProfile -Command ^
 "$os=Get-CimInstance Win32_OperatingSystem; $cpu=Get-CimInstance Win32_Processor | Select-Object -First 1; $total=$os.TotalVisibleMemorySize/1MB; $free=$os.FreePhysicalMemory/1MB; $used=$total-$free; $ram=[math]::Round(($used/$total)*100); $load=[math]::Round($cpu.LoadPercentage); Write-Host ('       CPU Usage : {0}%%' -f $load); Write-Host ('       RAM Usage : {0:N1} GB / {1:N1} GB ({2}%%)' -f $used,$total,$ram)"

exit /b


:: ============================================================
:: ONE CLICK
:: ============================================================

:FULL

cls
call :HEADER

echo.
echo       ONE-CLICK OPTIMIZATION
echo  ------------------------------------------------------------------------------
echo.

echo       [1/5] Cleaning TEMP...
call :CLEAN_TEMP_INTERNAL

echo       [2/5] Flushing DNS...
ipconfig /flushdns >nul 2>&1

echo       [3/5] Enabling High Performance...
powercfg /setactive SCHEME_MIN >nul 2>&1

echo       [4/5] Optimizing RAM...
call :RAM_INTERNAL

echo       [5/5] Optimizing CPU...
call :CPU_INTERNAL

echo.
echo  ------------------------------------------------------------------------------
echo.
echo       [✓] FULL OPTIMIZATION COMPLETE!
echo.
echo  ------------------------------------------------------------------------------

pause
goto MENU


:: ============================================================
:: RAM OPTIMIZATION
:: ============================================================

:RAM

cls
call :HEADER

echo.
echo       RAM OPTIMIZATION
echo  ------------------------------------------------------------------------------
echo.

echo       RAM BEFORE:
call :SHOW_RAM

echo.
echo       Cleaning process working sets...

powershell -NoProfile -Command ^
 "Get-Process | ForEach-Object { try { $_.MinWorkingSet = $_.MinWorkingSet } catch {} }" >nul 2>&1

if exist "%RAMMAP%" (

    echo       Running RAMMap...

    "%RAMMAP%" -Et -Es -Em -Ew >nul 2>&1

    echo       [✓] RAMMap completed.

) else (

    echo       [!] RAMMap64.exe not found.
    echo           %RAMMAP%

)

echo.
echo       RAM AFTER:
call :SHOW_RAM

echo.
echo  ------------------------------------------------------------------------------
echo       [✓] RAM optimization complete.
echo  ------------------------------------------------------------------------------

pause
goto MENU


:: ============================================================
:: CPU OPTIMIZER PRO
:: ============================================================

:CPU

cls
call :HEADER

echo.
echo       CPU OPTIMIZER PRO
echo  ------------------------------------------------------------------------------
echo.

echo       CPU BEFORE:
call :SHOW_CPU

echo.
echo       [1/6] Enabling High Performance power plan...

powercfg /setactive SCHEME_MIN >nul 2>&1

echo       [✓] Power plan configured.

echo.
echo       [2/6] Optimizing CPU scheduling...

reg add "HKLM\SYSTEM\CurrentControlSet\Control\PriorityControl" ^
 /v Win32PrioritySeparation ^
 /t REG_DWORD ^
 /d 38 ^
 /f >nul 2>&1

echo       [✓] CPU scheduling configured.

echo.
echo       [3/6] Optimizing multimedia scheduling...

reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" ^
 /v SystemResponsiveness ^
 /t REG_DWORD ^
 /d 10 ^
 /f >nul 2>&1

reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" ^
 /v NetworkThrottlingIndex ^
 /t REG_DWORD ^
 /d ffffffff ^
 /f >nul 2>&1

echo       [✓] Multimedia scheduling configured.

echo.
echo       [4/6] Optimizing Games profile...

reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" ^
 /v "GPU Priority" ^
 /t REG_DWORD ^
 /d 8 ^
 /f >nul 2>&1

reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" ^
 /v "Priority" ^
 /t REG_DWORD ^
 /d 6 ^
 /f >nul 2>&1

reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" ^
 /v "Scheduling Category" ^
 /t REG_SZ ^
 /d High ^
 /f >nul 2>&1

echo       [✓] Games profile configured.

echo.
echo       [5/6] Reducing unnecessary background load...

powershell -NoProfile -Command ^
 "$skip='explorer','dwm','csrss','winlogon','services','lsass','svchost','System','Registry','smss','Idle','Secure System','Memory Compression','conhost','cmd','powershell','WindowsTerminal'; Get-Process | Where-Object { $skip -notcontains $_.ProcessName -and $_.MainWindowHandle -eq 0 } | ForEach-Object { try { if ($_.WorkingSet64 -gt 200MB) { $_.PriorityClass='BelowNormal' } } catch {} }" >nul 2>&1

echo       [✓] Background load handled.

echo.
echo       [6/6] Optimizing active application...

powershell -NoProfile -Command ^
 "$p=Get-Process | Where-Object {$_.MainWindowHandle -ne 0} | Sort-Object CPU -Descending | Select-Object -First 1; if($p){try{$p.PriorityClass='AboveNormal'}catch{}}" >nul 2>&1

echo       [✓] Active application priority configured.

echo.
echo       CPU AFTER:
call :SHOW_CPU

echo.
echo  ------------------------------------------------------------------------------
echo       [✓] CPU OPTIMIZER PRO COMPLETE!
echo  ------------------------------------------------------------------------------

echo.
echo       NOTE: Restart Windows for registry scheduling changes
echo       to be fully applied.

pause
goto MENU


:: ============================================================
:: GAMING MODE
:: ============================================================

:GAMING

cls
call :HEADER

echo.
echo       GAMING MODE
echo  ------------------------------------------------------------------------------
echo.

echo       Enabling High Performance...
powercfg /setactive SCHEME_MIN >nul 2>&1

echo       Stopping Xbox background services...

net stop XblAuthManager /y >nul 2>&1
net stop XblGameSave /y >nul 2>&1
net stop XboxNetApiSvc /y >nul 2>&1
net stop XboxGipSvc /y >nul 2>&1

echo       Stopping diagnostic tracking...

net stop DiagTrack /y >nul 2>&1

echo.
echo       [✓] High Performance enabled.
echo       [✓] Xbox services handled.
echo       [✓] Diagnostic tracking handled.

echo.
echo       Gaming Mode is ACTIVE.

echo.
echo  ------------------------------------------------------------------------------

pause
goto MENU


:: ============================================================
:: TEMP
:: ============================================================

:TEMP

cls
call :HEADER

echo.
echo       TEMPORARY FILE CLEANER
echo  ------------------------------------------------------------------------------
echo.

call :CLEAN_TEMP_INTERNAL

echo.
echo       [✓] TEMP cleanup complete.

echo.
echo  ------------------------------------------------------------------------------

pause
goto MENU


:: ============================================================
:: DNS
:: ============================================================

:DNS

cls
call :HEADER

echo.
echo       DNS CACHE
echo  ------------------------------------------------------------------------------
echo.

ipconfig /flushdns

echo.
echo       [✓] DNS cache flushed.

echo.
echo  ------------------------------------------------------------------------------

pause
goto MENU


:: ============================================================
:: INFORMATION
:: ============================================================

:INFO

cls
call :HEADER

echo.
echo       SYSTEM INFORMATION
echo  ------------------------------------------------------------------------------
echo.

powershell -NoProfile -Command ^
 "$os=Get-CimInstance Win32_OperatingSystem; $cpu=Get-CimInstance Win32_Processor | Select-Object -First 1; $gpu=Get-CimInstance Win32_VideoController | Select-Object -First 1; $total=$os.TotalVisibleMemorySize/1MB; $free=$os.FreePhysicalMemory/1MB; $used=$total-$free; Write-Host ('       Windows       : ' + $os.Caption); Write-Host ('       Build         : ' + $os.BuildNumber); Write-Host ('       CPU           : ' + $cpu.Name); Write-Host ('       Cores         : ' + $cpu.NumberOfCores); Write-Host ('       Threads       : ' + $cpu.NumberOfLogicalProcessors); Write-Host ('       GPU           : ' + $gpu.Name); Write-Host ('       RAM Used      : {0:N2} GB' -f $used); Write-Host ('       RAM Total     : {0:N2} GB' -f $total); Write-Host ('       RAM Free      : {0:N2} GB' -f ($total-$used))"

echo.
echo  ------------------------------------------------------------------------------

pause
goto MENU


:: ============================================================
:: RESTORE
:: ============================================================

:RESTORE

cls
call :HEADER

echo.
echo       RESTORE SETTINGS
echo  ------------------------------------------------------------------------------
echo.

echo       Restoring CPU scheduling...

reg delete "HKLM\SYSTEM\CurrentControlSet\Control\PriorityControl" ^
 /v Win32PrioritySeparation ^
 /f >nul 2>&1

echo       Restoring multimedia scheduling...

reg delete "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" ^
 /v SystemResponsiveness ^
 /f >nul 2>&1

reg delete "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" ^
 /v NetworkThrottlingIndex ^
 /f >nul 2>&1

echo       Restoring Games profile...

reg delete "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" ^
 /v "GPU Priority" ^
 /f >nul 2>&1

reg delete "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" ^
 /v "Priority" ^
 /f >nul 2>&1

reg delete "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" ^
 /v "Scheduling Category" ^
 /f >nul 2>&1

echo       Restoring services...

sc config DiagTrack start= demand >nul 2>&1
sc config WSearch start= delayed-auto >nul 2>&1
sc config XblAuthManager start= demand >nul 2>&1
sc config XblGameSave start= demand >nul 2>&1
sc config XboxNetApiSvc start= demand >nul 2>&1
sc config XboxGipSvc start= demand >nul 2>&1

echo       Restoring Balanced power plan...

powercfg /setactive SCHEME_BALANCED >nul 2>&1

echo.
echo       [✓] CPU settings restored.
echo       [✓] Game scheduling restored.
echo       [✓] Services restored.
echo       [✓] Balanced power plan restored.

echo.
echo       Windows Update was NOT modified.

echo.
echo  ------------------------------------------------------------------------------

pause
goto MENU


:: ============================================================
:: EXPERIMENTAL
:: ============================================================

:EXPERIMENTAL

cls
call :HEADER

echo.
echo       EXPERIMENTAL
echo  ------------------------------------------------------------------------------
echo.
echo       [1] RAM LOOP
echo       [2] CPU LOOP
echo       [3] TEMP LOOP
echo       [4] DNS LOOP
echo       [5] LOOP ALL
echo       [6] Back
echo.
echo  ------------------------------------------------------------------------------

set "exp="
set /p "exp=       Select option: "

if "%exp%"=="1" goto RAM_LOOP
if "%exp%"=="2" goto CPU_LOOP
if "%exp%"=="3" goto TEMP_LOOP
if "%exp%"=="4" goto DNS_LOOP
if "%exp%"=="5" goto LOOP_ALL_SELECT
if "%exp%"=="6" goto MENU

goto EXPERIMENTAL


:: ============================================================
:: RAM LOOP
:: ============================================================

:RAM_LOOP

cls
call :HEADER

echo.
echo       RAM LOOP
echo  ------------------------------------------------------------------------------
echo       Interval: 60 seconds
echo       Press Q during the countdown to stop.
echo  ------------------------------------------------------------------------------

set /a LOOP_COUNT=0

:RAM_LOOP_RUN

set /a LOOP_COUNT+=1

echo.
echo       RAM LOOP #%LOOP_COUNT%
echo       Time: %time%

call :SHOW_RAM
call :RAM_INTERNAL

echo       [✓] RAM optimization complete.
echo.
echo       Waiting 60 seconds...

choice /c QN /n /t 60 /d N >nul

if errorlevel 2 goto RAM_LOOP_RUN
goto EXPERIMENTAL


:: ============================================================
:: CPU LOOP
:: ============================================================

:CPU_LOOP

cls
call :HEADER

echo.
echo       CPU LOOP
echo  ------------------------------------------------------------------------------
echo       Interval: 300 seconds
echo       Press Q during the countdown to stop.
echo  ------------------------------------------------------------------------------

set /a LOOP_COUNT=0

:CPU_LOOP_RUN

set /a LOOP_COUNT+=1

echo.
echo       CPU LOOP #%LOOP_COUNT%
echo       Time: %time%

call :CPU_INTERNAL

echo       [✓] CPU optimization complete.
echo.
echo       Waiting 300 seconds...

choice /c QN /n /t 300 /d N >nul

if errorlevel 2 goto CPU_LOOP_RUN
goto EXPERIMENTAL


:: ============================================================
:: TEMP LOOP
:: ============================================================

:TEMP_LOOP

cls
call :HEADER

echo.
echo       TEMP LOOP
echo  ------------------------------------------------------------------------------
echo       Interval: 300 seconds
echo       Press Q during the countdown to stop.
echo  ------------------------------------------------------------------------------

set /a LOOP_COUNT=0

:TEMP_LOOP_RUN

set /a LOOP_COUNT+=1

echo.
echo       TEMP LOOP #%LOOP_COUNT%
echo       Time: %time%

call :CLEAN_TEMP_INTERNAL

echo       [✓] TEMP cleanup complete.
echo.
echo       Waiting 300 seconds...

choice /c QN /n /t 300 /d N >nul

if errorlevel 2 goto TEMP_LOOP_RUN
goto EXPERIMENTAL


:: ============================================================
:: DNS LOOP
:: ============================================================

:DNS_LOOP

cls
call :HEADER

echo.
echo       DNS LOOP
echo  ------------------------------------------------------------------------------
echo       Interval: 600 seconds
echo       Press Q during the countdown to stop.
echo  ------------------------------------------------------------------------------

set /a LOOP_COUNT=0

:DNS_LOOP_RUN

set /a LOOP_COUNT+=1

echo.
echo       DNS LOOP #%LOOP_COUNT%
echo       Time: %time%

ipconfig /flushdns >nul 2>&1

echo       [✓] DNS cache flushed.
echo.
echo       Waiting 600 seconds...

choice /c QN /n /t 600 /d N >nul

if errorlevel 2 goto DNS_LOOP_RUN
goto EXPERIMENTAL


:: ============================================================
:: LOOP ALL SELECT
:: ============================================================

:LOOP_ALL_SELECT

cls
call :HEADER

echo.
echo       EXPERIMENTAL - LOOP ALL
echo  ------------------------------------------------------------------------------
echo.
echo       Select check interval:
echo.
echo       [1] 5 seconds
echo       [2] 30 seconds
echo       [3] 50 seconds
echo       [4] Smart Mode
echo       [5] Back
echo.
echo  ------------------------------------------------------------------------------

set "LOOPMODE="
set /p "LOOPMODE=       Select option: "

if "%LOOPMODE%"=="1" (
    set "INTERVAL=5"
    set "SMART=0"
    goto LOOP_ALL_START
)

if "%LOOPMODE%"=="2" (
    set "INTERVAL=30"
    set "SMART=0"
    goto LOOP_ALL_START
)

if "%LOOPMODE%"=="3" (
    set "INTERVAL=50"
    set "SMART=0"
    goto LOOP_ALL_START
)

if "%LOOPMODE%"=="4" (
    set "INTERVAL=5"
    set "SMART=1"
    goto LOOP_ALL_START
)

if "%LOOPMODE%"=="5" goto EXPERIMENTAL

goto LOOP_ALL_SELECT


:: ============================================================
:: LOOP ALL START
:: ============================================================

:LOOP_ALL_START

cls
call :HEADER

echo.
echo       EXPERIMENTAL - LOOP ALL
echo  ------------------------------------------------------------------------------
echo.

if "%SMART%"=="1" (
    echo       MODE: SMART
    echo       Check interval: 5 seconds
    echo       RAM optimization threshold: 40%%
) else (
    echo       MODE: FIXED
    echo       Check interval: %INTERVAL% seconds
    echo       RAM optimization threshold: 40%%
)

echo.
echo       TEMP: every 5 minutes
echo       DNS : every 10 minutes
echo       CPU : every 5 minutes
echo.
echo       Press Q during countdown to stop.
echo.
echo  ------------------------------------------------------------------------------

set /a LOOP_COUNT=0
set /a TEMP_TIMER=0
set /a DNS_TIMER=0
set /a CPU_TIMER=0

goto LOOP_ALL_RUN


:: ============================================================
:: LOOP ALL MAIN
:: ============================================================

:LOOP_ALL_RUN

set /a LOOP_COUNT+=1
set /a TEMP_TIMER+=INTERVAL
set /a DNS_TIMER+=INTERVAL
set /a CPU_TIMER+=INTERVAL

cls
call :HEADER

echo.
echo       EXPERIMENTAL - LOOP ALL
echo  ------------------------------------------------------------------------------
echo       CYCLE #%LOOP_COUNT%
echo       TIME: %time%
echo  ------------------------------------------------------------------------------

:: ============================================================
:: RAM CHECK
:: ============================================================

set "RAM_PERCENT="

for /f "delims=" %%R in ('
    powershell -NoProfile -Command ^
    "$os=Get-CimInstance Win32_OperatingSystem; [math]::Round((($os.TotalVisibleMemorySize-$os.FreePhysicalMemory)/$os.TotalVisibleMemorySize)*100)"
') do set "RAM_PERCENT=%%R"

if not defined RAM_PERCENT set "RAM_PERCENT=0"

echo.
echo       RAM USAGE: %RAM_PERCENT%%%

if %RAM_PERCENT% GEQ 40 (

    echo       [RAM] Threshold reached: 40%%
    echo       [RAM] Optimizing...

    call :RAM_INTERNAL

    echo       [✓] RAM optimized.

) else (

    echo       [RAM] Below 40%%.
    echo       [RAM] Optimization skipped.

)


:: ============================================================
:: CPU SMART CHECK
:: ============================================================

set "CPU_PERCENT="

for /f "delims=" %%C in ('
    powershell -NoProfile -Command ^
    "$cpu=Get-CimInstance Win32_Processor | Select-Object -First 1; [math]::Round($cpu.LoadPercentage)"
') do set "CPU_PERCENT=%%C"

if not defined CPU_PERCENT set "CPU_PERCENT=0"

echo.
echo       CPU USAGE: %CPU_PERCENT%%%

if %CPU_TIMER% GEQ 300 (

    echo       [CPU] 5 minutes reached.
    echo       [CPU] Running CPU optimization...

    call :CPU_INTERNAL

    echo       [✓] CPU optimization complete.

    set /a CPU_TIMER=0

) else (

    if %CPU_PERCENT% GEQ 85 (

        echo       [CPU] HIGH LOAD detected.
        echo       [CPU] Applying performance mode...

        powercfg /setactive SCHEME_MIN >nul 2>&1

        powershell -NoProfile -Command ^
         "$p=Get-Process | Where-Object {$_.MainWindowHandle -ne 0} | Sort-Object CPU -Descending | Select-Object -First 1; if($p){try{$p.PriorityClass='AboveNormal'}catch{}}" >nul 2>&1

        echo       [✓] High-load optimization applied.

    ) else (

        echo       [CPU] Load normal.

    )
)


:: ============================================================
:: TEMP
:: ============================================================

if %TEMP_TIMER% GEQ 300 (

    echo.
    echo       [TEMP] 5 minutes reached.
    echo       [TEMP] Cleaning...

    call :CLEAN_TEMP_INTERNAL

    echo       [✓] TEMP cleaned.

    set /a TEMP_TIMER=0
)


:: ============================================================
:: DNS
:: ============================================================

if %DNS_TIMER% GEQ 600 (

    echo.
    echo       [DNS] 10 minutes reached.
    echo       [DNS] Flushing...

    ipconfig /flushdns >nul 2>&1

    echo       [✓] DNS flushed.

    set /a DNS_TIMER=0
)


:: ============================================================
:: STATUS
:: ============================================================

echo.
echo  ------------------------------------------------------------------------------
echo       STATUS
echo  ------------------------------------------------------------------------------

call :SHOW_CPU
call :SHOW_RAM

echo.
echo       TEMP timer: %TEMP_TIMER% / 300 sec
echo       DNS timer : %DNS_TIMER% / 600 sec
echo       CPU timer : %CPU_TIMER% / 300 sec

echo.
echo       Next check: %INTERVAL% seconds
echo       Q = STOP
echo  ------------------------------------------------------------------------------


:: ============================================================
:: WAIT
:: ============================================================

choice /c QN /n /t %INTERVAL% /d N >nul

if errorlevel 2 goto LOOP_ALL_RUN
goto EXPERIMENTAL


:: ============================================================
:: CPU INTERNAL
:: ============================================================

:CPU_INTERNAL

powercfg /setactive SCHEME_MIN >nul 2>&1

reg add "HKLM\SYSTEM\CurrentControlSet\Control\PriorityControl" ^
 /v Win32PrioritySeparation ^
 /t REG_DWORD ^
 /d 38 ^
 /f >nul 2>&1

reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" ^
 /v SystemResponsiveness ^
 /t REG_DWORD ^
 /d 10 ^
 /f >nul 2>&1

reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" ^
 /v NetworkThrottlingIndex ^
 /t REG_DWORD ^
 /d ffffffff ^
 /f >nul 2>&1

reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" ^
 /v "GPU Priority" ^
 /t REG_DWORD ^
 /d 8 ^
 /f >nul 2>&1

reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" ^
 /v "Priority" ^
 /t REG_DWORD ^
 /d 6 ^
 /f >nul 2>&1

reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" ^
 /v "Scheduling Category" ^
 /t REG_SZ ^
 /d High ^
 /f >nul 2>&1

exit /b


:: ============================================================
:: RAM INTERNAL
:: ============================================================

:RAM_INTERNAL

powershell -NoProfile -Command ^
 "Get-Process | ForEach-Object { try { $_.MinWorkingSet = $_.MinWorkingSet } catch {} }" >nul 2>&1

if exist "%RAMMAP%" (
    "%RAMMAP%" -Et -Es -Em -Ew >nul 2>&1
)

exit /b


:: ============================================================
:: GAMING INTERNAL
:: ============================================================

:GAMING_INTERNAL

powercfg /setactive SCHEME_MIN >nul 2>&1

net stop XblAuthManager /y >nul 2>&1
net stop XblGameSave /y >nul 2>&1
net stop XboxNetApiSvc /y >nul 2>&1
net stop XboxGipSvc /y >nul 2>&1
net stop DiagTrack /y >nul 2>&1

exit /b


:: ============================================================
:: TEMP INTERNAL
:: ============================================================

:CLEAN_TEMP_INTERNAL

del /q /f /s "%TEMP%\*" >nul 2>&1
del /q /f /s "C:\Windows\Temp\*" >nul 2>&1

exit /b


:: ============================================================
:: SHOW RAM
:: ============================================================

:SHOW_RAM

powershell -NoProfile -Command ^
 "$os=Get-CimInstance Win32_OperatingSystem; $total=$os.TotalVisibleMemorySize/1MB; $free=$os.FreePhysicalMemory/1MB; $used=$total-$free; $percent=[math]::Round(($used/$total)*100); Write-Host ('       RAM: {0:N2} GB / {1:N2} GB ({2}%%)' -f $used,$total,$percent)"

exit /b


:: ============================================================
:: SHOW CPU
:: ============================================================

:SHOW_CPU

powershell -NoProfile -Command ^
 "$cpu=Get-CimInstance Win32_Processor | Select-Object -First 1; Write-Host ('       CPU: {0}%%' -f $cpu.LoadPercentage)"

exit /b


:: ============================================================
:: EXIT
:: ============================================================

:EXIT

cls

echo.
echo  ==============================================================================
echo.
echo                         OPTIMIZER v2.0
echo.
echo                         Thanks for using!
echo.
echo  ==============================================================================
echo.

timeout /t 2 /nobreak >nul
exit /b