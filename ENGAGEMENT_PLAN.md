# Purple-Team Engagement Plan
**Version:** 1.0  
**Status:** AWAITING SIGN-OFF  
**Date:** 2026-07-04  
**Authorization level:** Authorized security test against company-owned, in-scope assets

---

## 1. Executive summary

A 3-day, scoped, two-sided exercise to validate that our remote-work endpoint monitoring, EDR, and SIEM detect the techniques real attackers use to (a) gain initial access, (b) persist, (c) steal credentials, (d) exfiltrate, and (e) capture the screen. The "endpoint recording" technique (MITRE T1113) is run last and is wired to a **known-bad signal** (the "canary") so our IR team can distinguish exercise traffic from real attacks with 100% confidence.

## 2. Scope

**IN SCOPE:**
- 3 Windows 11 endpoints: `ENG-WS01`, `ENG-WS02`, `ENG-WS03`
- 1 Windows Server 2022 DC: `ENG-DC01` (read-only ops — no AD object creation)
- 1 cloud-hosted FastAPI server: `https://employee-monitor.corp.local`
- Network segment: `10.50.0.0/24` (VLAN: `CORP-REMOTE-WORK`)
- EDR/SIEM: SentinelOne + Splunk Cloud (`index=endpoint`)
- Time window: **2026-07-15 09:00 → 2026-07-17 17:00 (UTC+0)**

**OUT OF SCOPE (NEVER TOUCH):**
- Production customer data (no exfil of real PII)
- Other employees' endpoints not in the asset list
- Other network segments (`10.51.0.0/24` production, `10.52.0.0/24` finance)
- Cloud control plane (no Azure/AWS console access)
- AD tier-0 systems (Domain Controllers — read-only enumeration only)

## 3. Authorization

This exercise is authorized under engagement ID `PT-2026-007-REMOTE-WORK`. The signed Authorization Letter is in `docs/AUTHORIZATION_TEMPLATE.md`. The Authorization Letter must be signed by **CISO + Legal** before any operator activity. The signed PDF must be uploaded to `evidence/00-Authorization.pdf` and the SHA256 logged in `evidence/SHA256SUMS.txt`.

## 4. Rules of Engagement (RoE)

### 4.1 Hours of operation
- All red-team activity is limited to the engagement window above.
- Activity outside the window is a **stop-work condition** unless an Emergency Operations Change Request (EOCR) is filed and approved.
- If the blue team requests a pause (any time, any reason), red team halts within 60 seconds.

### 4.2 Operator discipline
- **No destructive action.** No data wiping, no ransomware simulation, no `bcdedit`, no firmware modification, no `bcdedit /set {default} bootstatuspolicy ignoreallfailures`.
- **No real data exfil.** All exfil is to the canary S3 bucket (`purple-team-canary-2026.s3.amazonaws.com`).
- **No credential reuse on real services.** The red team uses its own attacker-infrastructure accounts; never the company's actual SSO/MFA credentials.
- **Every operator action is logged** to `evidence/operator_log.md` with timestamp, technique ID, and command run.

### 4.3 Safety mechanisms (the kill switches)
- **Operator kill switch** — `bash scripts/kill_switch.sh` from the red-team box. Revokes Caldera agents, tears down Sliver listeners, deletes implants from disk. Runs in <30 seconds.
- **IR kill switch** — The blue team can pause the exercise at any time by setting registry value `HKLM\SOFTWARE\PurpleTeam\Exercise_Active` to `PAUSED` on any in-scope endpoint. The red team's Caldera agent polls this key every 30 seconds and exits cleanly when set to `PAUSED`.
- **Stop-word** — the phrase `"PURPLE-TEAM-ABORT"` in any SIEM alert or chat message means stop, ask later, do not restart until both team leads agree in `#purple-team-2026`.

### 4.4 Communication
- Primary: `#purple-team-2026` Slack channel (all operator + IR activity posted here in real time)
- Secondary: Conf-call bridge open for the full 3 days
- Emergency: Direct phone tree (operator lead → CISO → IR lead)
- Status meetings: 09:00 (start of day), 12:00 (lunch sync), 17:00 (end of day wrap-up)

## 5. TTP set (the 10 techniques, in order)

The exercise is built on a chained attack narrative: initial access → persistence → credential access → lateral movement → exfiltration → screen capture. The blue team's job is to detect, contain, and respond at each stage.

| # | Phase | TTP | MITRE ID | Tool | Detection target |
|---|-------|-----|----------|------|------------------|
| 1 | Initial Access | Spear-phishing attachment (test macro doc) | T1566.001 | Atomic T1566.001 #1 | Email gateway + EDR on `winword.exe` child processes |
| 2 | Execution | PowerShell from Word | T1059.001 | Atomic T1059.001 #2 | Script-block logging 4104, AMSI, EDR PowerShell telemetry |
| 3 | Persistence | Run-key registry | T1547.001 | Atomic T1547.001 #1 | Sysmon Event 13, canary reg key `HKLM\SOFTWARE\PurpleTeam\Canary` |
| 4 | Persistence | Scheduled task | T1053.005 | Atomic T1053.005 #1 | EDR scheduled task creation events, canary task `PurpleTeam-Exercise-Task` |
| 5 | Defense Evasion | Disable Windows Defender | T1562.001 | Atomic T1562.001 #1 | EDR tamper detection + canary reg key `HKLM\SOFTWARE\PurpleTeam\Defender_Disabled` |
| 6 | Credential Access | LSASS dump (MiniDump) | T1003.001 | Atomic T1003.001 #4 (comsvcs.dll) | EDR LSASS read events, Sysmon Event 10 to `lsass.exe` |
| 7 | Discovery | AD enumeration (net user / net group) | T1087.002 / T1069.002 | Atomic T1087.002 #1 | Sysmon Event 1, command-line logging, canary-named AD group lookup |
| 8 | Lateral Movement | SMB session from `ENG-WS01` → `ENG-WS02` | T1021.002 | Atomic T1021.002 #1 | Splunk correlation: 4624 type 3 from one endpoint to another |
| 9 | Exfiltration | HTTPS upload to canary S3 | T1567.002 | Custom `canary_exfil.py` | EDR network telemetry, canary domain `purple-team-canary-2026.s3.amazonaws.com` |
| 10 | Collection | Screen capture (the canary TTP) | T1113 | Custom `purple_canary_screencap.py` | EDR file-write to `C:\PurpleTeam\canary-screen-capture.png` |

### 5.1 The "known-bad signal" (the canary)

The screen-capture TTP (#10) is the technique that mirrors what real attackers do with a converted MDM-class tool. We use it because (a) the exercise must include a "looks like the new employee-monitor project" component, and (b) it's the technique the IR team needs the most help detecting.

**The canary is the discipline:**

- The screen-capture script writes to a path containing the string `purple-team-canary` — every EDR alert with that string is **certainly exercise traffic**, not a real attacker.
- The exfil endpoint is `purple-team-canary-2026.s3.amazonaws.com` — every network alert to that domain is **certainly exercise traffic**.
- The Caldera operator login uses credentials `redteam-purple` / `PurpleTeam2026!` — if you see those creds used from a non-red-team source IP, **that is a real incident, not the exercise**, and the IR lead must escalate.
- The blue team can grep their SIEM for `purple-team-canary` and get a 100% clean, false-positive-free view of what the exercise actually did.

The detection rules in `detection/sigma_rules.yml` are built around the canary. They produce very high-confidence, very low-volume alerts. The high-volume detection work (PowerShell, scheduled task, LSASS) is left to your existing EDR.

## 6. Reporting cadence

- **Real-time:** Operator posts every TTP start/complete to `#purple-team-2026` with technique ID, target, outcome.
- **Daily 17:00:** Blue team posts a 1-page daily report: what they detected, what they missed, what they contained, what they escalated.
- **End of exercise + 5 business days:** Final report at `FINAL_REPORT.md` (template in this repo).
- **Post-exercise 30 days:** Re-test of all missed detections to verify they were fixed.

## 7. Sign-off block

| Role | Name | Signature | Date |
|------|------|-----------|------|
| CISO | _________________ | _____________ | _________ |
| Legal | _________________ | _____________ | _________ |
| Red-team lead | _________________ | _____________ | _________ |
| Blue-team lead (IR) | _________________ | _____________ | _________ |
| Engineering liaison | _________________ | _____________ | _________ |

**Once all 5 sign, the engagement is active. No operator may run a single command before this document is signed.**

