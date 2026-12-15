@echo off
rem WaveFlow launcher for Windows. Double-click this file.
rem It works from any folder: it moves to the project folder first.
cd /d "%~dp0"

rem Find Python (try "python", then the "py" launcher)
set PY=python
where python >nul 2>nul
if errorlevel 1 (
    where py >nul 2>nul
    if errorlevel 1 (
        echo Python was not found. Install it from python.org and tick "Add Python to PATH".
        pause
        exit /b 1
    )
    set PY=py -3
)

rem Create the virtual environment the first time
if not exist ".venv\Scripts\python.exe" (
    echo Creating virtual environment...
    %PY% -m venv .venv
    if errorlevel 1 (
        echo Could not create the virtual environment.
        pause
        exit /b 1
    )
)

echo Installing packages (first time can take a few minutes)...
".venv\Scripts\python.exe" -m pip install -q -r requirements.txt
if errorlevel 1 (
    echo Package installation failed. Check your internet connection and try again.
    pause
    exit /b 1
)

rem Stop Streamlit from asking for an email address on the first run
if not exist "%USERPROFILE%\.streamlit\credentials.toml" (
    mkdir "%USERPROFILE%\.streamlit" 2>nul
    (echo [general]& echo email = "") > "%USERPROFILE%\.streamlit\credentials.toml"
)

echo Starting WaveFlow. Close this window to stop it.
".venv\Scripts\python.exe" -m streamlit run src/app.py
pause
