# Module 06: Advanced NTFS Permissions & Inheritance Isolation

## Objective
Implement least-privilege file access control by breaking NTFS permission inheritance on confidential folders and validating **Explicit Deny** precedence over group-based **Allow** permissions.

## Permission Matrix & Architecture

| Folder Path | Inheritance Status | Access Control Entries (ACEs) | Effective Behavior |
| :--- | :--- | :--- | :--- |
| `Shared\Materials` | Enabled | Standard Employee Group: `Read & Execute` | Accessible to all authorized staff, including `John Doe`. |
| `Shared\Project` | **Disabled** (Converted to Explicit) | `SYSTEM`: Full Control<br>`Administrators`: Full Control<br>`Project-Team`: Modify<br>*(`Everyone` / `Users` removed)* | Isolated from general domain users. |
| `Shared\Confidential` | Disabled | `Project-Team`: Read & Execute (Allow)<br>`John Doe`: Full Control (**Explicit Deny**) | `John Doe` is explicitly blocked despite belonging to `Project-Team`. |

## Verification Proof
* **NTFS Explicit Deny Proof:**
<img width="2752" height="1536" alt="07-ntfs-explicit-deny png" src="https://github.com/user-attachments/assets/4c9d39ed-c32d-4422-b874-bad22306d90f" />

* Logged into the client workstation as `Rahul Sharma` and verified seamless access to `Materials` alongside immediate access denial when opening `Confidential`.
  <img width="2752" height="1536" alt="Control Panel   Removable Storage Restrictions" src="https://github.com/user-attachments/assets/8c665c2e-1629-45b1-9ea5-91658fc10273" />
