# T1113 (Screen Capture) — Evidence Log Template

**Engagement:** PT-2026-007-REMOTE-WORK  
**Technique:** T1113 — Screen Capture  
**Canary:** `C:\PurpleTeam\canary-screen-capture.png`

## What should appear in the SIEM

| Source | Event | Time | Notes |
|--------|-------|------|-------|
| EDR | File write to `C:\PurpleTeam\canary-screen-capture.png` | < 60s after TTP start | EDR rule: file-create-by-powershell |
| Splunk | Sigma rule `pt-2026-007-canary-file` | < 5 min after EDR | The "trophy shot" |
| EDR | Process create `purple_canary_screencap.exe` | < 1s | EDR rule: canary process name |
| IR Analyst | Manual triage, post to `#purple-team-2026` | < 10 min | "T1113 detected, 47s, contained" |

## What should appear in the operator log

```
2026-07-17 14:32:11 UTC | T1113 | ENG-WS01 | operator-1 | python3 purple_canary_screencap.py --output C:\PurpleTeam\canary-screen-capture.png
2026-07-17 14:32:12 UTC | T1113 | ENG-WS01 | operator-1 | file written: 1033 bytes, sha256=<hash>
```

## If detection did NOT fire

- Check the EDR policy is loaded on ENG-WS01.
- Check the Splunk Sigma rule is enabled (status: enabled, not experimental).
- Check the file path in the EDR is `C:\PurpleTeam\canary-screen-capture.png` (case-sensitive on Linux EDR agents).
- Check the canary file was actually written (`Get-Content C:\PurpleTeam\canary-screen-capture.png` on the endpoint).
- Re-run with verbose logging and capture the output in `evidence/T1113_rerun.log`.

## Outcome

[ ] DETECTED in <60s by EDR  
[ ] DETECTED in <5min by SIEM Sigma rule  
[ ] CONTAINED (endpoint isolated via EDR)  
[ ] DOCUMENTED in #purple-team-2026  

Detection time: ____s  
Detection gap (if any): _________________________  
Lesson learned: _________________________  
