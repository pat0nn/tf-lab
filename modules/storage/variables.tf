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

# Tên base cho Storage Account (module sẽ cộng thêm random suffix)
variable "sa_name_base" {
  description = "3–18 ký tự, chỉ chữ thường và số. Module sẽ thêm suffix để đảm bảo unique."
  type        = string
  validation {
    condition     = can(regex("^[a-z0-9]{3,18}$", var.sa_name_base))
    error_message = "sa_name_base phải 3–18 ký tự, chỉ gồm a–z và 0–9."
  }
}

# Tuỳ chọn cấu hình tài khoản
variable "account_tier" {
  type    = string
  default = "Standard"
  validation {
    condition     = var.account_tier == "Standard" || var.account_tier == "Premium"
    error_message = "account_tier phải là Standard hoặc Premium."
  }
}

variable "replication_type" {
  type    = string
  default = "LRS"
  validation {
    condition     = contains(["LRS", "ZRS", "GRS", "RAGRS"], var.replication_type)
    error_message = "replication_type phải là một trong: LRS, ZRS, GRS, RAGRS."
  }
}

variable "access_tier" {
  type    = string
  default = "Hot" # Hot/ Cool
  validation {
    condition     = contains(["Hot", "Cool"], var.access_tier)
    error_message = "access_tier phải là Hot hoặc Cool."
  }
}

variable "min_tls_version" {
  type    = string
  default = "TLS1_2"
}

variable "allow_blob_public_access" {
  type    = bool
  default = true
}

# Containers
variable "uploads_container" {
  type    = string
  default = "uploads"
}

variable "static_container" {
  type    = string
  default = "static"
}

variable "container_access_type" {
  type    = string
  default = "private" # private | blob | container
  validation {
    condition     = contains(["private", "blob", "container"], var.container_access_type)
    error_message = "container_access_type phải là private, blob, hoặc container."
  }
}

# Tính năng tuỳ chọn
variable "enable_versioning" {
  type    = bool
  default = false
}

variable "enable_static_website" {
  type    = bool
  default = false
}

variable "index_document" {
  type    = string
  default = "index.html"
}

variable "error_404_document" {
  type    = string
  default = "404.html"
}

# Độ dài suffix ngẫu nhiên để đảm bảo unique
variable "suffix_length" {
  type    = number
  default = 6
  validation {
    condition     = var.suffix_length >= 3 && var.suffix_length <= 10
    error_message = "suffix_length nên từ 3–10."
  }
}
