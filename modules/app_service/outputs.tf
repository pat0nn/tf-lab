output "id" {
  value       = azurerm_linux_web_app.this.id
  description = "Resource ID của Web App"
}

output "name" {
  value       = azurerm_linux_web_app.this.name
  description = "Tên Web App"
}

output "default_hostname" {
  value       = azurerm_linux_web_app.this.default_hostname
  description = "Hostname mặc định *.azurewebsites.net"
}

output "outbound_ip_addresses" {
  value       = azurerm_linux_web_app.this.outbound_ip_addresses
  description = "Danh sách outbound IPs (dùng whitelist firewall tạm thời nếu cần)"
}

output "service_plan_id" {
  value       = azurerm_service_plan.this.id
  description = "ID của App Service Plan"
}
