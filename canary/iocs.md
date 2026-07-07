# Master IOC List — Purple-Team Exercise PT-2026-007-REMOTE-WORK

| Type | Indicator | MITRE | Confidence |
|------|-----------|-------|------------|
| registry | HKLM\SOFTWARE\PurpleTeam\Canary | T1547.001 | 100% exercise |
| registry | HKLM\SOFTWARE\PurpleTeam\Defender_Disabled | T1562.001 | 100% exercise |
| registry | HKCU\SOFTWARE\PurpleTeam\Persistence_RunKey | T1547.001 | 100% exercise |
| registry | HKLM\SOFTWARE\PurpleTeam\Exercise_Active | kill-switch | 100% exercise |
| file | C:\PurpleTeam\canary-screen-capture.png | T1113 | 100% exercise |
| file | C:\PurpleTeam\agent.exe | implant | 100% exercise |
| file | C:\PurpleTeam\loot\* | exfil staging | 100% exercise |
| domain | purple-team-canary-2026.s3.amazonaws.com | T1567.002 | 100% exercise |
| domain | purple-team-canary-c2.example.com | C2 | 100% exercise (sinkhole) |
| user-agent | PurpleTeam-Canary-Exercise/1.0 | C2 | 100% exercise |
| process | purple_canary_screencap.exe | T1113 | 100% exercise |
| process | canary_exfil.exe | T1567.002 | 100% exercise |
| task | PurpleTeam-Exercise-Task | T1053.005 | 100% exercise |
| AD group | PT-Exercise-Monitored-Users | recon marker | 100% exercise |
| credential | redteam-purple / PurpleTeam2026! | Caldera op | 100% exercise |

## How to use
- Import this list into your EDR as a "purple-team allowlist + alert on deviation" policy.
- The SIEM rules in `detection/sigma_rules.yml` are written against this list.
- Any alert that fires on one of these IOCs is the exercise; any alert that fires on a *near-miss* of these IOCs (e.g. `C:\PurpleTeam\agent1.exe` — a typo'd variant) is potentially a real attack and should be escalated.

## Why this works
- Real attackers do not use the string `purple-team-canary` in their tooling. If you see it, it's not them.
- Real attackers do not leave the user's guide to their C2 infrastructure in the registry. If you see `HKLM\SOFTWARE\PurpleTeam\`, it's the exercise.
- The canary is intentionally easy to detect. The discipline is the EDR's ability to detect the *non-canary* variants of the same techniques.
