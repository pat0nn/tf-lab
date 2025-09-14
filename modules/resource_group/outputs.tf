output "id" {
  description = "Resource ID của Resource Group"
  value       = azurerm_resource_group.this.id
}

output "name" {
  description = "Tên Resource Group"
  value       = azurerm_resource_group.this.name
}

output "location" {
  description = "Region của Resource Group"
  value       = azurerm_resource_group.this.location
}
