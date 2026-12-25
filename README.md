# Azure VM infrastructure with Terraform

This repository deploys an Ubuntu Linux VM and its network into separate Azure
resource groups for `dev`, `qa`, and `prod`. The environment roots call the
reusable `modules/workload` parent module, which composes the network and VM
child modules.

## Security defaults

- The VM has no public IP address and uses SSH public-key authentication only.
- The subnet NSG denies unsolicited inbound traffic. SSH is allowed only from
  explicitly configured trusted CIDRs; the default is no SSH allow rule.
- The VM uses a system-assigned managed identity, managed OS disk, and
  Trusted Launch (Secure Boot and vTPM).
- Do not store private keys, state files, or real `terraform.tfvars` files in
  version control. Use a remote Terraform backend with encryption, access
  controls, and state locking for shared environments.

The default NSG rules allow Azure's standard outbound behavior. Add explicit
egress restrictions or private endpoints according to your organization's
network policy before production deployment.

## Prerequisites

- Terraform 1.5 or later
- Azure CLI authenticated to the target subscription (`az login`)
- A generated SSH key pair; provide only the **public** key to Terraform
- An existing VPN/private network route to the VM subnet for administrative
  access

## Configure and deploy an environment

Run these commands from the repository root, replacing `dev` with `qa` or
`prod` as appropriate:

```sh
cp environments/dev/terraform.tfvars.example environments/dev/terraform.tfvars
# Edit environments/dev/terraform.tfvars: set subscription_id and
# admin_ssh_public_key. Optionally set admin_ssh_cidrs to trusted VPN CIDRs.
az account set --subscription "<subscription-id>"
terraform -chdir=environments/dev init
terraform -chdir=environments/dev plan
terraform -chdir=environments/dev apply
```

Terraform uses the Azure CLI authentication context. Set
`admin_ssh_cidrs` to the private CIDR ranges from which SSH should be accepted;
leave it empty to keep SSH closed at the NSG. Ensure the VPN/private network
routes those ranges to the VM subnet. The environment examples use placeholder
values and must be edited before planning.

Each environment has independent Terraform state. Configure a distinct remote
backend key/container per environment before collaborating or deploying to
production; backend setup is intentionally left to the operator because it
depends on the organization's storage and access-control requirements.

## Resources created

- Resource group
- Virtual network, VM subnet, network security group, and subnet/NSG association
- Network interface (private IP only)
- Ubuntu 22.04 LTS Gen2 VM with a managed OS disk

Use `terraform destroy` from the same environment directory to remove that
environment's resources.
