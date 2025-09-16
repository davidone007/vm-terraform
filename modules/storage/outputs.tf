output "storage_account_id" {
  description = "ID de la cuenta de almacenamiento"
  value       = azurerm_storage_account.vm_storage_account.id
}

output "storage_account_name" {
  description = "Nombre de la cuenta de almacenamiento"
  value       = azurerm_storage_account.vm_storage_account.name
}

output "primary_blob_endpoint" {
  description = "Endpoint primario de blob"
  value       = azurerm_storage_account.vm_storage_account.primary_blob_endpoint
}
