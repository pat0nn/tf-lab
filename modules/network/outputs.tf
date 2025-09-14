output "vnet_id" {
  description = "Resource ID của VNet"
  value       = azurerm_virtual_network.this.id
}

output "vnet_name" {
  description = "Tên VNet"
  value       = azurerm_virtual_network.this.name
}

output "webapp_subnet_id" {
  description = "ID subnet WebApp"
  value       = azurerm_subnet.webapp.id
}

output "db_subnet_id" {
  description = "ID subnet DB"
  value       = azurerm_subnet.db.id
}

output "webapp_subnet_name" {
  value = azurerm_subnet.webapp.name
}

output "db_subnet_name" {
  value = azurerm_subnet.db.name
}
