
# Module 01: Core Active Directory & Domain Setup

## Objective
Deploy a primary Windows Server Domain Controller with **Active Directory Domain Services (AD DS)** and **DNS**, configure static IPv4 networking, and design a structured Organizational Unit (OU) hierarchy.

## Implementation Steps
1. **Server Preparation & Static Networking:**
   * Renamed the server host to reflect its Domain Controller role and restarted.
   * Assigned a static IPv4 address, subnet mask, default gateway, and configured the preferred DNS server to `127.0.0.1` (loopback) so DNS queries resolve locally post-promotion.
2. **AD DS & DNS Role Installation:**
   * Installed **Active Directory Domain Services** and **DNS Server** via Server Manager.
   * Promoted the server to a Domain Controller in a new forest, configuring the Directory Services Restore Mode (DSRM) password.
3. **Organizational Unit (OU) Design:**
   * Avoided placing production objects inside the default `Users` and `Computers` containers (which do not support direct GPO linking).
   * Created a top-level regional/enterprise OU (`USA`) with dedicated child OUs:
     * `Users` — Standard employee accounts
     * `Computers` — Domain-joined client workstations
     * `Servers` — Member servers
     * `Groups` — Role-Based Access Control (RBAC) Security Groups and Distribution Lists
4. **Client Domain Join & DNS Verification:**
   * Pointed the Windows Enterprise Client's primary DNS server to the DC's static IPv4 address.
   * Verified forward DNS resolution via `nslookup` and joined the workstation to the domain.

5. ## Verification Proof
* **Screenshot:**
<img width="2752" height="1536" alt="01-aduc-ou-structure png" src="https://github.com/user-attachments/assets/832aa632-50f0-4344-b8e3-37cb274bb44e" />
