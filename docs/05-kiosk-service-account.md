# Module 05: Service Accounts & Kiosk Terminal Setup

## Objective
Provision an isolated service account for an unattended kiosk terminal using encrypted autologon credentials while preventing regular employees from logging into the kiosk console interactively.

## Implementation Steps
1. **Service Account Isolation:**
   * Created a dedicated `Service Accounts` OU in ADUC to separate non-human identities from standard employee GPOs.
   * Provisioned the dedicated service account with a clear operational description and restricted group memberships.
2. **Sysinternals Autologon Configuration:**
   * Deployed **Sysinternals Autologon** on the designated Kiosk client workstation.
   * Entered the service account credentials and enabled Autologon—storing the password securely as an encrypted **LSA Secret** rather than plaintext in the Windows Registry.
3. **Interactive Logon Restriction (User Rights Assignment):**
   * Created a Kiosk security GPO linked to the Kiosk workstation OU.
   * Under `Computer Configuration > Policies > Windows Settings > Security Settings > Local Policies > User Rights Assignment`, configured **Deny log on locally** for standard employee security groups.

## Verification Proof
* **Interactive Logon Restriction:**
<img width="2752" height="1536" alt="06-kiosk-logon-denied png" src="https://github.com/user-attachments/assets/819ccd77-b0ca-4a8a-8696-d3cba4698c28" />
  
* Confirmed standard employee logon attempts fail with: *"The sign-in method you're trying to use isn't allowed."*
  
