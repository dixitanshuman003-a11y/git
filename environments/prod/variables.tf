variable "subscription_id" {
  description = "Azure subscription ID for the production environment."
  type        = string
}

variable "location" {
  description = "Azure region for production resources."
  type        = string
  default     = "eastus"
}

variable "admin_ssh_public_key" {
  description = "OpenSSH-format public key for VM administrator authentication."
  type        = string
  sensitive   = true
}

variable "admin_ssh_cidrs" {
  description = "Trusted private CIDRs allowed to SSH to the VM; empty disables SSH in the NSG."
  type        = list(string)
  default     = []
}
