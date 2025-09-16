# Crear ID aleatorio
resource "random_id" "randomId" {
  keepers = {
    # Generar un nuevo ID solo cuando se cree un nuevo grupo de recursos
    resource_group = var.resource_group_name
  }

  byte_length = 4
}

# Crear cuenta de almacenamiento para diagnósticos de arranque
resource "azurerm_storage_account" "vm_storage_account" {
  name                     = "${var.storage_account_prefix}${substr(random_id.randomId.hex, 0, 8)}"
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}
