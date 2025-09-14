# Bắt buộc
variable "rg_name" { type = string }
variable "location" { type = string }
variable "tags" {
  type    = map(string)
  default = {}
}

# Service Plan
variable "plan_name" { type = string }
variable "sku_name" {
  type    = string
  default = "B1"
} # B1/D1/S1/...

# Web App
variable "app_name" { type = string }

# Runtime stack (chọn MỘT – để cái cần dùng, còn lại để null)
# Ví dụ: node "18-lts", python "3.10", dotnet "v6.0" hoặc "v8.0"
variable "runtime_stack_node" {
  type    = string
  default = null
}
variable "runtime_stack_python" {
  type    = string
  default = null
}
variable "runtime_stack_dotnet" {
  type    = string
  default = null
}

# App settings/connection strings
variable "app_settings_extra" {
  type = map(string)
  default = {

  }
}
variable "db_connection_string" {
  type    = string
  default = null
}
variable "storage_connection_string" {
  type    = string
  default = null
}

# VNet integration (nâng cao)
variable "enable_vnet_integration" {
  type    = bool
  default = false
}
variable "webapp_subnet_id" {
  type    = string
  default = null
}

# Cấu hình bổ sung
variable "minimum_tls_version" {
  type    = string
  default = "1.2"
}
variable "always_on" {
  type    = bool
  default = true
}
variable "ftps_state" {
  type    = string
  default = "Disabled"
} # Disabled|FtpsOnly|AllAllowed
variable "health_check_path" {
  type    = string
  default = null
}
variable "vnet_route_all_enabled" {
  type    = bool
  default = false
}