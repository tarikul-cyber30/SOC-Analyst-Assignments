# Week 04 Lab: Windows Log Analysis with PowerShell

**Analyst:** Md. Tarikul Islam (`tarikul-cyber30`) | **Student ID:** `2404030`  
**Course:** Threat Modelling and Security Monitoring Sessional (`SEC 204`)  
**Target VM:** `win_10_test` (`WIN10-VICTIM` — `192.168.56.30`)

---

## 🎯 Objectives

- Query and filter Windows Security Event Logs (`4624`, `4625`, `4648`, `4672`) using `Get-WinEvent`.
- Simulate brute-force authentication failures (`Event ID 4625`) and detect them automatically using PowerShell scripts.
- Correlate endpoint posture and events in the **Wazuh SIEM Dashboard** (`WIN10-VICTIM` Agent `003`).
- Export structured `CSV` and `HTML` incident reports and verify entries in Windows Event Viewer.

---

## 📊 Key Findings Summary

| Metric | Observed Result |
| :--- | :--- |
| **Total Failed Logons (`4625`)** | `27` (`19` targeting `FakeUser` from `::1`) |
| **Total Successful Logons (`4624`)** | `338` |
| **Privilege / Explicit Creds (`4672`/`4648`)** | `363` |
| **Wazuh CIS Windows 10 Score** | `27%` (`117 Passed` / `303 Failed`) |

---

## 📁 Deliverables

- [`Windows-Log-Analysis-Report.md`](./Windows-Log-Analysis-Report.md) — Complete Windows Security Log Analysis Report.
- [`Week-04-Lab-Manual-Windows-Log-Analysis.docx`](./Week-04-Lab-Manual-Windows-Log-Analysis.docx) — A-to-Z Word Lab Manual with explanations and all 10 screenshots.
- [`Detect-BruteForce.ps1`](./Detect-BruteForce.ps1) — Automated brute-force detection script.
- [`Analyze-SecurityLogs.ps1`](./Analyze-SecurityLogs.ps1) — Comprehensive 24-hour Security log summary script.
- [`screenshots/`](./screenshots/) — PowerShell, Wazuh SIEM, and Event Viewer evidence.

---

## 📸 Execution Evidence

1. **Victim VM (`192.168.56.30`) & PowerShell Setup:** ![IP](./screenshots/01-win10-victim-ipconfig.png) ![Setup](./screenshots/02-powershell-setup-4624.png)
2. **Brute-Force Simulation (`4625`) & Aggregation:** ![Simulate](./screenshots/03-simulate-bruteforce-4625.png) ![Summary](./screenshots/04-failed-logons-summary.png)
3. **Automated Detection (`Detect-BruteForce.ps1` & `Analyze-SecurityLogs.ps1`):** ![BruteForce](./screenshots/05-detect-bruteforce-script.png) ![Analyze](./screenshots/08-analyze-security-logs-script.png)
4. **Wazuh SIEM (`WIN10-VICTIM` CIS Benchmark & Events):** ![SCA](./screenshots/06-wazuh-win10-sca-benchmark.png) ![Events](./screenshots/07-wazuh-win10-events.png)
5. **CSV/HTML Export & Event Viewer (`4625`):** ![Export](./screenshots/09-export-csv-html.png) ![EventViewer](./screenshots/10-event-viewer-4625.png)
