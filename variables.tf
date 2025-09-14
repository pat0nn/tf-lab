# Chung
variable "project_prefix" { type = string }
variable "env" { type = string }
variable "location" { type = string }
variable "tags" {
  type    = map(string)
  default = {}
}

# (tuỳ chọn cho provider)
variable "subscription_id" {
  type    = string
  default = null
}
variable "tenant_id" {
  type    = string
  default = null
}

# Network
variable "vnet_cidr" {
  type    = string
  default = "10.0.0.0/16"
}
variable "subnet_webapp_cidr" {
  type    = string
  default = "10.0.1.0/24"
}
variable "subnet_db_cidr" {
  type    = string
  default = "10.0.2.0/24"
}

# Storage
variable "sa_name_base" {
  type = string
}
variable "uploads_container" {
  type    = string
  default = "uploads"
}
variable "static_container" {
  type    = string
  default = "static"
}
variable "allow_blob_public_access" {
  type    = bool
  default = true
}

# App Service
variable "app_plan_sku" {
  type    = string
  default = "B1"
} # B1/D1/S1...
variable "app_runtime" {
  type    = string
  default = "node|18-lts"
}
# Bật tích hợp VNet khi bạn đã làm module network nâng cao
variable "enable_vnet_integration" {
  type    = bool
  default = false
}

# Database (PostgreSQL Flexible Server)
variable "db_name" { type = string }
variable "db_admin" { type = string }
variable "db_password" {
  type      = string
  sensitive = true
}
variable "db_version" {
  type    = string
  default = "16"
}
variable "db_sku_name" {
  type    = string
  default = "B_Standard_B1ms"
}
variable "db_storage_mb" {
  type    = number
  default = 32768
}

# DB networking (đơn giản: public)
variable "db_public_network_access_enabled" {
  type    = bool
  default = true
}
variable "db_firewall_allowed_cidrs" {
  type    = list(string)
  default = []
}
