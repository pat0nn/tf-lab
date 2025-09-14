########################################
# Service Plan (Linux)
########################################
resource "azurerm_service_plan" "this" {
  name                = var.plan_name
  resource_group_name = var.rg_name
  location            = var.location
  os_type             = "Linux"
  sku_name            = var.sku_name
  tags                = var.tags
}

########################################
# Linux Web App
########################################
resource "azurerm_linux_web_app" "this" {
  name                = var.app_name
  resource_group_name = var.rg_name
  location            = var.location
  service_plan_id     = azurerm_service_plan.this.id
  https_only          = true
  tags                = var.tags

  # Tùy chọn: VNet integration (bật khi subnet đã delegation Microsoft.Web)
  virtual_network_subnet_id = var.enable_vnet_integration ? var.webapp_subnet_id : null

  site_config {
    minimum_tls_version    = var.minimum_tls_version
    always_on              = var.always_on
    ftps_state             = var.ftps_state             # Disabled | FtpsOnly | AllAllowed
    health_check_path      = var.health_check_path      # "/healthz" (optional)
    vnet_route_all_enabled = var.vnet_route_all_enabled # route tất cả traffic qua VNet nếu bật

    application_stack {
      # CHỌN MỘT stack bên dưới (chỉ set biến tương ứng; biến khác để null)
      node_version   = var.runtime_stack_node
      python_version = var.runtime_stack_python
      dotnet_version = var.runtime_stack_dotnet
    }
  }

  # App Settings (merge thêm DATABASE_URL / STORAGE nếu có)
  app_settings = merge(
    var.app_settings_extra,
    var.db_connection_string != null ? { DATABASE_URL = var.db_connection_string } : {},
    var.storage_connection_string != null ? { AZURE_STORAGE_CONNECTION_STRING = var.storage_connection_string } : {}
  )

  # Connection strings (nhiều framework tận dụng block chuẩn này)
  dynamic "connection_string" {
    for_each = var.db_connection_string != null ? [{ name = "DB", type = "PostgreSQL", value = var.db_connection_string }] : []
    content {
      name  = connection_string.value.name
      type  = connection_string.value.type
      value = connection_string.value.value
    }
  }

  dynamic "connection_string" {
    for_each = var.storage_connection_string != null ? [{ name = "STORAGE", type = "Custom", value = var.storage_connection_string }] : []
    content {
      name  = connection_string.value.name
      type  = connection_string.value.type
      value = connection_string.value.value
    }
  }
}
