# NSG Hardening Baseline

| Control | Standard | Enforcement |
| :--- | :--- | :--- |
| **SSH Ingress (`22`)** | Restricted to corporate bastion / VPN CIDR in `prod` | `tfsec` + `Checkov` Stage 1 scan |
| **Web Ingress (`80`/`443`)** | Allowed only on explicit web-tier NIC/Subnet NSGs | Terraform `azurerm_network_interface_security_group_association` |
| **Default Deny** | Implicit Azure NSG deny-all for unspecified inbound ports | Azure VNet baseline |
| **Credential Policy** | SSH keys or Key Vault-injected secrets in `prod` | `Checkov` + PR review |
