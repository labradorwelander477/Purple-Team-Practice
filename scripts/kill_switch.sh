#!/bin/bash
# EMERGENCY STOP. Runs the red-team side of the kill switch.
# - Tears down all Caldera agents
# - Kills all Sliver listeners and sessions
# - Removes canary artifacts from in-scope endpoints
# - Logs the stop with a SHA256 of the action taken

set -euo pipefail
PT_HOME=${PT_HOME:-/opt/purple-team}
ENDPOINTS=${PT_ENDPOINTS:-"ENG-WS01 ENG-WS02 ENG-WS03 ENG-DC01"}
USER=${PT_USER:-CORP\\operator}
PASS=${PT_PASS:?set PT_PASS env var}

echo "[!] KILL SWITCH ENGAGED — $(date -u)"
echo "[!] This will:"
echo "    1. Pause Caldera agents (all operations halted)"
echo "    2. Stop the Sliver listener"
echo "    3. Remove canary files and registry keys from all in-scope endpoints"
echo

read -p "[?] Type PURPLE-TEAM-ABORT to confirm: " CONFIRM
if [ "$CONFIRM" != "PURPLE-TEAM-ABORT" ]; then
    echo "[-] Aborted."
    exit 1
fi

# 1. Set the kill-switch reg key on all endpoints — agents see this and exit
for ep in $ENDPOINTS; do
    echo "[+] Setting kill switch on $ep"
    winrs -r:$ep -u:$USER -p:$PASS "reg add HKLM\SOFTWARE\PurpleTeam\Exercise_Active /v Active /t REG_SZ /d ABORTED /f" 2>/dev/null || true
done

# 2. Stop Caldera
if [ -f /tmp/caldera.pid ]; then
    echo "[+] Stopping Caldera (pid $(cat /tmp/caldera.pid))"
    kill $(cat /tmp/caldera.pid) 2>/dev/null || true
    rm -f /tmp/caldera.pid
fi

# 3. Stop Sliver
pkill -f sliver-server 2>/dev/null || true
pkill -f sliver-client 2>/dev/null || true

# 4. Remove canary artifacts
for ep in $ENDPOINTS; do
    echo "[+] Removing canary from $ep"
    winrs -r:$ep -u:$USER -p:$PASS "cmd /c rmdir /s /q C:\PurpleTeam" 2>/dev/null || true
    winrs -r:$ep -u:$USER -p:$PASS "reg delete HKLM\SOFTWARE\PurpleTeam /f" 2>/dev/null || true
done

# 5. Log the stop
LOG="$PT_HOME/evidence/kill_switch_log.md"
{
    echo "## Kill-switch activation — $(date -u)"
    echo ""
    echo "Operator: $(whoami)@$(hostname)"
    echo "Endpoints: $ENDPOINTS"
    echo "Operator-log SHA256: $(sha256sum $PT_HOME/evidence/operator_log.md | cut -d' ' -f1)"
} >> "$LOG"

echo "[+] Kill switch complete. Log: $LOG"
echo "[+] Resume requires: re-signing the engagement plan and posting a new window in #purple-team-2026"
