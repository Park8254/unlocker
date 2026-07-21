@echo off
chcp 65001 > nul
title Modular OS Partition Control Tool

:menu
cls
echo ============================================================
echo         Modular OS Partition Controller
echo ============================================================
echo  1. Check ADB Connection (adb.helper)
echo  2. Reboot to Fastboot Mode (adb.helper)
echo  3. [A16] Flash Boot Partition (A16.helper)
echo  4. [A16] Flash System Partition (A16.helper)
echo  5. [A16] Flash Vendor Partition (A16.helper)
echo  6. [A16] Dump Partition Backup (A16.helper)
echo  7. Exit
echo ============================================================
set /p choice="Select an option [1-7]: "

if "%choice%"=="1" call :run_adb_check
if "%choice%"=="2" call :run_adb_reboot
if "%choice%"=="3" call :run_a16_boot
if "%choice%"=="4" call :run_a16_system
if "%choice%"=="5" call :run_a16_vendor
if "%choice%"=="6" call :run_a16_dump
if "%choice%"=="7" exit /b

pause
goto menu

:: --- Helper Function Calls ---
:run_adb_check
call adb.helper :check_adb
pause
goto :eof

:run_adb_reboot
call adb.helper :reboot_bootloader
pause
goto :eof

:run_a16_boot
call A16.helper :flash_boot
pause
goto :eof

:run_a16_system
call A16.helper :flash_system
pause
goto :eof

:run_a16_vendor
call A16.helper :flash_vendor
pause
goto :eof

:run_a16_dump
call A16.helper :dump_partitions
pause
goto :eof