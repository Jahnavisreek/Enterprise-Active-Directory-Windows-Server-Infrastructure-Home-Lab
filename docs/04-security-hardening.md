# Module 04: Security Hardening & Fine-Grained Password Policies

## Objective
Harden domain authentication against brute-force attacks and implement tiered password requirements for privileged administrators versus standard employees.

## Baseline Domain Security (`Default Domain Policy`)
Configured under `Computer Configuration > Policies > Windows Settings > Security Settings > Account Policies`:
* **Minimum Password Length:** `12 characters`
* **Password Complexity:** `Enabled`
* **Account Lockout Threshold:** `3 invalid logon attempts`
* **Account Lockout Duration & Reset Counter:** `15–30 minutes`

## Fine-Grained Password Policies (PSOs)
Because standard domain GPOs only support one password policy per domain, **Password Settings Objects (PSOs)** were configured in **Active Directory Administrative Center (ADAC)** under `System > Password Settings Container`:

| PSO Name | Precedence | Min Length | Target Security Group | Rationale |
| :--- | :--- | :--- | :--- | :--- |
| **PSO-IT-Admins** | `1` (Highest) | `16 characters` | `IT-Admins` (Global Security Group) | Enforces stricter credential hygiene on privileged accounts. |
| **PSO-Standard-Users** | `2` | `12 characters` | `Domain-Employees` (Global Security Group) | Balances security and usability for day-to-day staff. |

## Verification Proof
* **ADAC PSO Configuration:**
<img width="2752" height="1536" alt="05-adac-fine-grained-pso png" src="https://github.com/user-attachments/assets/55486b94-6145-479d-aa3c-b47d28ea9c08" />

* Verified account lockout triggers on the client login screen after 3 failed password attempts and clears upon administrative unlock in ADUC.
