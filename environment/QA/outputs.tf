output "resource_groups" {
  description = "Created resource groups."
  value       = module.resource_groups.resource_groups
}

output "vnets" {
  description = "Created virtual networks."
  value       = module.vnets.vnets
}

output "subnets" {
  description = "Created subnets."
  value       = module.subnets.subnets
}

output "linux_vms" {
  description = "Created Linux VMs."
  value       = module.linux_vms.linux_vms
}
