# Module 02: Group Policy (GPO) Deployment & Testing

## Objective
Enforce centralized workstation security baselines and user interface restrictions using targeted Group Policy Objects linked to custom Organizational Units.

## GPO Architecture & Linking Strategy
Rather than modifying the `Default Domain Policy` for endpoint restrictions, modular GPOs were created and linked strictly to their target OUs:

| GPO Name | Target OU | Policy Path | Purpose |
| :--- | :--- | :--- | :--- |
| **Restrict Control Panel & Settings** | `USA\Users` | `User Configuration > Policies > Administrative Templates > Control Panel > Prohibit access to Control Panel and PC settings` | Prevents standard users from altering system or network configurations. |
| **Block Removable Storage** | `USA\Computers` | `Computer Configuration > Policies > Administrative Templates > System > Removable Storage Access > All Removable Storage classes: Deny all access` | Mitigates data exfiltration and malware introduction via USB media. |

## Verification Steps
1. Executed `gpupdate /force` on the domain-joined client workstation.
2. Verified policy application via `gpresult /r` under a standard domain user session.
3. Attempted to launch `control.exe` and access attached removable media, confirming native Windows restriction dialogs triggered immediately.

## Verification Proof
* **GPMC Links:**
  <img width="2752" height="1536" alt="02-gpmc-linked-gpos png" src="https://github.com/user-attachments/assets/25be7145-54e3-45b4-8dc3-c12d9d818286" />

* **Client Enforcement:**
<img width="2752" height="1536" alt="03-gpo-control-panel-block png" src="https://github.com/user-attachments/assets/a5436b83-42d6-485d-9bc9-c1686e56e581" />

* **Resultant Set of Policy (RSoP) Verification:**
  ```text
  RSOP data for CORP\rsharma on CLIENT01 : Logging Mode
  -----------------------------------------------------
  Applied Group Policy Objects
  -----------------------------
      Restrict Control Panel & Settings
      Block Removable Storage
      Default Domain Policy
