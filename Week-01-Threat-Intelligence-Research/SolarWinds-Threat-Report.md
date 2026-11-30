# SolarWinds Orion Supply Chain Attack — Threat Intelligence Report

| Field | Details |
| :--- | :--- |
| **Report ID** | `CTI-2020-SW-001` |
| **Prepared By** | Tarikul Islam (`tarikul-cyber30`) — Junior SOC Analyst, SecureCorp |
| **Classification** | `TLP:CLEAR` (Educational / Defensive Use) |
| **Threat Actor** | APT29 (Cozy Bear / The Dukes / NOBELIUM / Midnight Blizzard) |
| **Campaign / Malware** | SolarWinds Orion Compromise (`SUNBURST` / `Solorigate` / `TEARDROP`) |
| **Target Framework** | MITRE ATT&CK® Enterprise v14 (`C0024`) |

---

## 1. Executive Summary

In late 2020, one of the most sophisticated software supply chain compromises in modern cybersecurity history was uncovered when threat actors compromised the build environment of **SolarWinds Orion**—an enterprise IT infrastructure monitoring platform. By injecting a stealthy `.NET` backdoor known as **SUNBURST** (`Solorigate`) into digitally signed software updates (`SolarWinds.Orion.Core.BusinessLayer.dll`), the attackers gained covert access to approximately **18,000 organizations** worldwide, including U.S. federal agencies, Fortune 500 enterprises, and cybersecurity vendors. The campaign is attributed with high confidence to **APT29** (Russian Foreign Intelligence Service — SVR), whose primary objective was long-term cyber espionage and high-value intelligence collection.

---

## 2. Attack Timeline

| Date | Milestone / Event |
| :--- | :--- |
| **September 2019** | Threat actors gain initial access to the SolarWinds internal network and begin testing code-modification capabilities inside the Orion build pipeline (non-malicious test code injected). |
| **February – March 2020** | Attackers compromise the SolarWinds Orion build environment and insert the **SUNBURST** backdoor into `SolarWinds.Orion.Core.BusinessLayer.dll`. |
| **March – June 2020** | Trojanized, digitally signed SolarWinds Orion updates (versions `2019.4 HF 5` through `2020.2.1`) are distributed to ~18,000 customers via legitimate update channels. |
| **May – November 2020** | **SUNBURST** executes after a 12–14 day dormancy period, profiles target environments, and selectively deploys second-stage payloads (**TEARDROP**, **RAINDROP**, **Cobalt Strike**) in high-value victim networks. |
| **December 8, 2020** | **FireEye (Mandiant)** discloses a breach of its Red Team tools and identifies the trojanized SolarWinds Orion DLL during incident response. |
| **December 13, 2020** | FireEye, Microsoft, and **CISA** (Emergency Directive 21-01 / Alert `AA20-352A`) publicly disclose the campaign and release initial indicators and mitigations. |
| **April 2021** | The U.S. and U.K. governments formally attribute the SolarWinds compromise to the Russian **SVR** (**APT29 / NOBELIUM**). |

**Key Analytical Answers:**
- **Dwell Time:** Attackers maintained covert access in victim networks for roughly **6 to 9 months** (March–December 2020) before public discovery.
- **Primary Objective:** Strategic cyber espionage—stealing sensitive government, diplomatic, defense, and technology sector communications (notably via Microsoft 365 / Azure AD token forgery).

---

## 3. Threat Actor Profile

- **Primary Name:** APT29
- **Aliases:** Cozy Bear, The Dukes, NOBELIUM, Midnight Blizzard, UNC2452, Dark Halo
- **Attribution / Origin:** Russian Foreign Intelligence Service (SVR), active since at least 2008.
- **Typical Targets:** Government ministries, embassies, defense contractors, think tanks, healthcare, energy, and technology/cloud service providers across North America and Europe.
- **Known Capabilities:**
  - Advanced supply chain and cloud/identity compromises (SAML token forgery — *Golden SAML*).
  - Custom, stealthy malware families written in C/C++, .NET, Go, and Python (`SUNBURST`, `TEARDROP`, `WellMess`, `WellMail`).
  - Living-off-the-Land (LotL) tradecraft, encrypted C2 over legitimate cloud infrastructure, and rigorous anti-forensics.
- **Previous Notable Attacks:**
  - **2015–2016:** Compromise of the Democratic National Committee (DNC) and Pentagon unclassified email systems.
  - **2016–2017:** Norwegian and Dutch government targeting campaigns.
  - **2020:** COVID-19 vaccine research targeting (using `WellMess` and `WellMail`).

---

## 4. Technical Analysis

### 4.1 SUNBURST Backdoor

**File Details:**
- **Filename:** `SolarWinds.Orion.Core.BusinessLayer.dll`
- **File Type:** .NET Assembly (DLL)
- **Distribution Method:** Trojanized, legitimately digitally signed SolarWinds Orion software update
- **Primary File Hash (SHA-256):** `32519b85c0b422e4656de6e6c41878e95fd95026267daab4215ee59c107d6c77`

**Core Capabilities:**
- **Command & Control (C2):** Communicates over HTTPS/HTTP and DNS with attacker-controlled servers, disguising traffic as legitimate Orion Improvement Program (OIP) telemetry.
- **File Operations:** Supports reading, writing, deleting, and enumerating files on compromised hosts.
- **Process Execution:** Capable of spawning arbitrary processes and executing second-stage payloads (e.g., `TEARDROP` memory-only dropper).
- **Registry Manipulation:** Reads and modifies Windows Registry keys to track execution state and persistence configurations.
- **Network & Host Reconnaissance:** Collects domain names, IP addresses, MAC addresses, running processes, and installed security services.
- **Data Exfiltration:** Stages and exfiltrates harvested system and network data over encrypted C2 channels.

**Evasion Techniques:**
- **Extended Dormancy:** Remains completely inactive for **12 to 14 days** after initial installation before initiating C2 beaconing, bypassing automated sandbox detonation.
- **Domain Generation Algorithm (DGA):** Encodes victim domain names into subdomains of `avsvmcloud[.]com` via DNS queries, allowing attackers to selectively activate only high-value targets.
- **Security Tool & Sandbox Checks:** Inspects running processes, services, and drivers against hardcoded FNV-1a hashes to detect AV/EDR, forensic tools, and analysis VMs; terminates or halts if detected or if the host is not domain-joined.
- **Masquerading & Cloud Blending:** Mimics SolarWinds OIP XML/JSON HTTP payloads and routes C2 through legitimate cloud infrastructure (AWS, Azure, GCP).

**Command & Control (C2):**
- **Primary C2 Domain:** `avsvmcloud[.]com` (alongside secondary domains such as `digitalcollege[.]org` and `freescanonline[.]com`)
- **C2 Protocol:** DNS (for initial DGA victim profiling/CNAME steering) and HTTPS (for tasking and data transfer)
- **C2 Characteristics:** Uses asymmetric/symmetric encryption and steganographic-style blending inside SolarWinds API traffic patterns.

---

## 5. Attack Chain

### Phase 1: Initial Access
Attackers breached the SolarWinds build environment and injected **SUNBURST** source code into the Orion build process (`T1195.002`). The resulting trojanized `SolarWinds.Orion.Core.BusinessLayer.dll` was signed with SolarWinds' valid digital certificate and pushed to ~18,000 customers.

### Phase 2: Execution
When customers installed the Orion update, the legitimate `SolarWinds.BusinessLayerHost.exe` loaded the trojanized DLL. After a 12–14 day sleep period, SUNBURST's `OrionImprovementBusinessLayer` class executed malicious routines (`T1059.001`, `T1059.003`).

### Phase 3: Persistence
SUNBURST achieved persistence natively by residing inside a trusted, auto-starting Windows service (`SolarWinds.BusinessLayerHost` / `T1543.003`) and through DLL loading within the legitimate application directory (`T1574.002`).

### Phase 4: Defense Evasion
The malware verified domain membership, checked FNV-1a hashes of running security tools/sandboxes (`T1497`, `T1562.001`), used obfuscated strings (`T1027`), masqueraded as OIP telemetry (`T1036.005`), and deleted forensic artifacts post-execution (`T1070.004`).

### Phase 5: Discovery
SUNBURST enumerated local system information (`T1082`), network configuration (`T1016`), running services (`T1007`), processes (`T1057`), and Active Directory users/accounts (`T1033`).

### Phase 6: Lateral Movement
For selected high-value targets, operators deployed **TEARDROP** / **Cobalt Strike** and moved laterally using RDP (`T1021.001`) and SMB/Windows Admin Shares (`T1021.002`), often compromising Active Directory Federation Services (AD FS) to forge SAML tokens.

### Phase 7: Collection
Operators harvested sensitive local files (`T1005`), network share documents (`T1039`), and staged encrypted archives locally (`T1074.001`)—often targeting Microsoft 365 emails and cloud repositories.

### Phase 8: Exfiltration
Staged data was exfiltrated over the encrypted HTTPS C2 channel (`T1041`) and via legitimate cloud storage/web services (`T1567.002`).

---

## 6. MITRE ATT&CK® Mapping

> The complete interactive layer is saved in [`SolarWinds-Attack.json`](./SolarWinds-Attack.json) (Enterprise ATT&CK v14).

| Tactic | Technique ID | Technique Name | Usage in SolarWinds Campaign |
| :--- | :--- | :--- | :--- |
| **Initial Access** | `T1195.002` | Supply Chain Compromise: Compromise Software Supply Chain | Injected SUNBURST into SolarWinds Orion build pipeline and distributed signed updates. |
| **Execution** | `T1059.001` | Command and Scripting Interpreter: PowerShell | Executed post-exploitation discovery and lateral movement scripts. |
| **Execution** | `T1059.003` | Command and Scripting Interpreter: Windows Command Shell | Spawned `cmd.exe` for system commands and payload staging. |
| **Persistence** | `T1543.003` | Create or Modify System Process: Windows Service | Executed continuously under the legitimate `SolarWinds.BusinessLayerHost` service. |
| **Persistence** | `T1574.002` | Hijack Execution Flow: DLL Side-Loading | Trojanized `SolarWinds.Orion.Core.BusinessLayer.dll` loaded by Orion host process. |
| **Defense Evasion** | `T1027` | Obfuscated Files or Information | Compressed/encoded strings and FNV-1a hashed API/process names inside SUNBURST. |
| **Defense Evasion** | `T1036.005` | Masquerading: Match Legitimate Name or Location | Disguised C2 payloads as legitimate Orion Improvement Program (OIP) traffic. |
| **Defense Evasion** | `T1070.004` | Indicator Removal on Host: File Deletion | Deleted temporary payloads, logs, and artifacts after task completion. |
| **Defense Evasion** | `T1497` | Virtualization/Sandbox Evasion | 12–14 day dormancy period and environment/domain-join checks. |
| **Defense Evasion** | `T1562.001` | Impair Defenses: Disable or Modify Tools | Checked for and evaded/disabled AV, EDR, and monitoring services. |
| **Discovery** | `T1007` | System Service Discovery | Enumerated Windows services to detect security tools. |
| **Discovery** | `T1016` | System Network Configuration Discovery | Collected IP, DNS, and domain configuration details. |
| **Discovery** | `T1033` | System Owner/User Discovery | Identified logged-on users and domain accounts. |
| **Discovery** | `T1057` | Process Discovery | Enumerated running processes against hashed blocklists. |
| **Discovery** | `T1082` | System Information Discovery | Gathered OS version, hostname, and domain status. |
| **Lateral Movement** | `T1021.001` | Remote Services: Remote Desktop Protocol | Used compromised credentials for interactive RDP access. |
| **Lateral Movement** | `T1021.002` | Remote Services: SMB/Windows Admin Shares | Transferred payloads and moved laterally via SMB shares. |
| **Collection** | `T1005` | Data from Local System | Collected sensitive configuration files and credentials from local hosts. |
| **Collection** | `T1039` | Data from Network Shared Drive | Accessed and collected files from internal network shares. |
| **Collection** | `T1074.001` | Data Staged: Local Data Staging | Staged collected data in temporary directories prior to exfiltration. |
| **Command & Control** | `T1071.001` | Application Layer Protocol: Web Protocols | Used HTTPS/HTTP mimicking SolarWinds API traffic for C2. |
| **Command & Control** | `T1573.002` | Encrypted Channel: Asymmetric Cryptography | Encrypted C2 communications and second-stage payloads. |
| **Command & Control** | `T1568.002` | Dynamic Resolution: Domain Generation Algorithms | Generated victim-encoded subdomains under `avsvmcloud[.]com`. |
| **Exfiltration** | `T1041` | Exfiltration Over C2 Channel | Exfiltrated staged data over established HTTPS C2 channels. |
| **Exfiltration** | `T1567.002` | Exfiltration Over Web Service: Exfiltration to Cloud Storage | Leveraged legitimate cloud services/APIs for stealthy exfiltration. |

---

## 7. Indicators of Compromise (IOCs)

> Machine-readable STIX 2.1 bundle available in [`solarwinds-iocs.json`](./solarwinds-iocs.json).

### File Hashes (SHA-256)
```text
32519b85c0b422e4656de6e6c41878e95fd95026267daab4215ee59c107d6c77  # SolarWinds.Orion.Core.BusinessLayer.dll (SUNBURST)
ce77d116a074dab7a22a0fd4f2c1ab475f16eec42e1ded3c0b0aa8211fe858d6  # SUNBURST / Trojanized Orion DLL variant
188a5d8e5f143115f092c27636c77586673d31243a407a52748155783a9c8789  # TEARDROP dropper
```

### Network IOCs
- **C2 Domains (Defanged):**
  - `avsvmcloud[.]com`
  - `digitalcollege[.]org`
  - `freescanonline[.]com`
  - `deftsecurity[.]com`
  - `thedoccloud[.]com`
- **C2 IP Addresses:**
  - `13.59.205[.]66`
  - `54.193.127[.]66`
  - `54.215.192[.]52`

### Registry Keys
```text
HKEY_LOCAL_MACHINE\SOFTWARE\SolarWinds\Orion\ReportWatcher
```

### File Paths
```text
C:\Program Files (x86)\SolarWinds\Orion\SolarWinds.Orion.Core.BusinessLayer.dll
C:\Windows\SysWOW64\netsetupsvc.dll
```

---

## 8. Detection Strategies

### 8.1 Network-Based Detection
1. **DNS & DGA Monitoring:** Alert on DNS queries and `CNAME` responses resolving to `*.avsvmcloud[.]com` or high-entropy subdomains from SolarWinds servers.
2. **Egress Traffic Inspection:** Monitor outbound HTTPS connections from `SolarWinds.BusinessLayerHost.exe` to unexpected cloud endpoints or non-SolarWinds IPs.
3. **TLS/HTTP Anomaly Detection:** Inspect OIP-formatted HTTP POST/GET requests for anomalous URI paths or encoded payload blobs.

### 8.2 Host-Based Detection
1. **Process Tree Monitoring (EDR):** Alert on unexpected child processes (`cmd.exe`, `powershell.exe`, `rundll32.exe`) spawned by `SolarWinds.BusinessLayerHost.exe` or `w3wp.exe`.
2. **File Integrity Monitoring (FIM):** Monitor `C:\Program Files (x86)\SolarWinds\Orion\` for unauthorized DLL modifications and verify Authenticode signatures against known-good hashes.
3. **Registry Monitoring:** Alert on unexpected modifications under `HKLM\SOFTWARE\SolarWinds\Orion\`.

### 8.3 Log Analysis & SIEM Hunting
- **Windows Security & System Event Logs:**
  - `Event ID 7045`: New Windows service installations.
  - `Event ID 4688` / Sysmon `Event ID 1`: Process creation where `ParentImage` is `SolarWinds.BusinessLayerHost.exe`.
  - `Event ID 4624 / 4625`: Anomalous lateral logon attempts (Logon Type 3 / 10) from monitoring servers.
  - **AD FS / Identity Logs:** Audit SAML token signing certificate exports and unusual Azure AD / M365 sign-ins.

---

## 9. Mitigation and Remediation

### Immediate Actions
1. **Isolate & Upgrade:** Immediately disconnect affected SolarWinds Orion servers from the internet/internal segments and upgrade to patched versions (`2020.2.1 HF 2` or later) using verified installers.
2. **Credential & Certificate Rotation:** Reset all service account credentials, domain admin passwords, and **revoke/re-issue AD FS token-signing certificates** if compromise is suspected.
3. **Enforce Phishing-Resistant MFA:** Mandate MFA across all administrative, VPN, and cloud (M365/Azure AD) accounts.

### Long-Term Recommendations
1. **Software Supply Chain Security:** Implement Software Bill of Materials (SBOM) tracking, Software Composition Analysis (SCA), and strict hash/signature verification prior to deploying vendor updates.
2. **Network Segmentation & Zero Trust:** Place IT monitoring tools (like SolarWinds) in isolated management VLANs with strict egress firewall allow-listing.
3. **Continuous Threat Hunting & EDR:** Deploy EDR across all servers and conduct proactive hunts using the IOCs and ATT&CK TTPs documented in this report.

---

## 10. References

- MITRE ATT&CK® Campaign C0024: [SolarWinds Compromise](https://attack.mitre.org/campaigns/C0024/)
- FireEye / Mandiant: [Highly Evasive Attacker Leverages SolarWinds Supply Chain](https://www.fireeye.com/blog/threat-research/2020/12/evasive-attacker-leverages-solarwinds-supply-chain-compromises-with-sunburst-backdoor.html)
- Microsoft Security Blog: [Analyzing Solorigate, the compromised DLL file](https://www.microsoft.com/security/blog/2020/12/18/analyzing-solorigate-the-compromised-dll-file-that-started-a-sophisticated-cyberattack-and-how-microsoft-defender-helps-protect/)
- CISA Advisory AA20-352A: [Advanced Persistent Threat Compromise of Government Agencies](https://www.cisa.gov/news-events/cybersecurity-advisories/aa20-352a)
