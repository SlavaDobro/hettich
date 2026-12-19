@echo off
chcp 65001 >nul
cd /d "%~dp0"
start "" http://127.0.0.1:8765
rem py - Python launcher: plain "python" may point to the Microsoft Store stub
where py >nul 2>nul
if errorlevel 1 (python server.py) else (py -3 server.py)
pause
