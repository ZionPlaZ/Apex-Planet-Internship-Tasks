# Network Security & Vulnerability Assessment Report

**Target Host:** 192.168.56.101 (Metasploitable 2)  
**Assessor:** T S Abhijith  
**Internship Organization:** ApexPlanet Software Pvt. Ltd.  
**Scope:** Host-Only Private Subnet (`192.168.56.0/24`)  

---

## 1. Executive Summary
A comprehensive security assessment was conducted against target host 192.168.56.101 to identify listening network services, underlying operating system versions, and known vulnerabilities. Multiple critical and high-severity issues were discovered, primarily stemming from outdated daemon architectures and legacy unencrypted management protocols.

---

## 2. Port & Service Discovery Summary

| Port | Protocol | State | Service | Software Version | Risk Assessment |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **21** | TCP | Open | FTP | vsftpd 2.3.4 | **Critical** (Known backdoor vulnerable) |
| **22** | TCP | Open | SSH | OpenSSH 4.7p1 Debian | **Medium** (Outdated version, weak ciphers) |
| **80** | TCP | Open | HTTP | Apache httpd 2.2.8 | **High** (Web server misconfiguration) |
| **139/445** | TCP | Open | NetBIOS/SMB | Samba 3.0.20-Debian | **Critical** (Remote command execution vulnerability) |
| **3306** | TCP | Open | MySQL | MySQL 5.0.51a | **High** (Exposed database management port) |

---

## 3. Vulnerability Findings & Remediation

### Finding 01: Legacy vsftpd Service (CVE-2011-2523)
* **Severity:** Critical (CVSS 3.1: 9.8)
* **Description:** The FTP daemon identifies as vsftpd version 2.3.4, which contains an unauthenticated backdoor vulnerability.
* **Impact:** Unauthorized remote command execution with root privileges.
* **Remediation:** Upgrade the vsftpd daemon to the latest supported release or replace with OpenSSH SFTP.

### Finding 02: Unencrypted Authentication Transmission (RFC 959)
* **Severity:** High (CVSS 3.1: 7.5)
* **Description:** Wireshark packet capture demonstrated that port 21 transmits user authentication credentials in cleartext.
* **Impact:** Interception of credentials by local or intermediary network listeners.
* **Remediation:** Enforce TLS encryption using FTPS or deprecate FTP in favor of SFTP.

### Finding 03: Vulnerable Samba Implementation (CVE-2007-2447)
* **Severity:** Critical (CVSS 3.1: 9.8)
* **Description:** Samba version 3.0.20 allows user-input command execution during MS-RPC username manipulation.
* **Impact:** Full system compromise without prior authentication.
* **Remediation:** Apply upstream security patches and isolate SMB services behind strict firewall filtering.

---

## 4. Defensive Hardening Recommendations
1. **Network Segmentation:** Enforce strict access control lists (ACLs) so that administrative ports (22, 3306) are unreachable from public network zones.
2. **Host-Based Firewalls:** Deploy stateful `iptables` rules to drop unsolicited incoming packets by default.
3. **Transport Layer Encryption:** Discontinue all unencrypted services (Telnet, FTP, HTTP) and replace with encrypted alternatives (SSH, SFTP, HTTPS).