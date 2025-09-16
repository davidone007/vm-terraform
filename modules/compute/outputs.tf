output "vm_id" {
  description = "ID de la máquina virtual"
  value       = azurerm_linux_virtual_machine.vm.id
}

output "vm_name" {
  description = "Nombre de la máquina virtual"
  value       = azurerm_linux_virtual_machine.vm.name
}

output "vm_size" {
  description = "Tamaño de la máquina virtual"
  value       = azurerm_linux_virtual_machine.vm.size
}

output "vm_admin_username" {
  description = "Usuario administrador de la VM"
  value       = azurerm_linux_virtual_machine.vm.admin_username
}
