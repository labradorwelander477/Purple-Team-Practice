# Authorization Letter — Purple-Team Exercise PT-2026-007-REMOTE-WORK

**THIS DOCUMENT IS A LEGAL AUTHORIZATION FOR SECURITY TESTING. IT MUST BE SIGNED BY CISO AND LEGAL BEFORE ANY OPERATOR ACTIVITY.**

---

**Engagement ID:** PT-2026-007-REMOTE-WORK  
**Engagement window:** 2026-07-15 09:00 → 2026-07-17 17:00 (UTC+0)  
**Test type:** Purple-team adversary emulation (authorized security test)

## Authorization

The undersigned hereby authorize the named red-team operators to conduct the security testing described in `ENGAGEMENT_PLAN.md` against the in-scope assets listed in Section 2 of that document, for the purpose of validating detection and response capabilities.

The authorization is subject to:
1. The Rules of Engagement in `ENGAGEMENT_PLAN.md` Section 4.
2. The TTP set in `ENGAGEMENT_PLAN.md` Section 5.
3. The kill-switch procedures in `runbooks/red_team_playbook.md` and `sliver/KILL_SWITCH.md`.
4. The data-handling rules (no real production data, all exfil to canary bucket, canary credentials in `ENGAGEMENT_PLAN.md`).

## Signatures

| Role | Name | Signature | Date |
|------|------|-----------|------|
| CISO | _________________ | _____________ | _________ |
| Legal | _________________ | _____________ | _________ |
| Red-team lead | _________________ | _____________ | _________ |
| Blue-team lead (IR) | _________________ | _____________ | _________ |
| Engineering liaison | _________________ | _____________ | _________ |

## Pre-engagement checklist

- [ ] All 5 signatures obtained
- [ ] Signed PDF uploaded to `evidence/00-Authorization.pdf`
- [ ] SHA256 of signed PDF added to `evidence/SHA256SUMS.txt`
- [ ] Both team leads have read `ENGAGEMENT_PLAN.md` in full
- [ ] IR team has baselined EDR + SIEM (no canary alerts before the exercise starts)
- [ ] Kill switch tested and verified working (operator side + IR side)
- [ ] Communication channels tested: Slack `#purple-team-2026`, conf call, phone tree
- [ ] Out-of-band escalation list confirmed (CISO direct contact for "real incident" scenarios)
- [ ] Rollback plan documented: `evidence/rollback_plan.md`
