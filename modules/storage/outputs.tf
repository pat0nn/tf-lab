output "account_name" {
  description = "Tên Storage Account"
  value       = azurerm_storage_account.this.name
}

output "primary_blob_endpoint" {
  description = "Blob endpoint chính (https)"
  value       = azurerm_storage_account.this.primary_blob_endpoint
}

output "connection_string" {
  description = "Primary connection string (dùng cho app)"
  value       = azurerm_storage_account.this.primary_connection_string
  sensitive   = true
}

output "uploads_container_name" {
  value = azurerm_storage_container.uploads.name
}

output "static_container_name" {
  value = azurerm_storage_container.static.name
}

output "static_website_endpoint" {
  description = "Endpoint của Static Website (nếu bật)"
  value       = try(azurerm_storage_account_static_website.this[0].primary_endpoint, null)
}
