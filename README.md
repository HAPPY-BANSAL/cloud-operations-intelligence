# Cloud Operations Intelligence

[![Python](https://img.shields.io/badge/Python-FinOps_Automation-3776AB?style=for-the-badge&logo=python&logoColor=white)](./finops/idle-resource-finder.py)
[![PowerShell](https://img.shields.io/badge/PowerShell-Governance-5391FE?style=for-the-badge&logo=powershell&logoColor=white)](./automation/tag-compliance-remediation.ps1)
[![Azure Monitor](https://img.shields.io/badge/Azure_Monitor-Observability-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)](./monitoring/vm-health-alert-rules.bicep)
[![License: MIT](https://img.shields.io/badge/License-MIT-22C55E?style=for-the-badge)](./LICENSE)

Cloud cost optimization (FinOps), Azure Policy governance automation, NSG hardening baselines, and SRE observability using **Python**, **PowerShell**, and **Azure Bicep**.

## Operations Loop

```mermaid
flowchart LR
    TELEMETRY["Azure Monitor and Log Analytics"] --> ALERT["Metric Alerts (CPU / Health)"]
    ALERT --> RUNBOOK["SRE Incident Runbook"]
    AUDIT["Tag and Policy Audit"] --> REMEDIATE["PowerShell Tag Remediation"]
    FINOPS["Python Idle Resource Finder"] --> OPT["Cost Optimization Report"]
```

## Repository Structure

```text
cloud-operations-intelligence/
├── automation/
│   └── tag-compliance-remediation.ps1
├── finops/
│   └── idle-resource-finder.py
├── governance/
│   └── azure-policy-require-tags.json
├── monitoring/
│   └── vm-health-alert-rules.bicep
├── runbooks/
│   └── high-cpu-incident-runbook.md
├── policies/
│   └── nsg-hardening-baseline.md
├── .gitignore
├── LICENSE
└── README.md
```

## Quick Start

```powershell
# Find orphaned disks and unassociated Public IPs
python finops/idle-resource-finder.py

# Audit Resource Group governance tags
.\automation\tag-compliance-remediation.ps1
```
