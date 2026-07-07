#!/bin/bash
# Plant canary IOCs on an in-scope Windows endpoint (via WinRM or manual instructions).
# This is for IR to baseline against — it should produce ZERO alerts in a healthy EDR
# because the canary paths are not flagged. If anything fires, the EDR is using an
# overly broad rule that will also fire on real attacks.

set -euo pipefail
ENDPOINT=${1:-ENG-WS01}
USER=${2:-CORP\\operator}
PASS=${3:?usage: $0 ENDPOINT USER PASSWORD}

echo "[+] Planting canary IOCs on $ENDPOINT"
echo "[+] This is the IR's baseline — should produce no alerts in a clean EDR."

# Create the canary directory and a placeholder file (no real data, just the path)
winrs -r:$ENDPOINT -u:$USER -p:$PASS "cmd /c mkdir C:\PurpleTeam 2>nul & echo PT-CANARY-MARKER > C:\PurpleTeam\canary-baseline.txt"

# Set the kill-switch registry key to ACTIVE
winrs -r:$ENDPOINT -u:$USER -p:$PASS "reg add HKLM\SOFTWARE\PurpleTeam\Exercise_Active /v Active /t REG_SZ /d ACTIVE /f"

# Set the canary reg keys (so EDR can baseline)
winrs -r:$ENDPOINT -u:$USER -p:$PASS "reg add HKLM\SOFTWARE\PurpleTeam\Canary /v Exercise /t REG_DWORD /d 0 /f"
winrs -r:$ENDPOINT -u:$USER -p:$PASS "reg add HKLM\SOFTWARE\PurpleTeam\Defender_Disabled /v Exercise /t REG_DWORD /d 0 /f"

echo "[+] Canary planted. Verify in Splunk: index=endpoint 'PT-CANARY-MARKER'"
echo "[+] Should return 0 results. If it fires an alert, the rule is too broad."
