@echo off
REM Product Review Classification System - Windows Setup Script

echo.
echo =====================================
echo AI Product Review Classifier Setup
echo =====================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Python is not installed or not in PATH
    echo Please install Python 3.8+ from https://www.python.org/
    pause
    exit /b 1
)

echo [1/4] Python found!
python --version

REM Install dependencies
echo.
echo [2/4] Installing dependencies...
pip install -r requirements.txt
if %errorlevel% neq 0 (
    echo ERROR: Failed to install dependencies
    pause
    exit /b 1
)

REM Train model
echo.
echo [3/4] Training ML Model...
cd model
python train_model.py
if %errorlevel% neq 0 (
    echo ERROR: Failed to train model
    cd ..
    pause
    exit /b 1
)
cd ..

echo.
echo [4/4] Setup Complete!
echo.
echo =====================================
echo SETUP SUCCESSFUL!
echo =====================================
echo.
echo Next steps:
echo.
echo 1. Open Terminal 1:
echo    python backend/app.py
echo.
echo 2. Open Terminal 2:
echo    cd frontend
echo    python -m http.server 8000
echo.
echo 3. Open browser:
echo    http://localhost:8000
echo.
echo =====================================
echo.
pause
