@echo off
cd /d "%~dp0"
echo Starting the portfolio at http://127.0.0.1:8080/ ...
start "" powershell -NoProfile -WindowStyle Hidden -Command "Start-Sleep -Seconds 1; Start-Process 'http://127.0.0.1:8080/'"
python -m http.server 8080 --bind 127.0.0.1
