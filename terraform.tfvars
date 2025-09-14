project_prefix = "tfapp"
env            = "dev"
location       = "Southeast Asia"

tags = {
  owner       = "trong"
  cost_center = "demo"
}

# Network
vnet_cidr          = "10.0.0.0/16"
subnet_webapp_cidr = "10.0.1.0/24"
subnet_db_cidr     = "10.0.2.0/24"

# Storage
sa_name_base             = "tfappdev" # phải lowercase, không dấu gạch, sẽ + random trong module
uploads_container        = "uploads"
static_container         = "static"
allow_blob_public_access = true

# App Service
app_plan_sku            = "B1"
app_runtime             = "node|18-lts"
enable_vnet_integration = false

# Database
db_name       = "appdb"
db_admin      = "dbadmin"
db_password   = "ChangeMe_123!" # KHÔNG commit lên repo public
db_version    = "16"
db_sku_name   = "B_Standard_B1ms"
db_storage_mb = 32768

# Cho phép IP cá nhân test psql (vd: 1.2.3.4/32)
db_public_network_access_enabled = true
db_firewall_allowed_cidrs        = ["<your_public_ip>/32"]
