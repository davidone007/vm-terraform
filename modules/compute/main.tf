# Crear máquina virtual
resource "azurerm_linux_virtual_machine" "vm" {
  name                = var.vm_name
  resource_group_name = var.resource_group_name
  location            = var.location
  size                = var.vm_size
  admin_username      = var.admin_username

  # deshabilitar autenticación por contraseña (usar SSH keys es más seguro)
  disable_password_authentication = false
  admin_password                  = var.admin_password

  network_interface_ids = [
    var.nic_id,
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-focal"
    sku       = "20_04-lts-gen2"
    version   = "latest"
  }

  boot_diagnostics {
    storage_account_uri = var.storage_account_uri
  }

  # Script de inicialización para configurar la VM
  custom_data = var.custom_data != "" ? base64encode(var.custom_data) : null
}
