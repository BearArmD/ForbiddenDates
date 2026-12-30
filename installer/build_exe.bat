@echo off
setlocal
title Building ForbiddenDates
cd /d "%~dp0"
set "LOG=%~dp0build_log.txt"
echo ForbiddenDates build > "%LOG%"
echo.
echo  Building ForbiddenDates.exe
echo  The first time takes a few minutes. Leave this window open.
echo.

if exist "buildenv\Scripts\python.exe" goto haveenv
echo  [1 of 3] Setting up the build tools folder...
set "PY=python"
where py >nul 2>&1
if not errorlevel 1 set "PY=py -3"
%PY% --version >> "%LOG%" 2>&1
if errorlevel 1 goto nopython
%PY% -c "import sys, tkinter; print(sys.executable)" >> "%LOG%" 2>&1
if errorlevel 1 goto nopython
%PY% -m venv buildenv >> "%LOG%" 2>&1
if errorlevel 1 goto failed

:haveenv
echo  [2 of 3] Getting PyInstaller...
"buildenv\Scripts\python.exe" -m pip install --disable-pip-version-check "pyinstaller==6.22.3" >> "%LOG%" 2>&1
if errorlevel 1 goto failed

echo  [3 of 3] Building the exe...
"buildenv\Scripts\python.exe" -m PyInstaller --clean --noconfirm ForbiddenDates.spec >> "%LOG%" 2>&1
if errorlevel 1 goto failed
if not exist "dist\ForbiddenDates\ForbiddenDates.exe" goto failed

echo BUILD OK >> "%LOG%"
echo.
echo  DONE. It worked!
echo  Nothing is installed yet. This only made the program for the installer.
echo  Next: open ForbiddenDates.iss in Inno Setup Compiler.
echo.
pause
exit /b 0

:nopython
echo BUILD FAILED: no usable Python >> "%LOG%"
echo.
echo  STOPPED: I couldn't find a Python that works.
echo  Nothing was changed. Tell Claude you saw this message.
echo.
pause
exit /b 1

:failed
echo BUILD FAILED >> "%LOG%"
echo.
echo  STOPPED: something went wrong.
echo  If ForbiddenDates.exe is open, close it and run this again.
echo  Otherwise tell Claude. The details are in build_log.txt.
echo.
pause
exit /b 1
