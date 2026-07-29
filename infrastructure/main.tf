locals {
  resource_name_prefix = "cwc-${var.project_name}-${var.environment}"

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Repository  = "azure-cloud-portfolio"
  }
}

resource "random_string" "storage_suffix" {
  length  = 6
  upper   = false
  lower   = true
  numeric = true
  special = false
}

resource "azurerm_resource_group" "portfolio" {
  name     = "rg-${local.resource_name_prefix}"
  location = var.location

  tags = local.common_tags
}

resource "azurerm_storage_account" "portfolio" {
  name                = "stcwcportfolio${random_string.storage_suffix.result}"
  resource_group_name = azurerm_resource_group.portfolio.name
  location            = azurerm_resource_group.portfolio.location

  account_kind             = "StorageV2"
  account_tier             = "Standard"
  account_replication_type = "LRS"

  min_tls_version                  = "TLS1_2"
  https_traffic_only_enabled       = true
  public_network_access_enabled    = true
  allow_nested_items_to_be_public  = false
  cross_tenant_replication_enabled = false
  default_to_oauth_authentication  = true



  tags = local.common_tags
}

resource "azurerm_storage_account_static_website" "portfolio" {
  storage_account_id = azurerm_storage_account.portfolio.id
  index_document     = "index.html"
  error_404_document = "404.html"
}