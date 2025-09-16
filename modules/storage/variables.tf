variable "resource_group_name" {
  description = "Nombre del grupo de recursos"
  type        = string
}

variable "location" {
  description = "Ubicación de los recursos"
  type        = string
}

variable "storage_account_prefix" {
  description = "Prefijo para el nombre de la cuenta de almacenamiento"
  type        = string
  default     = "diagstorage"
}
