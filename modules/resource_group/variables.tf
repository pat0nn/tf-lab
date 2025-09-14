variable "name" {
  description = "Tên Resource Group (ví dụ: tfapp-dev-rg)"
  type        = string
  validation {
    condition     = length(var.name) > 0 && length(var.name) <= 90
    error_message = "name phải có 1–90 ký tự."
  }
}

variable "location" {
  description = "Azure region (ví dụ: Southeast Asia, East Asia, East US...)"
  type        = string
}

variable "tags" {
  description = "Tags áp dụng cho Resource Group"
  type        = map(string)
  default     = {}
}
