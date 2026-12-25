variable "name" {
  description = "Short workload and environment name used in Azure resource names."
  type        = string
}

variable "location" {
  description = "Azure region for the virtual machine."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group containing the virtual machine."
  type        = string
}

variable "subnet_id" {
  description = "Subnet to attach the VM network interface to."
  type        = string
}

variable "vm_size" {
  description = "Azure VM size."
  type        = string
}

variable "admin_username" {
  description = "Non-root Linux administrator username."
  type        = string
}

variable "admin_ssh_public_key" {
  description = "OpenSSH-format public key for VM administrator authentication."
  type        = string
  sensitive   = true
}

variable "tags" {
  description = "Tags applied to VM resources."
  type        = map(string)
  default     = {}
}
