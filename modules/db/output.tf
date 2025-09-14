output "id" {
  value       = azurerm_postgresql_flexible_server.this.id
  description = "Resource ID của server"
}

output "name" {
  value       = azurerm_postgresql_flexible_server.this.name
  description = "Tên server"
}

output "fqdn" {
  value       = azurerm_postgresql_flexible_server.this.fqdn
  description = "FQDN để kết nối (host)"
}

output "administrator_login" {
  value       = azurerm_postgresql_flexible_server.this.administrator_login
  description = "Tên admin (không kèm @server)"
}

output "administrator_login_with_server" {
  value       = format("%s@%s", azurerm_postgresql_flexible_server.this.administrator_login, azurerm_postgresql_flexible_server.this.name)
  description = "Một số client có thể yêu cầu định dạng user@server"
}

output "database_name" {
  value = azurerm_postgresql_flexible_server_database.this.name
}

# Chuỗi kết nối kiểu URL (dùng được với nhiều ORM/psql)
# Lưu ý: luôn dùng sslmode=require (trừ khi bạn chủ động tắt)
output "connection_string" {
  sensitive   = true
  description = "postgresql://user:pass@host:5432/db?sslmode=require"
  value = format(
    "postgresql://%s:%s@%s:5432/%s?sslmode=%s",
    azurerm_postgresql_flexible_server.this.administrator_login,
    var.admin_password,
    azurerm_postgresql_flexible_server.this.fqdn,
    azurerm_postgresql_flexible_server_database.this.name,
    var.require_secure_transport ? "require" : "disable"
  )
}

# Lệnh psql mẫu cho bạn test nhanh tại local
output "psql_quick_connect" {
  value = format(
    "psql \"host=%s port=5432 dbname=%s user=%s sslmode=%s\"",
    azurerm_postgresql_flexible_server.this.fqdn,
    azurerm_postgresql_flexible_server_database.this.name,
    azurerm_postgresql_flexible_server.this.administrator_login,
    var.require_secure_transport ? "require" : "disable"
  )
}
