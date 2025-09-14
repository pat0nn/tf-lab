#############################################
# Locals chung
#############################################
locals {
  name_prefix = "${var.project_prefix}-${var.env}"
  tags        = merge(var.tags, { project = var.project_prefix, env = var.env })
}

#############################################
# Resource Group
#############################################
module "rg" {
  source   = "./modules/resource_group"
  name     = "${local.name_prefix}-rg"
  location = var.location
  tags     = local.tags
}

#############################################
# Network (VNet + subnets + NSG DB)
#############################################
module "network" {
  source   = "./modules/network"
  rg_name  = module.rg.name
  location = module.rg.location

  vnet_cidr          = var.vnet_cidr
  subnet_webapp_cidr = var.subnet_webapp_cidr
  subnet_db_cidr     = var.subnet_db_cidr

  tags = local.tags
}

#############################################
# Storage (SA + containers)
#############################################
module "storage" {
  source   = "./modules/storage"
  rg_name  = module.rg.name
  location = module.rg.location

  sa_name_base             = var.sa_name_base
  uploads_container        = var.uploads_container
  static_container         = var.static_container
  allow_blob_public_access = var.allow_blob_public_access

  tags = local.tags
}

#############################################
# Database (PostgreSQL Flexible Server)
#  - Ở mức fresher: giữ public access để thử nhanh
#############################################
module "db" {
  source   = "./modules/db"
  rg_name  = module.rg.name
  location = module.rg.location

  server_name    = "${local.name_prefix}-pg"
  db_name        = var.db_name
  admin_user     = var.db_admin
  admin_password = var.db_password
  version        = var.db_version
  sku_name       = var.db_sku_name
  storage_mb     = var.db_storage_mb

  public_network_access_enabled = var.db_public_network_access_enabled
  firewall_allowed_cidrs        = var.db_firewall_allowed_cidrs

  # (nâng cao – private)
  # delegated_subnet_id = module.network.db_subnet_id
  # private_dns_zone_id = <id>

  tags = local.tags
}

#############################################
# App Service (Linux) — chạy code (không container)
#  - Nhận connection strings từ modules DB & Storage
#############################################
module "app_service" {
  source   = "./modules/app_service"
  rg_name  = module.rg.name
  location = module.rg.location

  plan_name = "${local.name_prefix}-plan"
  sku_name  = var.app_plan_sku

  app_name = "${local.name_prefix}-app"
  #   app_runtime = var.app_runtime

  # Truyền vào module để nó set app_settings / connection_string
  db_connection_string      = module.db.connection_string
  storage_connection_string = module.storage.connection_string

  # (tuỳ chọn) VNet integration sau này
  enable_vnet_integration = var.enable_vnet_integration
  webapp_subnet_id        = var.enable_vnet_integration ? module.network.webapp_subnet_id : null

  tags = local.tags
}
