variable "resource_group_name" {
  description = "Nombre del grupo de recursos"
  type        = string
}

variable "location" {
  description = "Ubicación de los recursos"
  type        = string
}

variable "vm_name" {
  description = "Nombre de la máquina virtual"
  type        = string
  default     = "vm-terraform-linux"
}

variable "vm_size" {
  description = "Tamaño de la máquina virtual"
  type        = string
  default     = "Standard_B1s"
}

variable "admin_username" {
  description = "Nombre de usuario administrador"
  type        = string
  default     = "azureuser"
}

variable "admin_password" {
  description = "Contraseña del administrador"
  type        = string
  sensitive   = true
}

variable "nic_id" {
  description = "ID de la interfaz de red"
  type        = string
}

variable "storage_account_uri" {
  description = "URI de la cuenta de almacenamiento para diagnósticos"
  type        = string
}

variable "custom_data" {
  description = "Datos de inicialización personalizada"
  type        = string
  default     = ""
}
