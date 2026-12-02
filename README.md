# Enterprise-Active-Directory-Windows-Server-Infrastructure-Home-Lab

An on-premises **Windows Server 2022 Active Directory Domain Services (AD DS)** home lab simulating a multi-tier enterprise IT infrastructure. This project demonstrates automated identity provisioning, granular Group Policy Object (GPO) enforcement, File Server Resource Manager (FSRM) governance, Fine-Grained Password Policies (PSOs), unattended Kiosk configuration, and NTFS permission isolation.

---

## Architecture & Network Topology

```mermaid
graph TD
    subgraph Virtual_Network [Internal Host-Only / NAT Lab Network]
        DC[<b>Windows Server 2022 Domain Controller</b><br/>Roles: AD DS, DNS, File & Storage Services, FSRM<br/>Static IPv4 & Internal DNS Resolution]
        CLIENT[<b>Windows 10/11 Enterprise Workstation</b><br/>Domain-Joined Client<br/>Primary DNS: Pointed to DC]
    end

    CLIENT <-->|LDAP / Kerberos / DNS Port 53| DC
    CLIENT <-->|SMB Drive Mapping S:\ & GPO Enforcement| DC


