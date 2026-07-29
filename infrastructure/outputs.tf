output "resource_group_name" {
  description = "Name of the Azure resource group."
  value       = azurerm_resource_group.portfolio.name
}

output "storage_account_name" {
  description = "Globally unique name of the Storage account."
  value       = azurerm_storage_account.portfolio.name
}

output "primary_web_endpoint" {
  description = "Public HTTPS endpoint for the portfolio website."
  value       = azurerm_storage_account.portfolio.primary_web_endpoint
}

output "primary_web_host" {
  description = "Host name of the portfolio website."
  value       = azurerm_storage_account.portfolio.primary_web_host
}