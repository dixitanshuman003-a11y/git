output "resource_group_name" {
  value = module.workload.resource_group_name
}

output "vm_private_ip_address" {
  value = module.workload.vm_private_ip_address
}

output "virtual_network_id" {
  value = module.workload.virtual_network_id
}

output "network_security_group_id" {
  value = module.workload.network_security_group_id
}
