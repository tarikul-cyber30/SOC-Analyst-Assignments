# Week 02 Lab: Building Your SOC Home Lab (pfSense + Wazuh SIEM + Kali + Win 10)

**Analyst:** Md. Tarikul Islam (`tarikul-cyber30`) | **Student ID:** `2404030`  
**Course:** Threat Modelling and Security Monitoring Sessional (`SEC 204`)  
**Host Environment:** Lenovo IdeaPad (Core i7, 16 GB RAM, Oracle VirtualBox)

---

## 🌐 Network Architecture

```mermaid
flowchart TB
    Internet(("Internet / NAT")) <-->|WAN: 10.0.2.15| pfSense["pfSense Firewall<br/>LAN: 192.168.56.1/24"]
    pfSense <-->|Host-Only 192.168.56.0/24| Wazuh["Wazuh SIEM Server<br/>Ubuntu 24.04 | 192.168.56.182"]
    pfSense <-->|Host-Only 192.168.56.0/24| Kali["Kali Linux Attacker<br/>192.168.56.20"]
    pfSense <-->|Host-Only 192.168.56.0/24| Win10["Windows 10 Victim<br/>192.168.56.30"]
    Host["Main Windows 11 Host<br/>Host-Only: 192.168.56.254<br/>(PuTTY / MobaXterm / FileZilla)"] <-->|SSH / HTTPS / Agent| Wazuh
    Kali -.->|Wazuh Agent| Wazuh
    Win10 -.->|Wazuh Agent| Wazuh
```

---

## 🖥️ Lab Inventory

| VM / Machine | Role | OS | RAM / CPU | IP Address |
| :--- | :--- | :--- | :--- | :--- |
| `pfsense_firewall` | Firewall / Gateway | FreeBSD (pfSense 2.9.0) | 1024 MB / 1 CPU | WAN: `10.0.2.15` / LAN: `192.168.56.1` |
| `Ubuntu24_Wazuh_Server` | SIEM Server | Ubuntu 24.04.4 LTS | 4–6 GB / 2 CPUs | `192.168.56.182` |
| `kali_lx` | Attacker + Agent | Kali GNU/Linux 2026.3 | 2048 MB / 2 CPUs | `192.168.56.20` |
| `win_10_test` | Victim + Agent | Windows 10 Home | 4096 MB / 2 CPUs | `192.168.56.30` |
| `Main-Windows-Host` | Host PC + Agent | Windows 11 Pro | 16 GB / Core i7 | `192.168.56.254` |

---

## 📁 Deliverables in This Folder

- [`Week-02-Lab-Manual-SOC-Home-Lab.docx`](./Week-02-Lab-Manual-SOC-Home-Lab.docx) — Complete A-to-Z Lab Manual with all 20+ screenshots and Remote Admin guide (PuTTY, MobaXterm, FileZilla).
- [`screenshots/`](./screenshots/) — Step-by-step screenshots for VirtualBox, pfSense, Wazuh, Kali, and Windows 10.
