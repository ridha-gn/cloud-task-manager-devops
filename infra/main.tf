terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>3.0"
    }
  }
}

provider "azurerm" {
  features {}
}

# Create a resource group
resource "azurerm_resource_group" "main" {
  name     = "cloud-task-manager-rg"
  location = "East US"
}

# Create PostgreSQL server
resource "azurerm_postgresql_server" "main" {
  name                = "cloud-task-manager-psql"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name

  administrator_login          = "psqladmin"
  administrator_login_password = "Password123!" # In production, use Azure Key Vault!

  sku_name   = "GP_Gen5_2"
  version    = "11"
  storage_mb = 5120

  backup_retention_days        = 7
  geo_redundant_backup_enabled = false
  auto_grow_enabled            = true

  public_network_access_enabled    = true
  ssl_enforcement_enabled          = true
  ssl_minimal_tls_version_enforced = "TLS1_2"
}

# Create PostgreSQL database
resource "azurerm_postgresql_database" "main" {
  name                = "taskmanager"
  resource_group_name = azurerm_resource_group.main.name
  server_name         = azurerm_postgresql_server.main.name
  charset             = "UTF8"
  collation           = "English_United States.1252"
}

# Create Azure Container Registry to store our Docker images
resource "azurerm_container_registry" "main" {
  name                = "cloudtaskmanageracr"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  sku                 = "Basic"
  admin_enabled       = true
}

output "resource_group_name" {
  value = azurerm_resource_group.main.name
}

output "postgresql_host" {
  value = azurerm_postgresql_server.main.fqdn
}

output "acr_login_server" {
  value = azurerm_container_registry.main.login_server
}
