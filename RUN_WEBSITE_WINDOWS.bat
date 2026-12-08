@echo off
setlocal
cd /d "%~dp0"
if not exist venv\Scripts\activate.bat (
  echo Please run FIRST_TIME_SETUP_WINDOWS.bat first.
  pause
  exit /b 1
)
call venv\Scripts\activate.bat
REM Use the same local secret value you set in FIRST_TIME_SETUP_WINDOWS.bat.
set MUNA_MASAKA_SECRET_KEY=replace-this-local-secret-with-a-long-random-value
python app.py
endlocal
