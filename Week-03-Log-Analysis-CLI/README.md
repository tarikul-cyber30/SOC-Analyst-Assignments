# Week 03 Lab: Log Analysis with CLI Tools

**Analyst:** Md. Tarikul Islam (`tarikul-cyber30`) | **Student ID:** `2404030`  
**Course:** Threat Modelling and Security Monitoring Sessional (`SEC 204`)  
**Environment:** Kali Linux (`kali_lx` — `~/soc-labs/week3`)

---

## 🎯 Objectives

- Parse and analyze Apache Combined Log Format (`access.log` — `10,000` requests) using Linux CLI tools (`grep`, `awk`, `sed`, `cut`, `sort`, `uniq`, `wc`, `tr`).
- Identify top talkers, HTTP status code anomalies (`404`, `500`, `403`), peak traffic hours, HTTP methods, and total bandwidth.
- Hunt for web attack signatures (Nikto, SQL Injection, XSS, Directory Traversal, WordPress probing).
- Produce anonymized log outputs and a structured security report.

---

## 📊 Key Findings Summary

| Metric | Observed Result |
| :--- | :--- |
| **Total Requests** | `10,000` |
| **Unique Client IPs** | `1,753` |
| **Unique URLs** | `1,498` |
| **Total Bandwidth** | `2,620.01 MB` |
| **HTTP `200` / `404` / `500`** | `9,126` / `213` / `3` |
| **Suspicious Probes** | `/wp/wp-admin/`, `/wp-login.php`, `5` SQL-keyword hits |

---

## 📁 Deliverables

- [`Log-Analysis-Report.md`](./Log-Analysis-Report.md) — Complete Apache Log Analysis Report.
- [`Week-03-Lab-Manual-Log-Analysis-CLI.docx`](./Week-03-Lab-Manual-Log-Analysis-CLI.docx) — A-to-Z Word Lab Manual with step-by-step explanations and screenshots.
- [`screenshots/`](./screenshots/) — All 9 verified Kali Linux CLI execution screenshots.

---

## 📸 Execution Evidence

1. **Log Download & Format Check:** ![Download](./screenshots/01-download-access-log.png) ![Verify](./screenshots/02-verify-log-format.png)
2. **Traffic & `404` URL Analysis:** ![Traffic](./screenshots/03-traffic-status-overview.png) ![404 URLs](./screenshots/04-top-404-urls.png)
3. **Attack Pattern Hunting (`grep`):** ![Attacks](./screenshots/05-attack-detection-grep.png)
4. **Peak Hours, Methods, Bandwidth & `sed` Masking:** ![Time & Bandwidth](./screenshots/06-time-methods-bandwidth.png) ![Sed Masking](./screenshots/07-sed-ip-anonymization.png)
5. **Generated Output Files:** ![Generate](./screenshots/08-generate-output-files.png) ![Verify](./screenshots/09-verify-output-counts.png)
