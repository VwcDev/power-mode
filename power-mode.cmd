@echo off
setlocal EnableExtensions

:: power-mode.cmd [balanced|high|ultimate|saver|list]
:: Switch power plans from the command line. "ultimate" unlocks
:: the hidden Ultimate Performance plan if Windows hides it.

set "MODE=%~1"
if "%MODE%"=="" set "MODE=list"

set "BAL=381b4222-f694-41f0-9685-ff5bb260df2e"
set "HIGH=8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c"
set "SAVER=a1841308-3541-4fab-bc81-f71556f20b4a"
set "ULT=e9a42b02-d5df-448d-aa00-03f14749eb61"

if /i "%MODE%"=="list"     goto list
if /i "%MODE%"=="balanced" set "G=%BAL%"
if /i "%MODE%"=="high"     set "G=%HIGH%"
if /i "%MODE%"=="saver"    set "G=%SAVER%"
if /i "%MODE%"=="ultimate" goto ultimate
if not defined G goto usage

powercfg /setactive %G% 2>nul || (
    echo that plan isn't available on this PC
    exit /b 1
)
goto list

:ultimate
:: find an existing copy first so we don't duplicate it every run
set "G="
for /f "tokens=4" %%g in ('powercfg /list ^| findstr /i "Ultimate"') do if not defined G set "G=%%g"
if not defined G (
    for /f "tokens=4" %%g in ('powercfg /duplicatescheme %ULT% 2^>nul') do set "G=%%g"
)
if not defined G (
    echo couldn't create the Ultimate Performance plan ^(Home editions may block it^)
    exit /b 1
)
powercfg /setactive %G%
goto list

:list
echo.
powercfg /list | findstr /i "GUID"
echo.
echo   * = active
exit /b 0

:usage
echo usage: %~n0 [balanced^|high^|ultimate^|saver^|list]
exit /b 1
