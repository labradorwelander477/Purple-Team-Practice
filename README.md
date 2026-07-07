# Purple-Team Exercise — PT-2026-007-REMOTE-WORK

A 3-day, scoped, two-sided adversary-emulation exercise that validates the company's
detection and response capabilities against the techniques real attackers use
against remote-work environments. Includes a C2 platform (Caldera + Sliver), an
Atomic Red Team TTP driver, a known-bad canary signal for the IR team, and a full
set of detection rules (Sigma, Sysmon, Splunk, YARA).

## Files

- **`ENGAGEMENT_PLAN.md`** — the master document. **Sign this first.**
- **`FINAL_REPORT.md`** — template for the post-exercise report.
- **`canary/`** — the known-bad signal that makes 100% of the exercise traffic identifiable.
- **`runbooks/`** — the blue-team runbook (IR procedures) and the red-team playbook (operator commands).
- **`detection/`** — Sigma rules, Sysmon config, Splunk queries, YARA rules.
- **`scripts/`** — Caldera + Sliver start/stop, canary injector, kill switch, the T1113 canary TTP.
- **`sliver/`** — Sliver operator walkthrough and listener setup.
- **`docs/`** — Authorization template, Rules of Engagement.
- **`evidence/`** — SHA256 integrity log for all artifacts.
- **`logs/`** — TTP-specific evidence log templates.

## 5-minute briefing

1. Read `ENGAGEMENT_PLAN.md` in full.
2. Get CISO + Legal to sign `docs/AUTHORIZATION_TEMPLATE.md`.
3. The red-team operator runs `bash scripts/install_operator.sh` on a clean isolated Linux VM.
4. The blue team imports `detection/sigma_rules.yml` into Splunk and baselines (no alerts yet).
5. The blue team runs `bash scripts/canary_injector.sh` to plant the canary IOCs.
6. The red team runs the 10 TTPs in `runbooks/red_team_playbook.md` in order.
7. The blue team documents detections in `runbooks/blue_team_runbook.md`.
8. Either side can stop with `bash scripts/kill_switch.sh`.

## What makes this exercise safe

- **All exfil goes to a known canary S3 bucket** — never a real destination.
- **All persistence uses canary registry keys** — never real persistence.
- **The screen-capture TTP writes to a canary file path** — never the user's actual files.
- **The Caldera/Sliver credentials are intentionally compromise-able** — so an attacker hitting the operator box triggers our own IOC list.
- **Two kill switches** — operator-side and IR-side, both tested before the exercise.
- **Stop-word `PURPLE-TEAM-ABORT`** — either side can say it, the other side halts within 60 seconds.

## What makes this exercise useful

- **The canary lets the IR team focus on the *non-canary* variants.** Real attackers do not use the string `purple-team-canary` in their tooling. The IR team's job is to catch the variants.
- **The 10-TTP chain is the actual kill chain** — initial access → persistence → credential access → lateral → exfil → collection. If you can detect the chain, you can detect the attacker.
- **The T1113 canary TTP is the trophy shot** — the screen-capture technique is the one that mirrors the legitimate Employee Monitor project. Catching it in <60s proves you can catch a converted MDM-class tool.
- **The post-exercise action items are the deliverable.** A clean run produces 3-5 new SIEM rules, 1-2 new EDR rules, and 1 new YARA rule.

## Author

Generated for PT-2026-007-REMOTE-WORK, 2026-07-04.
