output "resource_group_name" {
  description = "Name of the created resource group."
  value       = azurerm_resource_group.this.name
}

output "virtual_network_id" {
  description = "ID of the created virtual network."
  value       = module.network.virtual_network_id
}

output "subnet_id" {
  description = "ID of the VM subnet."
  value       = module.network.subnet_id
}

output "network_security_group_id" {
  description = "ID of the subnet network security group."
  value       = module.network.network_security_group_id
}

output "vm_private_ip_address" {
  description = "Private IP address assigned to the VM network interface."
  value       = module.vm.private_ip_address
}

output "vm_id" {
  description = "ID of the created virtual machine."
  value       = module.vm.vm_id
}
