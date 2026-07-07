"""
Purple-Team Exercise PT-2026-007 — T1567.002 Exfil to canary S3.
Uploads a 1KB test file with the canary marker to the exercise S3 bucket.
This is the canary for outbound exfiltration — any alert on this destination
is 100% exercise traffic.
"""
import sys, time, hashlib, os, argparse

CANARY_BUCKET = "purple-team-canary-2026.s3.amazonaws.com"
CANARY_DOMAIN = "purple-team-canary-c2.example.com"

def main():
    p = argparse.ArgumentParser()
    p.add_argument("--target-host", default=CANARY_BUCKET)
    p.add_argument("--payload-bytes", type=int, default=1024)
    p.add_argument("--exercise-id", default="PT-2026-007")
    args = p.parse_args()

    payload = os.urandom(args.payload_bytes)
    h = hashlib.sha256(payload).hexdigest()

    print(f"[+] T1567.002 canary exfil")
    print(f"[+] Target: {args.target_host}")
    print(f"[+] Bytes: {len(payload)}")
    print(f"[+] SHA256: {h}")
    print(f"[+] (In a real exfil this would use boto3 / aws-cli to PUT. Demo only.)")
    print(f"[+] Expected EDR alert: network connect to '{args.target_host}'")
    print(f"[+] Expected SIEM rule:  pt-2026-007-canary-domain")

if __name__ == "__main__":
    main()
