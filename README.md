# Enterprise-Active-Directory-Windows-Server-Infrastructure-Home-Lab
<img width="2752" height="1536" alt="Enterprise-Active-Directory-Windows-Server-Infrastructure-Home-Lab" src="https://github.com/user-attachments/assets/ef1a6ab5-2059-4c52-8a1f-02fd9f531614" />


An on-premises **Windows Server 2022 Active Directory Domain Services (AD DS)** home lab simulating a multi-tier enterprise IT infrastructure. This project demonstrates automated identity provisioning, granular Group Policy Object (GPO) enforcement, File Server Resource Manager (FSRM) governance, Fine-Grained Password Policies (PSOs), unattended Kiosk configuration, and NTFS permission isolation.

### Key Highlights
* **Scalable Identity & Access Management (IAM):** Architected a multi-tier Organizational Unit (OU) structure (`corp.internal`) separating Users, Computers, Servers, and Global Security/Distribution groups (`GG` / `DL`) under Role-Based Access Control (RBAC) principles[cite: 2, 3].
* **Zero-Trust Endpoint & GPO Hardening:** Engineered modular Group Policy Objects (GPOs) to lock down workstation interfaces, block unauthorized removable storage, and enforce account lockout thresholds without impacting administrative accounts.
* **Tiered Credential Security:** Configured Fine-Grained Password Policies via Password Settings Objects (PSOs) in ADAC to enforce stricter password complexity on privileged IT administrators over standard end users.
* **Storage Governance & NTFS Isolation:** Deployed automated SMB drive mapping (`S:\`) paired with File Server Resource Manager (FSRM) 10 GB hard quotas, active file screening, inheritance isolation, and Explicit Deny permission validation.
* **Unattended Kiosk Security:** Hardened a dedicated kiosk terminal using Sysinternals Autologon with a non-human service account (`svc-kiosk`) while blocking interactive local sign-ins for standard employees via User Rights Assignment.
* **PowerShell Automation:** Authored custom PowerShell scripts (`ActiveDirectory` & `GroupPolicy` modules) to audit OUs, accounts, groups, and GPO configurations into structured reports.

---

## Architecture & Network Topology

```mermaid
graph TD
    subgraph Virtual_Network ["Internal Host-Only / NAT Lab Network (192.168.1.0/24)"]
        DC["<b>DC01-PROD.corp.internal</b><br/>Windows Server 2022 Domain Controller<br/>Roles: AD DS, DNS, File & Storage Services, FSRM<br/>Static IPv4: 192.168.1.10 | DNS: 127.0.0.1"]
        CLIENT["<b>Domain-Joined Workstation</b><br/>Windows 10/11 Enterprise<br/>Static/DHCP IPv4: 192.168.1.50<br/>Primary DNS: 192.168.1.10"]
    end

    CLIENT <-->|"LDAP / Kerberos / DNS Port 53"| DC
    CLIENT <-->|"SMB Drive Mapping S:\ & GPO Enforcement"| DC
```
## Skills & Technologies Demonstrated

* **Active Directory Users & Computers (ADUC):** Designed a structured Organizational Unit (OU) hierarchy, managed domain user/computer lifecycle, and administered Global Security Groups (`GG`) and Distribution Lists (`DL`).
* **Active Directory Administrative Center (ADAC):** Configured tiered Fine-Grained Password Policies using Password Settings Objects (PSOs) with precedence rules for privileged vs. standard accounts.
* **Group Policy Management Console (GPMC):** Authored, linked, and enforced targeted GPOs for workstation hardening, Control Panel/removable storage restrictions, and automated network drive mapping via Group Policy Preferences (GPP).
* **File Server Resource Manager (FSRM):** Implemented directory-level hard storage quotas with warning thresholds and active File Screening policies to block unauthorized file types.
* **NTFS & SMB Permissions:** Configured secure SMB file shares, isolated permission inheritance on sensitive directories, and validated Explicit Deny precedence over inherited Allow permissions.
* **Sysinternals Suite:** Deployed Sysinternals Autologon to configure secure, unattended kiosk workstation sign-ins alongside User Rights Assignment restrictions.
* **PowerShell (`ActiveDirectory` & `GroupPolicy` Modules):** Automated domain environment auditing, OU/user/group reporting, and GPO verification workflows.
---

## Core Technologies & Administrative Tools
* **Directory & Identity:** Active Directory Domain Services (AD DS), Active Directory Users and Computers (ADUC), Active Directory Administrative Center (ADAC)
* **Policy & Endpoint Management:** Group Policy Management Console (GPMC), Group Policy Preferences (GPP), User Rights Assignment
* **Storage & Governance:** File Server Resource Manager (FSRM), SMB File Shares, Advanced NTFS Permissions & Inheritance Isolation
* **Endpoint Security & Utilities:** Fine-Grained Password Settings Objects (PSOs), Sysinternals Autologon, PowerShell (`ActiveDirectory` & `GroupPolicy` modules)

---

## Repository Structure

```text
windows-server-ad-homelab/
├── README.md                        # Project overview, architecture & visual verification
├── docs/
│   ├── 01-domain-and-ad-setup.md    # Domain promotion, DNS setup & OU design rationale
│   ├── 02-gpo-implementation.md     # GPO configurations, linking strategy & testing
│   ├── 03-file-services-fsrm.md     # Drive mapping, FSRM quotas & file screening
│   ├── 04-security-hardening.md     # Account lockout & Fine-Grained Password Policies
│   ├── 05-kiosk-service-account.md  # Service account isolation & Kiosk Autologon
│   └── 06-advanced-ntfs-lab.md      # Inheritance isolation & Explicit Deny evaluation
├── scripts/
│   ├── audit-ad-environment.ps1     # Exports AD OUs, users, groups & GPOs to text
│   └── generate-gpo-reports.ps1     # Exports full HTML GPO configuration reports
├── exports/
│   ├── gpo-report.html              # Live GPMC HTML export from lab environment
│   └── ad-structure.txt             # Live Active Directory hierarchy export
└── screenshots/
    ├── 01-aduc-ou-structure.png
    ├── 02-gpmc-linked-gpos.png
    ├── 03-gpo-control-panel-block.png
    ├── 04-fsrm-quota-screening.png
    ├── 05-adac-fine-grained-pso.png
    ├── 06-kiosk-logon-denied.png
    └── 07-ntfs-explicit-deny.png
```

---

## Lab Implementation & Verification Proof

### 1. Core Active Directory & Organizational Unit Architecture
* **Objective:** Build a scalable, non-flat OU hierarchy separating Users, Computers, Servers, and Security/Distribution groups rather than relying on default containers.
* **Documentation:** [docs/01-domain-and-ad-setup.md](docs/01-domain-and-ad-setup.md)
* **Verification:**

**ADUC OU Structure**
<img width="2752" height="1536" alt="01-aduc-ou-structure png" src="https://github.com/user-attachments/assets/6ba3d23a-f548-4cdb-8f7b-e5bae980094f" />

---

### 2. Group Policy Deployment & Endpoint Hardening
* **Objective:** Link targeted GPOs to specific OUs to enforce workstation restrictions (blocking Control Panel access and removable storage) without impacting administrative accounts.
* **Documentation:** [docs/02-gpo-implementation.md](docs/02-gpo-implementation.md)
* **Verification:**

**GPMC Linked GPOs**
<img width="2752" height="1536" alt="02-gpmc-linked-gpos png" src="https://github.com/user-attachments/assets/b167326b-e0bf-4cb3-823a-325e4b026048" />

**GPO Control Panel Block**
<img width="2752" height="1536" alt="03-gpo-control-panel-block png" src="https://github.com/user-attachments/assets/6031c129-1e4f-464a-a73b-88758f24a2c3" />

---

### 3. File Services, Automated Drive Mapping & FSRM Governance
* **Objective:** Provision an automated `S:\` (Shared) network drive via GPO Preferences while enforcing a 10 GB hard storage quota (80% warning threshold) and active File Screening against unauthorized executables and media files.
* **Documentation:** [docs/03-file-services-fsrm.md](docs/03-file-services-fsrm.md)
* **Verification:**

**File Sharing & File Server Resource Manager**
<img width="2752" height="1536" alt="File Sharing File Server Resource Manager" src="https://github.com/user-attachments/assets/5eec16b8-7962-4a65-be2e-e6475eb1db30" />

**FSRM Quota & Screening**
<img width="2752" height="1536" alt="04-fsrm-quota-screening png" src="https://github.com/user-attachments/assets/861b09df-a2b6-4a06-9bfe-c16a8e66a785" />

---

### 4. Security Hardening & Fine-Grained Password Policies (PSOs)
* **Objective:** Configure domain-wide password complexity and a 3-attempt account lockout policy, supplemented by tiered Password Settings Objects (PSOs) in ADAC applying stricter rules to IT Admins (Precedence: `1`) versus standard users (Precedence: `2`).
* **Documentation:** [docs/04-security-hardening.md](docs/04-security-hardening.md)
* **Verification:**

**Account Lockout Verification on Client**
<img width="2750" height="1536" alt="Account Lockout Verification on Client" src="https://github.com/user-attachments/assets/6b3867e5-dd3c-461b-a77b-5a8f432a793b" />


**ADAC Fine-Grained PSO**
<img width="2752" height="1536" alt="05-adac-fine-grained-pso png" src="https://github.com/user-attachments/assets/f69f35e0-bb10-47a1-b1d6-dd08c8f943fa" />

---

### 5. Service Accounts & Unattended Kiosk Terminal Setup
* **Objective:** Isolate non-human service accounts in a dedicated OU, configure Sysinternals Autologon for unattended kiosk operation, and enforce `Deny log on locally` User Rights Assignments for unauthorized employees.
* **Documentation:** [docs/05-kiosk-service-account.md](docs/05-kiosk-service-account.md)
* **Verification:**

**Sysinternals Autologon & Interactive Logon Restriction**
<img width="2752" height="1536" alt="05-Sysinternals-Autologon-Interactive-Logon-Restriction" src="https://github.com/user-attachments/assets/2cdd9bb4-8473-4703-b0c0-e5d8e8be79a5" />

**Kiosk Logon Denied**
<img width="2752" height="1536" alt="06-kiosk-logon-denied png" src="https://github.com/user-attachments/assets/705b26d0-4917-41d6-98a4-e0a2607c9b7b" />

---

### 6. Advanced NTFS Permissions & Inheritance Isolation
* **Objective:** Disable permission inheritance on sensitive directories (`Project`), strip broad default groups (`Everyone`), and verify NTFS Explicit Deny precedence (`Confidential` vs. `Materials`) via live user testing.
* **Documentation:** [docs/06-advanced-ntfs-lab.md](docs/06-advanced-ntfs-lab.md)
* **Verification:**

**Advanced NTFS Permissions & Inheritance Isolation**
<img width="2752" height="1536" alt="07 1-advanced-ntfs-permissions-Inheritance-Isolation png" src="https://github.com/user-attachments/assets/835bac38-7a28-47b4-a794-5cc9ed1e1133" />

**NTFS Explicit Deny**
<img width="2752" height="1536" alt="07-ntfs-explicit-deny png" src="https://github.com/user-attachments/assets/60a38eb3-128b-4c76-a962-331a6c49412d" />

---

## Troubleshooting & Lessons Learned

| Issue Encountered | Root Cause | Resolution |
| :--- | :--- | :--- |
| Windows Client failed to locate the domain controller during domain join. | Client NIC was still pointing to the virtual NAT gateway for DNS instead of the Domain Controller's static IP. | Updated client IPv4 primary DNS to the DC's static IP and flushed DNS cache (`ipconfig /flushdns`). |
| Computer-level GPOs did not apply after `gpupdate /force`. | Newly joined workstation objects defaulted to the built-in `Computers` container, which cannot hold GPO links. | Moved the client computer object into the custom `Computers` OU and rebooted the workstation. |
| Mapped `S:\` drive failed to appear on initial login. | Group Policy Preference item was set to `Create` without `Reconnect` enabled, or background refresh ran asynchronously. | Configured Drive Map action to `Update` with `Reconnect` enabled and enabled *Always wait for the network at computer startup and logon*. |
