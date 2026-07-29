output "resource_group_name" {
  description = "Name of the portfolio resource group"
  value       = azurerm_resource_group.portfolio.name
}

output "storage_account_name" {
  description = "Name of the portfolio storage account"
  value       = azurerm_storage_account.portfolio.name
}

output "website_url" {
  description = "Public URL of the Azure Storage static website"
  value       = azurerm_storage_account.portfolio.primary_web_endpoint
}