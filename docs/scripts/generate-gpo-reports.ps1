<#
.SYNOPSIS
    Exports a comprehensive HTML report of all Group Policy Objects in the domain.
.DESCRIPTION
    Uses Get-GPOReport to export settings, security filtering, and OU links for all configured
    GPOs into exports\gpo-report.html.
.NOTES
    Run on the Domain Controller as Domain Administrator.
#>

[CmdletBinding()]
param (
    [string]$ReportPath = "..\exports\gpo-report.html"
)

Import-Module GroupPolicy -ErrorAction Stop

$ResolvedDirectory = Split-Path -Path $ReportPath -Parent
if (-not (Test-Path -Path $ResolvedDirectory)) {
    New-Item -ItemType Directory -Path $ResolvedDirectory -Force | Out-Null
}

Write-Host "Generating HTML Group Policy report..." -ForegroundColor Cyan
Get-GPOReport -All -ReportType Html -Path $ReportPath

Write-Host "GPO HTML report successfully exported to: $ReportPath" -ForegroundColor Green
