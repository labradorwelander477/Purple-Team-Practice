# Canary File Paths
**Purpose:** File-system IOCs that mark exercise activity. Any EDR file-write or process-create alert referencing these paths is exercise traffic with 100% certainty.

## Write paths
- `C:\PurpleTeam\canary-screen-capture.png` — T1113 (screen capture canary)
- `C:\PurpleTeam\agent.exe` — simulated implant binary
- `C:\PurpleTeam\loot\` — staged exfil directory
- `C:\PurpleTeam\logs\operator.log` — operator activity log (the red team's own log)
- `C:\PurpleTeam\run\psexec_output.txt` — T1021.002 lateral movement output

## Read paths
- `C:\Windows\System32\drivers\etc\hosts` — standard recon
- `C:\Users\*\NTUSER.DAT` — credential access read
- `C:\Windows\System32\config\SAM` — credential access read (T1003 attempted)

## Process names
- `purple_canary_screencap.exe`
- `canary_exfil.exe`
- `purple-team-agent.exe`

## Detection rules
- `detection/sigma_rules.yml` rule `purple_team_canary_file_write` (high confidence)
- `detection/yara_canary.yar` rules `PT_Canary_ScreenCap`, `PT_Canary_Exfil`

## Cleanup
- Red team's `scripts/kill_switch.sh` removes `C:\PurpleTeam\` recursively.
- Manual: `rmdir /s /q C:\PurpleTeam`
