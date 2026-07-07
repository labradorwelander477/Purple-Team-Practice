#!/bin/bash
# Start the Caldera C2 server (operator platform, NOT a target).
set -euo pipefail
cd /opt/purple-team/caldera
nohup python3 server.py --insecure --build > /tmp/caldera.log 2>&1 &
echo $! > /tmp/caldera.pid
sleep 5
echo "[+] Caldera started (pid $(cat /tmp/caldera.pid))"
echo "[+] UI:    http://127.0.0.1:8888"
echo "[+] Login: redteam-purple / PurpleTeam2026!"
