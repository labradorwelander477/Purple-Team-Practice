// PT-2026-007 Canary YARA Rules
// Purpose: detect exercise artifacts on disk or in memory.
// These rules match only on the canary strings. They will NOT match real-world
// malware (real attackers do not include "purple-team-canary" in their tooling).

rule PT_Canary_ScreenCap : purple_team_canary
{
    meta:
        description = "Purple-team canary screen-capture file"
        author = "PT-2026-007"
        date = "2026-07-04"
        reference = "canary/files.md"
    strings:
        $pt1 = "purple-team-canary" ascii wide nocase
        $pt2 = "PurpleTeam-Canary-File" ascii wide
        $pt3 = "canary-screen-capture" ascii wide nocase
    condition:
        any of them
}

rule PT_Canary_Exfil : purple_team_canary
{
    meta:
        description = "Purple-team canary exfil script"
        author = "PT-2026-007"
        date = "2026-07-04"
        reference = "canary/iocs.md"
    strings:
        $pt1 = "purple-team-canary-2026" ascii wide
        $pt2 = "PurpleTeam-Canary-Exercise" ascii wide
        $pt3 = "canary_exfil" ascii wide
    condition:
        any of them
}

rule PT_Canary_Operator_Config : purple_team_canary
{
    meta:
        description = "Purple-team Caldera or Sliver config file with canary creds"
        author = "PT-2026-007"
    strings:
        $cred1 = "redteam-purple" ascii
        $cred2 = "PurpleTeam2026!" ascii
    condition:
        any of them
}

rule PT_Canary_Registry : purple_team_canary
{
    meta:
        description = "Registry dump containing purple-team canary keys"
        author = "PT-2026-007"
    strings:
        $reg1 = "\\SOFTWARE\\PurpleTeam\\" ascii wide
        $reg2 = "Exercise_Active" ascii wide
    condition:
        any of them
}

rule PT_Canary_Network : purple_team_canary
{
    meta:
        description = "PCAP or memory dump containing canary C2 traffic"
        author = "PT-2026-007"
    strings:
        $ua = "PurpleTeam-Canary-Exercise/1.0" ascii
        $dom1 = "purple-team-canary-c2.example.com" ascii
        $dom2 = "purple-team-canary-2026.s3.amazonaws.com" ascii
    condition:
        any of them
}
