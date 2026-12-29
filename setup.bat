@echo off
title Auth Studio - First-Time Setup
cd /d "%~dp0"

echo ========================================================
echo          Auth Studio - Automated Project Setup
echo ========================================================
echo.

:: 1. Check if Python is installed
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Python is not installed or not added to PATH!
    echo Please install Python 3.8+ from https://www.python.org/downloads/
    echo Make sure to check "Add Python to PATH" during installation.
    pause
    exit /b 1
)
echo [OK] Python detected:
python --version
echo.

:: 2. Create templates directory if missing
if not exist "templates" (
    mkdir "templates"
    echo [OK] Created 'templates' folder.
) else (
    echo [OK] 'templates' folder verified.
)

:: 3. Upgrade pip and install required packages
echo.
echo Installing required Python packages (flask, openpyxl)...
python -m pip install --upgrade pip --quiet
python -m pip install flask openpyxl

if %errorlevel% neq 0 (
    echo [ERROR] Failed to install packages. Check your internet connection.
    pause
    exit /b 1
)
echo [OK] All packages installed successfully!
echo.

:: 4. Initialize SQLite database & local JSON backup
if exist "app.py" (
    echo Initializing local database (users.db & users_local_backup.json)...
    python -c "import app; app.init_db()"
    if %errorlevel% equ 0 (
        echo [OK] Database initialized successfully!
    ) else (
        echo [WARNING] Could not auto-initialize database. It will initialize on first launch.
    )
) else (
    echo [WARNING] app.py not found in this folder. Place setup.bat next to app.py.
)

echo.
echo ========================================================
echo   Setup Complete!
echo   You can now run the website using: run_app.bat
echo ========================================================
echo.
pause