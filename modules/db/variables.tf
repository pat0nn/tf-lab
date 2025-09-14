variable "rg_name" {
  description = "Resource Group name"
  type        = string
}
variable "location" {
  description = "Azure region"
  type        = string
}
variable "tags" {
  description = "Common tags"
  type        = map(string)
  default     = {}
}

# Server
variable "server_name" {
  description = "Tên server (global-unique trong RG/region)"
  type        = string
}
variable "version" {
  description = "PostgreSQL version (14/16)"
  type        = string
  default     = "16"
}
variable "sku_name" {
  description = "SKU, ví dụ: B_Standard_B1ms, GP_Standard_D2s_v3"
  type        = string
  default     = "B_Standard_B1ms"
}
variable "zone" {
  description = "AZ zone '1' | '2' | '3' (tùy chọn)"
  type        = string
  default     = null
}

# Storage & backup
variable "storage_mb" {
  type    = number
  default = 32768
}
variable "backup_retention_days" {
  type    = number
  default = 7
}
variable "geo_redundant_backup_enabled" {
  type    = bool
  default = false
}

# Admin
variable "admin_user" { type = string }
variable "admin_password" {
  type      = string
  sensitive = true
}

# Database inside server
variable "db_name" { type = string }

# Networking mode
variable "public_network_access_enabled" {
  type    = bool
  default = true
}
variable "firewall_allowed_cidrs" {
  type    = list(string)
  default = []
}
variable "require_secure_transport" {
  type    = bool
  default = true
}

# (Nâng cao) Private deployment
variable "delegated_subnet_id" {
  type    = string
  default = null
}
variable "private_dns_zone_id" {
  type    = string
  default = null
}
