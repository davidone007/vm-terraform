variable "resource_group_name" {
  description = "Nombre del grupo de recursos"
  type        = string
}

variable "location" {
  description = "Ubicación de los recursos"
  type        = string
}

variable "vnet_name" {
  description = "Nombre de la red virtual"
  type        = string
  default     = "vnet-vm-terraform"
}

variable "subnet_name" {
  description = "Nombre de la subred"
  type        = string
  default     = "subnet-vm-terraform"
}

variable "public_ip_name" {
  description = "Nombre de la IP pública"
  type        = string
  default     = "pip-vm-terraform"
}

variable "nsg_name" {
  description = "Nombre del grupo de seguridad de red"
  type        = string
  default     = "nsg-vm-terraform"
}

variable "nic_name" {
  description = "Nombre de la interfaz de red"
  type        = string
  default     = "nic-vm-terraform"
}
