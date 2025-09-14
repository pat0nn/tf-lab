########################################
# PostgreSQL Flexible Server
########################################
resource "azurerm_postgresql_flexible_server" "this" {
  name                = var.server_name
  resource_group_name = var.rg_name
  location            = var.location
  version             = var.version
  sku_name            = var.sku_name

  storage_mb                   = var.storage_mb
  backup_retention_days        = var.backup_retention_days
  geo_redundant_backup_enabled = var.geo_redundant_backup_enabled

  administrator_login    = var.admin_user
  administrator_password = var.admin_password

  # PUBLIC vs PRIVATE
  public_network_access_enabled = var.public_network_access_enabled
  delegated_subnet_id           = var.delegated_subnet_id # (nâng cao, để null khi dùng public)
  private_dns_zone_id           = var.private_dns_zone_id # (nâng cao, để null nếu để Azure tự quản)

  zone = var.zone # tùy chọn: "1" | "2" | "3" | null

  tags = var.tags
}

########################################
# DB bên trong server
########################################
resource "azurerm_postgresql_flexible_server_database" "this" {
  name      = var.db_name
  server_id = azurerm_postgresql_flexible_server.this.id
  charset   = "UTF8"
  collation = "en_US.utf8"
  # nếu muốn tạo nhiều DB, tách thành for_each phía biến
}

########################################
# (Khuyến nghị) ép dùng SSL (Flexible Server: require_secure_transport)
########################################
resource "azurerm_postgresql_flexible_server_configuration" "require_secure_transport" {
  name      = "require_secure_transport"
  server_id = azurerm_postgresql_flexible_server.this.id
  value     = var.require_secure_transport ? "on" : "off"
}

########################################
# Firewall rule (chỉ khi PUBLIC bật)
########################################
locals {
  firewall_map = { for i, cidr in var.firewall_allowed_cidrs : tostring(i) => cidr }
}

resource "azurerm_postgresql_flexible_server_firewall_rule" "allow" {
  for_each  = var.public_network_access_enabled ? local.firewall_map : {}
  name      = "allow-${each.key}"
  server_id = azurerm_postgresql_flexible_server.this.id

  start_ip_address = split("/", each.value)[0] # Azure yêu cầu IP đơn; nếu bạn truyền CIDR /32 là hợp lệ
  end_ip_address   = split("/", each.value)[0]
}
