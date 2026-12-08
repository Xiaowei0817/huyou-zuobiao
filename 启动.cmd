@echo off
setlocal
cd /d "%~dp0"
set "APP_PYTHON=python"
if exist "runtime\python.exe" set "APP_PYTHON=%~dp0runtime\python.exe"
"%APP_PYTHON%" -m streamlit run app.py --server.address 127.0.0.1 --server.headless false %*
if errorlevel 1 (
    echo The application could not start. See README.md.
    pause
    exit /b 1
)
