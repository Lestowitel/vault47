@echo off
setlocal
cd /d "%~dp0"
where py >nul 2>nul
if %errorlevel%==0 goto use_py
where python >nul 2>nul
if %errorlevel%==0 goto use_python
echo.
echo ERRORE: Python non risulta installato o non e' disponibile nel PATH.
echo Installa Python per Windows oppure avvia il progetto con Live Server da Visual Studio Code.
echo.
pause
exit /b 1

:use_py
start "VAULT47 OS - server locale" cmd /k "cd /d ""%~dp0"" && py -m http.server 8000 --bind 127.0.0.1"
goto open_browser

:use_python
start "VAULT47 OS - server locale" cmd /k "cd /d ""%~dp0"" && python -m http.server 8000 --bind 127.0.0.1"

:open_browser
timeout /t 2 /nobreak >nul
start "" "http://127.0.0.1:8000"
echo VAULT47 OS avviato. Lascia aperta la finestra del server mentre usi il sito.
