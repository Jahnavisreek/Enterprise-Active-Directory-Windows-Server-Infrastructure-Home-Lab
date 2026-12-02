<#
.SYNOPSIS
    Audits the Active Directory environment and exports OUs, Groups, Users, and GPO links.
.DESCRIPTION
    Generates a clean text inventory (exports\ad-structure.txt) documenting the live AD DS
    structure for portfolio and infrastructure audit verification.
.NOTES
    Run on the Domain Controller with ActiveDirectory and GroupPolicy modules installed.
#>

[CmdletBinding()]
param (
    [string]$OutputPath = "..\exports\ad-structure.txt"
)

Import-Module ActiveDirectory -ErrorAction Stop
Import-Module GroupPolicy -ErrorAction Stop

$Domain = Get-ADDomain
$Timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

$Header = @"
====================================================================
ACTIVE DIRECTORY ENVIRONMENT AUDIT REPORT
Generated: $Timestamp
Domain:    $($Domain.DNSRoot) ($($Domain.NetBIOSName))
Domain Functional Level: $($Domain.DomainMode)
====================================================================

"@

$Header | Out-File -FilePath $OutputPath -Encoding UTF8

# 1. Organizational Units
"--- [1] ORGANIZATIONAL UNITS (OUs) ---" | Out-File -FilePath $OutputPath -Append -Encoding UTF8
Get-ADOrganizationalUnit -Filter * |
    Sort-Object DistinguishedName |
    Format-Table Name, DistinguishedName -AutoSize |
    Out-String | Out-File -FilePath $OutputPath -Append -Encoding UTF8

# 2. Security & Distribution Groups
"--- [2] ACTIVE DIRECTORY GROUPS ---" | Out-File -FilePath $OutputPath -Append -Encoding UTF8
Get-ADGroup -Filter * |
    Where-Object { $_.GroupCategory -ne $null } |
    Sort-Object Name |
    Format-Table Name, GroupCategory, GroupScope, Description -AutoSize |
    Out-String | Out-File -FilePath $OutputPath -Append -Encoding UTF8

# 3. Domain Users (Custom OUs & Built-in Summary)
"--- [3] DOMAIN USER ACCOUNTS ---" | Out-File -FilePath $OutputPath -Append -Encoding UTF8
Get-ADUser -Filter * -Properties Enabled, Department, Title, PasswordNeverExpires |
    Sort-Object SamAccountName |
    Format-Table Name, SamAccountName, Enabled, Department, PasswordNeverExpires -AutoSize |
    Out-String | Out-File -FilePath $OutputPath -Append -Encoding UTF8

# 4. Group Policy Objects
"--- [4] GROUP POLICY OBJECTS (GPOs) ---" | Out-File -FilePath $OutputPath -Append -Encoding UTF8
Get-GPO -All |
    Sort-Object DisplayName |
    Format-Table DisplayName, GpoStatus, CreationTime, ModificationTime -AutoSize |
    Out-String | Out-File -FilePath $OutputPath -Append -Encoding UTF8

Write-Host "Audit complete. Export saved to: $OutputPath" -ForegroundColor Green
