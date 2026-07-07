"""
Purple-Team Exercise PT-2026-007 — T1113 Screen Capture (the canary TTP).

This is the canary version of the screen-capture technique. It writes a file
with a known canary string in the path and in the file metadata, so the
blue team's SIEM rules (purple_team_canary_file_write, PT_Canary_ScreenCap YARA)
fire with 100% certainty that this is exercise traffic, not a real attack.

Operator runs this on the target endpoint via the Caldera agent or directly.
"""
import sys, time, json, hashlib, os, argparse

CANARY_PATH = "C:\\PurpleTeam\\canary-screen-capture.png"
CANARY_HEADER = b"PurpleTeam-Canary-File: true\nPurpleTeam-Canary-Exercise: PT-2026-007\n"

def main():
    p = argparse.ArgumentParser()
    p.add_argument("--output", default=CANARY_PATH)
    p.add_argument("--exercise-id", default="PT-2026-007")
    p.add_argument("--operator", default=os.environ.get("USER", "operator-1"))
    args = p.parse_args()

    out_path = args.output
    os.makedirs(os.path.dirname(out_path), exist_ok=True)

    # Minimal valid 1x1 PNG with canary metadata in tEXt chunk
    # (the blue team's EDR should fire on the file write alone; the metadata
    # is for forensic confirmation that the file came from the canary)
    metadata = {
        "exercise_id": args.exercise_id,
        "operator": args.operator,
        "technique": "T1113",
        "canary": True,
        "ts": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
    }
    body = CANARY_HEADER + json.dumps(metadata, indent=2).encode() + b"\n"
    # Fake PNG header (8 bytes), then canary payload (EDR will still fire on file write)
    png_fake = b"\x89PNG\r\n\x1a\n" + body
    with open(out_path, "wb") as f:
        f.write(png_fake)

    h = hashlib.sha256(png_fake).hexdigest()
    print(f"[+] Wrote {out_path} ({len(png_fake)} bytes, sha256={h})")
    print(f"[+] Canary metadata: {metadata}")
    print(f"[+] Expected EDR alert: file_write to '{out_path}'")
    print(f"[+] Expected SIEM rule:  pt-2026-007-canary-file")
    print(f"[+] Expected YARA rule:  PT_Canary_ScreenCap")

if __name__ == "__main__":
    main()
