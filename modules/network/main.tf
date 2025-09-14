########################################
# Virtual Network
########################################
resource "azurerm_virtual_network" "this" {
  name                = "${var.rg_name}-vnet"
  location            = var.location
  resource_group_name = var.rg_name
  address_space       = [var.vnet_cidr]
  tags                = var.tags
}

########################################
# Subnet - WebApp
########################################
resource "azurerm_subnet" "webapp" {
  name                 = "webapp"
  resource_group_name  = var.rg_name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = [var.subnet_webapp_cidr]

  # Nâng cao: bật khi cần App Service VNet Integration
  dynamic "delegation" {
    for_each = var.enable_delegation_webapp ? [1] : []
    content {
      name = "webapp-delegation"
      service_delegation {
        name    = "Microsoft.Web/serverFarms"
        actions = ["Microsoft.Network/virtualNetworks/subnets/join/action"]
      }
    }
  }
}

########################################
# Subnet - DB
########################################
resource "azurerm_subnet" "db" {
  name                 = "db"
  resource_group_name  = var.rg_name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = [var.subnet_db_cidr]

  # Nâng cao: bật khi muốn DB private (Flexible Server in VNET)
  dynamic "delegation" {
    for_each = var.enable_delegation_db ? [1] : []
    content {
      name = "db-delegation"
      service_delegation {
        name = "Microsoft.DBforPostgreSQL/flexibleServers"
        actions = [
          "Microsoft.Network/virtualNetworks/subnets/join/action",
          "Microsoft.Network/virtualNetworks/subnets/prepareNetworkPolicies/action",
          "Microsoft.Network/virtualNetworks/subnets/unprepareNetworkPolicies/action"
        ]
      }
    }
  }
}

########################################
# NSG cho subnet DB
########################################
resource "azurerm_network_security_group" "db" {
  name                = "${var.rg_name}-db-nsg"
  location            = var.location
  resource_group_name = var.rg_name
  tags                = var.tags
}

# Cho phép Postgres (5432) từ các nguồn được chỉ định (mặc định: VirtualNetwork)
locals {
  db_allow_map = { for idx, cidr in var.db_allow_source_cidrs : tostring(idx) => cidr }
}

resource "azurerm_network_security_rule" "db_postgres_in" {
  for_each                    = local.db_allow_map
  name                        = "allow-postgres-${each.key}"
  priority                    = 100 + tonumber(each.key) * 10
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "5432"
  source_address_prefix       = each.value
  destination_address_prefix  = "*"
  resource_group_name         = var.rg_name
  network_security_group_name = azurerm_network_security_group.db.name
}

# Gắn NSG vào subnet DB
resource "azurerm_subnet_network_security_group_association" "db" {
  subnet_id                 = azurerm_subnet.db.id
  network_security_group_id = azurerm_network_security_group.db.id
}
