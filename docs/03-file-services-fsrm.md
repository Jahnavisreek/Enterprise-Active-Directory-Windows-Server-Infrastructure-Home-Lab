# Module 03: File Services, Drive Mapping & FSRM Governance

## Objective
Provision a centralized department file share with automated client drive mapping while enforcing storage capacity limits and blocking unauthorized file extensions via **File Server Resource Manager (FSRM)**.

## Configuration Summary
1. **SMB Share & Automated Drive Mapping:**
   * Created a shared directory (`Shared`) with Access-Based Enumeration enabled.
   * Configured a **Group Policy Preference (GPP)** Drive Map under `User Configuration > Preferences > Windows Settings > Drive Maps`:
     * **Action:** `Update`
     * **Location:** `\\<DC-Hostname>\Shared`
     * **Drive Letter:** `S:` (with *Reconnect* enabled)
2. **FSRM Hard Quota Management:**
   * Installed the **File Server Resource Manager** role service.
   * Applied a **10 GB Hard Quota** to the shared folder path to prevent storage exhaustion.
   * Configured an **80% warning threshold** to trigger administrative alerts before capacity is reached.
3. **FSRM Active File Screening:**
   * Created an **Active Screening** policy blocking **Audio and Video Files** and **Executable Files** (`.exe`, `.bat`, `.mp4`, `.mp3`).

## Verification Proof
* **FSRM Quotas & Screening:**
<img width="2752" height="1536" alt="04-fsrm-quota-screening png" src="https://github.com/user-attachments/assets/8802072e-5588-4005-87e7-c0c9637688b9" />

* Confirmed `S:\` mounts automatically at user logon and blocks `.exe`/`.mp4` writes with *Destination Folder Access Denied* while permitting standard office documents.
