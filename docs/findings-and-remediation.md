# Findings and Remediation Guide

| Finding | Priority | Recommended Action |
|---|---|---|
| Directory indexing enabled (`/`, `/./`, `//`, `/%2e/`) | High | Remove `Indexes` from Apache `Options` directives where file listings are unnecessary |
| Path-normalization edge cases | Medium–High | Ensure reverse proxy/WAF and Apache normalize encoded dots and repeated slashes consistently |
| Missing `Content-Security-Policy` | Medium | Deploy an application-appropriate CSP header |
| Missing `Strict-Transport-Security` | Medium (if HTTPS) | Enable HTTPS first, then add HSTS |
| Missing `X-Content-Type-Options`, `Referrer-Policy`, `Permissions-Policy` | Low–Medium | Set `X-Content-Type-Options: nosniff` and restrictive referrer/permissions policies |
| `Apache/2.4.66 (Debian)` banner disclosure | Low / Informational | Review `ServerTokens` and `ServerSignature`, and verify Debian security patch status |

## Notes on False Positives
* Generic Nikto signature warnings referencing legacy products (e.g., Red Hat Linux 9, WebLogic, Web Publisher, Abyss 1.03) should not be reported as confirmed vulnerabilities without independent verification.
