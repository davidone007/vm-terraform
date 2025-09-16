output "vnet_id" {
  description = "ID de la red virtual"
  value       = azurerm_virtual_network.vm_vnet.id
}

output "subnet_id" {
  description = "ID de la subred"
  value       = azurerm_subnet.vm_subnet.id
}

output "public_ip_id" {
  description = "ID de la IP pública"
  value       = azurerm_public_ip.vm_public_ip.id
}

output "public_ip_address" {
  description = "Dirección IP pública"
  value       = azurerm_public_ip.vm_public_ip.ip_address
}

output "nsg_id" {
  description = "ID del grupo de seguridad de red"
  value       = azurerm_network_security_group.vm_nsg.id
}

output "nic_id" {
  description = "ID de la interfaz de red"
  value       = azurerm_network_interface.vm_nic.id
}
