# Web Application Security Assessment Report
	
**Target Application:** Damn Vulnerable Web Application (DVWA v1.10)  
**Assessor:** T S Abhijith  
**Internship Organization:** ApexPlanet Software Pvt. Ltd.  
**Framework Reference:** OWASP Top 10:2025  

---

## 1. Executive Summary
A controlled web application penetration test was executed against DVWA hosted on Kali Linux (`127.0.0.1/dvwa`). Assessment workflows covered SQL Injection, Reflected and Stored Cross-Site Scripting (XSS), Cross-Site Request Forgery (CSRF), Local/Remote File Inclusion (LFI/RFI), automated credential fuzzing via Burp Suite Intruder, and Apache HTTP security header hardening.

---

## 2. Vulnerability Findings & Proof of Concept

| ID | Vulnerability | OWASP Category | Severity | Exploitation Proof | Primary Remediation |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **VULN-01** | Union-Based SQL Injection | A05:2025 Injection | **Critical** | Extracted `users` table credentials (`admin`, `gordonb`, etc.) | PDO Prepared Statements (`bindParam`) |
| **VULN-02** | Stored & Reflected XSS | A05:2025 Injection | **High** | Executed arbitrary JS reading `document.cookie` | `htmlspecialchars()` + strict CSP header |
| **VULN-03** | Cross-Site Request Forgery | A01:2025 Broken Access Control | **High** | Forged GET request changed admin password silently | Per-session anti-CSRF token + `SameSite=Strict` |
| **VULN-04** | Local & Remote File Inclusion | A05:2025 Injection | **Critical** | Read `/etc/passwd` (LFI) & executed remote PHP (RFI) | Strict file allow-list & `allow_url_include = Off` |
| **VULN-05** | Missing HTTP Security Headers | A02:2025 Security Misconfiguration | **Medium** | Baseline `curl -I` lacked CSP, XFO, and nosniff | Configured `mod_headers` in `security.conf` |

---

## 3. Detailed Technical Findings & Mitigations

### 3.1 SQL Injection (`vulnerabilities/sqli/`)
* **Evidence:** sqli_user_dump.png
* **Root Cause:** Direct interpolation of `$_REQUEST['id']` into the SQL query string.
* **Fix Verified:** Implemented parameterized PDO queries; re-testing with `1' UNION SELECT...` returned zero unauthorized rows.

### 3.2 Cross-Site Scripting (`vulnerabilities/xss_r/` & `xss_s/`)
* **Evidence:** xss_reflected_stored.png
* **Root Cause:** Unescaped reflection and database storage of HTML/JavaScript tags.
* **Fix Verified:** Applied UTF-8 HTML entity encoding and enforced `Content-Security-Policy` headers.

### 3.3 Cross-Site Request Forgery (`vulnerabilities/csrf/`)
* **Evidence:** csrf_password_reset.png
* **Root Cause:** Password update endpoint accepted state-changing GET parameters without anti-CSRF token verification.
* **Fix Verified:** Enforced cryptographic `user_token` validation via `hash_equals()`.

### 3.4 File Inclusion & Burp Suite Fuzzing
* **Evidence:** lfi_rfi_execution.png , rfi_poc.txt.png & burp_intruder_fuzz.png
* **Mitigation:** Enforced strict filename allow-listing in PHP and disabled `allow_url_include`.

### 3.5 Apache Security Headers Hardening
* **Evidence:**  securityheaders_audit.png & apache_headers_curl.png`
* **Mitigation:** Enabled `mod_headers` and configured `X-Frame-Options`, `X-Content-Type-Options`, `Content-Security-Policy`, `Referrer-Policy`, and `Permissions-Policy`.