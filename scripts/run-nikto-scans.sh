#!/usr/bin/env bash
set -euo pipefail

TARGET="${1:-203.163.247.52}"
URL="http://${TARGET}"

echo "[*] Baseline Nikto scan..."
nikto -h "${URL}" > scan_using_nikto.txt || true

echo "[*] Nikto scan with spoofed User-Agent..."
nikto -h "${URL}" -useragent "Mozilla/5.0" > web_server_scan.txt || true

echo "[*] Nikto scan with evasion modes 1 (Random URI encoding) and 4 (Prepend long random string)..."
nikto -h "${URL}" -evasion 1,4 > evasion_scan.txt || true

echo "[*] Scans complete."
