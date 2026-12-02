# Windows Security Log Analysis Report

**Analyst:** Md. Tarikul Islam (`tarikul-cyber30`)  
**Student ID:** `2404030`  
**Course:** Threat Modelling and Security Monitoring Sessional (`SEC 204`)  
**Target Endpoint:** `WIN10-VICTIM` (`192.168.56.30` — Windows 10 Home, Build `19041.6456`)  
**SIEM Integration:** Wazuh Manager (`192.168.56.182` — Agent ID `003`)

---

## Executive Summary

A PowerShell-based forensic analysis of Windows Security Event Logs on `WIN10-VICTIM` (`192.168.56.30`) over a 24-hour window identified `27` failed logon attempts (`Event ID 4625`), `338` successful logons (`Event ID 4624`), and `363` privilege/explicit credential events (`Event ID 4672` and `4648`). Automated brute-force detection (`Detect-BruteForce.ps1`) flagged `19` rapid failed logon attempts from loopback (`::1`) targeting `FakeUser` (generated during controlled SMB authentication testing via `net use`). Additionally, Wazuh Security Configuration Assessment (SCA) highlighted `303` failed CIS Windows 10 Enterprise v4.0.0 checks (`27%` compliance score), including missing account lockout thresholds.

---

## 1. Failed Logon Analysis (`Event ID 4625`)

- **Total Failed Logons (Last 24 Hours):** `27`
- **Simulated Brute-Force Burst:** `10` iterations of `net use \\localhost\C$ /user:FakeUser WrongPassword`

### Top Targeted Accounts
| Username | Failed Attempts |
| :--- | :---: |
| `FakeUser` | `19` |
| `victim10` | `2` |
| `NOUSER` | `2` |

### Brute-Force Detection Output (`Detect-BruteForce.ps1`)
```text
=== POTENTIAL BRUTE-FORCE ATTACKS DETECTED ===
Source IP: ::1 | Failed Attempts: 19
  - Targeted User: FakeUser
```

---

## 2. Successful Logons & Privilege / Lateral Movement Events

- **Total Successful Logons (`Event ID 4624`):** `338`
- **Privilege / Explicit Credential Events (`Event ID 4672` / `4648`):** `363`
- **Event Viewer Verification:** Confirmed `Audit Failure` (`Event ID 4625`), `4648`, `4799`, and `5379` entries inside `Windows Logs -> Security` on `WIN10-VICTIM`.

---

## 3. Wazuh SIEM Correlation (`WIN10-VICTIM` — Agent `003`)

- **CIS Microsoft Windows 10 Enterprise Benchmark v4.0.0:**
  - **Passed:** `117` | **Failed:** `303` | **Not Applicable:** `4` | **Score:** `27%`
  - **Key Hardening Gaps:** Account lockout threshold (`15507`), minimum password length (`15503`), and PowerShell transcription (`155xx`) are currently non-compliant.

---

## 4. Exported Artifacts

- `Detect-BruteForce.ps1` — Automated brute-force threshold detector (`>= 5` failures/hour)
- `Analyze-SecurityLogs.ps1` — Full 24-hour Security log summary script
- `FailedLogons.csv` — CSV export of all `4625` events
- `FailedLogons.html` — HTML report of failed logon activity

---

## 5. Recommendations

1. **Enable Account Lockout Policy:** Configure Account Lockout Threshold (`5` invalid attempts) and Lockout Duration (`15` minutes) to mitigate brute-force attacks.
2. **Restrict Administrative Shares (`C$`):** Limit SMB lateral movement and monitor `Event ID 4648` and `5140` in Wazuh.
3. **Enable PowerShell Script Block & Transcription Logging:** Close CIS benchmark gaps for full command-line visibility.
