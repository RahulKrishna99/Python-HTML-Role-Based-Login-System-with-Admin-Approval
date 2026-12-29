@echo off
title Python 3.12 & Project Setup
cd /d "%~dp0"

echo ========================================================
echo      Python 3.12 & Auth App Environment Setup
echo ========================================================
echo.

:: 1. Check if Python is already installed
python --version >nul 2>&1
if %errorlevel% equ 0 (
    echo [OK] Python is already installed:
    python --version
) else (
    echo [INFO] Python not found. Attempting automatic install via winget...
    winget --version >nul 2>&1
    if %errorlevel% equ 0 (
        winget install --id Python.Python.3.12 --exact --accept-source-agreements --accept-package-agreements
        echo.
        echo [OK] Python 3.12 installation triggered.
        echo [IMPORTANT] Close and re-run this .bat file so PATH refreshes.
        pause
        exit /b 0
    ) else (
        echo [WARNING] winget is not available on this PC.
        echo Opening the official Python 3.12 download page...
        start https://www.python.org/downloads/
        echo During installation, check "Add Python to PATH".
        pause
        exit /b 1
    )
)

echo.
:: 2. Verify pip and install required packages
echo Checking pip and installing Flask + OpenPyXL...
python -m ensurepip --upgrade >nul 2>&1
python -m pip install --upgrade pip --quiet
python -m pip install flask openpyxl

if %errorlevel% neq 0 (
    echo [ERROR] Package installation failed. Check your internet connection.
    pause
    exit /b 1
)

echo.
echo [OK] Flask and OpenPyXL installed successfully!

:: 3. Ensure templates folder exists
if not exist "templates" (
    mkdir "templates"
    echo [OK] Created 'templates' folder.
)

:: 4. Initialize database if app.py is present
if exist "app.py" (
    echo Initializing users.db and local backup...
    python -c "import app; app.init_db()"
    if %errorlevel% equ 0 (
        echo [OK] Database ready!
    )
)

echo.
echo ========================================================
echo   Python Setup Complete!
echo   Run run_app.bat to launch the Auth App server.
echo ========================================================
echo.
pause