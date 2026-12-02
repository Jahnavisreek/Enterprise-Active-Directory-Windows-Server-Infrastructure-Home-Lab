# Enterprise-Active-Directory-Windows-Server-Infrastructure-Home-Lab

An on-premises **Windows Server 2022 Active Directory Domain Services (AD DS)** home lab simulating a multi-tier enterprise IT infrastructure. This project demonstrates automated identity provisioning, granular Group Policy Object (GPO) enforcement, File Server Resource Manager (FSRM) governance, Fine-Grained Password Policies (PSOs), unattended Kiosk configuration, and NTFS permission isolation.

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
