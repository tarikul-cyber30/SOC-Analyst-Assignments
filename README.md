# 🛡️ SOC Analyst Assignments

[![Module](https://img.shields.io/badge/Program-SOC%20Training%20Program-0A66C2?style=for-the-badge)](https://github.com/icdfa/soc-training-program)
[![Focus](https://img.shields.io/badge/Focus-Threat%20Intelligence%20%26%20MITRE%20ATT%26CK-D90429?style=for-the-badge)](https://attack.mitre.org/)
[![Author](https://img.shields.io/badge/Author-tarikul--cyber30-181717?style=for-the-badge&logo=github)](https://github.com/tarikul-cyber30)

A structured repository documenting hands-on **Security Operations Center (SOC)** analyst labs, threat intelligence reports, MITRE ATT&CK mappings, and detection engineering exercises.

---

## 📂 Repository Structure

```text
SOC-Analyst-Assignments/
├── README.md
├── .gitignore
├── Week-01-Threat-Intelligence-Research/
│   ├── README.md                     # Lab overview, objectives, & visual evidence
│   ├── SolarWinds-Threat-Report.md   # Full Threat Intelligence Report (APT29 / SUNBURST)
│   ├── SolarWinds-Attack.json        # MITRE ATT&CK Navigator Layer (Enterprise v14)
│   ├── solarwinds-iocs.json          # STIX 2.1 IOC Bundle
│   ├── Week-01-Lab-Manual-SolarWinds-OpenCTI.docx
│   └── screenshots/                  # MITRE ATT&CK & OpenCTI screenshots
└── Week-02-Home-Lab-Setup/
    ├── README.md                     # Architecture diagram & VM inventory
    ├── Week-02-Lab-Manual-SOC-Home-Lab.docx
    ├── network diagram/              # Lab network topology diagram
    └── screenshots/                  # pfSense, Wazuh, Kali, & Win 10 screenshots
└── Week-03-Log-Analysis-CLI/
    ├── README.md                     # Lab summary & CLI execution evidence
    ├── Log-Analysis-Report.md        # Apache Web Server Log Analysis Report
    ├── Week-03-Lab-Manual-Log-Analysis-CLI.docx
    └── screenshots/                  # 9 CLI analysis screenshots
└── Week-04-Windows-Log-Analysis/
    ├── README.md                     # Lab summary, scripts & visual evidence
    ├── Windows-Log-Analysis-Report.md
    ├── Detect-BruteForce.ps1         # Automated brute-force detector
    ├── Analyze-SecurityLogs.ps1      # 24-hour Security log summary script
    ├── Week-04-Lab-Manual-Windows-Log-Analysis.docx
    └── screenshots/                  # 10 PowerShell, Wazuh & Event Viewer screenshots
```

---

## 📋 Completed Labs

| Week | Module / Lab Title | Key Deliverables | Status |
| :--- | :--- | :--- | :--- |
| **Week 01** | [Threat Intelligence Research — SolarWinds Orion (SUNBURST)](./Week-01-Threat-Intelligence-Research/) | Threat Report, ATT&CK Layer JSON, STIX 2.1 IOCs, OpenCTI Setup, Lab Manual | ✅ Completed |
| **Week 02** | [Building Your SOC Home Lab (pfSense + Wazuh + Kali + Win 10)](./Week-02-Home-Lab-Setup/) | Host-Only Network, pfSense Firewall, Wazuh SIEM, 3 Active Agents, Network Diagram, Lab Manual | ✅ Completed |
| **Week 03** | [Log Analysis with CLI Tools (Apache Access Logs)](./Week-03-Log-Analysis-CLI/) | Log Analysis Report, Word Lab Manual, 9 CLI Screenshots | ✅ Completed |
| **Week 04** | [Windows Log Analysis with PowerShell (`WIN10-VICTIM`)](./Week-04-Windows-Log-Analysis/) | Security Report, `.ps1` Detection Scripts, Wazuh Correlation, Word Lab Manual, 10 Screenshots | ✅ Completed |

---

## 🛠️ Core Frameworks & Tools Used

- **Frameworks:** MITRE ATT&CK® (Enterprise v14), STIX 2.1
- **Tools:** MITRE ATT&CK Navigator, OSINT (CISA, Microsoft Security, Mandiant/FireEye)
- **Standards:** TLP (Traffic Light Protocol), Structured Threat Intelligence Reporting

---

> **Maintained by:** [Tarikul Islam (`tarikul-cyber30`)](https://github.com/tarikul-cyber30)
