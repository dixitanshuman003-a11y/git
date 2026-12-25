variable "name" {
  description = "Short workload and environment name used in Azure resource names."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the environment resource group."
  type        = string
}

variable "location" {
  description = "Azure region for all resources."
  type        = string
}

variable "address_space" {
  description = "Address space for the workload virtual network."
  type        = list(string)
}

variable "subnet_prefix" {
  description = "Address prefix for the VM subnet."
  type        = string
}

variable "admin_ssh_cidrs" {
  description = "Trusted source CIDRs allowed to SSH to the private VM. Empty disables the SSH NSG rule."
  type        = list(string)
  default     = []
}

variable "vm_size" {
  description = "Azure VM size."
  type        = string
}

variable "admin_username" {
  description = "Non-root Linux administrator username."
  type        = string
  default     = "azureadmin"
}

variable "admin_ssh_public_key" {
  description = "OpenSSH-format public key for VM administrator authentication."
  type        = string
  sensitive   = true

  validation {
    condition     = can(regex("^(ssh-rsa|ssh-ed25519|ecdsa-sha2-nistp(256|384|521)) ", var.admin_ssh_public_key))
    error_message = "Provide a valid OpenSSH public key (RSA, Ed25519, or ECDSA)."
  }
}

variable "tags" {
  description = "Tags applied to workload resources."
  type        = map(string)
  default     = {}
}
