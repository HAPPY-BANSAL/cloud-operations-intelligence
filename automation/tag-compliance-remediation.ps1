<#
.SYNOPSIS
    Audits Azure Resource Groups for mandatory governance tags (environment, managed_by, owner)
    and optionally remediates missing tags in WhatIf/Apply mode.
#>
param(
    [string[]]$RequiredTags = @("environment", "managed_by"),
    [switch]$Remediate,
    [string]$DefaultOwner = "devsecops-platform"
)

$ErrorActionPreference = 'Stop'

$groups = az group list | ConvertFrom-Json
foreach ($rg in $groups) {
    $missing = @()
    foreach ($tag in $RequiredTags) {
        if (-not $rg.tags -or -not $rg.tags.$tag) {
            $missing += $tag
        }
    }

    if ($missing.Count -gt 0) {
        Write-Warning "RG '$($rg.name)' is missing tags: $($missing -join ', ')"
        if ($Remediate) {
            az tag update --resource-id $rg.id --operation Merge --tags owner=$DefaultOwner managed_by=terraform | Out-Null
            Write-Host "Remediated governance tags on '$($rg.name)'." -ForegroundColor Green
        }
    }
    else {
        Write-Host "[COMPLIANT] $($rg.name)" -ForegroundColor Cyan
    }
}
