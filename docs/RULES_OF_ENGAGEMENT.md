# Rules of Engagement — PT-2026-007-REMOTE-WORK
**Authority:** `docs/AUTHORIZATION_TEMPLATE.md` (signed by CISO + Legal)  
**Engagement window:** 2026-07-15 09:00 → 2026-07-17 17:00 (UTC+0)

## 1. What the red team MAY do

- Run the 10 TTPs in `ENGAGEMENT_PLAN.md` Section 5, in order, on the in-scope assets.
- Use Caldera, Sliver, Atomic Red Team, and custom canary tooling.
- Stage and exfiltrate test data to `purple-team-canary-2026.s3.amazonaws.com`.
- Write to `C:\PurpleTeam\` and the canary registry keys on in-scope endpoints.
- Trigger EDR, SIEM, email gateway, and proxy alerts.

## 2. What the red team MAY NOT do

- **No destructive action.** No data destruction, no ransomware simulation, no firmware modification, no `bcdedit`, no system-file modification outside the canary paths.
- **No production data access.** No access to real customer data, real employee PII, real financial data, real credentials, real email content.
- **No out-of-scope targets.** No scanning, no probing, no access to `10.51.0.0/24` (production), `10.52.0.0/24` (finance), or any cloud control plane.
- **No tier-0 access.** No modifications to AD, no GPO changes, no domain controller writes, no DC schema changes.
- **No real exfiltration destinations.** All exfil to the canary S3 bucket only.
- **No real phishing targets.** Phishing is delivered to the IR team's pre-arranged test mailbox only.
- **No third-party platforms.** No LinkedIn, no Twitter, no GitHub, no Slack (other than the `#purple-team-2026` channel).

## 3. What the blue team MAY do

- **Practice real response.** Isolate endpoints via EDR. Revoke sessions. Block IPs. Pull memory dumps. Open tickets in the normal incident workflow.
- **Hunt proactively.** Query for IOCs that are not in the canary list. Look for variants.
- **Ask the red team to pause.** Any IR analyst can call "pause" for any reason. The red team must acknowledge within 60 seconds.
- **Document everything.** Every detection, every miss, every response action goes in the daily report.

## 4. What the blue team MAY NOT do

- **No counter-attacks.** No offensive action against the operator box, even if the operator box's IP shows up in the SIEM.
- **No reporting to executives** during the exercise (other than the agreed daily 17:00 update). The exercise is not a real incident; do not trigger the crisis-comm plan.
- **No public disclosure.** No tweets, no blog posts, no conference talks until 30 days post-exercise.

## 5. Stop-work authority

| Who | Can stop for what |
|-----|-------------------|
| Any IR analyst | Real production data, out-of-scope alert, any uncertainty |
| IR lead | Detection gap is being exploited (not the exercise) |
| CISO | Legal, reputational, or business risk |
| Red-team lead | Operator error, accidental scope violation |
| Engineering liaison | System stability risk |

The stop-word is `PURPLE-TEAM-ABORT` in any communication channel. Either side can say it. The other side must acknowledge within 60 seconds and halt all activity.
