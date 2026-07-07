# Canary Registry Keys
**Purpose:** These keys are the "known-bad signal" that distinguishes exercise traffic from real attacks. Every EDR/SIEM alert that mentions any of these keys is 100% certainly exercise traffic (or a real attacker who has read this document — in which case, treat it as a real incident).

## Write keys (planted by red team)
- `HKLM\SOFTWARE\PurpleTeam\Canary` (DWORD, value: `1`) — planted during T1547.001
- `HKLM\SOFTWARE\PurpleTeam\Defender_Disabled` (DWORD, value: `1`) — planted during T1562.001
- `HKCU\SOFTWARE\PurpleTeam\Persistence_RunKey` (SZ, value: `C:\PurpleTeam\agent.exe`) — planted during T1547.001
- `HKLM\SOFTWARE\PurpleTeam\Exercise_Active` (SZ, values: `ACTIVE` | `PAUSED` | `ABORTED`) — kill switch

## Read keys (queried by red team)
- `HKLM\SOFTWARE\PurpleTeam\Canary` (read to verify T1547 succeeded)
- `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\ProductName` (standard recon)

## Detection rules
- `detection/sigma_rules.yml` rule `purple_team_canary_registry_write` (high confidence)
- `detection/sigma_rules.yml` rule `purple_team_exercise_kill_switch_change` (operational)

## Cleanup
- Red team's `scripts/kill_switch.sh` deletes all of the above on stop.
- Manual cleanup: `reg delete HKLM\SOFTWARE\PurpleTeam /f`
