variable "rg_name" {
  description = "Tên Resource Group"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "tags" {
  description = "Tags chung"
  type        = map(string)
  default     = {}
}

# CIDR
variable "vnet_cidr" {
  description = "CIDR cho VNet"
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_webapp_cidr" {
  description = "CIDR cho subnet WebApp"
  type        = string
  default     = "10.0.1.0/24"
}

variable "subnet_db_cidr" {
  description = "CIDR cho subnet DB"
  type        = string
  default     = "10.0.2.0/24"
}

# NSG rule nguồn cho Postgres 5432
# Gợi ý: ["VirtualNetwork"] (mặc định), hoặc thêm IP public của App Service outbound khi cần
variable "db_allow_source_cidrs" {
  description = "Danh sách source prefix được phép truy cập 5432 vào subnet DB (ví dụ: [\"VirtualNetwork\"], hoặc [\"1.2.3.4/32\"])"
  type        = list(string)
  default     = ["VirtualNetwork"]
}

# Delegation (nâng cao — để trống khi mới học)
variable "enable_delegation_webapp" {
  description = "Bật delegation cho subnet WebApp để dùng VNet integration"
  type        = bool
  default     = false
}

variable "enable_delegation_db" {
  description = "Bật delegation cho subnet DB (PostgreSQL Flexible Server private)"
  type        = bool
  default     = false
}
