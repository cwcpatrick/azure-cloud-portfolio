variable "subscription_id" {
  description = "Azure subscription ID used for the deployment."
  type        = string
  nullable    = false
}

variable "location" {
  description = "Azure region where the portfolio resources will be deployed."
  type        = string
  default     = "eastus2"
}

variable "environment" {
  description = "Deployment environment name."
  type        = string
  default     = "dev"

  validation {
    condition = contains(
      ["dev", "test", "prod"],
      var.environment
    )

    error_message = "Environment must be dev, test, or prod."
  }
}

variable "owner" {
  description = "Owner used in the Azure resource tags."
  type        = string
  default     = "Chad Williams"
}

variable "project_name" {
  description = "Project name used in resource names and tags."
  type        = string
  default     = "cloud-portfolio"
}