# PT-2026-007-REMOTE-WORK — Final Report
**Date:** 2026-07-17 (end of exercise)  
**Author:** [red-team lead] + [blue-team lead]  
**Status:** DRAFT

---

## 1. Executive summary

[1 paragraph: did we detect the techniques we expected to detect? what's the gap? what changed?]

## 2. Detection scorecard

| TTP | Technique | Detected (Y/N) | Mean time to detect | Contained (Y/N) | SIEM rule | EDR rule |
|-----|-----------|----------------|----------------------|------------------|-----------|----------|
| T1566.001 | Spear-phishing | | | | | |
| T1059.001 | PowerShell | | | | | |
| T1547.001 | Run-key persistence | | | | | |
| T1053.005 | Scheduled task | | | | | |
| T1562.001 | Disable Defender | | | | | |
| T1003.001 | LSASS dump | | | | | |
| T1087.002 | AD enumeration | | | | | |
| T1021.002 | SMB lateral | | | | | |
| T1567.002 | Exfil to S3 | | | | | |
| T1113 | Screen capture (canary) | | | | | |

**Total detection rate:** X/10 (Y%)  
**Total containment rate:** X/10 (Y%)  
**Mean time to detect (all TTPs):** Xs  
**Mean time to contain (all TTPs):** Xs

## 3. Detections that worked

[Detail each high-fidelity detection: which rule, why it fired, what the IR team did.]

## 4. Detection gaps

[Detail each miss: which TTP, why the rule did not fire, root cause, fix.]

## 5. New IOCs added to the SIEM

[List of canary variants the IR team discovered. These become real rules in the next iteration.]

## 6. Action items

| # | Action | Owner | Due |
|---|--------|-------|-----|
| 1 | | | |
| 2 | | | |
| 3 | | | |

## 7. Sign-off

| Role | Name | Signature | Date |
|------|------|-----------|------|
| Red-team lead | | | |
| Blue-team lead | | | |
| CISO | | | |
