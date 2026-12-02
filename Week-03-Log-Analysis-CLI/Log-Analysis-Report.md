# Apache Web Server Log Analysis Report

**Analyst:** Md. Tarikul Islam (`tarikul-cyber30`)  
**Student ID:** `2404030`  
**Course:** Threat Modelling and Security Monitoring Sessional (`SEC 204`)  
**Environment:** Kali Linux (`kali_lx` — `192.168.56.20`)  
**Log File:** `access.log` (`2.3 MB`, `10,000` requests)

---

## Executive Summary

An investigation of `10,000` Apache Combined Log Format entries from `access.log` (`1,753` unique source IPs, `2,620.01 MB` total bandwidth) revealed predominantly normal `GET` traffic (`99.52%`) with `9,126` successful `HTTP 200` responses. However, `213` `HTTP 404` responses included automated reconnaissance probes targeting WordPress administration and registration endpoints (`/wp/wp-admin/`, `/wp-login.php`, `/wp-login.php?action=register`), as well as `5` requests containing SQL-related keywords (`union|select|insert|drop`). No Nikto user-agent scans, XSS payloads, or directory traversal attempts were observed in this dataset.

---

## 1. Traffic Overview

### Total Requests
- **Answer:** `10,000` requests
```bash
wc -l access.log
```

### Unique IP Addresses
- **Answer:** `1,753` unique IPs
```bash
awk '{print $1}' access.log | sort -u | wc -l
```

### Top 10 IP Addresses
```text
482 66.249.73.135
364 46.105.14.53
357 130.237.218.86
273 75.97.9.59
113 50.16.19.13
102 209.85.238.199
 99 68.180.224.225
 84 100.43.83.137
 83 208.115.111.72
 82 198.46.149.143
```
```bash
awk '{print $1}' access.log | sort | uniq -c | sort -rn | head -10
```

---

## 2. HTTP Status Code Analysis

### Status Code Distribution
| Status Code | Meaning | Count |
| :---: | :--- | ---: |
| `200` | OK | `9,126` |
| `304` | Not Modified | `445` |
| `404` | Not Found | `213` |
| `301` | Moved Permanently | `164` |
| `206` | Partial Content | `45` |
| `500` | Internal Server Error | `3` |
| `416` | Range Not Satisfiable | `2` |
| `403` | Forbidden | `2` |

### Top 5 URLs with `404` Errors (`213` total)
```text
61 /files/logstash/logstash-1.3.2-monolithic.jar
32 /presentations/logstash-puppetconf-2012/images/office-space-printer-beat-down-gif.gif
 6 /wp/wp-admin/
 6 /wp-login.php?action=register
 6 /wp-login.php
```
**Security Analysis:** While the top two `404` paths represent broken/moved presentation and download links, the repeated requests to `/wp/wp-admin/`, `/wp-login.php`, and `/wp-login.php?action=register` indicate automated WordPress reconnaissance and credential-probing bots.

---

## 3. Security & Attack Pattern Analysis

| Attack Category | Command Pattern | Matches | Assessment |
| :--- | :--- | :---: | :--- |
| **Nikto Scanning** | `grep -i "nikto" access.log \| wc -l` | `0` | No Nikto scanner user-agent detected |
| **SQL Injection (Broad)** | `grep -iE "(union\|select\|insert\|drop)" access.log \| wc -l` | `5` | 5 keyword hits (`insert`/`drop`), `0` `union`/`select` |
| **XSS Attempts** | `grep -iE "(<script\|javascript:\|onerror=)" access.log \| wc -l` | `0` | No reflected XSS payloads observed |
| **Directory Traversal** | `grep -E "(\.\./\|\.\.%2[Ff])" access.log \| wc -l` | `0` | No path traversal attempts observed |

---

## 4. Traffic by Time, HTTP Methods & Bandwidth

### Peak Traffic Hours (Top 5)
| Hour (UTC) | Requests |
| :---: | ---: |
| `14:00` | `498` |
| `15:00` | `496` |
| `19:00` | `493` |
| `20:00` | `486` |
| `17:00` | `484` |

### HTTP Method Distribution
| Method | Count |
| :--- | ---: |
| `GET` | `9,952` |
| `HEAD` | `42` |
| `POST` | `5` |
| `OPTIONS` | `1` |

### Total Bandwidth Consumed
- **Total Bandwidth:** `2,620.01 MB` (~`2.56 GB`)

---

## 5. Privacy & Output Artifacts

- **IP Anonymization (`sed`):** Masked the final IPv4 octet with `XXX` (`sed 's/\([0-9]\{1,3\}\.\)\{3\}[0-9]\{1,3\}/\1XXX/' access.log`).
- **Generated Files:**
  - `unique_ips.txt` — `1,753` unique client IP addresses
  - `suspicious_ips.txt` — `0` high-confidence exploit IPs (Nikto/SQLi/XSS/Traversal)
  - `urls.txt` — `1,498` unique requested URLs

---

## 6. Recommendations

1. **Rate-Limit & Block Admin Probing:** Configure Fail2Ban / WAF rules to block repeated `404` probes against `/wp-admin/` and `/wp-login.php`.
2. **Investigate `500` & `403` Responses:** Review the `3` `HTTP 500` server errors and `2` `HTTP 403` forbidden events to ensure no application crash or unauthorized access occurred.
3. **Centralize Logs into Wazuh:** Forward Apache `access.log` and `error.log` to the Wazuh SIEM (`192.168.56.182`) for real-time alerting.
