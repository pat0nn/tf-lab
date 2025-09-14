output "resource_group_name" {
  value = module.rg.name
}

output "webapp_default_hostname" {
  value = module.app_service.default_hostname
}

output "storage_blob_endpoint" {
  value = module.storage.primary_blob_endpoint
}

output "db_fqdn" {
  value = module.db.fqdn
}

output "db_connection_string" {
  value     = module.db.connection_string
  sensitive = true
}
