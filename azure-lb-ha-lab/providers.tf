terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>5.16.0"
    }
  }
}

provider "azurerm" {
  features {}
  resource_provider_registrations = "legacy"
  subscription_id                 = var.subscription_id
}