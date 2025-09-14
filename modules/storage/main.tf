########################################
# Tạo tên Storage Account duy nhất
########################################
resource "random_string" "suffix" {
  length  = var.suffix_length
  upper   = false
  lower   = true
  numeric = true
  special = false
}

locals {
  sa_name = "${var.sa_name_base}${random_string.suffix.result}"
}

########################################
# Storage Account
########################################
resource "azurerm_storage_account" "this" {
  name                     = local.sa_name
  resource_group_name      = var.rg_name
  location                 = var.location
  account_tier             = var.account_tier
  account_replication_type = var.replication_type
  access_tier              = var.access_tier
  min_tls_version          = var.min_tls_version
  #   allow_blob_public_access         = var.allow_blob_public_access
  #   enable_https_traffic_only        = true
  tags = var.tags

  blob_properties {
    versioning_enabled = var.enable_versioning
    delete_retention_policy {
      days = 7
    }
  }
}

########################################
# Containers
########################################
resource "azurerm_storage_container" "uploads" {
  name                  = var.uploads_container
  storage_account_name  = azurerm_storage_account.this.name
  container_access_type = var.container_access_type
}

resource "azurerm_storage_container" "static" {
  name                  = var.static_container
  storage_account_name  = azurerm_storage_account.this.name
  container_access_type = var.container_access_type
}

########################################
# (Tuỳ chọn) Static Website
########################################
resource "azurerm_storage_account_static_website" "this" {
  count              = var.enable_static_website ? 1 : 0
  storage_account_id = azurerm_storage_account.this.id
  index_document     = var.index_document
  error_404_document = var.error_404_document
}
