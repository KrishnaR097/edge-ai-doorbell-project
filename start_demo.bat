@echo off
cd /d "%%~dp0"
echo [1/4] Starting Assignment 1 Battery API on 127.0.0.1:8001...
start "A1 Battery API (8001)" cmd /k "cd /d ""%%~dp0assignment1"" && uvicorn app.main:app --host 127.0.0.1 --port 8001"
timeout /t 3 /nobreak >nul

echo [2/4] Starting Home Hub on 127.0.0.1:8000...
start "Doorbell Home Hub (8000)" cmd /k "cd /d ""%%~dp0"" && set A1_URL=http://127.0.0.1:8001 && set HUB_LM=none && uvicorn hub.app:app --host 127.0.0.1 --port 8000"
timeout /t 3 /nobreak >nul

echo [3/4] Setting ESP32-S3 to sram + simd on COM10...
python board_link.py --port COM10 send "PLACE word sram"
python board_link.py --port COM10 send "KERNEL word simd"
python board_link.py --port COM10 send "PLACE gesture sram"
python board_link.py --port COM10 send "KERNEL gesture simd"
python board_link.py --port COM10 info

echo [4/4] Ready for live presentation!
echo Quick 15s test:  python play_scene.py --team 23 --port COM10 --hub http://127.0.0.1:8000 --seconds 15 --tag demo15
echo Full 5min Day 1: python play_scene.py --team 23 --port COM10 --hub http://127.0.0.1:8000 --tag demo_day1
echo Full 5min Day 2: python play_scene.py --team 23 --port COM10 --hub http://127.0.0.1:8000 --day 2 --tag demo_day2
pause
