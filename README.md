# ApexPlanet Cybersecurity Internship 

## Overview
This repository documents the completed technical outcomes, laboratory configurations, security assessments, and defensive implementations for **Task 1 (Foundations of Cybersecurity)** and **Task 2 (Network Security & Scanning)** of the ApexPlanet Software Pvt. Ltd. Cybersecurity & Ethical Hacking Internship Program.

---

## Lab Environment Architecture
* **Hypervisor:** Oracle VirtualBox configured with an isolated Host-Only private network (`192.168.56.0/24`) to prevent external traffic exposure.
* **Attacker Machine:** Kali Linux (`192.168.56.102`) equipped with reconnaissance, scanning, proxy, packet analysis, and cryptographic utilities.
* **Target Machine:** Metasploitable 2 (`192.168.56.101`) deployed as a controlled vulnerable host for port enumeration, protocol inspection, and vulnerability auditing.

---

## Task 1: Foundations of Cybersecurity — Outcomes Delivered
* **Security & Threat Landscape Documentation:** Established foundational coverage of the CIA Triad (Confidentiality, Integrity, Availability), core threat categories (Phishing, Malware, DDoS, SQL Injection, Brute Force, Ransomware), and primary attack vectors (Social Engineering, Wireless Attacks, Insider Threats).
* **Networking Architecture Reference:** Documented the OSI 7-Layer Model and TCP/IP protocol suite, recursive DNS resolution workflows, HTTP vs. HTTPS/TLS encryption mechanics, IPv4 CIDR subnetting, and Network Address Translation (NAT).
* **Linux System Administration Reference:** Compiled a practical command reference covering filesystem navigation, octal and symbolic file permissions, Debian/Kali package management, and socket/interface diagnostics.
* **Applied Cryptography Verification:** Executed and verified symmetric encryption (AES-256-CBC with PBKDF2 key derivation), asymmetric encryption and decryption (2048-bit RSA key pairs), and cryptographic hash integrity checks (MD5 and SHA-256) using OpenSSL.
* **Core Tooling Baseline:** Configured and validated Wireshark for live ICMP packet capture, Nmap for initial host discovery, Burp Suite for local HTTP proxy interception, and Netcat for socket debugging and banner grabbing.
* **Deliverables Completed:** Comprehensive Lab Setup & Foundations Report, Linux & Networking Cheat-Sheet, visual verification screenshots, and a 5-minute video walkthrough demonstrating lab connectivity, OpenSSL operations, and baseline tool execution.

---

## Task 2: Network Security & Scanning — Outcomes Delivered
* **Passive & Active Reconnaissance:** Conducted OSINT footprinting workflows (WHOIS, DNS record enumeration, Google Dorking, Shodan methodology) alongside active ICMP ping sweeps and service banner grabbing across the private lab subnet.
* **Port, Service & OS Enumeration:** Executed Nmap TCP SYN stealth scans, UDP top-port scans, service version detection, OS fingerprinting, and NSE vulnerability script checks against Metasploitable 2, identifying exposed services including FTP (`vsftpd 2.3.4`), SSH (`OpenSSH 4.7p1`), HTTP (`Apache 2.2.8`), NetBIOS/SMB (`Samba 3.0.20`), and MySQL (`MySQL 5.0.51a`).
* **Automated Vulnerability Assessment:** Configured and synchronized Greenbone Vulnerability Management (OpenVAS) to perform full vulnerability scans against the target system, classifying discovered CVEs by CVSS severity (Critical, High, Medium, Low) and mapping actionable remediation controls.
* **Packet Analysis & Threat Inspection:** Captured and inspected live network traffic in Wireshark, proving cleartext credential exposure across unencrypted FTP authentication streams and analyzing TCP SYN flood traffic patterns.
* **Host-Based Firewall Engineering:** Implemented stateful Netfilter (`iptables`) rules enforcing a default-drop inbound policy, whitelisting authorized private-subnet services, and rate-limiting rapid TCP SYN bursts to detect and throttle automated port scans.
* **Deliverables Completed:** Detailed Nmap Scan Analysis, OpenVAS Vulnerability Assessment Report, Wireshark packet inspection evidence, automated firewall hardening ruleset, and a 5-minute demonstration video covering scanning, packet forensics, and scan-blocking defenses.

---

## Task 3: Web Application Security — Outcomes Delivered
- **SQL Injection & Database Hardening:** Exploited union-based SQL injection in DVWA to enumerate database metadata and extract user credentials and MD5 password hashes; demonstrated remediation using parameterized PDO prepared statements (`bindParam`).
- **Cross-Site Scripting (XSS) & Output Sanitization:** Executed Reflected XSS (via URL query parameters) and Stored XSS (persistent guestbook injection) to demonstrate session cookie exposure; mitigated vulnerabilities using context-aware UTF-8 HTML entity encoding (`htmlspecialchars`) and strict Content Security Policy (CSP) headers.
- **Cross-Site Request Forgery (CSRF) & Session Protection:** Crafted an external HTML proof-of-concept exploit to trigger unauthorized administrative password resets via forged GET requests; verified defense using per-session cryptographic anti-CSRF tokens (`hash_equals`) and `SameSite` cookie attributes.
- **File Inclusion (LFI & RFI) & Path Hardening:** Exploited Local File Inclusion via directory traversal to read `/etc/passwd` and demonstrated Remote File Inclusion by executing a remote PHP payload; remediated through strict filename allow-listing and disabling `allow_url_include` in `php.ini`.
- **Web Proxy Interception & Automated Fuzzing (Burp Suite):** Configured Firefox proxy routing (`127.0.0.1:8080`) to intercept and modify live `POST` authentication requests in Burp Proxy, and executed automated credential fuzzing in Burp Intruder to isolate valid login credentials via HTTP redirect response analysis.
- **HTTP Security Headers & Apache Hardening:** Audited baseline response headers and hardened Apache2 (`mod_headers` in `security.conf`) to enforce `Content-Security-Policy`, `X-Frame-Options`, `X-Content-Type-Options`, `Referrer-Policy`, `Permissions-Policy`, and `Strict-Transport-Security` while suppressing server version banners.
