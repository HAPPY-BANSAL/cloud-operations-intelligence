# High CPU Incident Runbook

## Trigger
Azure Monitor metric alert `alert-vm-high-cpu` fires (`Percentage CPU > 85%` over 15 minutes).

## Triage Steps
1. Check VM instance view and recent deployment logs in Azure DevOps.
2. Inspect top CPU consumers on the Linux VM (`top`, `htop`, `journalctl -xe`).
3. Verify whether inbound HTTP (`80`) traffic spiked via Azure Monitor Network metrics.

## Remediation
- Scale VM SKU vertically (`Standard_B2s` -> `Standard_D2s_v5`) via Terraform `terraform.tfvars` + gated CI/CD pipeline.
- Restart misbehaving application service and capture post-mortem notes.
