# Week 01 Lab: Threat Intelligence Research (SolarWinds Orion / SUNBURST)

**Analyst:** Tarikul Islam (`tarikul-cyber30`)  
**Role:** Junior SOC Analyst (SecureCorp Scenario)  
**Threat Actor:** APT29 (Cozy Bear / The Dukes / NOBELIUM)  
**Campaign:** SolarWinds Orion Supply Chain Compromise (SUNBURST / Solorigate)

---

## 🎯 Objectives

- Conduct OSINT research on the SolarWinds Orion supply chain attack.
- Profile the attributed threat actor (**APT29 / NOBELIUM**).
- Analyze the **SUNBURST** backdoor technical capabilities and evasion mechanisms.
- Map attacker Tactics, Techniques, and Procedures (TTPs) to the **MITRE ATT&CK® Enterprise v14** framework.
- Compile actionable Indicators of Compromise (IOCs) in both Markdown and **STIX 2.1** format.
- Propose network, host, and log-based detection and mitigation strategies.

---

## 📁 Files in This Directory

| File | Description |
| :--- | :--- |
| [`SolarWinds-Threat-Report.md`](./SolarWinds-Threat-Report.md) | Complete Threat Intelligence Report covering timeline, APT29 profile, SUNBURST analysis, ATT&CK mapping, IOCs, and detection/mitigation. |
| [`SolarWinds-Attack.json`](./SolarWinds-Attack.json) | Importable **MITRE ATT&CK Navigator** layer (`Enterprise ATT&CK v14`) highlighting 25+ mapped techniques with analyst comments. |
| [`solarwinds-iocs.json`](./solarwinds-iocs.json) | **STIX 2.1** bundle containing key SolarWinds C2 domains, IPv4 addresses, and SUNBURST SHA-256 hashes. |
| [`screenshots/`](./screenshots/) | Visual evidence of the MITRE ATT&CK Navigator layer mapping. |

---

## 📸 Visual Evidence

### MITRE ATT&CK Navigator Layer
> Open [`SolarWinds-Attack.json`](./SolarWinds-Attack.json) in [MITRE ATT&CK Navigator](https://mitre-attack.github.io/attack-navigator/) → **Open Existing Layer** → **Upload from local**.

#### High-Resolution Vector Export (SVG)
![MITRE ATT&CK Navigator - SolarWinds SUNBURST](./screenshots/SolarWinds_SUNBURST_Attack.svg)

#### Browser Screenshot
![MITRE ATT&CK Navigator Browser View](./screenshots/mitre-attack-navigator.png)

---

### OpenCTI Platform Deployment & IOC Enrichment

#### 1. OpenCTI Docker Containers (`Ubuntu Server`)
![OpenCTI Docker Containers Healthy](./screenshots/Screenshot%202026-12-02%20003813.png)

#### 2. OpenCTI Web Interface & Dashboard
![OpenCTI Login](./screenshots/Screenshot%202026-12-02%20004014.png)
![OpenCTI Dashboard](./screenshots/Screenshot%202026-12-02%20003856.png)

#### 3. Importing `solarwinds-iocs.json` & Enriched Indicators
![OpenCTI STIX Import & Indicators](./screenshots/Screenshot%202026-12-02%20003955.png)
