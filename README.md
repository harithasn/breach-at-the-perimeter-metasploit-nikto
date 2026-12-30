# Breach at the Perimeter: Firewall and Proxy Evasion Using Metasploit and Nikto

Course-end cybersecurity project by **Haritha S Nair** (`harithasarachandran@gmail.com`), simulating web server fingerprinting, HTTP method enumeration, directory scanning, User-Agent spoofing, and evasion mode testing against `honeypot.cloudbaba.in` (`203.163.247.52`) using **Kali Linux**, **Metasploit Framework (`v6.4.135-dev`)**, and **Nikto (`v2.6.0`)**, with AI-assisted result analysis.

> **Authorized Lab Scope:** For educational and defensive security testing in authorized environments only.

## Repository Structure

```text
breach-at-the-perimeter-metasploit-nikto/
├── README.md
├── LICENSE
├── .gitignore
├── docs/
│   ├── lab-walkthrough.md
│   └── findings-and-remediation.md
├── scripts/
│   └── run-nikto-scans.sh
└── wordlists/
    └── custompaths.txt
```

## Quick Start

```bash
chmod +x scripts/run-nikto-scans.sh
./scripts/run-nikto-scans.sh 203.163.247.52
```

## Key Observations

* **Target Fingerprinting:** `Apache/2.4.66 (Debian)` on TCP port `80`
* **HTTP Methods:** `OPTIONS`, `HEAD`, `GET`, `POST` (WebDAV disabled)
* **Primary Misconfiguration:** Directory indexing enabled (`/`, `/./`, `//`, `/%2e/`)
* **Hardening Gaps:** Missing `Strict-Transport-Security`, `Content-Security-Policy`, `X-Content-Type-Options`, `Referrer-Policy`, and `Permissions-Policy` headers
