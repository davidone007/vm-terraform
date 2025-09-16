# Configuración del proveedor Azure
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>3.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~>3.1"
    }
  }
}

# Configurar el proveedor de Azure
provider "azurerm" {
  features {}
  subscription_id = ""
}

# Crear grupo de recursos
resource "azurerm_resource_group" "vm_rg" {
  name     = "rg-vm-terraform"
  location = var.resource_group_location
}

# Módulo de red
module "network" {
  source              = "./modules/network"
  resource_group_name = azurerm_resource_group.vm_rg.name
  location            = azurerm_resource_group.vm_rg.location
}

# Módulo de almacenamiento
module "storage" {
  source              = "./modules/storage"
  resource_group_name = azurerm_resource_group.vm_rg.name
  location            = azurerm_resource_group.vm_rg.location
}

# Módulo de cómputo
module "compute" {
  source              = "./modules/compute"
  resource_group_name = azurerm_resource_group.vm_rg.name
  location            = azurerm_resource_group.vm_rg.location
  vm_size             = var.vm_size
  admin_username      = var.admin_username
  admin_password      = var.admin_password
  nic_id              = module.network.nic_id
  storage_account_uri = module.storage.primary_blob_endpoint
  custom_data         = templatefile("cloud-init.txt", {})
}
