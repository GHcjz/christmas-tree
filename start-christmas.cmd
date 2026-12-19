@echo off
setlocal
set "PAGE=%~dp0index.html"
set "EDGE=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
set "CHROME=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if exist "%EDGE%" (
  start "" "%EDGE%" --kiosk "%PAGE%" --no-first-run --disable-session-crashed-bubble --overscroll-history-navigation=0
  exit /b
)
if exist "%CHROME%" (
  start "" "%CHROME%" --kiosk "%PAGE%" --no-first-run --disable-session-crashed-bubble --overscroll-history-navigation=0
  exit /b
)
echo Microsoft Edge or Google Chrome was not found.
echo Opening the offline page in your default browser. Press F for fullscreen.
start "" "%PAGE%"
endlocal
