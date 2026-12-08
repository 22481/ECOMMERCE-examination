@echo off
setlocal
cd /d "%~dp0"
echo ===============================================
echo MUNA MASAKA - FIRST TIME WINDOWS SETUP
echo ===============================================
where python >nul 2>nul
if errorlevel 1 (
  echo Python was not found. Install Python 3.11 or newer and try again.
  pause
  exit /b 1
)
if not exist venv\Scripts\python.exe (
  python -m venv venv
  if errorlevel 1 goto failed
)
call venv\Scripts\activate.bat
python -m pip install --upgrade pip
if errorlevel 1 goto failed
python -m pip install -r requirements.txt
if errorlevel 1 goto failed
REM Change this local-only secret before using the application beyond your own computer.
set MUNA_MASAKA_SECRET_KEY=replace-this-local-secret-with-a-long-random-value
flask --app app create-admin
if errorlevel 1 goto failed
echo.
echo Administrator created. Starting the local website...
python app.py
goto end
:failed
echo Setup did not complete. Review the error above and try again.
pause
:end
endlocal
