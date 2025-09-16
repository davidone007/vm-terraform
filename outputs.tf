# Outputs para obtener información importante de la VM
output "resource_group_name" {
  value = azurerm_resource_group.vm_rg.name
}

output "public_ip_address" {
  value = module.network.public_ip_address
}

output "ssh_connection_command" {
  value = "ssh ${module.compute.vm_admin_username}@${module.network.public_ip_address}"
}

output "vm_admin_username" {
  value = module.compute.vm_admin_username
}

output "vm_admin_password" {
  value     = var.admin_password
  sensitive = true
}

output "vm_size" {
  value = module.compute.vm_size
}

output "vm_location" {
  value = azurerm_resource_group.vm_rg.location
}
