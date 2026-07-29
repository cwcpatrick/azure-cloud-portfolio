terraform {
  backend "azurerm" {
    resource_group_name  = "rg-cwc-tfstate"
    storage_account_name = "stcwctfstate78095f"
    container_name       = "tfstate"
    key                  = "azure-cloud-portfolio/dev.terraform.tfstate"
    use_azuread_auth     = true
  }
}