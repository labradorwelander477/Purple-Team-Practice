#!/bin/bash
# Install Caldera + Sliver + Atomic Red Team + canary tooling on the operator box.
# Run once on a clean Ubuntu 22.04 / Debian 12 VM.

set -euo pipefail
PT_HOME=${PT_HOME:-/opt/purple-team}

echo "[+] Creating operator workspace at $PT_HOME"
mkdir -p "$PT_HOME"
cd "$PT_HOME"

# 1. Caldera 5.0.0
if [ ! -d caldera ]; then
    echo "[+] Cloning Caldera 5.0.0"
    git clone --branch 5.0.0 --depth 1 https://github.com/mitre/caldera.git
    cd caldera
    pip3 install -r requirements.txt
    # Configure with canary credentials
    cat > conf/local.yml <<EOF
caldera:
  username: 'redteam-purple'
  password_hash: ''
  password: 'PurpleTeam2026!'
  api_key: 'PT-2026-007-CANARY-API-KEY'
EOF
    cd ..
fi

# 2. Sliver (latest stable)
if ! command -v sliver &>/dev/null; then
    echo "[+] Installing Sliver"
    cd /tmp
    curl -sL https://github.com/BishopFox/sliver/releases/download/v1.7.2/sliver-server_1.7.2_linux.zip -o sliver.zip
    unzip -q sliver.zip
    install -m 0755 sliver-server /usr/local/bin/
    cd "$PT_HOME"
fi

# 3. Atomic Red Team (clone the atomics folder)
if [ ! -d atomic-red-team ]; then
    echo "[+] Cloning Atomic Red Team"
    git clone --depth 1 https://github.com/redcanaryco/atomic-red-team.git
fi

# 4. invoke-atomicredteam PowerShell module
if ! pwsh -c "Get-Module -ListAvailable invoke-atomicredteam" 2>/dev/null | grep -q invoke-atomicredteam; then
    echo "[+] Installing invoke-atomicredteam (PowerShell module)"
    pwsh -c "Install-Module -Name invoke-atomicredteam -Force -Scope CurrentUser" || \
        echo "[-] pwsh not installed; skipping invoke-atomicredteam (run on Windows client instead)"
fi

# 5. Operator log directory
mkdir -p "$PT_HOME/evidence"
touch "$PT_HOME/evidence/operator_log.md"

echo "[+] Operator workspace ready at $PT_HOME"
echo "[+] Next: bash $PT_HOME/scripts/start_caldera.sh"
