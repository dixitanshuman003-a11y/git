variable "name" {
  description = "Short workload and environment name used in Azure resource names."
  type        = string
}

variable "location" {
  description = "Azure region for network resources."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group containing the network."
  type        = string
}

variable "address_space" {
  description = "Address space for the virtual network."
  type        = list(string)
}

variable "subnet_prefix" {
  description = "Address prefix for the VM subnet."
  type        = string
}

variable "admin_ssh_cidrs" {
  description = "Trusted source CIDRs allowed to SSH to the private VM."
  type        = list(string)
  default     = []

  validation {
    condition = alltrue([
      for cidr in var.admin_ssh_cidrs :
      can(cidrhost(cidr, 0)) && cidr != "0.0.0.0/0" && cidr != "::/0"
    ])
    error_message = "SSH source ranges must be valid CIDRs and cannot allow all IPv4 or IPv6 addresses."
  }
}

variable "tags" {
  description = "Tags applied to network resources."
  type        = map(string)
  default     = {}
}
