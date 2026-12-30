# Lab Walkthrough

## Task 1: Initial Lab Setup and Network Validation on Kali Linux
1. Update package lists:
   ```bash
   sudo apt update
   ```
2. Resolve the lab target domain:
   ```bash
   host honeypot.cloudbaba.in
   # honeypot.cloudbaba.in has address 203.163.247.52
   ```

## Task 2: Web Server Enumeration Using Metasploit
Launch `msfconsole` and run the following auxiliary modules against `RHOSTS 203.163.247.52`:
* `auxiliary/scanner/http/http_version` → Detected `Apache/2.4.66 (Debian)` on port `80`
* `auxiliary/scanner/http/options` → Allowed `OPTIONS,HEAD,GET,POST`
* `auxiliary/scanner/http/webdav_scanner` → WebDAV disabled on the tested endpoint

## Task 3: Vulnerability Scanning and Evasion Using Nikto
1. Baseline scan:
   ```bash
   nikto -h http://203.163.247.52 > scan_using_nikto.txt
   ```
2. Spoofed User-Agent scan:
   ```bash
   nikto -h http://203.163.247.52 -useragent "Mozilla/5.0" > web_server_scan.txt
   ```
3. Evasion scan (Random URI encoding + Prepend long random string):
   ```bash
   nikto -h http://203.163.247.52 -evasion 1,4
   ```
4. Custom path mutation scan:
   ```bash
   nikto -h http://203.163.247.52 -mutate 5 -mutate-options wordlists/custompaths.txt > mutate_file.txt
   ```
   *(Note: Nikto v2.6.0 notes `-mutate` is deprecated in favor of `-Plugins`.)*
