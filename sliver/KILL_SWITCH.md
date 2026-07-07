# Sliver Kill Switch
**Engagement:** PT-2026-007-REMOTE-WORK

## Soft pause (recommended)
1. Set `HKLM\SOFTWARE\PurpleTeam\Exercise_Active` to `PAUSED` on all in-scope endpoints.
2. The implant's persistence mechanism (T1547) checks this key every 30s and exits cleanly.
3. Active C2 sessions in Sliver can be closed with `sliver > sessions -k <id>`.

## Hard stop (emergency)
```bash
# From the operator box
bash /opt/purple-team/scripts/kill_switch.sh
# Type PURPLE-TEAM-ABORT when prompted
```

This:
- Kills the Sliver server process.
- Closes all sessions.
- Removes the implant binary from `C:\PurpleTeam\agent.exe` on all in-scope endpoints.
- Removes all canary registry keys.

## Post-kill verification

From the IR side:
```spl
index=endpoint EventCode=1 Image="*sliver*" earliest=-15m
```
Should return 0 results within 60 seconds of the kill switch.

If it does not, there is a persistence mechanism you missed. Run:
```powershell
Get-ItemProperty HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run*
Get-ScheduledTask | Where-Object {$_.TaskName -like "*PurpleTeam*" -or $_.TaskName -like "*sliver*"}
Get-Service | Where-Object {$_.Name -like "*PurpleTeam*" -or $_.Name -like "*sliver*"}
```

And remove manually.
