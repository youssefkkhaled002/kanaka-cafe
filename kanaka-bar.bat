@echo off
title Kanaka Bar Printer
set "URL=https://kanakacafe.com/#admin"
set "C="
if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" set "C=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not defined C if exist "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" set "C=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if not defined C if exist "%LocalAppData%\Google\Chrome\Application\chrome.exe" set "C=%LocalAppData%\Google\Chrome\Application\chrome.exe"
if not defined C (
  echo Google Chrome was not found. Please install Chrome first.
  pause
  exit /b 1
)
start "" "%C%" --kiosk-printing --autoplay-policy=no-user-gesture-required --user-data-dir="%LocalAppData%\KanakaBar" --new-window "%URL%"
exit /b 0
