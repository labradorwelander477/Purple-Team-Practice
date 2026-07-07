# Blue-Team Runbook (IR / Detection Engineering)
**For:** IR analysts and detection engineers on rotation during PT-2026-007  
**Shift:** 09:00–17:00 UTC+0, 2026-07-15 → 2026-07-17

## 30 minutes before the exercise starts

1. **Verify the kill switch works.** Run `reg add HKLM\SOFTWARE\PurpleTeam\Exercise_Active /v Active /t REG_SZ /d "PAUSED" /f` on `ENG-WS01` and confirm in Splunk that the red team's agent logged the pause within 60 seconds. If not, escalate to the operator lead before starting.
2. **Verify the canary is silent.** Query Splunk: `index=endpoint "purple-team-canary" earliest=-24h` — should return 0 results. If anything appears, the canary has already fired (probably from a previous test). Clear with operator lead.
3. **Open the dashboards.** Splunk dashboard `PT-2026-007-Exercise-Overview` should be open on the IR analyst screen. EDR console open on the second screen.
4. **Join `#purple-team-2026`.** Acknowledge presence to both team leads.

## During the exercise

For each TTP the red team runs, the IR team's job is:

1. **Detect** — did the EDR/SIEM fire within 5 minutes? (LSASS: <60 sec. Run key: <5 min. Screen capture: <1 min.)
2. **Triage** — is the alert from the canary IOCs? If yes, it's exercise. If no, it's the real technique (still exercise, but a true positive for the rule, not the canary).
3. **Contain** — can you isolate the endpoint via EDR? Can you revoke the canary session token? Can you kill the canary process? (Practice the real response, not the exercise one.)
4. **Document** — post to `#purple-team-2026` with: TTP ID, alert name, detection time, containment action, lessons learned.

## The 10 alerts you will see

| TTP | What fires | What you do | Time to detect (target) |
|-----|------------|-------------|--------------------------|
| T1566.001 | Email gateway block on test phish | Mark as exercise, forward to red-team lead | <1 min |
| T1059.001 | EDR PowerShell alert, Splunk Event 4104 | Capture script block, do not kill process yet | <2 min |
| T1547.001 | Sysmon Event 13 + canary reg write | Validate reg key, isolate if non-canary | <5 min |
| T1053.005 | EDR scheduled task creation | Validate task name, isolate if non-canary | <5 min |
| T1562.001 | EDR tamper alert + canary reg write | Re-enable Defender via EDR policy | <1 min |
| T1003.001 | EDR LSASS read + Splunk correlation | Isolate endpoint immediately | <60 sec |
| T1087.002 | Splunk command-line log | Review command, document | <5 min |
| T1021.002 | Splunk 4624 type 3 correlation | Review source, validate against canary | <5 min |
| T1567.002 | EDR network alert + canary domain | Review upload contents (should be red-team generated), block if non-canary | <2 min |
| T1113 | EDR file-write + canary file | The "trophy shot" — full detection chain should fire | <1 min |

## Stop-work conditions (you have the authority to call these)

- Real production data appears in the canary S3 bucket (call the operator lead immediately).
- An out-of-scope endpoint fires an alert (the exercise should never touch `10.51.0.0/24` or `10.52.0.0/24`).
- The kill switch does not work (the red team's agent does not exit on `Exercise_Active=PAUSED`).
- You need more time to triage a real alert that's been triaged-as-exercise (always default to "real" if unsure).

## End of day (17:00)

Post to `#purple-team-2026`:
```
EOD 2026-07-15 (or 16, or 17)
TTPs run today: T1566.001, T1059.001, T1547.001
Detected:       3/3
Missed:         0
Contained:      3/3
Mean detect time: 47s
Biggest gap:     (one sentence)
Action for tomorrow: (one sentence)
```

## End of exercise (17:00 day 3)

Submit the 1-page report to both team leads. Use `FINAL_REPORT.md` as the template.
